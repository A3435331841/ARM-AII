  .arch armv8-a
  .file "program.sy"


  .text

  .global float_abs
  .type float_abs, %function
float_abs:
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
  cbz w0, .Lelse1
  sub x16, x29, #4
  ldr s0, [x16]
  fneg s0, s0
  b .Lret_float_abs_0
.Lelse1:
  sub x16, x29, #4
  ldr s0, [x16]
  b .Lret_float_abs_0
  fmov s0, wzr
.Lret_float_abs_0:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size float_abs, .-float_abs

  .global circle_area
  .type circle_area, %function
circle_area:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str w0, [x16]
  ldr w0, =1078530011
  fmov s0, w0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #4
  ldr w0, [x16]
  scvtf s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fmul s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #4
  ldr w0, [x16]
  scvtf s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fmul s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #4
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  mul w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  ldr w0, =1078530011
  fmov s0, w0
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
  mov w0, #2
  scvtf s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fdiv s0, s1, s0
  b .Lret_circle_area_3
  fmov s0, wzr
.Lret_circle_area_3:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size circle_area, .-circle_area

  .global float_eq
  .type float_eq, %function
float_eq:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str s0, [x16]
  sub x16, x29, #8
  str s1, [x16]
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
  fsub s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl float_abs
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
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse5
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
  fcvtzs w0, s0
  b .Lret_float_eq_4
  b .Lend_if6
.Lelse5:
  mov w0, #0
  b .Lret_float_eq_4
.Lend_if6:
  mov w0, #0
.Lret_float_eq_4:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size float_eq, .-float_eq

  .global error
  .type error, %function
error:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  mov w0, #101
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  mov w0, #114
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  mov w0, #114
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  mov w0, #111
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  mov w0, #114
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
.Lret_error_7:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size error, .-error

  .global ok
  .type ok, %function
ok:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  mov w0, #111
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  mov w0, #107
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
.Lret_ok_8:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size ok, .-ok

  .global assert
  .type assert, %function
assert:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str w0, [x16]
  sub x16, x29, #4
  ldr w0, [x16]
  cmp  w0, #0
  cset w0, ne
  eor w0, w0, #1
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse10
  bl error
  b .Lend_if11
.Lelse10:
  bl ok
.Lend_if11:
.Lret_assert_9:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size assert, .-assert

  .global assert_not
  .type assert_not, %function
assert_not:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str w0, [x16]
  sub x16, x29, #4
  ldr w0, [x16]
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse13
  bl error
  b .Lend_if14
.Lelse13:
  bl ok
.Lend_if14:
.Lret_assert_not_12:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size assert_not, .-assert_not

  .global main
  .type main, %function
main:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #64
  ldr w0, =3338725376
  fmov s0, w0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =1033895936
  fmov s0, w0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  add x16, sp, #16
  ldr s1, [x16]
  bl float_eq
  add sp, sp, #32
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl assert_not
  add sp, sp, #16
  ldr w0, =1107966695
  fmov s0, w0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =1119752446
  fmov s0, w0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  add x16, sp, #16
  ldr s1, [x16]
  bl float_eq
  add sp, sp, #32
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl assert_not
  add sp, sp, #16
  ldr w0, =1107966695
  fmov s0, w0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =1107966695
  fmov s0, w0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  add x16, sp, #16
  ldr s1, [x16]
  bl float_eq
  add sp, sp, #32
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl assert
  add sp, sp, #16
  mov w0, #5
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl circle_area
  add sp, sp, #16
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =1085276160
  fmov s0, w0
  fcvtzs w0, s0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl circle_area
  add sp, sp, #16
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  add x16, sp, #16
  ldr s1, [x16]
  bl float_eq
  add sp, sp, #32
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl assert
  add sp, sp, #16
  ldr w0, =1166012416
  fmov s0, w0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  ldr w0, =1130954752
  fmov s0, w0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  add x16, sp, #16
  ldr s1, [x16]
  bl float_eq
  add sp, sp, #32
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl assert_not
  add sp, sp, #16
  ldr w0, =1069547520
  fmov s0, w0
  fcmp s0, #0.0
  cset w0, ne
  cbz w0, .Lelse16
  bl ok
.Lelse16:
  ldr w0, =1079194419
  fmov s0, w0
  fcmp s0, #0.0
  cset w0, ne
  eor w0, w0, #1
  cmp  w0, #0
  cset w0, ne
  eor w0, w0, #1
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse18
  bl ok
.Lelse18:
  mov w0, #0
  fmov s0, w0
  fcmp s0, #0.0
  cset w0, ne
  cbz w0, .Land_f22
  mov w0, #3
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f22
  mov w0, #1
  b .Land_e23
.Land_f22:
  mov w0, #0
.Land_e23:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse20
  bl error
.Lelse20:
  mov w0, #0
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t26
  ldr w0, =1050253722
  fmov s0, w0
  fcmp s0, #0.0
  cset w0, ne
  cbnz w0, .Lor_t26
  mov w0, #0
  b .Lor_e27
.Lor_t26:
  mov w0, #1
.Lor_e27:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse24
  bl ok
.Lelse24:
  mov w0, #1
  sub x16, x29, #4
  str w0, [x16]
  mov w0, #0
  sub x16, x29, #8
  str w0, [x16]
  sub x9, x29, #48
  mov x10, #40
  add x10, x9, x10
.Lzero_28:
  str wzr, [x9], #4
  cmp x9, x10
  b.lt .Lzero_28
  ldr w0, =1065353216
  fmov s0, w0
  sub x16, x29, #48
  str s0, [x16]
  mov w0, #2
  scvtf s0, w0
  sub x16, x29, #44
  str s0, [x16]
  sub x0, x29, #48
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  bl getfarray
  add sp, sp, #16
  sub x16, x29, #52
  str w0, [x16]
.Lwcond29:
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  ldr w0, =1000000000
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend30
  bl getfloat
  sub x16, x29, #56
  str s0, [x16]
  ldr w0, =1078530011
  fmov s0, w0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #56
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fmul s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #56
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fmul s0, s1, s0
  sub x16, x29, #60
  str s0, [x16]
  sub x16, x29, #56
  ldr s0, [x16]
  fcvtzs w0, s0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl circle_area
  add sp, sp, #16
  sub x16, x29, #64
  str s0, [x16]
  sub x0, x29, #48
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #8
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
  sub x16, x29, #56
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #48
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #8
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
  sub x16, x29, #60
  ldr s0, [x16]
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
  sub x16, x29, #64
  ldr s0, [x16]
  fcvtzs w0, s0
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
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  ldr w0, =1092616192
  fmov s0, w0
  fneg s0, s0
  fneg s0, s0
  mov x16, sp
  ldr w1, [x16]
  scvtf s1, w1
  add sp, sp, #16
  fmul s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fcvtzs w9, s1
  sub x16, x29, #4
  str w9, [x16]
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
  b .Lwcond29
.Lwend30:
  sub x0, x29, #48
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #52
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr x1, [x16]
  bl putfarray
  add sp, sp, #32
  mov w0, #0
  b .Lret_main_15
  mov w0, #0
.Lret_main_15:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size main, .-main
