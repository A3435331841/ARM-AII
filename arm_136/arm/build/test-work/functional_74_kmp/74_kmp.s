  .arch armv8-a
  .file "program.sy"


  .text

  .global get_next
  .type get_next, %function
get_next:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #32
  sub x16, x29, #8
  str x0, [x16]
  sub x16, x29, #16
  str x1, [x16]
  mov w0, #1
  neg w0, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #16
  ldr x0, [x16]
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
  mov x2, x0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  mov x16, x2
  str w1, [x16]
  mov w0, #0
  sub x16, x29, #20
  str w0, [x16]
  mov w0, #1
  neg w0, w0
  sub x16, x29, #24
  str w0, [x16]
.Lwcond1:
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #20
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
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend2
  sub x16, x29, #24
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  neg w0, w0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t5
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #20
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
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #24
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
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t5
  mov w0, #0
  b .Lor_e6
.Lor_t5:
  mov w0, #1
.Lor_e6:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse3
  sub x16, x29, #24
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
  sub x16, x29, #24
  str w1, [x16]
  sub x16, x29, #20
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
  sub x16, x29, #20
  str w1, [x16]
  sub x16, x29, #24
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #16
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #20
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
  b .Lend_if4
.Lelse3:
  sub x16, x29, #16
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #24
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
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #24
  str w1, [x16]
.Lend_if4:
  b .Lwcond1
.Lwend2:
.Lret_get_next_0:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size get_next, .-get_next

  .global KMP
  .type KMP, %function
KMP:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  mov x16, #16416
  sub sp, sp, x16
  sub x16, x29, #8
  str x0, [x16]
  sub x16, x29, #16
  str x1, [x16]
  mov x17, #16400
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  add x16, sp, #16
  ldr x1, [x16]
  bl get_next
  add sp, sp, #32
  mov w0, #0
  mov x17, #16404
  sub x16, x29, x17
  str w0, [x16]
  mov w0, #0
  mov x17, #16408
  sub x16, x29, x17
  str w0, [x16]
.Lwcond8:
  sub x16, x29, #16
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x17, #16408
  sub x16, x29, x17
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
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend9
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x17, #16404
  sub x16, x29, x17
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
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #16
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x17, #16408
  sub x16, x29, x17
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
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse10
  mov x17, #16404
  sub x16, x29, x17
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
  mov x17, #16404
  sub x16, x29, x17
  str w1, [x16]
  mov x17, #16408
  sub x16, x29, x17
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
  mov x17, #16408
  sub x16, x29, x17
  str w1, [x16]
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x17, #16404
  sub x16, x29, x17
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
  cmp  w0, #0
  cset w0, ne
  eor w0, w0, #1
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse12
  mov x17, #16408
  sub x16, x29, x17
  ldr w0, [x16]
  b .Lret_KMP_7
.Lelse12:
  b .Lend_if11
.Lelse10:
  mov x17, #16400
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x17, #16404
  sub x16, x29, x17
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
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  mov x17, #16404
  sub x16, x29, x17
  str w1, [x16]
  mov x17, #16404
  sub x16, x29, x17
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  neg w0, w0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse14
  mov x17, #16404
  sub x16, x29, x17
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
  mov x17, #16404
  sub x16, x29, x17
  str w1, [x16]
  mov x17, #16408
  sub x16, x29, x17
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
  mov x17, #16408
  sub x16, x29, x17
  str w1, [x16]
.Lelse14:
.Lend_if11:
  b .Lwcond8
.Lwend9:
  mov w0, #1
  neg w0, w0
  b .Lret_KMP_7
  mov w0, #0
.Lret_KMP_7:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size KMP, .-KMP

  .global read_str
  .type read_str, %function
read_str:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #8
  str x0, [x16]
  mov w0, #0
  sub x16, x29, #12
  str w0, [x16]
.Lwcond17:
  mov w0, #1
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend18
  bl getch
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #12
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
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #12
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
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #10
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse19
  b .Lwend18
.Lelse19:
  sub x16, x29, #12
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
  sub x16, x29, #12
  str w1, [x16]
  b .Lwcond17
.Lwend18:
  mov w0, #0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #12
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
  sub x16, x29, #12
  ldr w0, [x16]
  b .Lret_read_str_16
  mov w0, #0
.Lret_read_str_16:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size read_str, .-read_str

  .global main
  .type main, %function
main:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  mov x16, #32768
  sub sp, sp, x16
  mov x17, #16384
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  bl read_str
  add sp, sp, #16
  mov x17, #32768
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  bl read_str
  add sp, sp, #16
  mov x17, #32768
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x17, #16384
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  add x16, sp, #16
  ldr x1, [x16]
  bl KMP
  add sp, sp, #32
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
  mov w0, #0
  b .Lret_main_21
  mov w0, #0
.Lret_main_21:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size main, .-main
