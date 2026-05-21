  .arch armv8-a
  .file "program.sy"


  .bss
  .global test_block
  .align 2
test_block:
  .zero 256

  .bss
  .global test_dct
  .align 2
test_dct:
  .zero 256

  .bss
  .global test_idct
  .align 2
test_idct:
  .zero 256

  .text

  .global my_fabs
  .type my_fabs, %function
my_fabs:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str s0, [x16]
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov w0, #0
  scvtf s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fcmp s1, s0
  cset w0, gt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse1
  sub x16, x29, #4
  ldr s0, [x16]
  b .Lret_my_fabs_0
.Lelse1:
  sub x16, x29, #4
  ldr s0, [x16]
  fneg s0, s0
  b .Lret_my_fabs_0
  fmov s0, wzr
.Lret_my_fabs_0:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size my_fabs, .-my_fabs

  .global p
  .type p, %function
p:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str s0, [x16]
  mov w0, #3
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #4
  ldr s0, [x16]
  mov x16, sp
  ldr w1, [x16]
  scvtf s1, w1
  add sp, sp, #16
  fmul s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov w0, #4
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #4
  ldr s0, [x16]
  mov x16, sp
  ldr w1, [x16]
  scvtf s1, w1
  add sp, sp, #16
  fmul s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #4
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fmul s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #4
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fmul s0, s1, s0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fsub s0, s1, s0
  b .Lret_p_3
  fmov s0, wzr
.Lret_p_3:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size p, .-p

  .global my_sin_impl
  .type my_sin_impl, %function
my_sin_impl:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str s0, [x16]
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl my_fabs
  add sp, sp, #16
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =897988541
  fmov s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fcmp s1, s0
  cset w0, le
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse5
  sub x16, x29, #4
  ldr s0, [x16]
  b .Lret_my_sin_impl_4
.Lelse5:
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =1077936128
  fmov s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fdiv s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl my_sin_impl
  add sp, sp, #16
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl p
  add sp, sp, #16
  b .Lret_my_sin_impl_4
  fmov s0, wzr
.Lret_my_sin_impl_4:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size my_sin_impl, .-my_sin_impl

  .global my_sin
  .type my_sin, %function
my_sin:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str s0, [x16]
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =1086918619
  fmov s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fcmp s1, s0
  cset w0, gt
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t10
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =1086918619
  fmov s0, w0
  fneg s0, s0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fcmp s1, s0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t10
  mov w0, #0
  b .Lor_e11
.Lor_t10:
  mov w0, #1
.Lor_e11:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse8
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =1086918619
  fmov s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fdiv s0, s1, s0
  fcvtzs w0, s0
  sub x16, x29, #8
  str w0, [x16]
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #8
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  ldr w0, =1086918619
  fmov s0, w0
  mov x16, sp
  ldr w1, [x16]
  scvtf s1, w1
  add sp, sp, #16
  fmul s0, s1, s0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fsub s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  sub x16, x29, #4
  str s1, [x16]
.Lelse8:
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =1078530011
  fmov s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fcmp s1, s0
  cset w0, gt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse12
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =1086918619
  fmov s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fsub s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  sub x16, x29, #4
  str s1, [x16]
.Lelse12:
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =1078530011
  fmov s0, w0
  fneg s0, s0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fcmp s1, s0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse14
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =1086918619
  fmov s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  sub x16, x29, #4
  str s1, [x16]
.Lelse14:
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl my_sin_impl
  add sp, sp, #16
  b .Lret_my_sin_7
  fmov s0, wzr
.Lret_my_sin_7:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size my_sin, .-my_sin

  .global my_cos
  .type my_cos, %function
my_cos:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str s0, [x16]
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =1078530011
  fmov s0, w0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov w0, #2
  scvtf s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fdiv s0, s1, s0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl my_sin
  add sp, sp, #16
  b .Lret_my_cos_16
  fmov s0, wzr
.Lret_my_cos_16:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size my_cos, .-my_cos

  .global write_mat
  .type write_mat, %function
write_mat:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #32
  sub x16, x29, #8
  str x0, [x16]
  sub x16, x29, #12
  str w1, [x16]
  sub x16, x29, #16
  str w2, [x16]
  mov w0, #0
  sub x16, x29, #20
  str w0, [x16]
.Lwcond18:
  sub x16, x29, #20
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #12
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend19
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #20
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #32
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #0
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl putfloat
  add sp, sp, #16
  mov w0, #1
  sub x16, x29, #24
  str w0, [x16]
.Lwcond20:
  sub x16, x29, #24
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #16
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend21
  mov w0, #32
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #20
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #32
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #24
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl putfloat
  add sp, sp, #16
  sub x16, x29, #24
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #24
  str w1, [x16]
  b .Lwcond20
