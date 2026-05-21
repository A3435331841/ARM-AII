  .arch armv8-a
  .file "program.sy"


  .bss
  .global image
  .align 2
image:
  .zero 4194304

  .bss
  .global width
  .align 2
width:
  .zero 4

  .bss
  .global height
  .align 2
height:
  .zero 4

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

  .global read_image
  .type read_image, %function
read_image:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  bl getch
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #80
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ne
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t20
  bl getch
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #50
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ne
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t20
  mov w0, #0
  b .Lor_e21
.Lor_t20:
  mov w0, #1
.Lor_e21:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse18
  mov w0, #1
  neg w0, w0
  b .Lret_read_image_17
.Lelse18:
  bl getint
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, width
  add  x2, x2, :lo12:width
  mov x16, x2
  str w1, [x16]
  bl getint
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, height
  add  x2, x2, :lo12:height
  mov x16, x2
  str w1, [x16]
  adrp x9, width
  add  x9, x9, :lo12:width
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1024
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, gt
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t26
  adrp x9, height
  add  x9, x9, :lo12:height
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1024
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, gt
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t26
  mov w0, #0
  b .Lor_e27
.Lor_t26:
  mov w0, #1
.Lor_e27:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t24
  bl getint
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #255
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ne
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t24
  mov w0, #0
  b .Lor_e25
.Lor_t24:
  mov w0, #1
.Lor_e25:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse22
  mov w0, #1
  neg w0, w0
  b .Lret_read_image_17
.Lelse22:
  mov w0, #0
  sub x16, x29, #4
  str w0, [x16]
.Lwcond28:
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, height
  add  x9, x9, :lo12:height
  mov x16, x9
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend29
  mov w0, #0
  sub x16, x29, #8
  str w0, [x16]
.Lwcond30:
  sub x16, x29, #8
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, width
  add  x9, x9, :lo12:width
  mov x16, x9
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend31
  bl getint
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x0, image
  add  x0, x0, :lo12:image
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, width
  add  x9, x9, :lo12:width
  mov x16, x9
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  mul w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #8
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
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
  mov x16, x2
  str w1, [x16]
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
  b .Lwcond30
.Lwend31:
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
  b .Lwcond28
.Lwend29:
  mov w0, #0
  b .Lret_read_image_17
  mov w0, #0
.Lret_read_image_17:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size read_image, .-read_image

  .global rotate
  .type rotate, %function
rotate:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #48
  sub x16, x29, #4
  str w0, [x16]
  sub x16, x29, #8
  str w1, [x16]
  sub x16, x29, #12
  str s0, [x16]
  sub x16, x29, #12
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl my_sin
  add sp, sp, #16
  sub x16, x29, #16
  str s0, [x16]
  sub x16, x29, #12
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl my_cos
  add sp, sp, #16
  sub x16, x29, #20
  str s0, [x16]
  adrp x9, width
  add  x9, x9, :lo12:width
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #2
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sdiv w0, w1, w0
  sub x16, x29, #24
  str w0, [x16]
  adrp x9, height
  add  x9, x9, :lo12:height
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #2
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sdiv w0, w1, w0
  sub x16, x29, #28
  str w0, [x16]
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #24
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
  sub x16, x29, #32
  str w0, [x16]
  sub x16, x29, #8
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #28
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
  sub x16, x29, #36
  str w0, [x16]
  sub x16, x29, #32
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #20
  ldr s0, [x16]
  mov x16, sp
  ldr w1, [x16]
  scvtf s1, w1
  add sp, sp, #16
  fmul s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #36
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #16
  ldr s0, [x16]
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
  sub x16, x29, #24
  ldr w0, [x16]
  scvtf s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  fcvtzs w0, s0
  sub x16, x29, #40
  str w0, [x16]
  sub x16, x29, #32
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #16
  ldr s0, [x16]
  mov x16, sp
  ldr w1, [x16]
  scvtf s1, w1
  add sp, sp, #16
  fmul s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #36
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #20
  ldr s0, [x16]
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
  sub x16, x29, #28
  ldr w0, [x16]
  scvtf s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  fcvtzs w0, s0
  sub x16, x29, #44
  str w0, [x16]
  sub x16, x29, #40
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
  cbnz w0, .Lor_t39
  sub x16, x29, #40
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, width
  add  x9, x9, :lo12:width
  mov x16, x9
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ge
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t39
  mov w0, #0
  b .Lor_e40
.Lor_t39:
  mov w0, #1
.Lor_e40:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t37
  sub x16, x29, #44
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
  cbnz w0, .Lor_t37
  mov w0, #0
  b .Lor_e38
.Lor_t37:
  mov w0, #1
.Lor_e38:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t35
  sub x16, x29, #44
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, height
  add  x9, x9, :lo12:height
  mov x16, x9
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ge
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t35
  mov w0, #0
  b .Lor_e36
.Lor_t35:
  mov w0, #1
.Lor_e36:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse33
  mov w0, #0
  b .Lret_rotate_32
.Lelse33:
  adrp x0, image
  add  x0, x0, :lo12:image
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #44
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, width
  add  x9, x9, :lo12:width
  mov x16, x9
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  mul w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #40
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr w0, [x16]
  b .Lret_rotate_32
  mov w0, #0
.Lret_rotate_32:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size rotate, .-rotate

  .global write_pgm
  .type write_pgm, %function
write_pgm:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str s0, [x16]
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
  adrp x9, width
  add  x9, x9, :lo12:width
  mov x16, x9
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
  adrp x9, height
  add  x9, x9, :lo12:height
  mov x16, x9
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
  sub x16, x29, #8
  str w0, [x16]
.Lwcond42:
  sub x16, x29, #8
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, height
  add  x9, x9, :lo12:height
  mov x16, x9
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend43
  mov w0, #0
  sub x16, x29, #12
  str w0, [x16]
.Lwcond44:
  sub x16, x29, #12
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, width
  add  x9, x9, :lo12:width
  mov x16, x9
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend45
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
  sub x16, x29, #12
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  add x16, sp, #32
  ldr s0, [x16]
  bl rotate
  add sp, sp, #48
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
  b .Lwcond44
.Lwend45:
  mov w0, #10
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
  b .Lwcond42
.Lwend43:
.Lret_write_pgm_41:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size write_pgm, .-write_pgm

  .global main
  .type main, %function
main:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  bl getfloat
  sub x16, x29, #4
  str s0, [x16]
  bl getch
  bl read_image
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
  cbz w0, .Lelse47
  mov w0, #1
  neg w0, w0
  b .Lret_main_46
.Lelse47:
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl write_pgm
  add sp, sp, #16
  mov w0, #0
  b .Lret_main_46
  mov w0, #0
.Lret_main_46:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size main, .-main
