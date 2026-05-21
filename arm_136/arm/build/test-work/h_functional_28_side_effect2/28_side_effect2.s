  .arch armv8-a
  .file "program.sy"


  .data
  .global sum
  .align 2
sum:
  .word 0

  .bss
  .global array
  .align 2
array:
  .zero 80

  .text

  .global f
  .type f, %function
f:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str w0, [x16]
  sub x16, x29, #8
  str w1, [x16]
  adrp x9, sum
  add  x9, x9, :lo12:sum
  mov x16, x9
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
  adrp x2, sum
  add  x2, x2, :lo12:sum
  mov x16, x2
  str w1, [x16]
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
  cbnz w0, .Lor_t3
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #20
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ge
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t3
  mov w0, #0
  b .Lor_e4
.Lor_t3:
  mov w0, #1
.Lor_e4:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse1
  mov w0, #0
  b .Lret_f_0
.Lelse1:
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x0, array
  add  x0, x0, :lo12:array
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #4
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
  mov x16, x2
  str w1, [x16]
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
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse5
  adrp x0, array
  add  x0, x0, :lo12:array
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
  ldr w0, [x16]
  b .Lret_f_0
  b .Lend_if6
.Lelse5:
  adrp x0, array
  add  x0, x0, :lo12:array
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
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
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr w0, [x16]
  b .Lret_f_0
.Lend_if6:
  mov w0, #0
.Lret_f_0:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size f, .-f

  .global g
  .type g, %function
g:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str w0, [x16]
  sub x16, x29, #8
  str w1, [x16]
  adrp x9, sum
  add  x9, x9, :lo12:sum
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #2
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
  adrp x2, sum
  add  x2, x2, :lo12:sum
  mov x16, x2
  str w1, [x16]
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
  cbnz w0, .Lor_t10
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #20
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ge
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
  mov w0, #1
  b .Lret_g_7
.Lelse8:
  mov w0, #0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x0, array
  add  x0, x0, :lo12:array
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #4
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
  mov x16, x2
  str w1, [x16]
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
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse12
  adrp x0, array
  add  x0, x0, :lo12:array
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
  ldr w0, [x16]
  b .Lret_g_7
  b .Lend_if13
.Lelse12:
  adrp x0, array
  add  x0, x0, :lo12:array
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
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
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr w0, [x16]
  b .Lret_g_7
.Lend_if13:
  mov w0, #0
.Lret_g_7:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size g, .-g

  .global h
  .type h, %function
h:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str w0, [x16]
  adrp x9, sum
  add  x9, x9, :lo12:sum
  mov x16, x9
  ldr w0, [x16]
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
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, sum
  add  x2, x2, :lo12:sum
  mov x16, x2
  str w1, [x16]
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
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t17
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #20
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ge
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t17
  mov w0, #0
  b .Lor_e18
.Lor_t17:
  mov w0, #1
.Lor_e18:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse15
  mov w0, #0
  b .Lret_h_14
.Lelse15:
  adrp x0, array
  add  x0, x0, :lo12:array
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #4
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr w0, [x16]
  b .Lret_h_14
  mov w0, #0
.Lret_h_14:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size h, .-h

  .global main
  .type main, %function
main:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  mov w0, #0
  sub x16, x29, #4
  str w0, [x16]
.Lwcond20:
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #20
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend21
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl f
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f60
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl f
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f60
  mov w0, #1
  b .Land_e61
.Land_f60:
  mov w0, #0
.Land_e61:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f58
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #2
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl f
  add sp, sp, #32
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
  cbz w0, .Land_f56
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #3
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl f
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f56
  mov w0, #1
  b .Land_e57
.Land_f56:
  mov w0, #0
.Land_e57:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f54
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #4
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl f
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f54
  mov w0, #1
  b .Land_e55
.Land_f54:
  mov w0, #0
.Land_e55:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f52
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #5
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl f
  add sp, sp, #32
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
  cbz w0, .Land_f50
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #6
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl f
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f50
  mov w0, #1
  b .Land_e51
.Land_f50:
  mov w0, #0
.Land_e51:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f48
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #7
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl f
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f48
  mov w0, #1
  b .Land_e49
.Land_f48:
  mov w0, #0
.Land_e49:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f46
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #8
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl f
  add sp, sp, #32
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
  cbz w0, .Land_f44
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #9
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl f
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f44
  mov w0, #1
  b .Land_e45
.Land_f44:
  mov w0, #0
.Land_e45:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f42
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #10
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl f
  add sp, sp, #32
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
  cbz w0, .Land_f40
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #11
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl f
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f40
  mov w0, #1
  b .Land_e41
