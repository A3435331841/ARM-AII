  .arch armv8-a
  .file "program.sy"


  .bss
  .global ints
  .align 2
ints:
  .zero 40000

  .bss
  .global intt
  .align 2
intt:
  .zero 4

  .bss
  .global chas
  .align 2
chas:
  .zero 40000

  .bss
  .global chat
  .align 2
chat:
  .zero 4

  .data
  .global i
  .align 2
i:
  .word 0

  .data
  .global ii
  .align 2
ii:
  .word 1

  .bss
  .global c
  .align 2
c:
  .zero 4

  .bss
  .global get
  .align 2
get:
  .zero 40000

  .bss
  .global get2
  .align 2
get2:
  .zero 40000

  .text

  .global isdigit
  .type isdigit, %function
isdigit:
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
  mov w0, #48
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ge
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f3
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
  b .Lret_isdigit_0
.Lelse1:
  mov w0, #0
  b .Lret_isdigit_0
  mov w0, #0
.Lret_isdigit_0:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size isdigit, .-isdigit

  .global power
  .type power, %function
power:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str w0, [x16]
  sub x16, x29, #8
  str w1, [x16]
  mov w0, #1
  sub x16, x29, #12
  str w0, [x16]
.Lwcond6:
  sub x16, x29, #8
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ne
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend7
  sub x16, x29, #12
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #4
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  mul w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #12
  str w1, [x16]
  sub x16, x29, #8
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
  sub x16, x29, #8
  str w1, [x16]
  b .Lwcond6
.Lwend7:
  sub x16, x29, #12
  ldr w0, [x16]
  b .Lret_power_5
  mov w0, #0
.Lret_power_5:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size power, .-power

  .global getstr
  .type getstr, %function
getstr:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #8
  str x0, [x16]
  bl getch
  sub x16, x29, #12
  str w0, [x16]
  mov w0, #0
  sub x16, x29, #16
  str w0, [x16]
.Lwcond9:
  sub x16, x29, #12
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #13
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ne
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f11
  sub x16, x29, #12
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #10
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ne
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f11
  mov w0, #1
  b .Land_e12
.Land_f11:
  mov w0, #0
.Land_e12:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend10
  sub x16, x29, #12
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #8
  ldr x0, [x16]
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
  mov x2, x0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  mov x16, x2
  str w1, [x16]
  sub x16, x29, #16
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
  sub x16, x29, #16
  str w1, [x16]
  bl getch
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #12
  str w1, [x16]
  b .Lwcond9
.Lwend10:
  sub x16, x29, #16
  ldr w0, [x16]
  b .Lret_getstr_8
  mov w0, #0
.Lret_getstr_8:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size getstr, .-getstr

  .global intpush
  .type intpush, %function
intpush:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str w0, [x16]
  adrp x9, intt
  add  x9, x9, :lo12:intt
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
  adrp x2, intt
  add  x2, x2, :lo12:intt
  mov x16, x2
  str w1, [x16]
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x0, ints
  add  x0, x0, :lo12:ints
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, intt
  add  x9, x9, :lo12:intt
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
.Lret_intpush_13:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size intpush, .-intpush

  .global chapush
  .type chapush, %function
chapush:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str w0, [x16]
  adrp x9, chat
  add  x9, x9, :lo12:chat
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
  adrp x2, chat
  add  x2, x2, :lo12:chat
  mov x16, x2
  str w1, [x16]
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x0, chas
  add  x0, x0, :lo12:chas
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, chat
  add  x9, x9, :lo12:chat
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
.Lret_chapush_14:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size chapush, .-chapush

  .global intpop
  .type intpop, %function
intpop:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  adrp x9, intt
  add  x9, x9, :lo12:intt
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
  adrp x2, intt
  add  x2, x2, :lo12:intt
  mov x16, x2
  str w1, [x16]
  adrp x0, ints
  add  x0, x0, :lo12:ints
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, intt
  add  x9, x9, :lo12:intt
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
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr w0, [x16]
  b .Lret_intpop_15
  mov w0, #0
.Lret_intpop_15:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size intpop, .-intpop

  .global chapop
  .type chapop, %function
