  .arch armv8-a
  .file "program.sy"


  .bss
  .global a
  .align 2
a:
  .zero 400

  .text

  .global main
  .type main, %function
main:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  mov w0, #0
  b .Lret_main_0
  mov w0, #0
.Lret_main_0:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size main, .-main
