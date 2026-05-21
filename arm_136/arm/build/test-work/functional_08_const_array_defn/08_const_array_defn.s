  .arch armv8-a
  .file "program.sy"


  .data
  .global a
  .align 2
a:
  .word 0
  .word 1
  .word 2
  .word 3
  .word 4

  .text

  .global main
  .type main, %function
main:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  adrp x0, a
  add  x0, x0, :lo12:a
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #4
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr w0, [x16]
  b .Lret_main_0
  mov w0, #0
.Lret_main_0:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size main, .-main
