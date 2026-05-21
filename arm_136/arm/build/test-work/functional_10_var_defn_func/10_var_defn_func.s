  .arch armv8-a
  .file "program.sy"


  .text

  .global defn
  .type defn, %function
defn:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  mov w0, #4
  b .Lret_defn_0
  mov w0, #0
.Lret_defn_0:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size defn, .-defn

  .global main
  .type main, %function
main:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  bl defn
  sub x16, x29, #4
  str w0, [x16]
  sub x16, x29, #4
  ldr w0, [x16]
  b .Lret_main_1
  mov w0, #0
.Lret_main_1:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size main, .-main
