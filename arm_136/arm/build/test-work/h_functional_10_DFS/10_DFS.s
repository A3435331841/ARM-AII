  .arch armv8-a
  .file "program.sy"


  .bss
  .global n
  .align 2
n:
  .zero 4

  .bss
  .global m
  .align 2
m:
  .zero 4

  .bss
  .global to
  .align 2
to:
  .zero 20020

  .bss
  .global next
  .align 2
next:
  .zero 20020

  .bss
  .global head
  .align 2
head:
  .zero 4020

  .data
  .global cnt
  .align 2
cnt:
  .word 0

  .bss
  .global vis
  .align 2
vis:
  .zero 4020

  .text

  .global quick_read
  .type quick_read, %function
quick_read:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  bl getch
  sub x16, x29, #4
  str w0, [x16]
  mov w0, #0
  sub x16, x29, #8
  str w0, [x16]
  mov w0, #0
  sub x16, x29, #12
  str w0, [x16]
.Lwcond1:
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #48
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t3
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #57
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, gt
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
  cbz w0, .Lwend2
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #45
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse5
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #12
  str w1, [x16]
.Lelse5:
  bl getch
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #4
  str w1, [x16]
  b .Lwcond1
.Lwend2:
.Lwcond7:
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #48
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ge
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f9
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #57
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, le
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f9
  mov w0, #1
  b .Land_e10
.Land_f9:
  mov w0, #0
.Land_e10:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend8
  sub x16, x29, #8
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #10
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  mul w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #4
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #48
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
  sub x16, x29, #8
  str w1, [x16]
  bl getch
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #4
  str w1, [x16]
  b .Lwcond7
.Lwend8:
  sub x16, x29, #12
  ldr w0, [x16]
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse11
  sub x16, x29, #8
  ldr w0, [x16]
  neg w0, w0
  b .Lret_quick_read_0
  b .Lend_if12
.Lelse11:
  sub x16, x29, #8
  ldr w0, [x16]
  b .Lret_quick_read_0
.Lend_if12:
  mov w0, #0
.Lret_quick_read_0:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size quick_read, .-quick_read

  .global add_edge
  .type add_edge, %function
add_edge:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str w0, [x16]
  sub x16, x29, #8
  str w1, [x16]
  sub x16, x29, #8
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x0, to
  add  x0, x0, :lo12:to
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, cnt
  add  x9, x9, :lo12:cnt
  mov x16, x9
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
  adrp x0, head
  add  x0, x0, :lo12:head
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
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x0, next
  add  x0, x0, :lo12:next
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, cnt
  add  x9, x9, :lo12:cnt
  mov x16, x9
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
  adrp x9, cnt
  add  x9, x9, :lo12:cnt
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x0, head
  add  x0, x0, :lo12:head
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
  adrp x9, cnt
  add  x9, x9, :lo12:cnt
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
  adrp x2, cnt
  add  x2, x2, :lo12:cnt
  mov x16, x2
  str w1, [x16]
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x0, to
  add  x0, x0, :lo12:to
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, cnt
  add  x9, x9, :lo12:cnt
  mov x16, x9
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
  adrp x0, head
  add  x0, x0, :lo12:head
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #8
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
  adrp x0, next
  add  x0, x0, :lo12:next
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, cnt
  add  x9, x9, :lo12:cnt
  mov x16, x9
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
  adrp x9, cnt
  add  x9, x9, :lo12:cnt
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x0, head
  add  x0, x0, :lo12:head
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #8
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
  adrp x9, cnt
  add  x9, x9, :lo12:cnt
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
  adrp x2, cnt
  add  x2, x2, :lo12:cnt
  mov x16, x2
  str w1, [x16]
.Lret_add_edge_13:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size add_edge, .-add_edge

  .global init
  .type init, %function
init:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  mov w0, #0
  sub x16, x29, #4
  str w0, [x16]
.Lwcond15:
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1005
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend16
  mov w0, #1
  neg w0, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x0, head
  add  x0, x0, :lo12:head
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
  b .Lwcond15
.Lwend16:
.Lret_init_14:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size init, .-init

  .global clear
  .type clear, %function
clear:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  mov w0, #1
  sub x16, x29, #4
  str w0, [x16]
.Lwcond18:
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, n
  add  x9, x9, :lo12:n
  mov x16, x9
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, le
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend19
  mov w0, #0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x0, vis
  add  x0, x0, :lo12:vis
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
  b .Lwcond18
.Lwend19:
.Lret_clear_17:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size clear, .-clear

  .global same
  .type same, %function
same:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str w0, [x16]
  sub x16, x29, #8
  str w1, [x16]
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x0, vis
  add  x0, x0, :lo12:vis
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
  sub x16, x29, #8
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse21
  mov w0, #1
  b .Lret_same_20
.Lelse21:
  adrp x0, head
  add  x0, x0, :lo12:head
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
  sub x16, x29, #12
  str w0, [x16]
.Lwcond23:
  sub x16, x29, #12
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
  cset w0, ne
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend24
  adrp x0, to
  add  x0, x0, :lo12:to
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
  sub x16, x29, #16
  str w0, [x16]
  adrp x0, vis
  add  x0, x0, :lo12:vis
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #16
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
  cbz w0, .Land_f27
  sub x16, x29, #8
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #16
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl same
  add sp, sp, #32
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f27
  mov w0, #1
  b .Land_e28
.Land_f27:
  mov w0, #0
.Land_e28:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse25
  mov w0, #1
  b .Lret_same_20
.Lelse25:
  adrp x0, next
  add  x0, x0, :lo12:next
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
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #12
  str w1, [x16]
  b .Lwcond23
.Lwend24:
  mov w0, #0
  b .Lret_same_20
  mov w0, #0
.Lret_same_20:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size same, .-same

  .global main
  .type main, %function
main:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #32
  bl quick_read
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, n
  add  x2, x2, :lo12:n
  mov x16, x2
  str w1, [x16]
  bl quick_read
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, m
  add  x2, x2, :lo12:m
  mov x16, x2
  str w1, [x16]
  bl init
.Lwcond30:
  adrp x9, m
  add  x9, x9, :lo12:m
  mov x16, x9
  ldr w0, [x16]
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend31
  bl getch
  sub x16, x29, #4
  str w0, [x16]
.Lwcond32:
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #81
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ne
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f34
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #85
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ne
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
  bl getch
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #4
  str w1, [x16]
  b .Lwcond32
.Lwend33:
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #81
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse36
  bl quick_read
  sub x16, x29, #8
  str w0, [x16]
  bl quick_read
  sub x16, x29, #12
  str w0, [x16]
  bl clear
  sub x16, x29, #12
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #8
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl same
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
  b .Lend_if37
.Lelse36:
  bl quick_read
  sub x16, x29, #16
  str w0, [x16]
  bl quick_read
  sub x16, x29, #20
  str w0, [x16]
  sub x16, x29, #20
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #16
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl add_edge
  add sp, sp, #32
.Lend_if37:
  adrp x9, m
  add  x9, x9, :lo12:m
  mov x16, x9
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
  adrp x2, m
  add  x2, x2, :lo12:m
  mov x16, x2
  str w1, [x16]
  b .Lwcond30
.Lwend31:
  mov w0, #0
  b .Lret_main_29
  mov w0, #0
.Lret_main_29:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size main, .-main