chapop:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  adrp x9, chat
  add  x9, x9, :lo12:chat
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
  adrp x2, chat
  add  x2, x2, :lo12:chat
  mov x16, x2
  str w1, [x16]
  adrp x0, chas
  add  x0, x0, :lo12:chas
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, chat
  add  x9, x9, :lo12:chat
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
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr w0, [x16]
  b .Lret_chapop_16
  mov w0, #0
.Lret_chapop_16:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size chapop, .-chapop

  .global intadd
  .type intadd, %function
intadd:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str w0, [x16]
  adrp x0, ints
  add  x0, x0, :lo12:ints
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, intt
  add  x9, x9, :lo12:intt
  mov x16, x9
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
  mul w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x0, ints
  add  x0, x0, :lo12:ints
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, intt
  add  x9, x9, :lo12:intt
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
  adrp x0, ints
  add  x0, x0, :lo12:ints
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, intt
  add  x9, x9, :lo12:intt
  mov x16, x9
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
  sub x16, x29, #4
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x0, ints
  add  x0, x0, :lo12:ints
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, intt
  add  x9, x9, :lo12:intt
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
.Lret_intadd_17:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size intadd, .-intadd

  .global find
  .type find, %function
find:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  bl chapop
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, c
  add  x2, x2, :lo12:c
  mov x16, x2
  str w1, [x16]
  mov w0, #32
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x0, get2
  add  x0, x0, :lo12:get2
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, ii
  add  x9, x9, :lo12:ii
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
  adrp x9, c
  add  x9, x9, :lo12:c
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x0, get2
  add  x0, x0, :lo12:get2
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, ii
  add  x9, x9, :lo12:ii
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
  adrp x9, ii
  add  x9, x9, :lo12:ii
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #2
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
  adrp x2, ii
  add  x2, x2, :lo12:ii
  mov x16, x2
  str w1, [x16]
  adrp x9, chat
  add  x9, x9, :lo12:chat
  mov x16, x9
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
  cbz w0, .Lelse19
  mov w0, #0
  b .Lret_find_18
.Lelse19:
  mov w0, #1
  b .Lret_find_18
  mov w0, #0
.Lret_find_18:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size find, .-find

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
  adrp x2, intt
  add  x2, x2, :lo12:intt
  mov x16, x2
  str w1, [x16]
  mov w0, #0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, chat
  add  x2, x2, :lo12:chat
  mov x16, x2
  str w1, [x16]
  adrp x0, get
  add  x0, x0, :lo12:get
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  bl getstr
  add sp, sp, #16
  sub x16, x29, #4
  str w0, [x16]
.Lwcond22:
  adrp x9, i
  add  x9, x9, :lo12:i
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
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend23
  adrp x0, get
  add  x0, x0, :lo12:get
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, i
  add  x9, x9, :lo12:i
  mov x16, x9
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
  ldr w0, [x16]
  bl isdigit
  add sp, sp, #16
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
  cbz w0, .Lelse24
  adrp x0, get
  add  x0, x0, :lo12:get
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, i
  add  x9, x9, :lo12:i
  mov x16, x9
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
  adrp x0, get2
  add  x0, x0, :lo12:get2
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, ii
  add  x9, x9, :lo12:ii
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
  adrp x9, ii
  add  x9, x9, :lo12:ii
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
  adrp x2, ii
  add  x2, x2, :lo12:ii
  mov x16, x2
  str w1, [x16]
  b .Lend_if25
.Lelse24:
  adrp x0, get
  add  x0, x0, :lo12:get
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, i
  add  x9, x9, :lo12:i
  mov x16, x9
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
  mov w0, #40
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse26
  mov w0, #40
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl chapush
  add sp, sp, #16
.Lelse26:
  adrp x0, get
  add  x0, x0, :lo12:get
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, i
  add  x9, x9, :lo12:i
  mov x16, x9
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
  mov w0, #94
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse28
  mov w0, #94
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl chapush
  add sp, sp, #16
.Lelse28:
  adrp x0, get
  add  x0, x0, :lo12:get
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, i
  add  x9, x9, :lo12:i
  mov x16, x9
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
  mov w0, #41
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse30
  bl chapop
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, c
  add  x2, x2, :lo12:c
  mov x16, x2
  str w1, [x16]
