  .arch armv8-a
  .file "program.sy"


  .bss
  .global i
  .align 2
i:
  .zero 4

  .bss
  .global k
  .align 2
k:
  .zero 4

  .text

  .global inc_impl
  .type inc_impl, %function
inc_impl:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #8
  str x0, [x16]
  sub x16, x29, #12
  str w1, [x16]
  sub x16, x29, #12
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
  cbz w0, .Lelse1
  sub x16, x29, #8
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
  mov x16, x0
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
  sub x16, x29, #8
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
  b .Lend_if2
.Lelse1:
  sub x16, x29, #8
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
  mov x16, x0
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
  sub x16, x29, #8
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
  sub x16, x29, #12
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
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl inc_impl
  add sp, sp, #32
.Lend_if2:
.Lret_inc_impl_0:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size inc_impl, .-inc_impl

  .global inc
  .type inc, %function
inc:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #8
  str x0, [x16]
  adrp x0, k
  add  x0, x0, :lo12:k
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
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl inc_impl
  add sp, sp, #32
.Lret_inc_3:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size inc, .-inc

  .global add_impl
  .type add_impl, %function
add_impl:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #32
  sub x16, x29, #8
  str x0, [x16]
  sub x16, x29, #16
  str x1, [x16]
  sub x16, x29, #20
  str w2, [x16]
  sub x16, x29, #20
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
  sub x16, x29, #8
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
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #8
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
  b .Lend_if6
.Lelse5:
  sub x16, x29, #8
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
  mov x16, x0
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
  sub x16, x29, #8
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
  sub x16, x29, #20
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
  sub x16, x29, #16
  ldr x0, [x16]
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
  add x16, sp, #32
  ldr w2, [x16]
  bl add_impl
  add sp, sp, #48
.Lend_if6:
.Lret_add_impl_4:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size add_impl, .-add_impl

  .global add
  .type add, %function
add:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #8
  str x0, [x16]
  sub x16, x29, #16
  str x1, [x16]
  adrp x0, k
  add  x0, x0, :lo12:k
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
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #16
  ldr x0, [x16]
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
  add x16, sp, #32
  ldr w2, [x16]
  bl add_impl
  add sp, sp, #48
.Lret_add_7:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size add, .-add

  .global sub_impl
  .type sub_impl, %function
sub_impl:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #32
  sub x16, x29, #8
  str x0, [x16]
  sub x16, x29, #16
  str x1, [x16]
  sub x16, x29, #20
  str w2, [x16]
  sub x16, x29, #20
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
  cbz w0, .Lelse9
  sub x16, x29, #8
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
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #8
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
  b .Lend_if10
.Lelse9:
  sub x16, x29, #8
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
  mov x16, x0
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
  sub x16, x29, #8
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
  sub x16, x29, #20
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
  sub x16, x29, #16
  ldr x0, [x16]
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
  add x16, sp, #32
  ldr w2, [x16]
  bl sub_impl
  add sp, sp, #48
.Lend_if10:
.Lret_sub_impl_8:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size sub_impl, .-sub_impl

  .global sub
  .type sub, %function
sub:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #8
  str x0, [x16]
  sub x16, x29, #16
  str x1, [x16]
  adrp x0, k
  add  x0, x0, :lo12:k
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
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #16
  ldr x0, [x16]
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
  add x16, sp, #32
  ldr w2, [x16]
  bl sub_impl
  add sp, sp, #48
.Lret_sub_11:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size sub, .-sub

  .global main
  .type main, %function
main:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #16
  str wzr, [x16]
  sub x16, x29, #12
  str wzr, [x16]
  mov w0, #1
  neg w0, w0
  sub x16, x29, #16
  str w0, [x16]
  bl getint
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x0, k
  add  x0, x0, :lo12:k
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
  bl getint
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x0, x29, #8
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
  sub x0, x29, #16
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #0
  sxtw x0, w0
  mov x9, #8
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  bl getarray
  add sp, sp, #16
.Lwcond13:
  sub x0, x29, #8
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
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend14
  sub x0, x29, #16
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #0
  sxtw x0, w0
  mov x9, #8
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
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
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x0, x29, #4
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
.Lwcond15:
  sub x0, x29, #4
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
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #5
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend16
  adrp x0, i
  add  x0, x0, :lo12:i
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
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putint
  add sp, sp, #16
  sub x0, x29, #4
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
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putint
  add sp, sp, #16
  sub x0, x29, #8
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
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putint
  add sp, sp, #16
  sub x0, x29, #16
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #0
  sxtw x0, w0
  mov x9, #8
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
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
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putint
  add sp, sp, #16
  sub x0, x29, #8
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #16
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #0
  sxtw x0, w0
  mov x9, #8
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  add x16, sp, #16
  ldr x1, [x16]
  bl add
  add sp, sp, #32
  sub x0, x29, #8
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #4
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  add x16, sp, #16
  ldr x1, [x16]
  bl add
  add sp, sp, #32
  sub x0, x29, #8
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #16
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #0
  sxtw x0, w0
  mov x9, #8
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  add x16, sp, #16
  ldr x1, [x16]
  bl sub
  add sp, sp, #32
  b .Lwcond15
.Lwend16:
  adrp x0, i
  add  x0, x0, :lo12:i
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  bl inc
  add sp, sp, #16
  sub x0, x29, #16
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #0
  sxtw x0, w0
  mov x9, #8
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x0, i
  add  x0, x0, :lo12:i
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  add x16, sp, #16
  ldr x1, [x16]
  bl add
  add sp, sp, #32
  adrp x0, i
  add  x0, x0, :lo12:i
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
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x0, x29, #16
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #0
  sxtw x0, w0
  mov x9, #8
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #1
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
  cbz w0, .Lelse17
  b .Lwend14
.Lelse17:
  b .Lwcond13
.Lwend14:
  mov w0, #10
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  mov w0, #0
  b .Lret_main_12
  mov w0, #0
.Lret_main_12:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size main, .-main
