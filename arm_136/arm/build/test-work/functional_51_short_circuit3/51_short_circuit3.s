  .arch armv8-a
  .file "program.sy"


  .bss
  .global a
  .align 2
a:
  .zero 4

  .bss
  .global b
  .align 2
b:
  .zero 4

  .bss
  .global d
  .align 2
d:
  .zero 4

  .text

  .global set_a
  .type set_a, %function
set_a:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str w0, [x16]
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
  b .Lret_set_a_0
  mov w0, #0
.Lret_set_a_0:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size set_a, .-set_a

  .global set_b
  .type set_b, %function
set_b:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str w0, [x16]
  sub x16, x29, #4
  ldr w0, [x16]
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
  adrp x9, b
  add  x9, x9, :lo12:b
  mov x16, x9
  ldr w0, [x16]
  b .Lret_set_b_1
  mov w0, #0
.Lret_set_b_1:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size set_b, .-set_b

  .global set_d
  .type set_d, %function
set_d:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str w0, [x16]
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, d
  add  x2, x2, :lo12:d
  mov x16, x2
  str w1, [x16]
  adrp x9, d
  add  x9, x9, :lo12:d
  mov x16, x9
  ldr w0, [x16]
  b .Lret_set_d_2
  mov w0, #0
.Lret_set_d_2:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size set_d, .-set_d

  .global main
  .type main, %function
main:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #32
  mov w0, #2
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
  mov w0, #3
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
  mov w0, #0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl set_a
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f6
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl set_b
  add sp, sp, #16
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
.Lelse4:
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
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a
  add  x2, x2, :lo12:a
  mov x16, x2
  str w1, [x16]
  mov w0, #3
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
  mov w0, #0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl set_a
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f10
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl set_b
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f10
  mov w0, #1
  b .Land_e11
.Land_f10:
  mov w0, #0
.Land_e11:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse8
.Lelse8:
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
  mov w0, #2
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, d
  add  x2, x2, :lo12:d
  mov x16, x2
  str w1, [x16]
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ge
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f14
  mov w0, #3
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl set_d
  add sp, sp, #16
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
  cbz w0, .Lelse12
.Lelse12:
  adrp x9, d
  add  x9, x9, :lo12:d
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
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, le
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t18
  mov w0, #4
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl set_d
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t18
  mov w0, #0
  b .Lor_e19
.Lor_t18:
  mov w0, #1
.Lor_e19:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse16
.Lelse16:
  adrp x9, d
  add  x9, x9, :lo12:d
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
  mov w0, #16
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #3
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #2
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ge
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse20
  mov w0, #65
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
.Lelse20:
  mov w0, #25
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #7
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #36
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #6
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #3
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  mul w0, w1, w0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ne
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse22
  mov w0, #66
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
.Lelse22:
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #8
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #7
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #2
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sdiv w2, w1, w0
  msub w0, w2, w0, w1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ne
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse24
  mov w0, #67
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
.Lelse24:
  mov w0, #3
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #4
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, gt
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse26
  mov w0, #68
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
.Lelse26:
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #102
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #63
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, le
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse28
  mov w0, #69
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
.Lelse28:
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
  cmp  w0, #0
  cset w0, ne
  eor w0, w0, #1
  neg w0, w0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse30
  mov w0, #70
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
.Lelse30:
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
  mov w0, #1
  sub x16, x29, #8
  str w0, [x16]
  mov w0, #2
  sub x16, x29, #12
  str w0, [x16]
  mov w0, #3
  sub x16, x29, #16
  str w0, [x16]
  mov w0, #4
  sub x16, x29, #20
  str w0, [x16]
.Lwcond32:
  sub x16, x29, #4
  ldr w0, [x16]
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f34
  sub x16, x29, #8
  ldr w0, [x16]
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f34
  mov w0, #1
  b .Land_e35
.Land_f34:
  mov w0, #0
.Land_e35:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend33
  mov w0, #32
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  b .Lwcond32
.Lwend33:
  sub x16, x29, #4
  ldr w0, [x16]
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t38
  sub x16, x29, #8
  ldr w0, [x16]
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t38
  mov w0, #0
  b .Lor_e39
.Lor_t38:
  mov w0, #1
.Lor_e39:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse36
  mov w0, #67
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
.Lelse36:
  sub x16, x29, #4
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
  cset w0, ge
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t42
  sub x16, x29, #8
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
  cset w0, le
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t42
  mov w0, #0
  b .Lor_e43
.Lor_t42:
  mov w0, #1
.Lor_e43:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse40
  mov w0, #72
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
.Lelse40:
  sub x16, x29, #12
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
  cset w0, ge
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f46
  sub x16, x29, #20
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
  cset w0, ne
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f46
  mov w0, #1
  b .Land_e47
.Land_f46:
  mov w0, #0
.Land_e47:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse44
  mov w0, #73
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
.Lelse44:
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #8
  ldr w0, [x16]
  cmp  w0, #0
  cset w0, ne
  eor w0, w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f52
  sub x16, x29, #16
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
  cbz w0, .Land_f52
  mov w0, #1
  b .Land_e53
.Land_f52:
  mov w0, #0
.Land_e53:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t50
  sub x16, x29, #20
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
  cset w0, ge
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t50
  mov w0, #0
  b .Lor_e51
.Lor_t50:
  mov w0, #1
.Lor_e51:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse48
  mov w0, #74
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
.Lelse48:
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #8
  ldr w0, [x16]
  cmp  w0, #0
  cset w0, ne
  eor w0, w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t56
  sub x16, x29, #16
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
  cbz w0, .Land_f58
  sub x16, x29, #20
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
  cset w0, ge
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f58
  mov w0, #1
  b .Land_e59
.Land_f58:
  mov w0, #0
.Land_e59:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t56
  mov w0, #0
  b .Lor_e57
.Lor_t56:
  mov w0, #1
.Lor_e57:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse54
  mov w0, #75
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
.Lelse54:
  mov w0, #10
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  mov w0, #0
  b .Lret_main_3
  mov w0, #0
.Lret_main_3:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size main, .-main
