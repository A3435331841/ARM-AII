  .arch armv8-a
  .file "program.sy"


  .text

  .global main
  .type main, %function
main:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #2
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  mul w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #3
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #6
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f3
  mov w0, #4
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ne
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f3
  mov w0, #1
  b .Land_e4
.Land_f3:
  mov w0, #0
.Land_e4:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse1
  mov w0, #5
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t7
  mov w0, #1
  cmp  w0, #0
  cset w0, ne
  eor w0, w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t7
  mov w0, #0
  b .Lor_e8
.Lor_t7:
  mov w0, #1
.Lor_e8:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse5
  mov w0, #3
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
  cbz w0, .Land_f11
  mov w0, #4
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #5
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #2
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, gt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f11
  mov w0, #1
  b .Land_e12
.Land_f11:
  mov w0, #0
.Land_e12:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse9
  mov w0, #3
  b .Lret_main_0
  b .Lend_if10
.Lelse9:
  mov w0, #6
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #3
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sdiv w2, w1, w0
  msub w0, w2, w0, w1
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f15
  mov w0, #5
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f15
  mov w0, #1
  b .Land_e16
.Land_f15:
  mov w0, #0
.Land_e16:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse13
  mov w0, #4
  b .Lret_main_0
  b .Lend_if14
.Lelse13:
  mov w0, #4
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
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #2
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ge
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse17
  mov w0, #5
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #6
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ge
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t21
  mov w0, #4
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #4
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, gt
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t21
  mov w0, #0
  b .Lor_e22
.Lor_t21:
  mov w0, #1
.Lor_e22:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse19
  mov w0, #6
  b .Lret_main_0
  b .Lend_if20
.Lelse19:
  mov w0, #3
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #6
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ne
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse23
  mov w0, #2
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #5
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #4
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  mul w0, w1, w0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #10
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, gt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse25
  mov w0, #6
  cmp  w0, #0
  cset w0, ne
  eor w0, w0, #1
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse27
  mov w0, #9
  b .Lret_main_0
  b .Lend_if28
.Lelse27:
  mov w0, #10
  b .Lret_main_0
.Lend_if28:
  b .Lend_if26
.Lelse25:
  mov w0, #8
  b .Lret_main_0
.Lend_if26:
  b .Lend_if24
.Lelse23:
  mov w0, #7
  b .Lret_main_0
.Lend_if24:
.Lend_if20:
  b .Lend_if18
.Lelse17:
  mov w0, #5
  b .Lret_main_0
.Lend_if18:
.Lend_if14:
.Lend_if10:
  b .Lend_if6
.Lelse5:
  mov w0, #2
  b .Lret_main_0
.Lend_if6:
  b .Lend_if2
.Lelse1:
  mov w0, #1
  b .Lret_main_0
.Lend_if2:
  mov w0, #0
.Lret_main_0:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size main, .-main