.Lwcond32:
  adrp x9, c
  add  x9, x9, :lo12:c
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #40
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ne
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend33
  mov w0, #32
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x0, get2
  add  x0, x0, :lo12:get2
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, ii
  add  x9, x9, :lo12:ii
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
  adrp x9, c
  add  x9, x9, :lo12:c
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x0, get2
  add  x0, x0, :lo12:get2
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, ii
  add  x9, x9, :lo12:ii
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
  adrp x9, ii
  add  x9, x9, :lo12:ii
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #2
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
  adrp x2, ii
  add  x2, x2, :lo12:ii
  mov x16, x2
  str w1, [x16]
  bl chapop
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, c
  add  x2, x2, :lo12:c
  mov x16, x2
  str w1, [x16]
  b .Lwcond32
.Lwend33:
.Lelse30:
  adrp x0, get
  add  x0, x0, :lo12:get
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, i
  add  x9, x9, :lo12:i
  mov x16, x9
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
  mov w0, #43
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse34
.Lwcond36:
  adrp x0, chas
  add  x0, x0, :lo12:chas
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, chat
  add  x9, x9, :lo12:chat
  mov x16, x9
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
  mov w0, #43
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t46
  adrp x0, chas
  add  x0, x0, :lo12:chas
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, chat
  add  x9, x9, :lo12:chat
  mov x16, x9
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
  mov w0, #45
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t46
  mov w0, #0
  b .Lor_e47
.Lor_t46:
  mov w0, #1
.Lor_e47:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t44
  adrp x0, chas
  add  x0, x0, :lo12:chas
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, chat
  add  x9, x9, :lo12:chat
  mov x16, x9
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
  mov w0, #42
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t44
  mov w0, #0
  b .Lor_e45
.Lor_t44:
  mov w0, #1
.Lor_e45:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t42
  adrp x0, chas
  add  x0, x0, :lo12:chas
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, chat
  add  x9, x9, :lo12:chat
  mov x16, x9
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
  mov w0, #47
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t42
  mov w0, #0
  b .Lor_e43
.Lor_t42:
  mov w0, #1
.Lor_e43:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t40
  adrp x0, chas
  add  x0, x0, :lo12:chas
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, chat
  add  x9, x9, :lo12:chat
  mov x16, x9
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
  mov w0, #37
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t40
  mov w0, #0
  b .Lor_e41
.Lor_t40:
  mov w0, #1
.Lor_e41:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t38
  adrp x0, chas
  add  x0, x0, :lo12:chas
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, chat
  add  x9, x9, :lo12:chat
  mov x16, x9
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
  mov w0, #94
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t38
  mov w0, #0
  b .Lor_e39
.Lor_t38:
  mov w0, #1
.Lor_e39:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend37
  bl find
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
  cbz w0, .Lelse48
  b .Lwend37
.Lelse48:
  b .Lwcond36
.Lwend37:
  mov w0, #43
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl chapush
  add sp, sp, #16
.Lelse34:
  adrp x0, get
  add  x0, x0, :lo12:get
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, i
  add  x9, x9, :lo12:i
  mov x16, x9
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
  mov w0, #45
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse50
.Lwcond52:
  adrp x0, chas
  add  x0, x0, :lo12:chas
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, chat
  add  x9, x9, :lo12:chat
  mov x16, x9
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
  mov w0, #43
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t62
  adrp x0, chas
  add  x0, x0, :lo12:chas
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, chat
  add  x9, x9, :lo12:chat
  mov x16, x9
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
  mov w0, #45
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t62
  mov w0, #0
  b .Lor_e63
.Lor_t62:
  mov w0, #1
.Lor_e63:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t60
  adrp x0, chas
  add  x0, x0, :lo12:chas
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, chat
  add  x9, x9, :lo12:chat
  mov x16, x9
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
  mov w0, #42
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t60
  mov w0, #0
  b .Lor_e61
.Lor_t60:
  mov w0, #1
.Lor_e61:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t58
  adrp x0, chas
  add  x0, x0, :lo12:chas
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, chat
  add  x9, x9, :lo12:chat
  mov x16, x9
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
  mov w0, #47
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t58
  mov w0, #0
  b .Lor_e59
.Lor_t58:
  mov w0, #1
.Lor_e59:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t56
  adrp x0, chas
  add  x0, x0, :lo12:chas
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, chat
  add  x9, x9, :lo12:chat
  mov x16, x9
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
  mov w0, #37
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t56
  mov w0, #0
  b .Lor_e57
