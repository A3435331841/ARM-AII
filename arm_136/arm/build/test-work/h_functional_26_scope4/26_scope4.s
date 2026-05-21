  .arch armv8-a
  .file "program.sy"


  .bss
  .global a
  .align 2
a:
  .zero 4

  .bss
  .global sum
  .align 2
sum:
  .zero 4

  .data
  .global count
  .align 2
count:
  .word 0

  .text

  .global getA
  .type getA, %function
getA:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  adrp x9, count
  add  x9, x9, :lo12:count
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
  adrp x2, count
  add  x2, x2, :lo12:count
  mov x16, x2
  str w1, [x16]
  adrp x9, count
  add  x9, x9, :lo12:count
  mov x16, x9
  ldr w0, [x16]
  b .Lret_getA_0
  mov w0, #0
.Lret_getA_0:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size getA, .-getA

  .global f1
  .type f1, %function
f1:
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
  sub x16, x29, #4
  ldr w0, [x16]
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
  bl getA
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #4
  str w1, [x16]
  adrp x9, sum
  add  x9, x9, :lo12:sum
  mov x16, x9
  ldr w0, [x16]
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
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, sum
  add  x2, x2, :lo12:sum
  mov x16, x2
  str w1, [x16]
  mov w0, #1
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse2
  bl getA
  sub x16, x29, #8
  str w0, [x16]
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
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, sum
  add  x2, x2, :lo12:sum
  mov x16, x2
  str w1, [x16]
.Lelse2:
  adrp x9, sum
  add  x9, x9, :lo12:sum
  mov x16, x9
  ldr w0, [x16]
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
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, sum
  add  x2, x2, :lo12:sum
  mov x16, x2
  str w1, [x16]
  adrp x9, sum
  add  x9, x9, :lo12:sum
  mov x16, x9
  ldr w0, [x16]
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
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, sum
  add  x2, x2, :lo12:sum
  mov x16, x2
  str w1, [x16]
.Lret_f1_1:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size f1, .-f1

  .global f2
  .type f2, %function
f2:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  adrp x9, sum
  add  x9, x9, :lo12:sum
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a
  add  x9, x9, :lo12:a
  mov x16, x9
  ldr w0, [x16]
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
  bl getA
  sub x16, x29, #4
  str w0, [x16]
  adrp x9, sum
  add  x9, x9, :lo12:sum
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a
  add  x9, x9, :lo12:a
  mov x16, x9
  ldr w0, [x16]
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
.Lret_f2_4:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size f2, .-f2

  .global f3
  .type f3, %function
f3:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  bl getA
  sub x16, x29, #4
  str w0, [x16]
  adrp x9, sum
  add  x9, x9, :lo12:sum
  mov x16, x9
  ldr w0, [x16]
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
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, sum
  add  x2, x2, :lo12:sum
  mov x16, x2
  str w1, [x16]
  bl getA
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #4
  str w1, [x16]
  adrp x9, sum
  add  x9, x9, :lo12:sum
  mov x16, x9
  ldr w0, [x16]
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
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, sum
  add  x2, x2, :lo12:sum
  mov x16, x2
  str w1, [x16]
  bl getA
  sub x16, x29, #8
  str w0, [x16]
  adrp x9, sum
  add  x9, x9, :lo12:sum
  mov x16, x9
  ldr w0, [x16]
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
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, sum
  add  x2, x2, :lo12:sum
  mov x16, x2
  str w1, [x16]
.Lret_f3_5:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size f3, .-f3

  .global main
  .type main, %function
main:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #32
  mov w0, #0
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
  bl getA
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
  adrp x9, sum
  add  x9, x9, :lo12:sum
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a
  add  x9, x9, :lo12:a
  mov x16, x9
  ldr w0, [x16]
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
  bl getA
  sub x16, x29, #4
  str w0, [x16]
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl f1
  add sp, sp, #16
  bl f2
  bl f3
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl f1
  add sp, sp, #16
  bl f2
  bl f3
  bl getA
  sub x16, x29, #8
  str w0, [x16]
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl f1
  add sp, sp, #16
  bl f2
  bl f3
  bl getA
  sub x16, x29, #12
  str w0, [x16]
  bl getA
  sub x16, x29, #16
  str w0, [x16]
  sub x16, x29, #16
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl f1
  add sp, sp, #16
  bl f2
  bl f3
  bl getA
  sub x16, x29, #20
  str w0, [x16]
  sub x16, x29, #20
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl f1
  add sp, sp, #16
  bl f2
  bl f3
  bl getA
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #20
  str w1, [x16]
  sub x16, x29, #20
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl f1
  add sp, sp, #16
  bl f2
  bl f3
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl f1
  add sp, sp, #16
  bl f2
  bl f3
.Lwcond7:
  mov w0, #1
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend8
.Lwcond9:
  mov w0, #1
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend10
  mov w0, #0
  sub x16, x29, #24
  str w0, [x16]
.Lwcond11:
  sub x16, x29, #24
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #3
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend12
.Lwcond13:
  mov w0, #1
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend14
  mov w0, #1
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse15
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl f1
  add sp, sp, #16
  bl f2
  bl f3
  b .Lwend14
.Lelse15:
  bl getA
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #4
  str w1, [x16]
  b .Lwcond13
.Lwend14:
  sub x16, x29, #24
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse17
  bl getA
  sub x16, x29, #28
  str w0, [x16]
  sub x16, x29, #28
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl f1
  add sp, sp, #16
  bl f2
  bl f3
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
  b .Lwcond11
  b .Lend_if18
.Lelse17:
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl f1
  add sp, sp, #16
  bl f2
  bl f3
.Lend_if18:
  bl getA
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #4
  str w1, [x16]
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
  b .Lwcond11
.Lwend12:
  b .Lwend10
  b .Lwend10
  b .Lwcond9
.Lwend10:
  b .Lwend8
  b .Lwcond7
.Lwend8:
  adrp x9, sum
  add  x9, x9, :lo12:sum
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putint
  add sp, sp, #16
  mov w0, #0
  b .Lret_main_6
  mov w0, #0
.Lret_main_6:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size main, .-main
