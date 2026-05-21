#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
ROOT=$(cd "$SCRIPT_DIR/../../.." && pwd)
BIN=${BIN:-"$ROOT/compiler/build/compiler"}

WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT

cat >"$WORK/scalar.sy" <<'SYSY'
int main() {
    int a = 1;
    int b = 2;
    int c = (a + b) * 3;
    return c + 4;
}
SYSY

cat >"$WORK/vector.sy" <<'SYSY'
int a[16];
int b[16];
int c[16];

int main() {
    int i = 0;
    while (i < 16) {
        c[i] = a[i] + b[i];
        i = i + 1;
    }
    return c[15];
}
SYSY

cat >"$WORK/divrem_pow2.sy" <<'SYSY'
int f(int x) {
    return x / 16 + x % 16;
}

int main() {
    int x = getint();
    return f(x);
}
SYSY

cat >"$WORK/select_max.sy" <<'SYSY'
int f(int a, int b) {
    int r = b;
    if (a > b) {
        r = a;
    }
    return r;
}

int main() {
    return f(getint(), getint());
}
SYSY

cp "$ROOT/performance_optimization/records/01_mm1/source.sy" "$WORK/mm1.sy"

"$BIN" -S -o "$WORK/scalar.func.s" "$WORK/scalar.sy" >/dev/null
"$BIN" -S -O1 -o "$WORK/scalar.O1.s" "$WORK/scalar.sy" >/dev/null
if cmp -s "$WORK/scalar.func.s" "$WORK/scalar.O1.s"; then
    echo "expected -O1 to change scalar assembly versus functional path" >&2
    exit 1
fi

"$BIN" -S -o "$WORK/mm1.func.s" "$WORK/mm1.sy" >/dev/null
"$BIN" -S -O1 -o "$WORK/mm1.O1.s" "$WORK/mm1.sy" >/dev/null
if cmp -s "$WORK/mm1.func.s" "$WORK/mm1.O1.s"; then
    echo "expected -O1 to change 01_mm1 assembly versus functional path" >&2
    exit 1
fi

mm1_func_mul=$(grep -Ec '^[[:space:]]+mul[[:space:]]' "$WORK/mm1.func.s" || true)
mm1_o1_mul=$(grep -Ec '^[[:space:]]+mul[[:space:]]' "$WORK/mm1.O1.s" || true)
if [ "$mm1_o1_mul" -ge "$mm1_func_mul" ]; then
    echo "expected -O1 to reduce scalar mul count on 01_mm1, functional=$mm1_func_mul O1=$mm1_o1_mul" >&2
    exit 1
fi
if ! grep -Eq '^[[:space:]]+madd[[:space:]]' "$WORK/mm1.O1.s"; then
    echo "expected -O1 to select AArch64 madd for 01_mm1 multiply-add hot path" >&2
    exit 1
