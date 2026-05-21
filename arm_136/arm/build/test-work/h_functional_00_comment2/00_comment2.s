  .arch armv8-a
  .file "program.sy"


  .text

  .global main
  .type main, %function
main:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #8
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fcvtzs w9, s1
  sub x16, x29, #4
  str w9, [x16]
  mov w0, #3
  b .Lret_main_0
  mov w0, #0
.Lret_main_0:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size main, .-main