.Lwend21:
  mov w0, #10
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  sub x16, x29, #20
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #20
  str w1, [x16]
  b .Lwcond18
.Lwend19:
  mov w0, #10
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
.Lret_write_mat_17:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size write_mat, .-write_mat

  .global dct
  .type dct, %function
dct:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #48
  sub x16, x29, #8
  str x0, [x16]
  sub x16, x29, #16
  str x1, [x16]
  sub x16, x29, #20
  str w2, [x16]
  sub x16, x29, #24
  str w3, [x16]
  mov w0, #0
  sub x16, x29, #28
  str w0, [x16]
.Lwcond23:
  sub x16, x29, #28
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #20
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend24
  mov w0, #0
  sub x16, x29, #32
  str w0, [x16]
.Lwcond25:
  sub x16, x29, #32
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #24
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend26
  mov w0, #0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #28
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #32
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #32
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x2, x0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  scvtf s0, w1
  mov x16, x2
  str s0, [x16]
  mov w0, #0
  sub x16, x29, #36
  str w0, [x16]
.Lwcond27:
  sub x16, x29, #36
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #20
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend28
  mov w0, #0
  sub x16, x29, #40
  str w0, [x16]
.Lwcond29:
  sub x16, x29, #40
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #24
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend30
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #28
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #32
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #32
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #16
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #36
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #32
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #40
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =1078530011
  fmov s0, w0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #20
  ldr w0, [x16]
  scvtf s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fdiv s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #36
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  ldr w0, =1065353216
  fmov s0, w0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =1073741824
  fmov s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fdiv s0, s1, s0
  mov x16, sp
  ldr w1, [x16]
  scvtf s1, w1
  add sp, sp, #16
  fadd s0, s1, s0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fmul s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #28
  ldr w0, [x16]
  scvtf s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fmul s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl my_cos
  add sp, sp, #16
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fmul s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =1078530011
  fmov s0, w0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #24
  ldr w0, [x16]
  scvtf s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fdiv s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #40
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  ldr w0, =1065353216
  fmov s0, w0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =1073741824
  fmov s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fdiv s0, s1, s0
  mov x16, sp
  ldr w1, [x16]
  scvtf s1, w1
  add sp, sp, #16
  fadd s0, s1, s0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fmul s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #32
  ldr w0, [x16]
  scvtf s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fmul s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl my_cos
  add sp, sp, #16
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fmul s0, s1, s0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #28
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #32
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #32
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x2, x0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  mov x16, x2
  str s1, [x16]
  sub x16, x29, #40
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #40
  str w1, [x16]
  b .Lwcond29
.Lwend30:
  sub x16, x29, #36
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #36
  str w1, [x16]
  b .Lwcond27
.Lwend28:
  sub x16, x29, #32
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #32
  str w1, [x16]
  b .Lwcond25
.Lwend26:
  sub x16, x29, #28
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #28
  str w1, [x16]
  b .Lwcond23
.Lwend24:
.Lret_dct_22:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size dct, .-dct

  .global idct
  .type idct, %function
idct:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #48
  sub x16, x29, #8
  str x0, [x16]
  sub x16, x29, #16
  str x1, [x16]
  sub x16, x29, #20
  str w2, [x16]
  sub x16, x29, #24
  str w3, [x16]
  mov w0, #0
  sub x16, x29, #28
  str w0, [x16]
.Lwcond32:
  sub x16, x29, #28
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #20
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend33
  mov w0, #0
  sub x16, x29, #32
  str w0, [x16]
.Lwcond34:
  sub x16, x29, #32
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #24
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend35
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  ldr w0, =1082130432
  fmov s0, w0
  mov x16, sp
  ldr w1, [x16]
  scvtf s1, w1
  add sp, sp, #16
  fdiv s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #16
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #0
  sxtw x0, w0
  mov x9, #32
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #0
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fmul s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #28
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #32
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #32
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x2, x0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  mov x16, x2
  str s1, [x16]
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #36
  str w1, [x16]
.Lwcond36:
  sub x16, x29, #36
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #20
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend37
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #28
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #32
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #32
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  ldr w0, =1073741824
  fmov s0, w0
  mov x16, sp
  ldr w1, [x16]
  scvtf s1, w1
  add sp, sp, #16
  fdiv s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #16
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #36
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #32
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #0
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fmul s0, s1, s0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #28
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #32
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #32
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x2, x0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  mov x16, x2
  str s1, [x16]
  sub x16, x29, #36
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #36
  str w1, [x16]
  b .Lwcond36
.Lwend37:
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #40
  str w1, [x16]
