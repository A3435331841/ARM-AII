  .arch armv8-a
  .file "program.sy"


  .text

  .global main
  .type main, %function
main:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #560
  sub x9, x29, #100
  mov x10, #80
  add x10, x9, x10
.Lzero_1:
  str wzr, [x9], #4
  cmp x9, x10
  b.lt .Lzero_1
  mov w0, #1
  sub x16, x29, #100
  str w0, [x16]
  mov w0, #2
  sub x16, x29, #96
  str w0, [x16]
  mov w0, #3
  sub x16, x29, #92
  str w0, [x16]
  mov w0, #4
  sub x16, x29, #88
  str w0, [x16]
  mov w0, #5
  sub x16, x29, #84
  str w0, [x16]
  mov w0, #6
  sub x16, x29, #80
  str w0, [x16]
  mov w0, #7
  sub x16, x29, #76
  str w0, [x16]
  mov w0, #8
  sub x16, x29, #72
  str w0, [x16]
  mov w0, #9
  sub x16, x29, #68
  str w0, [x16]
  mov w0, #0
  sub x16, x29, #64
  str w0, [x16]
  mov w0, #1
  sub x16, x29, #60
  str w0, [x16]
  mov w0, #2
  sub x16, x29, #56
  str w0, [x16]
  mov w0, #3
  sub x16, x29, #52
  str w0, [x16]
  mov w0, #4
  sub x16, x29, #48
  str w0, [x16]
  mov w0, #5
  sub x16, x29, #44
  str w0, [x16]
  mov w0, #6
  sub x16, x29, #40
  str w0, [x16]
  mov w0, #7
  sub x16, x29, #36
  str w0, [x16]
  mov w0, #8
  sub x16, x29, #32
  str w0, [x16]
  mov w0, #9
  sub x16, x29, #28
  str w0, [x16]
  mov w0, #0
  sub x16, x29, #24
  str w0, [x16]
  sub x9, x29, #180
  mov x10, #80
  add x10, x9, x10
.Lzero_2:
  str wzr, [x9], #4
  cmp x9, x10
  b.lt .Lzero_2
  mov w0, #2
  sub x16, x29, #180
  str w0, [x16]
  mov w0, #3
  sub x16, x29, #176
  str w0, [x16]
  mov w0, #4
  sub x16, x29, #172
  str w0, [x16]
  mov w0, #2
  sub x16, x29, #168
  str w0, [x16]
  mov w0, #5
  sub x16, x29, #164
  str w0, [x16]
  mov w0, #7
  sub x16, x29, #160
  str w0, [x16]
  mov w0, #9
  sub x16, x29, #156
  str w0, [x16]
  mov w0, #9
  sub x16, x29, #152
  str w0, [x16]
  mov w0, #0
  sub x16, x29, #148
  str w0, [x16]
  mov w0, #1
  sub x16, x29, #144
  str w0, [x16]
  mov w0, #9
  sub x16, x29, #140
  str w0, [x16]
  mov w0, #8
  sub x16, x29, #136
  str w0, [x16]
  mov w0, #7
  sub x16, x29, #132
  str w0, [x16]
  mov w0, #6
  sub x16, x29, #128
  str w0, [x16]
  mov w0, #4
  sub x16, x29, #124
  str w0, [x16]
  mov w0, #3
  sub x16, x29, #120
  str w0, [x16]
  mov w0, #2
  sub x16, x29, #116
  str w0, [x16]
  mov w0, #1
  sub x16, x29, #112
  str w0, [x16]
  mov w0, #2
  sub x16, x29, #108
  str w0, [x16]
  mov w0, #2
  sub x16, x29, #104
  str w0, [x16]
  mov w0, #20
  sub x16, x29, #184
  str w0, [x16]
  mov w0, #20
  sub x16, x29, #188
  str w0, [x16]
  sub x9, x29, #548
  mov x10, #160
  add x10, x9, x10
.Lzero_3:
  str wzr, [x9], #4
  cmp x9, x10
  b.lt .Lzero_3
  mov w0, #0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #4
  str w1, [x16]
.Lwcond4:
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #184
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend5
  sub x0, x29, #100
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
  sub x0, x29, #288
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
  b .Lwcond4
.Lwend5:
  mov w0, #0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #4
  str w1, [x16]
.Lwcond6:
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #188
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend7
  sub x0, x29, #180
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
  sub x0, x29, #388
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
  b .Lwcond6
.Lwend7:
  sub x16, x29, #184
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #188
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
  sub x16, x29, #16
  str w1, [x16]
  mov w0, #0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #4
  str w1, [x16]
.Lwcond8:
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #16
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, le
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend9
  mov w0, #0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x0, x29, #548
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
  b .Lwcond8
.Lwend9:
  mov w0, #0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #20
  str w1, [x16]
  sub x16, x29, #188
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
  sub x16, x29, #4
  str w1, [x16]
.Lwcond10:
  sub x16, x29, #4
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
  cset w0, gt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend11
  sub x0, x29, #388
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
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #12
  str w1, [x16]
  sub x16, x29, #184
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
.Lwcond12:
  sub x16, x29, #8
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
  cset w0, gt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend13
  sub x0, x29, #548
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
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #12
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x0, x29, #288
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
  mov w0, #10
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ge
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse14
  sub x16, x29, #20
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x0, x29, #548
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
  sub x0, x29, #548
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #16
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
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
  sub x16, x29, #20
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #10
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sdiv w0, w1, w0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x0, x29, #548
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #16
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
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
  b .Lend_if15
.Lelse14:
  sub x16, x29, #20
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x0, x29, #548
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
.Lend_if15:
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
  sub x16, x29, #16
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
  sub x16, x29, #16
  str w1, [x16]
  b .Lwcond12
.Lwend13:
  sub x16, x29, #16
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #184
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
  sub x16, x29, #16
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
  sub w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #4
  str w1, [x16]
  b .Lwcond10
.Lwend11:
  sub x0, x29, #548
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
  mov w0, #0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ne
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse16
  sub x0, x29, #548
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
.Lelse16:
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #4
  str w1, [x16]
.Lwcond18:
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #184
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #188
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
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, le
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend19
  sub x0, x29, #548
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
  mov x16, sp
  ldr w0, [x16]
  bl putint
  add sp, sp, #16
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
  mov w0, #0
  b .Lret_main_0
  mov w0, #0
.Lret_main_0:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size main, .-main