.Lor_t56:
  mov w0, #1
.Lor_e57:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t54
  adrp x0, chas
  add  x0, x0, :lo12:chas
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, chat
  add  x9, x9, :lo12:chat
  mov x16, x9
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
  mov w0, #94
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t54
  mov w0, #0
  b .Lor_e55
.Lor_t54:
  mov w0, #1
.Lor_e55:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend53
  bl find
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
  cbz w0, .Lelse64
  b .Lwend53
.Lelse64:
  b .Lwcond52
.Lwend53:
  mov w0, #45
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl chapush
  add sp, sp, #16
.Lelse50:
  adrp x0, get
  add  x0, x0, :lo12:get
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, i
  add  x9, x9, :lo12:i
  mov x16, x9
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
  mov w0, #42
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse66
.Lwcond68:
  adrp x0, chas
  add  x0, x0, :lo12:chas
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, chat
  add  x9, x9, :lo12:chat
  mov x16, x9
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
  mov w0, #42
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t74
  adrp x0, chas
  add  x0, x0, :lo12:chas
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, chat
  add  x9, x9, :lo12:chat
  mov x16, x9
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
  mov w0, #47
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t74
  mov w0, #0
  b .Lor_e75
.Lor_t74:
  mov w0, #1
.Lor_e75:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t72
  adrp x0, chas
  add  x0, x0, :lo12:chas
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, chat
  add  x9, x9, :lo12:chat
  mov x16, x9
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
  mov w0, #37
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t72
  mov w0, #0
  b .Lor_e73
.Lor_t72:
  mov w0, #1
.Lor_e73:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t70
  adrp x0, chas
  add  x0, x0, :lo12:chas
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, chat
  add  x9, x9, :lo12:chat
  mov x16, x9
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
  mov w0, #94
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t70
  mov w0, #0
  b .Lor_e71
.Lor_t70:
  mov w0, #1
.Lor_e71:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend69
  bl find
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
  cbz w0, .Lelse76
  b .Lwend69
.Lelse76:
  b .Lwcond68
.Lwend69:
  mov w0, #42
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl chapush
  add sp, sp, #16
.Lelse66:
  adrp x0, get
  add  x0, x0, :lo12:get
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, i
  add  x9, x9, :lo12:i
  mov x16, x9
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
  mov w0, #47
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse78
.Lwcond80:
  adrp x0, chas
  add  x0, x0, :lo12:chas
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, chat
  add  x9, x9, :lo12:chat
  mov x16, x9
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
  mov w0, #42
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t86
  adrp x0, chas
  add  x0, x0, :lo12:chas
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, chat
  add  x9, x9, :lo12:chat
  mov x16, x9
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
  mov w0, #47
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t86
  mov w0, #0
  b .Lor_e87
.Lor_t86:
  mov w0, #1
.Lor_e87:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t84
  adrp x0, chas
  add  x0, x0, :lo12:chas
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, chat
  add  x9, x9, :lo12:chat
  mov x16, x9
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
  mov w0, #37
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t84
  mov w0, #0
  b .Lor_e85
.Lor_t84:
  mov w0, #1
.Lor_e85:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t82
  adrp x0, chas
  add  x0, x0, :lo12:chas
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, chat
  add  x9, x9, :lo12:chat
  mov x16, x9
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
  mov w0, #94
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t82
  mov w0, #0
  b .Lor_e83
.Lor_t82:
  mov w0, #1
.Lor_e83:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend81
  bl find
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
  cbz w0, .Lelse88
  b .Lwend81
.Lelse88:
  b .Lwcond80
.Lwend81:
  mov w0, #47
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl chapush
  add sp, sp, #16
.Lelse78:
  adrp x0, get
  add  x0, x0, :lo12:get
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, i
  add  x9, x9, :lo12:i
  mov x16, x9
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
  mov w0, #37
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse90
.Lwcond92:
  adrp x0, chas
  add  x0, x0, :lo12:chas
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, chat
  add  x9, x9, :lo12:chat
  mov x16, x9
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
  mov w0, #42
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t98
  adrp x0, chas
  add  x0, x0, :lo12:chas
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, chat
  add  x9, x9, :lo12:chat
  mov x16, x9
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
  mov w0, #47
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t98
  mov w0, #0
  b .Lor_e99
