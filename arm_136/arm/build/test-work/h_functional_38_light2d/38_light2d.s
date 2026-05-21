  .arch armv8-a
  .file "program.sy"


  .data
  .global seed
  .align 2
seed:
  .word 0

  .text

  .global rand
  .type rand, %function
rand:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  adrp x9, seed
  add  x9, x9, :lo12:seed
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  ldr w0, =19980130
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  mul w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #23333
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  ldr w0, =100000007
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sdiv w2, w1, w0
  msub w0, w2, w0, w1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, seed
  add  x2, x2, :lo12:seed
  mov x16, x2
  str w1, [x16]
  adrp x9, seed
  add  x9, x9, :lo12:seed
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse1
  adrp x9, seed
  add  x9, x9, :lo12:seed
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  ldr w0, =100000007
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
  adrp x2, seed
  add  x2, x2, :lo12:seed
  mov x16, x2
  str w1, [x16]
.Lelse1:
  adrp x9, seed
  add  x9, x9, :lo12:seed
  mov x16, x9
  ldr w0, [x16]
  b .Lret_rand_0
  mov w0, #0
.Lret_rand_0:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size rand, .-rand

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
  cbz w0, .Lelse4
  sub x16, x29, #4
  ldr s0, [x16]
  b .Lret_my_fabs_3
.Lelse4:
  sub x16, x29, #4
  ldr s0, [x16]
  fneg s0, s0
  b .Lret_my_fabs_3
  fmov s0, wzr
.Lret_my_fabs_3:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size my_fabs, .-my_fabs

  .global my_sqrt
  .type my_sqrt, %function
my_sqrt:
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
  mov w0, #8
  scvtf s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fdiv s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =1056964608
  fmov s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov w0, #2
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
  fadd s0, s1, s0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fdiv s0, s1, s0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #8
  str s0, [x16]
  mov w0, #10
  sub x16, x29, #12
  str w0, [x16]
.Lwcond7:
  sub x16, x29, #12
  ldr w0, [x16]
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend8
  sub x16, x29, #8
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #8
  ldr s0, [x16]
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
  mov w0, #2
  scvtf s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fdiv s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  sub x16, x29, #8
  str s1, [x16]
  sub x16, x29, #12
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #12
  str w1, [x16]
  b .Lwcond7
.Lwend8:
  sub x16, x29, #8
  ldr s0, [x16]
  b .Lret_my_sqrt_6
  fmov s0, wzr
.Lret_my_sqrt_6:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size my_sqrt, .-my_sqrt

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
  b .Lret_p_9
  fmov s0, wzr
.Lret_p_9:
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
  cbz w0, .Lelse11
  sub x16, x29, #4
  ldr s0, [x16]
  b .Lret_my_sin_impl_10
.Lelse11:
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
  b .Lret_my_sin_impl_10
  fmov s0, wzr
.Lret_my_sin_impl_10:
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
  cbnz w0, .Lor_t16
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
  cbnz w0, .Lor_t16
  mov w0, #0
  b .Lor_e17
.Lor_t16:
  mov w0, #1
.Lor_e17:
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
.Lelse14:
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
  cbz w0, .Lelse18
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
.Lelse18:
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
  cbz w0, .Lelse20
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
.Lelse20:
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl my_sin_impl
  add sp, sp, #16
  b .Lret_my_sin_13
  fmov s0, wzr
.Lret_my_sin_13:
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
  b .Lret_my_cos_22
  fmov s0, wzr
.Lret_my_cos_22:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size my_cos, .-my_cos

  .global circle_sdf
  .type circle_sdf, %function
circle_sdf:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #32
  sub x16, x29, #4
  str s0, [x16]
  sub x16, x29, #8
  str s1, [x16]
  sub x16, x29, #12
  str s2, [x16]
  sub x16, x29, #16
  str s3, [x16]
  sub x16, x29, #20
  str s4, [x16]
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #12
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fsub s0, s1, s0
  sub x16, x29, #24
  str s0, [x16]
  sub x16, x29, #8
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #16
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fsub s0, s1, s0
  sub x16, x29, #28
  str s0, [x16]
  sub x16, x29, #24
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #24
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fmul s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #28
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #28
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
  mov x16, sp
  ldr s0, [x16]
  bl my_sqrt
  add sp, sp, #16
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #20
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fsub s0, s1, s0
  b .Lret_circle_sdf_23
  fmov s0, wzr
.Lret_circle_sdf_23:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size circle_sdf, .-circle_sdf

  .global scene
  .type scene, %function
scene:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #32
  sub x16, x29, #4
  str s0, [x16]
  sub x16, x29, #8
  str s1, [x16]
  sub x16, x29, #16
  str x0, [x16]
  ldr w0, =1036831949
  fmov s0, w0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =1053609165
  fmov s0, w0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =1053609165
  fmov s0, w0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #8
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  add x16, sp, #16
  ldr s1, [x16]
  add x16, sp, #32
  ldr s2, [x16]
  add x16, sp, #48
  ldr s3, [x16]
  add x16, sp, #64
  ldr s4, [x16]
  bl circle_sdf
  add sp, sp, #80
  sub x16, x29, #20
  str s0, [x16]
  ldr w0, =1028443341
  fmov s0, w0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =1058642330
  fmov s0, w0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =1058642330
  fmov s0, w0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #8
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  add x16, sp, #16
  ldr s1, [x16]
  add x16, sp, #32
  ldr s2, [x16]
  add x16, sp, #48
  ldr s3, [x16]
  add x16, sp, #64
  ldr s4, [x16]
  bl circle_sdf
  add sp, sp, #80
  sub x16, x29, #24
  str s0, [x16]
  sub x16, x29, #20
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #24
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fcmp s1, s0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse25
  sub x16, x29, #20
  ldr s0, [x16]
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
  ldr w0, =1077936128
  fmov s0, w0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #16
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #1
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
  b .Lend_if26
