  .arch armv8-a
  .file "program.sy"


  .bss
  .global a
  .align 2
a:
  .zero 4

  .text

  .global func
  .type func, %function
func:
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
  sub x16, x29, #4
  ldr w0, [x16]
  b .Lret_func_0
  mov w0, #0
.Lret_func_0:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size func, .-func

  .global main
  .type main, %function
main:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  mov w0, #10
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
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl func
  add sp, sp, #16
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
  b .Lret_main_1
  mov w0, #0
.Lret_main_1:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size main, .-main
