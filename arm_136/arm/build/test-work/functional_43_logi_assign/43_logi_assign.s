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

  .text

  .global main
  .type main, %function
main:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  bl getint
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
  bl getint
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
  adrp x9, a
  add  x9, x9, :lo12:a
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, b
  add  x9, x9, :lo12:b
  mov x16, x9
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f3
  adrp x9, a
  add  x9, x9, :lo12:a
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #3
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
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #4
  str w1, [x16]
  b .Lend_if2
.Lelse1:
  mov w0, #0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #4
  str w1, [x16]
.Lend_if2:
  sub x16, x29, #4
  ldr w0, [x16]
  b .Lret_main_0
  mov w0, #0
.Lret_main_0:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size main, .-main