.Lor_t98:
  mov w0, #1
.Lor_e99:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t96
  adrp x0, chas
  add  x0, x0, :lo12:chas
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, chat
  add  x9, x9, :lo12:chat
  mov x16, x9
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
  mov w0, #37
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t96
  mov w0, #0
  b .Lor_e97
.Lor_t96:
  mov w0, #1
.Lor_e97:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t94
  adrp x0, chas
  add  x0, x0, :lo12:chas
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, chat
  add  x9, x9, :lo12:chat
  mov x16, x9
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
  mov w0, #94
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t94
  mov w0, #0
  b .Lor_e95
.Lor_t94:
  mov w0, #1
.Lor_e95:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend93
  bl find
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
  cbz w0, .Lelse100
  b .Lwend93
.Lelse100:
  b .Lwcond92
.Lwend93:
  mov w0, #37
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl chapush
  add sp, sp, #16
.Lelse90:
  mov w0, #32
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x0, get2
  add  x0, x0, :lo12:get2
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, ii
  add  x9, x9, :lo12:ii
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
  adrp x9, ii
  add  x9, x9, :lo12:ii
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
  adrp x2, ii
  add  x2, x2, :lo12:ii
  mov x16, x2
  str w1, [x16]
.Lend_if25:
  adrp x9, i
  add  x9, x9, :lo12:i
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
  adrp x2, i
  add  x2, x2, :lo12:i
  mov x16, x2
  str w1, [x16]
  b .Lwcond22
.Lwend23:
.Lwcond102:
  adrp x9, chat
  add  x9, x9, :lo12:chat
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, gt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend103
  bl chapop
  sub x16, x29, #8
  str w0, [x16]
  mov w0, #32
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x0, get2
  add  x0, x0, :lo12:get2
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, ii
  add  x9, x9, :lo12:ii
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
  sub x16, x29, #8
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x0, get2
  add  x0, x0, :lo12:get2
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, ii
  add  x9, x9, :lo12:ii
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
  adrp x9, ii
  add  x9, x9, :lo12:ii
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #2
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
  adrp x2, ii
  add  x2, x2, :lo12:ii
  mov x16, x2
  str w1, [x16]
  b .Lwcond102
.Lwend103:
  mov w0, #64
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x0, get2
  add  x0, x0, :lo12:get2
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, ii
  add  x9, x9, :lo12:ii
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
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, i
  add  x2, x2, :lo12:i
  mov x16, x2
  str w1, [x16]
.Lwcond104:
  adrp x0, get2
  add  x0, x0, :lo12:get2
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, i
  add  x9, x9, :lo12:i
  mov x16, x9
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
  mov w0, #64
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ne
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend105
  adrp x0, get2
  add  x0, x0, :lo12:get2
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, i
  add  x9, x9, :lo12:i
  mov x16, x9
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
  mov w0, #43
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t116
  adrp x0, get2
  add  x0, x0, :lo12:get2
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, i
  add  x9, x9, :lo12:i
  mov x16, x9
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
  mov w0, #45
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t116
  mov w0, #0
  b .Lor_e117
.Lor_t116:
  mov w0, #1
.Lor_e117:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t114
  adrp x0, get2
  add  x0, x0, :lo12:get2
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, i
  add  x9, x9, :lo12:i
  mov x16, x9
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
  mov w0, #42
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t114
  mov w0, #0
  b .Lor_e115
.Lor_t114:
  mov w0, #1
.Lor_e115:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t112
  adrp x0, get2
  add  x0, x0, :lo12:get2
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, i
  add  x9, x9, :lo12:i
  mov x16, x9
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
  mov w0, #47
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t112
  mov w0, #0
  b .Lor_e113
.Lor_t112:
  mov w0, #1
.Lor_e113:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t110
  adrp x0, get2
  add  x0, x0, :lo12:get2
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, i
  add  x9, x9, :lo12:i
  mov x16, x9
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
  mov w0, #37
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t110
  mov w0, #0
  b .Lor_e111
.Lor_t110:
  mov w0, #1
.Lor_e111:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t108
  adrp x0, get2
  add  x0, x0, :lo12:get2
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, i
  add  x9, x9, :lo12:i
  mov x16, x9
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
  mov w0, #94
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t108
  mov w0, #0
  b .Lor_e109
