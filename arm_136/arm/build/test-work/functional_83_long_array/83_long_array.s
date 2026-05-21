  .arch armv8-a
  .file "program.sy"


  .text

  .global long_array
  .type long_array, %function
long_array:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  ldr x16, =120032
  sub sp, sp, x16
  sub x16, x29, #4
  str w0, [x16]
  mov w0, #0
  ldr x17, =120008
  sub x16, x29, x17
  str w0, [x16]
.Lwcond1:
  ldr x17, =120008
  sub x16, x29, x17
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #10000
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend2
  ldr x17, =120008
  sub x16, x29, x17
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  ldr x17, =120008
  sub x16, x29, x17
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  mul w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #10
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sdiv w2, w1, w0
  msub w0, w2, w0, w1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x17, #40004
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  ldr x17, =120008
  sub x16, x29, x17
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
  ldr x17, =120008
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
  ldr x17, =120008
  sub x16, x29, x17
  str w1, [x16]
  b .Lwcond1
.Lwend2:
  mov w0, #0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  ldr x17, =120008
  sub x16, x29, x17
  str w1, [x16]
.Lwcond3:
  ldr x17, =120008
  sub x16, x29, x17
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #10000
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend4
  mov x17, #40004
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  ldr x17, =120008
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
  mov x17, #40004
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  ldr x17, =120008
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
  mul w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #10
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sdiv w2, w1, w0
  msub w0, w2, w0, w1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  ldr x17, =80004
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  ldr x17, =120008
  sub x16, x29, x17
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
  ldr x17, =120008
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
  ldr x17, =120008
  sub x16, x29, x17
  str w1, [x16]
  b .Lwcond3
.Lwend4:
  mov w0, #0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  ldr x17, =120008
  sub x16, x29, x17
  str w1, [x16]
.Lwcond5:
  ldr x17, =120008
  sub x16, x29, x17
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #10000
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend6
  ldr x17, =80004
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  ldr x17, =120008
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
  ldr x17, =80004
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  ldr x17, =120008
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
  mul w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #100
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sdiv w2, w1, w0
  msub w0, w2, w0, w1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x17, #40004
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  ldr x17, =120008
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
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  ldr x17, =120004
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  ldr x17, =120008
  sub x16, x29, x17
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
  ldr x17, =120008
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
  ldr x17, =120008
  sub x16, x29, x17
  str w1, [x16]
  b .Lwcond5
.Lwend6:
  mov w0, #0
  ldr x17, =120012
  sub x16, x29, x17
  str w0, [x16]
  mov w0, #0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  ldr x17, =120008
  sub x16, x29, x17
  str w1, [x16]
.Lwcond7:
  ldr x17, =120008
  sub x16, x29, x17
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #10000
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend8
  ldr x17, =120008
  sub x16, x29, x17
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #10
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse9
  ldr x17, =120012
  sub x16, x29, x17
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  ldr x17, =120004
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  ldr x17, =120008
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
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1333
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
  ldr x17, =120012
  sub x16, x29, x17
  str w1, [x16]
  ldr x17, =120012
  sub x16, x29, x17
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putint
  add sp, sp, #16
  b .Lend_if10
.Lelse9:
  ldr x17, =120008
  sub x16, x29, x17
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #20
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse11
  mov w0, #10000
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #2
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sdiv w0, w1, w0
  ldr x17, =120016
  sub x16, x29, x17
  str w0, [x16]
.Lwcond13:
  ldr x17, =120016
  sub x16, x29, x17
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #10000
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend14
  ldr x17, =120012
  sub x16, x29, x17
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  ldr x17, =120004
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  ldr x17, =120008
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
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x17, #40004
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  ldr x17, =120016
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
  sub w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  ldr x17, =120012
  sub x16, x29, x17
  str w1, [x16]
  ldr x17, =120016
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
  ldr x17, =120016
  sub x16, x29, x17
  str w1, [x16]
  b .Lwcond13
.Lwend14:
  ldr x17, =120012
  sub x16, x29, x17
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putint
  add sp, sp, #16
  b .Lend_if12
.Lelse11:
  ldr x17, =120008
  sub x16, x29, x17
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #30
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse15
  mov w0, #10000
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #2
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sdiv w0, w1, w0
  ldr x17, =120020
  sub x16, x29, x17
  str w0, [x16]
.Lwcond17:
  ldr x17, =120020
  sub x16, x29, x17
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #10000
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend18
  ldr x17, =120020
  sub x16, x29, x17
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #2233
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, gt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse19
  ldr x17, =120012
  sub x16, x29, x17
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  ldr x17, =80004
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  ldr x17, =120008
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
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x17, #40004
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  ldr x17, =120020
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
  sub w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  ldr x17, =120012
  sub x16, x29, x17
  str w1, [x16]
  ldr x17, =120020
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
  ldr x17, =120020
  sub x16, x29, x17
  str w1, [x16]
  b .Lend_if20
.Lelse19:
  ldr x17, =120012
  sub x16, x29, x17
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x17, #40004
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  ldr x17, =120008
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
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  ldr x17, =120004
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  ldr x17, =120020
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
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #13333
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
  ldr x17, =120012
  sub x16, x29, x17
  str w1, [x16]
  ldr x17, =120020
  sub x16, x29, x17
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
  ldr x17, =120020
  sub x16, x29, x17
  str w1, [x16]
.Lend_if20:
  b .Lwcond17
.Lwend18:
  ldr x17, =120012
  sub x16, x29, x17
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putint
  add sp, sp, #16
  b .Lend_if16
.Lelse15:
  ldr x17, =120012
  sub x16, x29, x17
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  ldr x17, =120004
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  ldr x17, =120008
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
  sub x16, x29, #4
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  mul w0, w1, w0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  ldr w0, =99988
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
  ldr x17, =120012
  sub x16, x29, x17
  str w1, [x16]
.Lend_if16:
.Lend_if12:
.Lend_if10:
  ldr x17, =120008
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
  ldr x17, =120008
  sub x16, x29, x17
  str w1, [x16]
  b .Lwcond7
.Lwend8:
  ldr x17, =120012
  sub x16, x29, x17
  ldr w0, [x16]
  b .Lret_long_array_0
  mov w0, #0
.Lret_long_array_0:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size long_array, .-long_array

  .global main
  .type main, %function
main:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  mov w0, #9
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl long_array
  add sp, sp, #16
  b .Lret_main_21
  mov w0, #0
.Lret_main_21:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size main, .-main
