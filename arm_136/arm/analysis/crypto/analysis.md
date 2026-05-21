# 第 5 类：crypto — SHA-1/MD5 类哈希（代数方式表达位运算）

## 1. 源代码特征

用**纯算术运算**手工实现 SHA-1 和类 MD5 哈希，全部通过基本代数函数：

```c
// 位运算通过代数模拟
int rotl1(x)  { return x*2 + x%2; }             // 左旋1
int rotl5(x)  { return x*32 + x%32; }           // 左旋5
int rotl30(x) { return x*1073741824 + x%...; }   // 左旋30 = 右旋2
int _and(a,b) { return a + b; }                  // ✗ 不是真AND, 是加法
int _not(x)   { return -1 - x; }                 // ✓ 真NOT (~x)
int _xor(a,b) { return a - _and(a,b) + b - _and(a,b); } // 代数XOR
int _or(a,b)  { return _xor(_xor(a,b), _and(a,b)); }    // 代数OR
```

**核心算法**：
- `pseudo_md5`: 64 轮 Feistel 网络，对 32000-byte 输入做类 MD5 变换
- `pseudo_sha1`: 80 轮 SHA-1 循环
- `main`: rounds=12 次迭代，每次随机生成 32000 个 byte 送 pseudo_md5

---

## 2. O0 → O2 → O3 汇编差异分析

### 2.1 O0 汇编特征（1243 行）

| 特征 | 说明 |
|------|------|
| 所有函数独立调用 | `bl _Z5rotl1i` 每次调用 2 指令增为 4 指令 |
| `*8192` → `lsl #13; add` | 基本位运算展开 |
| `/131072` → `asr #17` | 幂2除法→移位 |
| `-1 - x` → `mvn w0, w0` | 已识别 NOT |
| pseudo_sha1 80 轮展开 | 全部 while(i<80) 用分支循环 |

### 2.2 O2 汇编特征（789 行，-36%）

#### 关键优化（编译器代数简化）：

| 优化 | 源码 | O2 汇编 | 说明 |
|------|------|---------|------|
| `_not` 识别 | `-1 - x` | `mvn w0, w0` | **正确识别为按位取反** |
| `_xor` 代数简化 | `a-(a+b)+b-(a+b)` | `add w0,w0,w1; neg w0,w0` | **化简为 -(a+b)** |
| `_or` 常量折叠 | `xor(xor(a,b), and(a,b))` | `mov w0, 0; ret` | **编译器证明恒为 0！** |
| rotl1 位运算化 | `x*2 + x%2` | `and w1,1; add w0,w1,w0,lsl 1` | 乘→移，模→位与 |
| rotl5 位运算化 | `x*32 + x%32` | `add w0,w1,w0,lsl 5` + `and 31` | 同上 |
| rotl30 位运算化 | `x*2^30 + x%(2^30)` | `add w0,w1,w0,lsl 30` + `and` | 同上 |
| get_random 融合 | 3 次 store/load 之间 | `adds w1,w1,w1,lsl 13` 单指令 | madd 融合 |
| `/131072` | → | `add w0,w1,w0,asr 17` | 幂2→移位 |
| `*32` | → | `add w0,w0,w0,lsl 5` | 融合移位加 |

#### 代数消除函数调用的 effects

由于 `_or` 被证明恒为 0，SHA-1 main loop 中的 `f = _or(...)` 表达式全部被消去。这在 O2 中对 `pseudo_md5` 的 i<16 路径产生了质变：F 恒为 0。

### 2.3 O3 汇编特征（910 行，+15% vs O2）

| 优化 | 详解 |
|------|------|
| pseudo_sha1 的 80 轮循环展开 | 按 4 展开，条件分支按区间版本化 |
| words 数组初始化用 SIMD | `stp q0,q0` 批量零初始化 `words[80]` |
| `s[i]` 查询改为立即数 | 循环中的 `s_amount = s[i]` 被去数组化，直接使用常量 7/5/4/6 |
| SHA-1 k 常数预传播 | `k = 1518500249` 等常量直接嵌入循环体 |
| 分支预测对齐 | `.p2align 3,,7` |

---

## 3. 达到各优化水平所需 Pass 管线

### 3.1 本类的核心 Pass：代数简化

这是**crypto 类专属但极高价值**的优化。源码用算术模拟位运算，编译器必须理解这些代数恒等式。

#### 已由 gcc 识别的恒等式

```
恒等式1: -1 - x ≡ ~x (mvn w0,w0)
  InstCombine Pattern: (sub -1, x) → (xor x, -1)

恒等式2: a - (a+b) + b - (a+b) ≡ -(a+b)
  Reassociate + InstCombine: 多重折叠
  路径: (a - (a+b)) + (b - (a+b)) → (-b) + (-a) → -(a+b)

恒等式3: xor(xor(a,b), and(a,b)) ≡ 0 (当 and=add, xor=-(a+b))
  ConstantPropagation + IPCP: 跨函数证明恒为 0
```