.Lor_t108:
  mov w0, #1
.Lor_e109:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse106
  bl intpop
  sub x16, x29, #12
  str w0, [x16]
  bl intpop
  sub x16, x29, #16
  str w0, [x16]
  mov w0, #0
  sub x16, x29, #20
  str w0, [x16]
  adrp x0, get2
  add  x0, x0, :lo12:get2
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, i
  add  x9, x9, :lo12:i
  mov x16, x9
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
  mov w0, #43
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse118
  sub x16, x29, #12
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #16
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
  sub x16, x29, #20
  str w1, [x16]
.Lelse118:
  adrp x0, get2
  add  x0, x0, :lo12:get2
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, i
  add  x9, x9, :lo12:i
  mov x16, x9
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
  mov w0, #45
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse120
  sub x16, x29, #16
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #12
  ldr w0, [x16]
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
  sub x16, x29, #20
  str w1, [x16]
.Lelse120:
  adrp x0, get2
  add  x0, x0, :lo12:get2
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, i
  add  x9, x9, :lo12:i
  mov x16, x9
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
  mov w0, #42
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse122
  sub x16, x29, #12
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #16
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  mul w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #20
  str w1, [x16]
.Lelse122:
  adrp x0, get2
  add  x0, x0, :lo12:get2
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, i
  add  x9, x9, :lo12:i
  mov x16, x9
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
  mov w0, #47
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse124
  sub x16, x29, #16
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #12
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sdiv w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #20
  str w1, [x16]
.Lelse124:
  adrp x0, get2
  add  x0, x0, :lo12:get2
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, i
  add  x9, x9, :lo12:i
  mov x16, x9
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
  mov w0, #37
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse126
  sub x16, x29, #16
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #12
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sdiv w2, w1, w0
  msub w0, w2, w0, w1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #20
  str w1, [x16]
.Lelse126:
  adrp x0, get2
  add  x0, x0, :lo12:get2
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, i
  add  x9, x9, :lo12:i
  mov x16, x9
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
  mov w0, #94
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse128
  sub x16, x29, #12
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
  bl power
  add sp, sp, #32
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #20
  str w1, [x16]
.Lelse128:
  sub x16, x29, #20
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl intpush
  add sp, sp, #16
  b .Lend_if107
.Lelse106:
  adrp x0, get2
  add  x0, x0, :lo12:get2
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, i
  add  x9, x9, :lo12:i
  mov x16, x9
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
  mov w0, #32
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ne
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse130
  adrp x0, get2
  add  x0, x0, :lo12:get2
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, i
  add  x9, x9, :lo12:i
  mov x16, x9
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
  mov w0, #48
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl intpush
  add sp, sp, #16
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, ii
  add  x2, x2, :lo12:ii
  mov x16, x2
  str w1, [x16]
.Lwcond132:
  adrp x0, get2
  add  x0, x0, :lo12:get2
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, i
  add  x9, x9, :lo12:i
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, ii
  add  x9, x9, :lo12:ii
  mov x16, x9
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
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
  mov w0, #32
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ne
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend133
  adrp x0, get2
  add  x0, x0, :lo12:get2
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, i
  add  x9, x9, :lo12:i
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, ii
  add  x9, x9, :lo12:ii
  mov x16, x9
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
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
  mov w0, #48
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl intadd
  add sp, sp, #16
  adrp x9, ii
  add  x9, x9, :lo12:ii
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
  adrp x2, ii
  add  x2, x2, :lo12:ii
  mov x16, x2
  str w1, [x16]
  b .Lwcond132
.Lwend133:
  adrp x9, i
  add  x9, x9, :lo12:i
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, ii
  add  x9, x9, :lo12:ii
  mov x16, x9
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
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
  adrp x2, i
  add  x2, x2, :lo12:i
  mov x16, x2
  str w1, [x16]
.Lelse130:
.Lend_if107:
  adrp x9, i
  add  x9, x9, :lo12:i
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
  adrp x2, i
  add  x2, x2, :lo12:i
  mov x16, x2
  str w1, [x16]
  b .Lwcond104
.Lwend105:
  adrp x0, ints
  add  x0, x0, :lo12:ints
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
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putint
  add sp, sp, #16
  mov w0, #0
  b .Lret_main_21
  mov w0, #0
.Lret_main_21:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size main, .-main
