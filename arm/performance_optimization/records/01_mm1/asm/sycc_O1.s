// sycc v3 — AArch64
.arch armv8-a

.data
.align 2
.globl N
N:
  .word 1024

.bss
.align 2
.globl A
A:
  .zero 4194304

.bss
.align 2
.globl B
B:
  .zero 4194304

.bss
.align 2
.globl C
C:
  .zero 4194304

.text
.align 2

.globl mm
mm:
  sub sp, sp, #304
  stp x29, x30, [sp, #288]
  add x29, sp, #288
  str x20, [sp, #216]
  str x21, [sp, #224]
  str x22, [sp, #232]
  str x24, [sp, #240]
  str x25, [sp, #248]
  str x26, [sp, #256]
  str x19, [sp, #264]
  str x23, [sp, #272]
  str x27, [sp, #280]
  str w0, [sp, #188]
  mov w23, w0
  str x1, [sp, #192]
  mov x26, x1
  str x2, [sp, #200]
  mov x25, x2
  str x3, [sp, #208]
  mov x24, x3
.Lmm_0:
  mov w9, w23
  mov w10, #2
  lsl w10, w9, w10
  mov w27, w10
  mov w9, wzr
  mov w10, w23
  cmp w9, w10
  b.ge .Lmm_1
  mov w22, wzr
  b .Lmm_2
.Lmm_3:
  ldr x20, [sp, #216]
  ldr x21, [sp, #224]
  ldr x22, [sp, #232]
  ldr x24, [sp, #240]
  ldr x25, [sp, #248]
  ldr x26, [sp, #256]
  ldr x19, [sp, #264]
  ldr x23, [sp, #272]
  ldr x27, [sp, #280]
  ldp x29, x30, [sp, #288]
  add sp, sp, #304
  ret
.Lmm_2:
  mov w9, w22
  mov w10, #10
  lsl w10, w9, w10
  mov w15, w10
  mov x9, x24
  mov w10, w15
  sxtw x10, w10
  add x9, x9, x10, lsl #2
  mov x21, x9
  mov x0, x21
  mov w1, wzr
  mov w2, w27
  bl memset
  mov w9, w22
  mov w10, #1
  add w10, w9, w10
  mov w15, w10
  mov w9, w15
  mov w10, w23
  cmp w9, w10
  b.ge .Lmm_1
  mov w22, w15
  b .Lmm_2
.Lmm_1:
  mov w14, wzr
  mov w15, wzr
  b .Lmm_4
.Lmm_4:
  mov w9, w14
  mov w10, w23
  cmp w9, w10
  b.lt .Lmm_5
  b .Lmm_6
.Lmm_5:
  mov w9, w14
  mov w10, #10
  lsl w10, w9, w10
  mov w13, w10
  mov x9, x25
  mov w10, w13
  sxtw x10, w10
  add x9, x9, x10, lsl #2
  mov x27, x9
  mov w13, wzr
  b .Lmm_7
.Lmm_6:
  b .Lmm_3
.Lmm_7:
  mov w9, w13
  mov w10, w23
  cmp w9, w10
  b.lt .Lmm_8
  b .Lmm_9
.Lmm_8:
  mov w9, w13
  mov w10, #10
  lsl w10, w9, w10
  mov w22, w10
  mov w9, w22
  mov w10, w14
  add w10, w9, w10
  mov w21, w10
  mov x9, x26
  mov w10, w21
  sxtw x10, w10
  add x9, x9, x10, lsl #2
  mov x20, x9
  mov x9, x20
  ldr w10, [x9]
  mov w21, w10
  mov w9, w21
  mov w10, #1
  cmp w9, w10
  b.eq .Lmm_10
  b .Lmm_11
.Lmm_9:
  mov w9, w14
  mov w10, #1
  add w10, w9, w10
  mov w19, w10
  mov w14, w19
  b .Lmm_4
.Lmm_10:
  mov w9, w13
  mov w10, #1
  add w10, w9, w10
  mov w19, w10
  mov w10, w15
  str w10, [sp, #56]
  mov w13, w19
  ldr w15, [sp, #56]
  b .Lmm_7
.Lmm_11:
  mov x9, x24
  mov w10, w22
  sxtw x10, w10
  add x9, x9, x10, lsl #2
  mov x15, x9
  mov x10, x15
  str x10, [sp, #120]
  mov x15, x27
  mov w21, wzr
  ldr x19, [sp, #120]
  b .Lmm_12
.Lmm_12:
  mov w9, w21
  mov w10, w23
  cmp w9, w10
  b.lt .Lmm_13
  b .Lmm_14
.Lmm_13:
  mov x12, x19
  ldr w9, [x12]
  mov x12, x20
  ldr w10, [x12]
  mov x12, x15
  ldr w11, [x12]
  madd w10, w9, w10, w11
  mov x12, x19
  str w10, [x12]
  mov w9, w21
  mov w10, #1
  add w10, w9, w10
  str w10, [sp, #160]
  mov x9, x19
  add x9, x9, #4
  str x9, [sp, #168]
  mov x9, x15
  add x9, x9, #4
  mov x19, x9
  mov x10, x19
  str x10, [sp, #112]
  ldr x19, [sp, #168]
  ldr w21, [sp, #160]
  ldr x15, [sp, #112]
  b .Lmm_12
.Lmm_14:
  mov w9, w13
  mov w10, #1
  add w10, w9, w10
  mov w15, w10
  mov w10, w15
  str w10, [sp, #60]
  mov w15, w21
  ldr w13, [sp, #60]
  b .Lmm_7

.globl main
main:
  sub sp, sp, #304
  stp x29, x30, [sp, #288]
  add x29, sp, #288
  str x24, [sp, #240]
  str x25, [sp, #248]
  str x26, [sp, #256]
  str x23, [sp, #264]
  str x27, [sp, #272]
.Lmain_0:
  bl getint
  mov w27, w0
  mov w26, wzr
  b .Lmain_1
.Lmain_2:
  mov w0, wzr
  ldr x24, [sp, #240]
  ldr x25, [sp, #248]
  ldr x26, [sp, #256]
  ldr x23, [sp, #264]
  ldr x27, [sp, #272]
  ldp x29, x30, [sp, #288]
  add sp, sp, #304
  ret
.Lmain_1:
  mov w9, w26
  mov w10, w27
  cmp w9, w10
  b.lt .Lmain_3
  b .Lmain_4
.Lmain_3:
  mov w9, w26
  mov w10, #10
  lsl w10, w9, w10
  mov w15, w10
  adrp x9, A
  add x9, x9, :lo12:A
  mov w10, w15
  sxtw x10, w10
  add x9, x9, x10, lsl #2
  mov x14, x9
  mov w9, wzr
  mov w10, w27
  cmp w9, w10
  b.ge .Lmain_5
  mov x25, x14
  mov w24, wzr
  b .Lmain_6
.Lmain_4:
  mov w26, wzr
  b .Lmain_7
.Lmain_6:
  bl getint
  mov w23, w0
  mov x9, x25
  mov w10, w23
  str w10, [x9]
  mov w9, w24
  mov w10, #1
  add w10, w9, w10
  mov w15, w10
  mov x9, x25
  add x9, x9, #4
  mov x14, x9
  mov w9, w15
  mov w10, w27
  cmp w9, w10
  b.ge .Lmain_5
  mov x25, x14
  mov w24, w15
  b .Lmain_6
.Lmain_5:
  mov w9, w26
  mov w10, #1
  add w10, w9, w10
  mov w13, w10
  mov w26, w13
  b .Lmain_1
.Lmain_7:
  mov w9, w26
  mov w10, w27
  cmp w9, w10
  b.lt .Lmain_8
  b .Lmain_9
.Lmain_8:
  mov w9, w26
  mov w10, #10
  lsl w10, w9, w10
  mov w13, w10
  adrp x9, B
  add x9, x9, :lo12:B
  mov w10, w13
  sxtw x10, w10
  add x9, x9, x10, lsl #2
  mov x14, x9
  mov w9, wzr
  mov w10, w27
  cmp w9, w10
  b.ge .Lmain_10
  mov x25, x14
  mov w24, wzr
  b .Lmain_11
.Lmain_9:
  bl starttime
  mov w9, #1
  cbz w9, .Lmain_12
  mov w26, wzr
  b .Lmain_13
.Lmain_11:
  bl getint
  mov w23, w0
  mov x9, x25
  mov w10, w23
  str w10, [x9]
  mov w9, w24
  mov w10, #1
  add w10, w9, w10
  mov w13, w10
  mov x9, x25
  add x9, x9, #4
  mov x14, x9
  mov w9, w13
  mov w10, w27
  cmp w9, w10
  b.ge .Lmain_10
  mov x25, x14
  mov w24, w13
  b .Lmain_11
.Lmain_10:
  mov w9, w26
  mov w10, #1
  add w10, w9, w10
  mov w15, w10
  mov w26, w15
  b .Lmain_7
.Lmain_13:
  mov w0, w27
  adrp x1, A
  add x1, x1, :lo12:A
  adrp x2, B
  add x2, x2, :lo12:B
  adrp x3, C
  add x3, x3, :lo12:C
  bl mm
  mov w0, w27
  adrp x1, A
  add x1, x1, :lo12:A
  adrp x2, C
  add x2, x2, :lo12:C
  adrp x3, B
  add x3, x3, :lo12:B
  bl mm
  mov w9, w26
  mov w10, #1
  add w10, w9, w10
  mov w15, w10
  mov w9, w15
  mov w10, #5
  cmp w9, w10
  b.ge .Lmain_12
  mov w26, w15
  b .Lmain_13
.Lmain_12:
  add x9, sp, #0
  mov w10, wzr
  str w10, [x9]
  mov w26, wzr
  b .Lmain_14
.Lmain_14:
  mov w9, w26
  mov w10, w27
  cmp w9, w10
  b.lt .Lmain_15
  b .Lmain_16
.Lmain_15:
  mov w9, w26
  mov w10, #10
  lsl w10, w9, w10
  mov w14, w10
  adrp x9, B
  add x9, x9, :lo12:B
  mov w10, w14
  sxtw x10, w10
  add x9, x9, x10, lsl #2
  mov x15, x9
  mov w9, wzr
  mov w10, w27
  cmp w9, w10
  b.ge .Lmain_17
  mov x10, x15
  str x10, [sp, #192]
  mov w15, wzr
  ldr x14, [sp, #192]
  b .Lmain_18
.Lmain_16:
  bl stoptime
  add x9, sp, #0
  ldr w10, [x9]
  mov w25, w10
  mov w0, w25
  bl putint
  mov w0, #10
  bl putch
  b .Lmain_2
.Lmain_18:
  add x9, sp, #0
  ldr w10, [x9]
  mov w13, w10
  mov x9, x14
  ldr w10, [x9]
  mov w25, w10
  mov w9, w13
  mov w10, w25
  add w10, w9, w10
  mov w24, w10
  add x9, sp, #0
  mov w10, w24
  str w10, [x9]
  mov w9, w15
  mov w10, #1
  add w10, w9, w10
  mov w13, w10
  mov x9, x14
  add x9, x9, #4
  mov x15, x9
  mov w9, w13
  mov w10, w27
  cmp w9, w10
  b.ge .Lmain_17
  mov x10, x15
  str x10, [sp, #192]
  mov w15, w13
  ldr x14, [sp, #192]
  b .Lmain_18
.Lmain_17:
  mov w9, w26
  mov w10, #1
  add w10, w9, w10
  mov w14, w10
  mov w26, w14
  b .Lmain_14