#### 需要从 gcc 继承或改进的优化

```
# 代数简化 Pass 序列:
-reassociate                # 重新结合加减法，暴露公共项
-instcombine                # 单指令模式折叠 (-1-x → ~x)
-simplifycfg                # 消除 dead branches (if(_or(...)) 条件永久为 false)
-constprop                  # 常量传播 (0 传播)
-ipsccp                     # 跨过程常量传播 (推动 _or→0 跨函数)
-dce                        # 消除死代码 (被 0 条件杀死的路径)
```

#### gcc 未做到但应实现的优化

```
恒等式4 (未识别): rotl1(x) = x*2 + x%2 → ror #31 或等价序列
  gcc 展开为: and+csneg+add+lsl → 4 指令
  理想: 单指令 ARM: ror w0,w0,#31 或 extr+bfi
  需要自研 pass: RotateIdiomRecognize

恒等式5 (未识别): rotl30(x) ≡ ror #2
  gcc: negs+and+csneg+add+lsl → 5 指令
  理想: ror w0,w0,#2 → 1 指令
  ARM 无 32-bit ror, 但可用 extr w0,w0,w0,#2 或 neg+ror
```

### 3.2 实现 Bit-Rotate Idiom 识别

```cpp
// 自研 Pass: RotateIdiomRecognition
// 输入: mid-level IR
// 功能: 识别 x * 2^K + x % 2^K → ror(x, 32-K) 或 lsl+orr

bool RotateIdiomRecognition::visitAdd(BinaryOperator &Add) {
  // 模式: add (shl x, K), (and x, (2^K - 1))
  //       add (and x, (2^K - 1)), (shl x, K)
  Value *L = Add.getOperand(0);
  Value *R = Add.getOperand(1);
  
  // 尝试 L = shl x, K 且 R = and x, C
  if (auto *Shl = dyn_cast<Shl>(L)) {
    if (auto *And = dyn_cast<And>(R)) {
      if (Shl->getOperand(0) == And->getOperand(0)) {
        unsigned shift = Shl->getOperand(1)->getZExtValue();
        unsigned mask  = And->getOperand(1)->getZExtValue();
        if (mask == (1U << shift) - 1) {
          // 识别为左旋: (x << K) | (x >> (32-K))
          // 替换为 ror 或等价的 lsl+orr
          emitRotate(Add, Shl->getOperand(0), shift);
          return true;
        }
      }
    }
  }
  return false;
}
```

### 3.3 Pass 管线

#### O0 → O2

```
# === 代数消解（本类关键！）===
-inline                      # _and/_xor/_or/_not 全部内联 (极小函数)
-instcombine                 # mvn 识别, 代数简化
-reassociate                 # 加减重结合, 暴露公共子表达式
-constprop                   # 0 常量传播
-simplifycfg                 # if(0) → 消除死分支
-dce -bdce                   # 死代码消除

# === 标准优化 ===
-mem2reg -indvars -licm      # 标准循环优化
-gvn                         # SHA-1 循环中重复的表达式消除
-instcombine                 # 第二轮: 暴露更多折叠机会
```

#### O2 → O3

```
# === 循环展开 ===
-loop-unroll                 # 80 轮 SHA-1 循环按 4 展开
                             # 64 轮 MD5 循环按 4 展开

# === 高级优化 ===
-scalar-evolution            # 分析 s_amount = s[i] 的演化
-indvars                     # 替换数组 s[] 索引为常量序列
-loops-rotate                # 每个子区间循环旋转

# === 自研 rotate 优化 ===
-custom-rotate-idiom         # 将 lsl+and+add → ror 或等效高效指令
```

### 3.4 Pass 对应速查表

| 汇编现象 | 优化 | Pass |
|----------|------|------|
| `mvn w0,w0` | -1-x → ~x | InstCombine |
| `add; neg` | _xor → -(a+b) | Reassociate + InstCombine |
| `mov w0,0; ret` | _or → 0 | IPCP + ConstProp |
| `add w0,w1,w0,lsl 1` | madd 融合 | InstCombine + ISel |
| `asr 17` | /131072 | InstCombine |
| `adds; csel; add asr` | get_random 融合 | CodeGenPrepare + ISel |
| `stp q0,q0` | SIMD 零初始化 | Mem2Reg + 后端 |
| `ror` 未出现 | rotl1 未优化为 ror | **需自研 rotate idiom pass** |

---

## 4. 三个样例的一致性

crypto-1、crypto-2、crypto-3 源码相同，汇编仅 `.file` 行不同。
