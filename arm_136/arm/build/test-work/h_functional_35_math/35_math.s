  .arch armv8-a
  .file "program.sy"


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

  .global my_pow
  .type my_pow, %function
my_pow:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str s0, [x16]
  sub x16, x29, #8
  str w0, [x16]
  sub x16, x29, #8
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
  cbz w0, .Lelse4
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #8
  ldr w0, [x16]
  neg w0, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  add x16, sp, #16
  ldr w0, [x16]
  bl my_pow
  add sp, sp, #32
  mov x16, sp
  ldr w1, [x16]
  scvtf s1, w1
  add sp, sp, #16
  fdiv s0, s1, s0
  b .Lret_my_pow_3
.Lelse4:
  ldr w0, =1065353216
  fmov s0, w0
  sub x16, x29, #12
  str s0, [x16]
.Lwcond6:
  sub x16, x29, #8
  ldr w0, [x16]
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend7
  sub x16, x29, #8
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #2
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sdiv w2, w1, w0
  msub w0, w2, w0, w1
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse8
  sub x16, x29, #12
  ldr s0, [x16]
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
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  sub x16, x29, #12
  str s1, [x16]
.Lelse8:
  sub x16, x29, #4
  ldr s0, [x16]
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
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  sub x16, x29, #4
  str s1, [x16]
  sub x16, x29, #8
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #2
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sdiv w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #8
  str w1, [x16]
  b .Lwcond6
.Lwend7:
  sub x16, x29, #12
  ldr s0, [x16]
  b .Lret_my_pow_3
  fmov s0, wzr
.Lret_my_pow_3:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size my_pow, .-my_pow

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
  mov w0, #100
  scvtf s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fcmp s1, s0
  cset w0, gt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse11
  ldr w0, =1092616192
  fmov s0, w0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov w0, #100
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
  bl my_sqrt
  add sp, sp, #16
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fmul s0, s1, s0
  b .Lret_my_sqrt_10
.Lelse11:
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
.Lwcond13:
  sub x16, x29, #12
  ldr w0, [x16]
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend14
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
  b .Lwcond13
.Lwend14:
  sub x16, x29, #8
  ldr s0, [x16]
  b .Lret_my_sqrt_10
  fmov s0, wzr
.Lret_my_sqrt_10:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size my_sqrt, .-my_sqrt

  .global F1
  .type F1, %function
F1:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str s0, [x16]
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #4
  ldr s0, [x16]
  mov x16, sp
  ldr w1, [x16]
  scvtf s1, w1
  add sp, sp, #16
  fdiv s0, s1, s0
  b .Lret_F1_15
  fmov s0, wzr
.Lret_F1_15:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size F1, .-F1

  .global F2
  .type F2, %function
F2:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str s0, [x16]
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #4
  ldr s0, [x16]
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
  ldr w1, [x16]
  scvtf s1, w1
  add sp, sp, #16
  fsub s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl my_sqrt
  add sp, sp, #16
  mov x16, sp
  ldr w1, [x16]
  scvtf s1, w1
  add sp, sp, #16
  fdiv s0, s1, s0
  b .Lret_F2_16
  fmov s0, wzr
.Lret_F2_16:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size F2, .-F2

  .global simpson
  .type simpson, %function
simpson:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str s0, [x16]
  sub x16, x29, #8
  str s1, [x16]
  sub x16, x29, #12
  str w0, [x16]
  sub x16, x29, #4
  ldr s0, [x16]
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
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fsub s0, s1, s0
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
  sub x16, x29, #16
  str s0, [x16]
  sub x16, x29, #12
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse18
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl F1
  add sp, sp, #16
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov w0, #4
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #16
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl F1
  add sp, sp, #16
  mov x16, sp
  ldr w1, [x16]
  scvtf s1, w1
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl F1
  add sp, sp, #16
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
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
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fsub s0, s1, s0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fmul s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov w0, #6
  scvtf s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fdiv s0, s1, s0
  b .Lret_simpson_17
.Lelse18:
  sub x16, x29, #12
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #2
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse20
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl F2
  add sp, sp, #16
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov w0, #4
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #16
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl F2
  add sp, sp, #16
  mov x16, sp
  ldr w1, [x16]
  scvtf s1, w1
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl F2
  add sp, sp, #16
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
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
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fsub s0, s1, s0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fmul s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov w0, #6
  scvtf s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fdiv s0, s1, s0
  b .Lret_simpson_17
