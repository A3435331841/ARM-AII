  .arch armv8-a
  .file "program.sy"


  .data
  .global a
  .align 2
a:
  .word -1

  .data
  .global b
  .align 2
b:
  .word 1

  .text

  .global inc_a
  .type inc_a, %function
inc_a:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  adrp x9, a
  add  x9, x9, :lo12:a
  mov x16, x9
  ldr w0, [x16]
  sub x16, x29, #4
  str w0, [x16]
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
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a
  add  x2, x2, :lo12:a
  mov x16, x2
  str w1, [x16]
  adrp x9, a
  add  x9, x9, :lo12:a
  mov x16, x9
  ldr w0, [x16]
  b .Lret_inc_a_0
  mov w0, #0
.Lret_inc_a_0:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size inc_a, .-inc_a

  .global main
  .type main, %function
main:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  mov w0, #5
  sub x16, x29, #4
  str w0, [x16]
.Lwcond2:
  sub x16, x29, #4
  ldr w0, [x16]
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
  cbz w0, .Lwend3
  bl inc_a
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f8
  bl inc_a
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f8
  mov w0, #1
  b .Land_e9
.Land_f8:
  mov w0, #0
.Land_e9:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f6
  bl inc_a
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f6
  mov w0, #1
  b .Land_e7
.Land_f6:
  mov w0, #0
.Land_e7:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse4
  adrp x9, a
  add  x9, x9, :lo12:a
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
  adrp x9, b
  add  x9, x9, :lo12:b
  mov x16, x9
  ldr w0, [x16]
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
.Lelse4:
  bl inc_a
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #14
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t12
  bl inc_a
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f14
  bl inc_a
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  bl inc_a
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f14
  mov w0, #1
  b .Land_e15
.Land_f14:
  mov w0, #0
.Land_e15:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t12
  mov w0, #0
  b .Lor_e13
.Lor_t12:
  mov w0, #1
.Lor_e13:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse10
  adrp x9, a
  add  x9, x9, :lo12:a
  mov x16, x9
  ldr w0, [x16]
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
  adrp x9, b
  add  x9, x9, :lo12:b
  mov x16, x9
  ldr w0, [x16]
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
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, b
  add  x2, x2, :lo12:b
  mov x16, x2
  str w1, [x16]
  b .Lend_if11
.Lelse10:
  bl inc_a
.Lend_if11:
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
  b .Lwcond2
.Lwend3:
  adrp x9, a
  add  x9, x9, :lo12:a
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
  adrp x9, b
  add  x9, x9, :lo12:b
  mov x16, x9
  ldr w0, [x16]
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
  adrp x9, a
  add  x9, x9, :lo12:a
  mov x16, x9
  ldr w0, [x16]
  b .Lret_main_1
  mov w0, #0
.Lret_main_1:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size main, .-main