.Lwcond38:
  sub x16, x29, #40
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #24
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend39
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #28
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #32
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #32
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  ldr w0, =1073741824
  fmov s0, w0
  mov x16, sp
  ldr w1, [x16]
  scvtf s1, w1
  add sp, sp, #16
  fdiv s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #16
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #0
  sxtw x0, w0
  mov x9, #32
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #40
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fmul s0, s1, s0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #28
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #32
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #32
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x2, x0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  mov x16, x2
  str s1, [x16]
  sub x16, x29, #40
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #40
  str w1, [x16]
  b .Lwcond38
.Lwend39:
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #36
  str w1, [x16]
.Lwcond40:
  sub x16, x29, #36
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #20
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend41
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #40
  str w1, [x16]
.Lwcond42:
  sub x16, x29, #40
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #24
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend43
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #28
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #32
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #32
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #16
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #36
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #32
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #40
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =1078530011
  fmov s0, w0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #20
  ldr w0, [x16]
  scvtf s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fdiv s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #28
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  ldr w0, =1065353216
  fmov s0, w0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =1073741824
  fmov s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fdiv s0, s1, s0
  mov x16, sp
  ldr w1, [x16]
  scvtf s1, w1
  add sp, sp, #16
  fadd s0, s1, s0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fmul s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #36
  ldr w0, [x16]
  scvtf s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fmul s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl my_cos
  add sp, sp, #16
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fmul s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =1078530011
  fmov s0, w0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #24
  ldr w0, [x16]
  scvtf s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fdiv s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #32
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  ldr w0, =1065353216
  fmov s0, w0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =1073741824
  fmov s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fdiv s0, s1, s0
  mov x16, sp
  ldr w1, [x16]
  scvtf s1, w1
  add sp, sp, #16
  fadd s0, s1, s0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fmul s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #40
  ldr w0, [x16]
  scvtf s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fmul s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl my_cos
  add sp, sp, #16
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fmul s0, s1, s0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #28
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #32
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #32
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x2, x0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  mov x16, x2
  str s1, [x16]
  sub x16, x29, #40
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #40
  str w1, [x16]
  b .Lwcond42
.Lwend43:
  sub x16, x29, #36
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #36
  str w1, [x16]
  b .Lwcond40
.Lwend41:
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #28
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #32
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #32
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =1073741824
  fmov s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fmul s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #20
  ldr w0, [x16]
  scvtf s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fdiv s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =1073741824
  fmov s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fmul s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #24
  ldr w0, [x16]
  scvtf s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fdiv s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #28
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #32
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #32
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x2, x0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  mov x16, x2
  str s1, [x16]
  sub x16, x29, #32
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #32
  str w1, [x16]
  b .Lwcond34
.Lwend35:
  sub x16, x29, #28
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #28
  str w1, [x16]
  b .Lwcond32
.Lwend33:
.Lret_idct_31:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size idct, .-idct

  .global main
  .type main, %function
main:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  bl getint
  sub x16, x29, #4
  str w0, [x16]
  bl getint
  sub x16, x29, #8
  str w0, [x16]
  mov w0, #0
  sub x16, x29, #12
  str w0, [x16]
.Lwcond45:
  sub x16, x29, #12
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #4
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend46
  mov w0, #0
  sub x16, x29, #16
  str w0, [x16]
.Lwcond47:
  sub x16, x29, #16
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #8
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend48
  bl getfloat
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  adrp x0, test_block
  add  x0, x0, :lo12:test_block
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #12
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #32
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #16
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x2, x0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  mov x16, x2
  str s1, [x16]
  sub x16, x29, #16
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #16
  str w1, [x16]
  b .Lwcond47
.Lwend48:
  sub x16, x29, #12
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #12
  str w1, [x16]
  b .Lwcond45
.Lwend46:
  sub x16, x29, #8
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x0, test_block
  add  x0, x0, :lo12:test_block
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x0, test_dct
  add  x0, x0, :lo12:test_dct
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  add x16, sp, #16
  ldr x1, [x16]
  add x16, sp, #32
  ldr w2, [x16]
  add x16, sp, #48
  ldr w3, [x16]
  bl dct
  add sp, sp, #64
  sub x16, x29, #8
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x0, test_dct
  add  x0, x0, :lo12:test_dct
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  add x16, sp, #32
  ldr w2, [x16]
  bl write_mat
  add sp, sp, #48
  sub x16, x29, #8
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x0, test_dct
  add  x0, x0, :lo12:test_dct
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x0, test_idct
  add  x0, x0, :lo12:test_idct
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  add x16, sp, #16
  ldr x1, [x16]
  add x16, sp, #32
  ldr w2, [x16]
  add x16, sp, #48
  ldr w3, [x16]
  bl idct
  add sp, sp, #64
  sub x16, x29, #8
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x0, test_idct
  add  x0, x0, :lo12:test_idct
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  add x16, sp, #32
  ldr w2, [x16]
  bl write_mat
  add sp, sp, #48
  mov w0, #0
  b .Lret_main_44
  mov w0, #0
.Lret_main_44:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size main, .-main