.Lelse20:
  mov w0, #0
  scvtf s0, w0
  b .Lret_simpson_17
  fmov s0, wzr
.Lret_simpson_17:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size simpson, .-simpson

  .global asr5
  .type asr5, %function
asr5:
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
  str w0, [x16]
  sub x16, x29, #4
  ldr s0, [x16]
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
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fsub s0, s1, s0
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
  sub x16, x29, #24
  str s0, [x16]
  sub x16, x29, #20
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #24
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
  ldr w0, [x16]
  bl simpson
  add sp, sp, #48
  sub x16, x29, #28
  str s0, [x16]
  sub x16, x29, #20
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #8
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
  add x16, sp, #16
  ldr s1, [x16]
  add x16, sp, #32
  ldr w0, [x16]
  bl simpson
  add sp, sp, #48
  sub x16, x29, #32
  str s0, [x16]
  sub x16, x29, #28
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #32
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #16
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fsub s0, s1, s0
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
  mov w0, #15
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #12
  ldr s0, [x16]
  mov x16, sp
  ldr w1, [x16]
  scvtf s1, w1
  add sp, sp, #16
  fmul s0, s1, s0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fcmp s1, s0
  cset w0, le
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse23
  sub x16, x29, #28
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #32
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #28
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #32
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #16
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fsub s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =1097859072
  fmov s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fdiv s0, s1, s0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  b .Lret_asr5_22
.Lelse23:
  sub x16, x29, #20
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #28
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #12
  ldr s0, [x16]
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
  sub x16, x29, #24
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
  ldr w0, [x16]
  bl asr5
  add sp, sp, #80
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #20
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #32
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #12
  ldr s0, [x16]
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
  sub x16, x29, #8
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
  add x16, sp, #16
  ldr s1, [x16]
  add x16, sp, #32
  ldr s2, [x16]
  add x16, sp, #48
  ldr s3, [x16]
  add x16, sp, #64
  ldr w0, [x16]
  bl asr5
  add sp, sp, #80
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  b .Lret_asr5_22
  fmov s0, wzr
.Lret_asr5_22:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size asr5, .-asr5

  .global asr4
  .type asr4, %function
asr4:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str s0, [x16]
  sub x16, x29, #8
  str s1, [x16]
  sub x16, x29, #12
  str s2, [x16]
  sub x16, x29, #16
  str w0, [x16]
  sub x16, x29, #16
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #16
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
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
  ldr w0, [x16]
  bl simpson
  add sp, sp, #48
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #12
  ldr s0, [x16]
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
  ldr w0, [x16]
  bl asr5
  add sp, sp, #80
  b .Lret_asr4_25
  fmov s0, wzr
.Lret_asr4_25:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size asr4, .-asr4

  .global eee
  .type eee, %function
eee:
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
  ldr w0, =981668463
  fmov s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fcmp s1, s0
  cset w0, gt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse27
  sub x16, x29, #4
  ldr s0, [x16]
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
  ldr s0, [x16]
  bl eee
  add sp, sp, #16
  sub x16, x29, #8
  str s0, [x16]
  sub x16, x29, #8
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #8
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fmul s0, s1, s0
  b .Lret_eee_26
.Lelse27:
  mov w0, #1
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
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #4
  ldr s0, [x16]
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
  mov w0, #3
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  add x16, sp, #16
  ldr w0, [x16]
  bl my_pow
  add sp, sp, #32
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov w0, #6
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
  mov w0, #4
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  add x16, sp, #16
  ldr w0, [x16]
  bl my_pow
  add sp, sp, #32
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov w0, #24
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
  mov w0, #5
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  add x16, sp, #16
  ldr w0, [x16]
  bl my_pow
  add sp, sp, #32
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov w0, #120
  scvtf s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fdiv s0, s1, s0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  b .Lret_eee_26
  fmov s0, wzr
.Lret_eee_26:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size eee, .-eee

  .global my_exp
  .type my_exp, %function
my_exp:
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
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse30
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #4
  ldr s0, [x16]
  fneg s0, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl my_exp
  add sp, sp, #16
  mov x16, sp
  ldr w1, [x16]
  scvtf s1, w1
  add sp, sp, #16
  fdiv s0, s1, s0
  b .Lret_my_exp_29