.Land_f40:
  mov w0, #0
.Land_e41:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f38
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #12
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl f
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f38
  mov w0, #1
  b .Land_e39
.Land_f38:
  mov w0, #0
.Land_e39:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f36
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #13
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl f
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f36
  mov w0, #1
  b .Land_e37
.Land_f36:
  mov w0, #0
.Land_e37:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f34
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #14
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl f
  add sp, sp, #32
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
  cbz w0, .Land_f32
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #15
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl f
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f32
  mov w0, #1
  b .Land_e33
.Land_f32:
  mov w0, #0
.Land_e33:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f30
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #16
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl f
  add sp, sp, #32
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
  cbz w0, .Land_f28
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #17
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl f
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f28
  mov w0, #1
  b .Land_e29
.Land_f28:
  mov w0, #0
.Land_e29:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f26
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #18
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl f
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f26
  mov w0, #1
  b .Land_e27
.Land_f26:
  mov w0, #0
.Land_e27:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f24
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #19
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl f
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f24
  mov w0, #1
  b .Land_e25
.Land_f24:
  mov w0, #0
.Land_e25:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse22
.Lelse22:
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
  b .Lwcond20
.Lwend21:
  mov w0, #0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #4
  str w1, [x16]
.Lwcond62:
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #20
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend63
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl g
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t102
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl g
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t102
  mov w0, #0
  b .Lor_e103
.Lor_t102:
  mov w0, #1
.Lor_e103:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t100
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #2
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl g
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t100
  mov w0, #0
  b .Lor_e101
.Lor_t100:
  mov w0, #1
.Lor_e101:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t98
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #3
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl g
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t98
  mov w0, #0
  b .Lor_e99
.Lor_t98:
  mov w0, #1
.Lor_e99:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t96
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #4
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl g
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t96
  mov w0, #0
  b .Lor_e97
.Lor_t96:
  mov w0, #1
.Lor_e97:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t94
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #5
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl g
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t94
  mov w0, #0
  b .Lor_e95
.Lor_t94:
  mov w0, #1
.Lor_e95:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t92
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #6
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl g
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t92
  mov w0, #0
  b .Lor_e93
.Lor_t92:
  mov w0, #1
.Lor_e93:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t90
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #7
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl g
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t90
  mov w0, #0
  b .Lor_e91
.Lor_t90:
  mov w0, #1
.Lor_e91:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t88
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #8
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl g
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t88
  mov w0, #0
  b .Lor_e89
.Lor_t88:
  mov w0, #1
.Lor_e89:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t86
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #9
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl g
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t86
  mov w0, #0
  b .Lor_e87
.Lor_t86:
  mov w0, #1
.Lor_e87:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t84
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #10
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl g
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t84
  mov w0, #0
  b .Lor_e85
.Lor_t84:
  mov w0, #1
.Lor_e85:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t82
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #11
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl g
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t82
  mov w0, #0
  b .Lor_e83
.Lor_t82:
  mov w0, #1
.Lor_e83:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t80
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #12
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl g
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t80
  mov w0, #0
  b .Lor_e81
.Lor_t80:
  mov w0, #1
.Lor_e81:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t78
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #13
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl g
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t78
  mov w0, #0
  b .Lor_e79
.Lor_t78:
  mov w0, #1
.Lor_e79:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t76
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #14
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl g
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t76
  mov w0, #0
  b .Lor_e77
.Lor_t76:
  mov w0, #1
.Lor_e77:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t74
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #15
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl g
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t74
  mov w0, #0
  b .Lor_e75
.Lor_t74:
  mov w0, #1
.Lor_e75:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t72
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #16
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl g
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t72
  mov w0, #0
  b .Lor_e73
.Lor_t72:
  mov w0, #1
.Lor_e73:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t70
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #17
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl g
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t70
  mov w0, #0
  b .Lor_e71
.Lor_t70:
  mov w0, #1
.Lor_e71:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t68
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #18
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl g
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t68
  mov w0, #0
  b .Lor_e69
.Lor_t68:
  mov w0, #1
.Lor_e69:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t66
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #19
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl g
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t66
  mov w0, #0
  b .Lor_e67
.Lor_t66:
  mov w0, #1
.Lor_e67:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse64
.Lelse64:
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
  b .Lwcond62
.Lwend63:
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #4
  str w1, [x16]
.Lwcond104:
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #20
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f106
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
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
  sub w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl f
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f106
  mov w0, #1
  b .Land_e107
.Land_f106:
  mov w0, #0
.Land_e107:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend105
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
  b .Lwcond104
.Lwend105:
  mov w0, #0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #8
  str w1, [x16]
  mov w0, #0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl h
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f114
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl h
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f114
  mov w0, #1
  b .Land_e115
