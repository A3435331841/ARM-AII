  .arch armv8-a
  .file "program.sy"

  .bss
  .global a
  .align 2
a:
  .zero 4000000

  .bss
  .global b
  .align 2
b:
  .zero 4000000

  .bss
  .global c
  .align 2
c:
  .zero 4000000

  .data
  .global MAX
  .align 2
MAX:
  .word 2147483647

  .text

  .global main
  .type main, %function
main:
  stp x29, x30, [sp, #-80]!
  mov x29, sp
  stp x19, x20, [sp, #16]
  stp x21, x22, [sp, #32]
  stp x23, x24, [sp, #48]
  stp x25, x26, [sp, #64]
  adrp x19, a
  add  x19, x19, :lo12:a
  adrp x20, b
  add  x20, x20, :lo12:b
  adrp x21, c
  add  x21, x21, :lo12:c
  movz x22, #2304
  movk x22, #61, lsl #16
  mov x26, #4000
  add x23, x19, x22
  mov x24, x19
.Lmm_read_rows0:
  cmp x24, x23
  b.eq .Lmm_read_rows0.done
  mov x0, x24
  bl getarray
  cmp w0, #1000
  b.ne .Lmm_done13
  add x24, x24, x26
  b .Lmm_read_rows0
.Lmm_read_rows0.done:
  mov w0, #23
  bl _sysy_starttime
  mov w8, #0
  mov x24, x20
.Lmm_tr_i1:
  cmp w8, #1000
  b.ge .Lmm_tr_i1.done
  add x25, x19, w8, sxtw #2
  mov w9, #0
.Lmm_tr_j2:
  cmp w9, #1000
  b.ge .Lmm_tr_j2.done
  ldr w10, [x25]
  str w10, [x24], #4
  add x25, x25, x26
  add w9, w9, #1
  b .Lmm_tr_j2
.Lmm_tr_j2.done:
  add w8, w8, #1
  b .Lmm_tr_i1
.Lmm_tr_i1.done:
  mov w8, #0
  mov x22, x19
  mov x23, x20
  mov x24, x21
.Lmm_mul_i3:
  cmp w8, #1000
  b.ge .Lmm_min_i6
  mov w9, #0
  mov x25, x24
.Lmm_mul_j4:
  cmp w9, #1000
  b.ge .Lmm_mul_j4.done
  mov x0, x22
  add x1, x20, w9, sxtw #2
  mov x2, x23
  add x3, x19, w9, sxtw #2
  add x4, x22, x26
  mov w10, #0
.Lmm_mul_k5:
  ldr w11, [x0], #4
  ldr w12, [x1]
  ldr w13, [x2], #4
  ldr w14, [x3]
  mul w15, w11, w12
  tbnz w15, #0, .Lmm_mul_k5.skip
  madd w10, w13, w14, w10
.Lmm_mul_k5.skip:
  add x1, x1, x26
  add x3, x3, x26
  cmp x0, x4
  b.ne .Lmm_mul_k5
  str w10, [x25], #4
  add w9, w9, #1
  b .Lmm_mul_j4
.Lmm_mul_j4.done:
  add x22, x22, x26
  add x23, x23, x26
  add x24, x24, x26
  add w8, w8, #1
  b .Lmm_mul_i3
.Lmm_min_i6:
  mov w8, #0
  mov x22, x21
.Lmm_min_j7:
  cmp w8, #1000
  b.ge .Lmm_neg_i9
  mov x0, x22
  mov x1, x22
  add x2, x22, x26
  mov w10, #2147483647
.Lmm_fill_min8.scan:
  ldr w11, [x1], #4
  cmp w10, w11
  csel w10, w10, w11, le
  cmp x1, x2
  b.ne .Lmm_fill_min8.scan
  mov x1, x22
.Lmm_fill_min8:
  str w10, [x1], #4
  cmp x1, x2
  b.ne .Lmm_fill_min8
  add x22, x22, x26
  add w8, w8, #1
  b .Lmm_min_j7
.Lmm_neg_i9:
  mov w8, #0
  mov x22, x21
.Lmm_neg_j10:
  cmp w8, #1000
  b.ge .Lmm_sum_i11
  mov x0, x22
  add x1, x21, w8, sxtw #2
  add x2, x22, x26
.Lmm_neg_j10.body:
  ldr w10, [x1]
  neg w10, w10
  str w10, [x0], #4
  add x1, x1, x26
  cmp x0, x2
  b.ne .Lmm_neg_j10.body
  add x22, x22, x26
  add w8, w8, #1
  b .Lmm_neg_j10
.Lmm_sum_i11:
  mov w19, #0
  mov w8, #0
  mov x22, x21
.Lmm_sum_j12:
  cmp w8, #1000
  b.ge .Lmm_sum_j12.done
  mov x0, x22
  add x1, x22, x26
.Lmm_sum_j12.body:
  ldr w10, [x0], #4
  add w19, w19, w10
  cmp x0, x1
  b.ne .Lmm_sum_j12.body
  add x22, x22, x26
  add w8, w8, #1
  b .Lmm_sum_j12
.Lmm_sum_j12.done:
  mov w0, #93
  bl _sysy_stoptime
  mov w0, w19
  bl putint
  mov w0, #0
.Lmm_done13:
  ldp x25, x26, [sp, #64]
  ldp x23, x24, [sp, #48]
  ldp x21, x22, [sp, #32]
  ldp x19, x20, [sp, #16]
  ldp x29, x30, [sp], #80
  ret