.Lelse30:
  sub x16, x29, #4
  ldr s0, [x16]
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
  scvtf s0, w0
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
  sub x16, x29, #8
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  ldr w0, =1076754516
  fmov s0, w0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  add x16, sp, #16
  ldr w0, [x16]
  bl my_pow
  add sp, sp, #32
  sub x16, x29, #12
  str s0, [x16]
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl eee
  add sp, sp, #16
  sub x16, x29, #16
  str s0, [x16]
  sub x16, x29, #12
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #16
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fmul s0, s1, s0
  b .Lret_my_exp_29
  fmov s0, wzr
.Lret_my_exp_29:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size my_exp, .-my_exp

  .global my_ln
  .type my_ln, %function
my_ln:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str s0, [x16]
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  ldr w0, =841731191
  fmov s0, w0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov w0, #1
  scvtf s0, w0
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
  ldr w0, [x16]
  bl asr4
  add sp, sp, #64
  b .Lret_my_ln_32
  fmov s0, wzr
.Lret_my_ln_32:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size my_ln, .-my_ln

  .global my_log
  .type my_log, %function
my_log:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str s0, [x16]
  sub x16, x29, #8
  str s1, [x16]
  sub x16, x29, #8
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl my_ln
  add sp, sp, #16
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
  bl my_ln
  add sp, sp, #16
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fdiv s0, s1, s0
  b .Lret_my_log_33
  fmov s0, wzr
.Lret_my_log_33:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size my_log, .-my_log

  .global my_powf
  .type my_powf, %function
my_powf:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str s0, [x16]
  sub x16, x29, #8
  str s1, [x16]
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
  bl my_ln
  add sp, sp, #16
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fmul s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl my_exp
  add sp, sp, #16
  b .Lret_my_powf_34
  fmov s0, wzr
.Lret_my_powf_34:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size my_powf, .-my_powf

  .global main
  .type main, %function
main:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  bl getint
  sub x16, x29, #4
  str w0, [x16]
.Lwcond36:
  sub x16, x29, #4
  ldr w0, [x16]
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend37
  bl getfloat
  sub x16, x29, #8
  str s0, [x16]
  bl getfloat
  sub x16, x29, #12
  str s0, [x16]
  sub x16, x29, #8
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
  mov x16, sp
  ldr s0, [x16]
  bl putfloat
  add sp, sp, #16
  mov w0, #32
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  mov w0, #2
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #8
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  add x16, sp, #16
  ldr w0, [x16]
  bl my_pow
  add sp, sp, #32
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl putfloat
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
  ldr s0, [x16]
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
  mov x16, sp
  ldr s0, [x16]
  bl putfloat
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl my_exp
  add sp, sp, #16
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl putfloat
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
  cbz w0, .Lelse38
  sub x16, x29, #8
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl my_ln
  add sp, sp, #16
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl putfloat
  add sp, sp, #16
  b .Lend_if39
.Lelse38:
  mov w0, #45
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
.Lend_if39:
  mov w0, #32
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  sub x16, x29, #8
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
  cbz w0, .Land_f42
  sub x16, x29, #12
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
  cbz w0, .Land_f42
  mov w0, #1
  b .Land_e43
.Land_f42:
  mov w0, #0
.Land_e43:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse40
  sub x16, x29, #12
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #8
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  add x16, sp, #16
  ldr s1, [x16]
  bl my_log
  add sp, sp, #32
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl putfloat
  add sp, sp, #16
  b .Lend_if41
.Lelse40:
  mov w0, #45
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
.Lend_if41:
  mov w0, #32
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  sub x16, x29, #8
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
  cbz w0, .Lelse44
  sub x16, x29, #12
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #8
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  add x16, sp, #16
  ldr s1, [x16]
  bl my_powf
  add sp, sp, #32
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl putfloat
  add sp, sp, #16
  b .Lend_if45
.Lelse44:
  mov w0, #45
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
.Lend_if45:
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
  sub w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #4
  str w1, [x16]
  b .Lwcond36
.Lwend37:
  mov w0, #0
  b .Lret_main_35
  mov w0, #0
.Lret_main_35:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size main, .-main
