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
  sub sp, sp, #448
  stp x29, x30, [sp, #432]
  add x29, sp, #432
  str x25, [sp, #400]
  str x26, [sp, #408]
  str x27, [sp, #416]
  str w0, [sp, #368]
  mov w15, w0
  str x1, [sp, #376]
  mov x14, x1
  str x2, [sp, #384]
  mov x13, x2
  str x3, [sp, #392]
  mov x27, x3
.Lmm_0:
  add x9, sp, #0
  mov w10, w15
  str w10, [x9]
  add x9, sp, #8
  mov x10, x14
  str x10, [x9]
  add x9, sp, #16
  mov x10, x13
  str x10, [x9]
  add x9, sp, #24
  mov x10, x27
  str x10, [x9]
  add x9, sp, #32
  mov w10, wzr
  str w10, [x9]
  add x9, sp, #36
  mov w10, wzr
  str w10, [x9]
  b .Lmm_1
.Lmm_2:
  ldr x25, [sp, #400]
  ldr x26, [sp, #408]
  ldr x27, [sp, #416]
  ldp x29, x30, [sp, #432]
  add sp, sp, #448
  ret
.Lmm_1:
  add x9, sp, #32
  ldr w10, [x9]
  mov w13, w10
  add x9, sp, #0
  ldr w10, [x9]
  mov w14, w10
  mov w9, w13
  mov w10, w14
  cmp w9, w10
  cset w10, lt
  mov w15, w10
  mov w9, w15
  cbz w9, .Lft_mm_0
  b .Lmm_3
.Lft_mm_0:
  b .Lmm_4
.Lmm_3:
  add x9, sp, #24
  ldr x10, [x9]
  mov x15, x10
  add x9, sp, #32
  ldr w10, [x9]
  mov w14, w10
  mov w9, w14
  mov w10, #1024
  mul w10, w9, w10
  mov w13, w10
  mov x9, x15
  mov w10, w13
  sxtw x10, w10
  add x9, x9, x10, lsl #2
  mov x27, x9
  add x9, sp, #0
  ldr w10, [x9]
  mov w13, w10
  mov w9, w13
  mov w10, #4
  mul w10, w9, w10
  mov w26, w10
  mov x0, x27
  mov w1, wzr
  mov w2, w26
  bl memset
  mov w25, w0
  add x9, sp, #32
  ldr w10, [x9]
  mov w13, w10
  mov w9, w13
  mov w10, #1
  add w10, w9, w10
  mov w15, w10
  add x9, sp, #32
  mov w10, w15
  str w10, [x9]
  b .Lmm_1
.Lmm_4:
  add x9, sp, #32
  mov w10, wzr
  str w10, [x9]
  add x9, sp, #36
  mov w10, wzr
  str w10, [x9]
  add x9, sp, #40
  mov w10, wzr
  str w10, [x9]
  b .Lmm_5
.Lmm_5:
  add x9, sp, #40
  ldr w10, [x9]
  mov w15, w10
  add x9, sp, #0
  ldr w10, [x9]
  mov w13, w10
  mov w9, w15
  mov w10, w13
  cmp w9, w10
  cset w10, lt
  mov w14, w10
  mov w9, w14
  cbz w9, .Lft_mm_1
  b .Lmm_6
.Lft_mm_1:
  b .Lmm_7
.Lmm_6:
  add x9, sp, #32
  mov w10, wzr
  str w10, [x9]
  b .Lmm_8
.Lmm_7:
  b .Lmm_2
.Lmm_8:
  add x9, sp, #32
  ldr w10, [x9]
  mov w14, w10
  add x9, sp, #0
  ldr w10, [x9]
  mov w13, w10
  mov w9, w14
  mov w10, w13
  cmp w9, w10
  cset w10, lt
  mov w15, w10
  mov w9, w15
  cbz w9, .Lft_mm_2
  b .Lmm_9
.Lft_mm_2:
  b .Lmm_10
.Lmm_9:
  add x9, sp, #8
  ldr x10, [x9]
  mov x15, x10
  add x9, sp, #32
  ldr w10, [x9]
  mov w13, w10
  mov w9, w13
  mov w10, #1024
  mul w10, w9, w10
  mov w14, w10
  add x9, sp, #40
  ldr w10, [x9]
  mov w13, w10
  mov w9, w14
  mov w10, w13
  add w10, w9, w10
  mov w25, w10
  mov x9, x15
  mov w10, w25
  sxtw x10, w10
  add x9, x9, x10, lsl #2
  mov x13, x9
  mov x9, x13
  ldr w10, [x9]
  mov w15, w10
  mov w9, w15
  mov w10, #1
  cmp w9, w10
  cset w10, eq
  mov w13, w10
  mov w9, w13
  cbz w9, .Lft_mm_3
  b .Lmm_11
.Lft_mm_3:
  b .Lmm_12
.Lmm_10:
  add x9, sp, #40
  ldr w10, [x9]
  mov w13, w10
  mov w9, w13
  mov w10, #1
  add w10, w9, w10
  mov w15, w10
  add x9, sp, #40
  mov w10, w15
  str w10, [x9]
  b .Lmm_5
.Lmm_11:
  add x9, sp, #32
  ldr w10, [x9]
  mov w15, w10
  mov w9, w15
  mov w10, #1
  add w10, w9, w10
  mov w13, w10
  add x9, sp, #32
  mov w10, w13
  str w10, [x9]
  b .Lmm_8
.Lmm_12:
  add x9, sp, #36
  mov w10, wzr
  str w10, [x9]
  b .Lmm_13
.Lmm_13:
  add x9, sp, #36
  ldr w10, [x9]
  mov w13, w10
  add x9, sp, #0
  ldr w10, [x9]
  mov w15, w10
  mov w9, w13
  mov w10, w15
  cmp w9, w10
  cset w10, lt
  mov w14, w10
  mov w9, w14
  cbz w9, .Lft_mm_4
  b .Lmm_14
.Lft_mm_4:
  b .Lmm_15
.Lmm_14:
  add x9, sp, #24
  ldr x10, [x9]
  mov x14, x10
  add x9, sp, #32
  ldr w10, [x9]
  mov w15, w10
  mov w9, w15
  mov w10, #1024
  mul w10, w9, w10
  mov w13, w10
  add x9, sp, #36
  ldr w10, [x9]
  mov w15, w10
  mov w9, w13
  mov w10, w15
  add w10, w9, w10
  mov w25, w10
  mov x9, x14
  mov w10, w25
  sxtw x10, w10
  add x9, x9, x10, lsl #2
  mov x15, x9
  add x9, sp, #24
  ldr x10, [x9]
  mov x14, x10
  add x9, sp, #32
  ldr w10, [x9]
  mov w13, w10
  mov w9, w13
  mov w10, #1024
  mul w10, w9, w10
  mov w25, w10
  add x9, sp, #36
  ldr w10, [x9]
  mov w13, w10
  mov w9, w25
  mov w10, w13
  add w10, w9, w10
  mov w26, w10
  mov x9, x14
  mov w10, w26
  sxtw x10, w10
  add x9, x9, x10, lsl #2
  mov x13, x9
  mov x9, x13
  ldr w10, [x9]
  mov w14, w10
  add x9, sp, #8
  ldr x10, [x9]
  mov x13, x10
  add x9, sp, #32
  ldr w10, [x9]
  mov w26, w10
  mov w9, w26
  mov w10, #1024
  mul w10, w9, w10
  mov w25, w10
  add x9, sp, #40
  ldr w10, [x9]
  mov w26, w10
  mov w9, w25
  mov w10, w26
  add w10, w9, w10
  mov w27, w10
  mov x9, x13
  mov w10, w27
  sxtw x10, w10
  add x9, x9, x10, lsl #2
  mov x26, x9
  mov x9, x26
  ldr w10, [x9]
  mov w13, w10
  mov w9, w14
  mov w10, w13
  mul w10, w9, w10
  mov w26, w10
  add x9, sp, #16
  ldr x10, [x9]
  mov x13, x10
  add x9, sp, #40
  ldr w10, [x9]
  mov w14, w10
  mov w9, w14
  mov w10, #1024
  mul w10, w9, w10
  mov w27, w10
  add x9, sp, #36
  ldr w10, [x9]
  mov w14, w10
  mov w9, w27
  mov w10, w14
  add w10, w9, w10
  mov w25, w10
  mov x9, x13
  mov w10, w25
  sxtw x10, w10
  add x9, x9, x10, lsl #2
  mov x14, x9
  mov x9, x14
  ldr w10, [x9]
  mov w13, w10
  mov w9, w26
  mov w10, w13
  add w10, w9, w10
  mov w14, w10
  mov x9, x15
  mov w10, w14
  str w10, [x9]
  add x9, sp, #36
  ldr w10, [x9]
  mov w14, w10
  mov w9, w14
  mov w10, #1
  add w10, w9, w10
  mov w15, w10
  add x9, sp, #36
  mov w10, w15
  str w10, [x9]
  b .Lmm_13
.Lmm_15:
  add x9, sp, #32
  ldr w10, [x9]
  mov w15, w10
  mov w9, w15
  mov w10, #1
  add w10, w9, w10
  mov w14, w10
  add x9, sp, #32
  mov w10, w14
  str w10, [x9]
  b .Lmm_8

.globl main
main:
  sub sp, sp, #320
  stp x29, x30, [sp, #304]
  add x29, sp, #304
  str x26, [sp, #280]
  str x27, [sp, #288]
.Lmain_0:
  bl getint
  mov w27, w0
  add x9, sp, #4
  mov w10, w27
  str w10, [x9]
  add x9, sp, #8
  mov w10, wzr
  str w10, [x9]
  add x9, sp, #12
  mov w10, wzr
  str w10, [x9]
  b .Lmain_1
.Lmain_2:
  add x9, sp, #0
  ldr w10, [x9]
  mov w15, w10
  mov w0, w15
  ldr x26, [sp, #280]
  ldr x27, [sp, #288]
  ldp x29, x30, [sp, #304]
  add sp, sp, #320
  ret
.Lmain_1:
  add x9, sp, #8
  ldr w10, [x9]
  mov w15, w10
  add x9, sp, #4
  ldr w10, [x9]
  mov w14, w10
  mov w9, w15
  mov w10, w14
  cmp w9, w10
  cset w10, lt
  mov w13, w10
  mov w9, w13
  cbz w9, .Lft_main_0
  b .Lmain_3
.Lft_main_0:
  b .Lmain_4
.Lmain_3:
  add x9, sp, #12
  mov w10, wzr
  str w10, [x9]
  b .Lmain_5
.Lmain_4:
  add x9, sp, #8
  mov w10, wzr
  str w10, [x9]
  add x9, sp, #12
  mov w10, wzr
  str w10, [x9]
  b .Lmain_6
.Lmain_5:
  add x9, sp, #12
  ldr w10, [x9]
  mov w13, w10
  add x9, sp, #4
  ldr w10, [x9]
  mov w14, w10
  mov w9, w13
  mov w10, w14
  cmp w9, w10
  cset w10, lt
  mov w15, w10
  mov w9, w15
  cbz w9, .Lft_main_1
  b .Lmain_7
.Lft_main_1:
  b .Lmain_8
.Lmain_7:
  add x9, sp, #8
  ldr w10, [x9]
  mov w15, w10
  mov w9, w15
  mov w10, #1024
  mul w10, w9, w10
  mov w14, w10
  add x9, sp, #12
  ldr w10, [x9]
  mov w15, w10
  mov w9, w14
  mov w10, w15
  add w10, w9, w10
  mov w13, w10
  adrp x9, A
  add x9, x9, :lo12:A
  mov w10, w13
  sxtw x10, w10
  add x9, x9, x10, lsl #2
  mov x27, x9
  bl getint
  mov w26, w0
  mov x9, x27
  mov w10, w26
  str w10, [x9]
  add x9, sp, #12
  ldr w10, [x9]
  mov w13, w10
  mov w9, w13
  mov w10, #1
  add w10, w9, w10
  mov w15, w10
  add x9, sp, #12
  mov w10, w15
  str w10, [x9]
  b .Lmain_5
.Lmain_8:
  add x9, sp, #8
  ldr w10, [x9]
  mov w15, w10
  mov w9, w15
  mov w10, #1
  add w10, w9, w10
  mov w13, w10
  add x9, sp, #8
  mov w10, w13
  str w10, [x9]
  b .Lmain_1
.Lmain_6:
  add x9, sp, #8
  ldr w10, [x9]
  mov w13, w10
  add x9, sp, #4
  ldr w10, [x9]
  mov w15, w10
  mov w9, w13
  mov w10, w15
  cmp w9, w10
  cset w10, lt
  mov w14, w10
  mov w9, w14
  cbz w9, .Lft_main_2
  b .Lmain_9
.Lft_main_2:
  b .Lmain_10
.Lmain_9:
  add x9, sp, #12
  mov w10, wzr
  str w10, [x9]
  b .Lmain_11
.Lmain_10:
  bl starttime
  add x9, sp, #8
  mov w10, wzr
  str w10, [x9]
  b .Lmain_12
.Lmain_11:
  add x9, sp, #12
  ldr w10, [x9]
  mov w14, w10
  add x9, sp, #4
  ldr w10, [x9]
  mov w15, w10
  mov w9, w14
  mov w10, w15
  cmp w9, w10
  cset w10, lt
  mov w13, w10
  mov w9, w13
  cbz w9, .Lft_main_3
  b .Lmain_13
.Lft_main_3:
  b .Lmain_14
.Lmain_13:
  add x9, sp, #8
  ldr w10, [x9]
  mov w13, w10
  mov w9, w13
  mov w10, #1024
  mul w10, w9, w10
  mov w15, w10
  add x9, sp, #12
  ldr w10, [x9]
  mov w13, w10
  mov w9, w15
  mov w10, w13
  add w10, w9, w10
  mov w14, w10
  adrp x9, B
  add x9, x9, :lo12:B
  mov w10, w14
  sxtw x10, w10
  add x9, x9, x10, lsl #2
  mov x26, x9
  bl getint
  mov w27, w0
  mov x9, x26
  mov w10, w27
  str w10, [x9]
  add x9, sp, #12
  ldr w10, [x9]
  mov w14, w10
  mov w9, w14
  mov w10, #1
  add w10, w9, w10
  mov w13, w10
  add x9, sp, #12
  mov w10, w13
  str w10, [x9]
  b .Lmain_11
.Lmain_14:
  add x9, sp, #8
  ldr w10, [x9]
  mov w13, w10
  mov w9, w13
  mov w10, #1
  add w10, w9, w10
  mov w14, w10
  add x9, sp, #8
  mov w10, w14
  str w10, [x9]
  b .Lmain_6
.Lmain_12:
  add x9, sp, #8
  ldr w10, [x9]
  mov w14, w10
  mov w9, w14
  mov w10, #5
  cmp w9, w10
  cset w10, lt
  mov w13, w10
  mov w9, w13
  cbz w9, .Lft_main_4
  b .Lmain_15
.Lft_main_4:
  b .Lmain_16
.Lmain_15:
  add x9, sp, #4
  ldr w10, [x9]
  mov w27, w10
  mov w0, w27
  adrp x1, A
  add x1, x1, :lo12:A
  adrp x2, B
  add x2, x2, :lo12:B
  adrp x3, C
  add x3, x3, :lo12:C
  bl mm
  add x9, sp, #4
  ldr w10, [x9]
  mov w27, w10
  mov w0, w27
  adrp x1, A
  add x1, x1, :lo12:A
  adrp x2, C
  add x2, x2, :lo12:C
  adrp x3, B
  add x3, x3, :lo12:B
  bl mm
  add x9, sp, #8
  ldr w10, [x9]
  mov w13, w10
  mov w9, w13
  mov w10, #1
  add w10, w9, w10
  mov w14, w10
  add x9, sp, #8
  mov w10, w14
  str w10, [x9]
  b .Lmain_12
.Lmain_16:
  add x9, sp, #16
  mov w10, wzr
  str w10, [x9]
  add x9, sp, #8
  mov w10, wzr
  str w10, [x9]
  b .Lmain_17
.Lmain_17:
  add x9, sp, #8
  ldr w10, [x9]
  mov w14, w10
  add x9, sp, #4
  ldr w10, [x9]
  mov w13, w10
  mov w9, w14
  mov w10, w13
  cmp w9, w10
  cset w10, lt
  mov w15, w10
  mov w9, w15
  cbz w9, .Lft_main_5
  b .Lmain_18
.Lft_main_5:
  b .Lmain_19
.Lmain_18:
  add x9, sp, #12
  mov w10, wzr
  str w10, [x9]
  b .Lmain_20
.Lmain_19:
  bl stoptime
  add x9, sp, #16
  ldr w10, [x9]
  mov w27, w10
  mov w0, w27
  bl putint
  mov w0, #10
  bl putch
  add x9, sp, #0
  mov w10, wzr
  str w10, [x9]
  b .Lmain_2
.Lmain_20:
  add x9, sp, #12
  ldr w10, [x9]
  mov w15, w10
  add x9, sp, #4
  ldr w10, [x9]
  mov w13, w10
  mov w9, w15
  mov w10, w13
  cmp w9, w10
  cset w10, lt
  mov w14, w10
  mov w9, w14
  cbz w9, .Lft_main_6
  b .Lmain_21
.Lft_main_6:
  b .Lmain_22
.Lmain_21:
  add x9, sp, #16
  ldr w10, [x9]
  mov w14, w10
  add x9, sp, #8
  ldr w10, [x9]
  mov w13, w10
  mov w9, w13
  mov w10, #1024
  mul w10, w9, w10
  mov w15, w10
  add x9, sp, #12
  ldr w10, [x9]
  mov w13, w10
  mov w9, w15
  mov w10, w13
  add w10, w9, w10
  mov w27, w10
  adrp x9, B
  add x9, x9, :lo12:B
  mov w10, w27
  sxtw x10, w10
  add x9, x9, x10, lsl #2
  mov x13, x9
  mov x9, x13
  ldr w10, [x9]
  mov w15, w10
  mov w9, w14
  mov w10, w15
  add w10, w9, w10
  mov w13, w10
  add x9, sp, #16
  mov w10, w13
  str w10, [x9]
  add x9, sp, #12
  ldr w10, [x9]
  mov w13, w10
  mov w9, w13
  mov w10, #1
  add w10, w9, w10
  mov w15, w10
  add x9, sp, #12
  mov w10, w15
  str w10, [x9]
  b .Lmain_20
.Lmain_22:
  add x9, sp, #8
  ldr w10, [x9]
  mov w15, w10
  mov w9, w15
  mov w10, #1
  add w10, w9, w10
  mov w13, w10
  add x9, sp, #8
  mov w10, w13
  str w10, [x9]
  b .Lmain_17
