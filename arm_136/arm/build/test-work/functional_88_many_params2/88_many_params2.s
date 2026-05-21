  .arch armv8-a
  .file "program.sy"


  .text

  .global func
  .type func, %function
func:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #64
  sub x16, x29, #4
  str w0, [x16]
  sub x16, x29, #16
  str x1, [x16]
  sub x16, x29, #20
  str w2, [x16]
  sub x16, x29, #32
  str x3, [x16]
  sub x16, x29, #36
  str w4, [x16]
  sub x16, x29, #40
  str w5, [x16]
  sub x16, x29, #48
  str x6, [x16]
  sub x16, x29, #52
  str w7, [x16]
  add x16, x29, #16
  ldr w9, [x16]
  sub x16, x29, #56
  str w9, [x16]
  mov w0, #0
  sub x16, x29, #60
  str w0, [x16]
.Lwcond1:
  sub x16, x29, #60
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
  cbz w0, .Lwend2
  sub x16, x29, #16
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #4
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #236
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #60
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
  sub x16, x29, #60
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
  sub x16, x29, #60
  str w1, [x16]
  b .Lwcond1
.Lwend2:
  mov w0, #10
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  sub x16, x29, #32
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
.Lwcond3:
  sub x16, x29, #56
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
  cbz w0, .Lwend4
  sub x16, x29, #52
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  ldr w0, =128875
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  mul w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #3724
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sdiv w2, w1, w0
  msub w0, w2, w0, w1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #48
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #56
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
  sub x16, x29, #56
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
  sub x16, x29, #56
  str w1, [x16]
  sub x16, x29, #52
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #7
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
  sub x16, x29, #52
  str w1, [x16]
  b .Lwcond3
.Lwend4:
  sub x16, x29, #36
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #40
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  b .Lret_func_0
  mov w0, #0
.Lret_func_0:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size func, .-func

  .global main
  .type main, %function
main:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  mov x16, #28864
  sub sp, sp, x16
  mov x17, #16348
  sub x9, x29, x17
  mov x10, #16348
  add x10, x9, x10
.Lzero_6:
  str wzr, [x9], #4
  cmp x9, x10
  b.lt .Lzero_6
  mov x17, #28856
  sub x9, x29, x17
  mov x10, #12508
  add x10, x9, x10
.Lzero_7:
  str wzr, [x9], #4
  cmp x9, x10
  b.lt .Lzero_7
  mov w0, #6
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x17, #16348
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #17
  sxtw x0, w0
  mov x9, #268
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
  mov x2, x0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  mov x16, x2
  str w1, [x16]
  mov w0, #7
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x17, #16348
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #17
  sxtw x0, w0
  mov x9, #268
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #3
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
  mov w0, #4
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x17, #16348
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #17
  sxtw x0, w0
  mov x9, #268
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #4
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
  mov w0, #9
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x17, #16348
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #17
  sxtw x0, w0
  mov x9, #268
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #7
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
  mov w0, #11
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x17, #16348
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #17
  sxtw x0, w0
  mov x9, #268
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #11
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
  mov x17, #28856
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #6
  sxtw x0, w0
  mov x9, #236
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
  mov x2, x0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  mov x16, x2
  str w1, [x16]
  mov w0, #2
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x17, #28856
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #6
  sxtw x0, w0
  mov x9, #236
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #2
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
  mov w0, #3
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x17, #28856
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #6
  sxtw x0, w0
  mov x9, #236
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #3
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
  mov w0, #9
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x17, #28856
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #6
  sxtw x0, w0
  mov x9, #236
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #9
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
  mov x17, #28856
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #51
  sxtw x0, w0
  mov x9, #236
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #18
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
  mov x17, #28856
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #34
  sxtw x0, w0
  mov x9, #236
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #4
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
  mov x17, #28856
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #6
  sxtw x0, w0
  mov x9, #236
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x17, #28856
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #6
  sxtw x0, w0
  mov x9, #236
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
  mov x17, #28856
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #6
  sxtw x0, w0
  mov x9, #236
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #3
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
  mov x17, #16348
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #17
  sxtw x0, w0
  mov x9, #268
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x17, #16348
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #17
  sxtw x0, w0
  mov x9, #268
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #3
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
  mov x17, #28856
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x17, #16348
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #17
  sxtw x0, w0
  mov x9, #268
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
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr x1, [x16]
  add x16, sp, #32
  ldr w2, [x16]
  add x16, sp, #48
  ldr x3, [x16]
  add x16, sp, #64
  ldr w4, [x16]
  add x16, sp, #80
  ldr w5, [x16]
  add x16, sp, #96
  ldr x6, [x16]
  add x16, sp, #112
  ldr w7, [x16]
  add x16, sp, #128
  ldr w9, [x16]
  mov x16, sp
  str w9, [x16]
  bl func
  add sp, sp, #144
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #3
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
  mov x17, #28860
  sub x16, x29, x17
  str w1, [x16]
.Lwcond8:
  mov x17, #28860
  sub x16, x29, x17
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ge
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend9
  mov x17, #28856
  sub x0, x29, x17
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #6
  sxtw x0, w0
  mov x9, #236
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x17, #28860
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
  ldr w0, [x16]
  bl putint
  add sp, sp, #16
  mov w0, #32
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  mov x17, #28860
  sub x16, x29, x17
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
  mov x17, #28860
  sub x16, x29, x17
  str w1, [x16]
  b .Lwcond8
.Lwend9:
  mov w0, #10
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  mov w0, #0
  b .Lret_main_5
  mov w0, #0
.Lret_main_5:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size main, .-main