fi
if awk '
    /^[[:space:]]+madd[[:space:]]/ {
        if (p1 ~ /\[sp,/ || p2 ~ /\[sp,/ || p3 ~ /\[sp,/) bad = 1
    }
    { p3 = p2; p2 = p1; p1 = $0 }
    END { exit bad ? 0 : 1 }
' "$WORK/mm1.O1.s"; then
    echo "expected madd operands on 01_mm1 hot path not to be reloaded from stack slots" >&2
    exit 1
fi
if awk '
    /^[[:space:]]+madd[[:space:]]/ { after = 4; next }
    after > 0 {
        if ($0 ~ /\[sp,/) bad = 1
        after--
    }
    END { exit bad ? 0 : 1 }
' "$WORK/mm1.O1.s"; then
    echo "expected madd result on 01_mm1 hot path to store directly without stack spill/reload" >&2
    exit 1
fi
if awk '
    /^[[:space:]]+mov[[:space:]]+w10,[[:space:]]*#1$/ { saw_const1 = 1; saw_sxtw = 0; next }
    saw_const1 && /^[[:space:]]+sxtw[[:space:]]+x10,[[:space:]]*w10/ { saw_sxtw = 1; next }
    saw_const1 && saw_sxtw && /^[[:space:]]+add[[:space:]]+x9,[[:space:]]*x9,[[:space:]]*x10,[[:space:]]*lsl #2/ { bad = 1 }
    { saw_const1 = 0; saw_sxtw = 0 }
    END { exit bad ? 0 : 1 }
' "$WORK/mm1.O1.s"; then
    echo "expected constant +1 pointer walks to use immediate add instead of sxtw/add-shift" >&2
    exit 1
fi
if grep -Eq '^[[:space:]]+str[[:space:]]+w10,[[:space:]]*\[sp,[[:space:]]*#136\]' "$WORK/mm1.O1.s"; then
    echo "expected -O1 asm printer not to emit dead 01_mm1 hot-loop add result spill" >&2
    exit 1
fi
mm1_trampolines=$(grep -Ec '^\.L(tt|ft)_' "$WORK/mm1.O1.s" || true)
if [ "$mm1_trampolines" -ge 10 ]; then
    echo "expected -O1 asm printer to remove no-phi conditional branch trampolines on 01_mm1, found $mm1_trampolines" >&2
    exit 1
fi

"$BIN" -S -O1 -o "$WORK/divrem_pow2.O1.s" "$WORK/divrem_pow2.sy" >/dev/null
if grep -Eq '^[[:space:]]+sdiv[[:space:]]' "$WORK/divrem_pow2.O1.s"; then
    echo "expected -O1 to lower signed /16 and %16 without sdiv" >&2
    exit 1
fi
if ! grep -Eq '^[[:space:]]+asr[[:space:]]+w[0-9]+,[[:space:]]*w[0-9]+,[[:space:]]*#4' "$WORK/divrem_pow2.O1.s"; then
    echo "expected -O1 signed /16 lowering to use arithmetic shift by 4" >&2
    exit 1
fi
if ! grep -Eq '^[[:space:]]+and[[:space:]]+w[0-9]+,[[:space:]]*w[0-9]+,[[:space:]]*#15' "$WORK/divrem_pow2.O1.s"; then
    echo "expected -O1 signed %16 lowering to use mask 15" >&2
    exit 1
fi

"$BIN" -S -O1 -o "$WORK/select_max.O1.s" "$WORK/select_max.sy" >/dev/null
if ! grep -Eq '^[[:space:]]+csel[[:space:]]' "$WORK/select_max.O1.s"; then
    echo "expected -O1 to if-convert simple max diamond into csel" >&2
    exit 1
fi

"$BIN" -S -O1 -o "$WORK/vector.O1.s" "$WORK/vector.sy" >/dev/null
SYCC_DISABLE_VECTOR=1 "$BIN" -S -O1 -o "$WORK/vector.novec.s" "$WORK/vector.sy" >/dev/null
if cmp -s "$WORK/vector.O1.s" "$WORK/vector.novec.s"; then
    echo "expected SYCC_DISABLE_VECTOR=1 to change simple vector loop assembly" >&2
    exit 1
fi

neon_default=$(grep -Ec '^[[:space:]]+(ld1|st1|add[[:space:]]+v|mul[[:space:]]+v|fadd[[:space:]]+v|fmul[[:space:]]+v)' "$WORK/vector.O1.s" || true)
neon_disabled=$(grep -Ec '^[[:space:]]+(ld1|st1|add[[:space:]]+v|mul[[:space:]]+v|fadd[[:space:]]+v|fmul[[:space:]]+v)' "$WORK/vector.novec.s" || true)
if [ "$neon_default" -eq 0 ] || [ "$neon_disabled" -ne 0 ]; then
    echo "expected default vector loop to emit NEON and disabled vector loop not to; default=$neon_default disabled=$neon_disabled" >&2
    exit 1
fi

for opt in -O0 -O2 -O3; do
    if "$BIN" -S "$opt" -o "$WORK/bad.s" "$WORK/scalar.sy" >/dev/null 2>"$WORK/bad.err"; then
        echo "expected $opt to be rejected; only -O1 is supported for optimization" >&2
        exit 1
    fi
    if ! grep -q 'only -O1 is supported' "$WORK/bad.err"; then
        echo "expected $opt rejection to mention -O1" >&2
        cat "$WORK/bad.err" >&2
        exit 1
    fi
done