.Land_f114:
  mov w0, #0
.Land_e115:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t112
  mov w0, #2
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl h
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  eor w0, w0, #1
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t112
  mov w0, #0
  b .Lor_e113
.Lor_t112:
  mov w0, #1
.Lor_e113:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t110
  mov w0, #3
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl h
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t110
  mov w0, #0
  b .Lor_e111
.Lor_t110:
  mov w0, #1
.Lor_e111:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse108
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #8
  str w1, [x16]
.Lelse108:
  adrp x9, sum
  add  x9, x9, :lo12:sum
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #8
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  mov w0, #0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #8
  str w1, [x16]
  mov w0, #4
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl h
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  eor w0, w0, #1
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t120
  mov w0, #5
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl h
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f124
  mov w0, #6
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl h
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  eor w0, w0, #1
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f124
  mov w0, #1
  b .Land_e125
.Land_f124:
  mov w0, #0
.Land_e125:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f122
  mov w0, #7
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl h
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f122
  mov w0, #1
  b .Land_e123
.Land_f122:
  mov w0, #0
.Land_e123:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t120
  mov w0, #0
  b .Lor_e121
.Lor_t120:
  mov w0, #1
.Lor_e121:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t118
  mov w0, #8
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl h
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  eor w0, w0, #1
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t118
  mov w0, #0
  b .Lor_e119
.Lor_t118:
  mov w0, #1
.Lor_e119:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse116
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #8
  str w1, [x16]
.Lelse116:
  adrp x9, sum
  add  x9, x9, :lo12:sum
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #8
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  mul w0, w1, w0
  mov w0, #0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #8
  str w1, [x16]
  mov w0, #9
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl h
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f136
  mov w0, #10
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl h
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  eor w0, w0, #1
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f136
  mov w0, #1
  b .Land_e137
.Land_f136:
  mov w0, #0
.Land_e137:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t134
  mov w0, #11
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl h
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  eor w0, w0, #1
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t134
  mov w0, #0
  b .Lor_e135
.Lor_t134:
  mov w0, #1
.Lor_e135:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t132
  mov w0, #12
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl h
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  eor w0, w0, #1
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t132
  mov w0, #0
  b .Lor_e133
.Lor_t132:
  mov w0, #1
.Lor_e133:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t130
  mov w0, #13
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl h
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  eor w0, w0, #1
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t130
  mov w0, #0
  b .Lor_e131
.Lor_t130:
  mov w0, #1
.Lor_e131:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t128
  mov w0, #14
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl h
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f138
  mov w0, #15
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl h
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f138
  mov w0, #1
  b .Land_e139
.Land_f138:
  mov w0, #0
.Land_e139:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t128
  mov w0, #0
  b .Lor_e129
.Lor_t128:
  mov w0, #1
.Lor_e129:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse126
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #8
  str w1, [x16]
.Lelse126:
  adrp x9, sum
  add  x9, x9, :lo12:sum
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #8
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
  mov w0, #0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #8
  str w1, [x16]
  mov w0, #0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl h
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f152
  mov w0, #2
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl h
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f152
  mov w0, #1
  b .Land_e153
.Land_f152:
  mov w0, #0
.Land_e153:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f150
  mov w0, #3
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl h
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  eor w0, w0, #1
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f150
  mov w0, #1
  b .Land_e151
.Land_f150:
  mov w0, #0
.Land_e151:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f148
  mov w0, #4
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl h
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  eor w0, w0, #1
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f148
  mov w0, #1
  b .Land_e149
.Land_f148:
  mov w0, #0
.Land_e149:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t146
  mov w0, #5
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl h
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t146
  mov w0, #0
  b .Lor_e147
.Lor_t146:
  mov w0, #1
.Lor_e147:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t144
  mov w0, #6
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl h
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f154
  mov w0, #7
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl h
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  eor w0, w0, #1
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f154
  mov w0, #1
  b .Land_e155
.Land_f154:
  mov w0, #0
.Land_e155:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t144
  mov w0, #0
  b .Lor_e145
.Lor_t144:
  mov w0, #1
.Lor_e145:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t142
  mov w0, #8
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl h
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t142
  mov w0, #0
  b .Lor_e143
.Lor_t142:
  mov w0, #1
.Lor_e143:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse140
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #8
  str w1, [x16]
.Lelse140:
  adrp x9, sum
  add  x9, x9, :lo12:sum
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #8
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putint
  add sp, sp, #16
  mov w0, #0
  b .Lret_main_19
  mov w0, #0
.Lret_main_19:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size main, .-main