.Lelse25:
  sub x16, x29, #24
  ldr s0, [x16]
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
  mov w0, #0
  fmov s0, w0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #16
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #1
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
.Lend_if26:
.Lret_scene_24:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size scene, .-scene

  .global trace
  .type trace, %function
trace:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #32
  sub x16, x29, #4
  str s0, [x16]
  sub x16, x29, #8
  str s1, [x16]
  sub x16, x29, #12
  str s2, [x16]
  sub x16, x29, #16
  str s3, [x16]
  mov w0, #0
  fmov s0, w0
  sub x16, x29, #20
  str s0, [x16]
  mov w0, #0
  sub x16, x29, #24
  str w0, [x16]
.Lwcond28:
  sub x16, x29, #24
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #10
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f30
  sub x16, x29, #20
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =1073741824
  fmov s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fcmp s1, s0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f30
  mov w0, #1
  b .Land_e31
.Land_f30:
  mov w0, #0
.Land_e31:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend29
  sub x0, x29, #32
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #8
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #16
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #20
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
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #12
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #20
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
  mov x16, sp
  ldr s0, [x16]
  add x16, sp, #16
  ldr s1, [x16]
  add x16, sp, #32
  ldr x0, [x16]
  bl scene
  add sp, sp, #48
  sub x0, x29, #32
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
  ldr w0, =897988541
  fmov s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fcmp s1, s0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse32
  sub x0, x29, #32
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #1
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr s0, [x16]
  b .Lret_trace_27
.Lelse32:
  sub x16, x29, #20
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #32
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
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  sub x16, x29, #20
  str s1, [x16]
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
  b .Lwcond28
.Lwend29:
  mov w0, #0
  fmov s0, w0
  b .Lret_trace_27
  fmov s0, wzr
.Lret_trace_27:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size trace, .-trace

  .global sample
  .type sample, %function
sample:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #32
  sub x16, x29, #4
  str s0, [x16]
  sub x16, x29, #8
  str s1, [x16]
  mov w0, #0
  fmov s0, w0
  sub x16, x29, #12
  str s0, [x16]
  mov w0, #0
  sub x16, x29, #16
  str w0, [x16]
.Lwcond35:
  sub x16, x29, #16
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #24
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend36
  bl rand
  scvtf s0, w0
  sub x16, x29, #20
  str s0, [x16]
  ldr w0, =1086918619
  fmov s0, w0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #16
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #20
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =100000006
  scvtf s0, w0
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
  mov w0, #24
  scvtf s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fdiv s0, s1, s0
  sub x16, x29, #24
  str s0, [x16]
  sub x16, x29, #12
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #24
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl my_sin
  add sp, sp, #16
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #24
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl my_cos
  add sp, sp, #16
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #8
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  add x16, sp, #16
  ldr s1, [x16]
  add x16, sp, #32
  ldr s2, [x16]
  add x16, sp, #48
  ldr s3, [x16]
  bl trace
  add sp, sp, #64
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
  sub x16, x29, #12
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
  b .Lwcond35
.Lwend36:
  sub x16, x29, #12
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov w0, #24
  scvtf s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fdiv s0, s1, s0
  b .Lret_sample_34
  fmov s0, wzr
.Lret_sample_34:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size sample, .-sample

  .global write_pgm
  .type write_pgm, %function
write_pgm:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #32
  mov w0, #80
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  mov w0, #50
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  mov w0, #10
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  mov w0, #12
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putint
  add sp, sp, #16
  mov w0, #32
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  mov w0, #12
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putint
  add sp, sp, #16
  mov w0, #32
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  mov w0, #255
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putint
  add sp, sp, #16
  mov w0, #10
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  mov w0, #0
  sub x16, x29, #4
  str w0, [x16]
.Lwcond38:
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #12
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend39
  mov w0, #0
  sub x16, x29, #8
  str w0, [x16]
.Lwcond40:
  sub x16, x29, #8
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #12
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend41
  sub x16, x29, #8
  ldr w0, [x16]
  scvtf s0, w0
  sub x16, x29, #12
  str s0, [x16]
  sub x16, x29, #4
  ldr w0, [x16]
  scvtf s0, w0
  sub x16, x29, #16
  str s0, [x16]
  sub x16, x29, #16
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov w0, #12
  scvtf s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fdiv s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #12
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov w0, #12
  scvtf s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fdiv s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  add x16, sp, #16
  ldr s1, [x16]
  bl sample
  add sp, sp, #32
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =1132396544
  fmov s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fmul s0, s1, s0
  fcvtzs w0, s0
  sub x16, x29, #20
  str w0, [x16]
  sub x16, x29, #20
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #255
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, gt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse42
  mov w0, #255
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #20
  str w1, [x16]
.Lelse42:
  sub x16, x29, #20
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putint
  add sp, sp, #16
  mov w0, #32
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  sub x16, x29, #8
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
  sub x16, x29, #8
  str w1, [x16]
  b .Lwcond40
.Lwend41:
  mov w0, #10
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  sub x16, x29, #4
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
  sub x16, x29, #4
  str w1, [x16]
  b .Lwcond38
.Lwend39:
.Lret_write_pgm_37:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size write_pgm, .-write_pgm

  .global main
  .type main, %function
main:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  bl write_pgm
  mov w0, #0
  b .Lret_main_44
  mov w0, #0
.Lret_main_44:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size main, .-main
