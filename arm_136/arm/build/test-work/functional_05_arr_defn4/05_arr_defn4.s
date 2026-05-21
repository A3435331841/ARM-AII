  .arch armv8-a
  .file "program.sy"


  .text

  .global main
  .type main, %function
main:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #160
  sub x16, x29, #32
  str wzr, [x16]
  sub x16, x29, #28
  str wzr, [x16]
  sub x16, x29, #24
  str wzr, [x16]
  sub x16, x29, #20
  str wzr, [x16]
  sub x16, x29, #16
  str wzr, [x16]
  sub x16, x29, #12
  str wzr, [x16]
  sub x16, x29, #8
  str wzr, [x16]
  sub x16, x29, #4
  str wzr, [x16]
  mov w0, #1
  sub x16, x29, #32
  str w0, [x16]
  mov w0, #2
  sub x16, x29, #28
  str w0, [x16]
  mov w0, #3
  sub x16, x29, #24
  str w0, [x16]
  mov w0, #4
  sub x16, x29, #20
  str w0, [x16]
  mov w0, #7
  sub x16, x29, #8
  str w0, [x16]
  sub x16, x29, #64
  str wzr, [x16]
  sub x16, x29, #60
  str wzr, [x16]
  sub x16, x29, #56
  str wzr, [x16]
  sub x16, x29, #52
  str wzr, [x16]
  sub x16, x29, #48
  str wzr, [x16]
  sub x16, x29, #44
  str wzr, [x16]
  sub x16, x29, #40
  str wzr, [x16]
  sub x16, x29, #36
  str wzr, [x16]
  sub x16, x29, #96
  str wzr, [x16]
  sub x16, x29, #92
  str wzr, [x16]
  sub x16, x29, #88
  str wzr, [x16]
  sub x16, x29, #84
  str wzr, [x16]
  sub x16, x29, #80
  str wzr, [x16]
  sub x16, x29, #76
  str wzr, [x16]
  sub x16, x29, #72
  str wzr, [x16]
  sub x16, x29, #68
  str wzr, [x16]
  mov w0, #1
  sub x16, x29, #96
  str w0, [x16]
  mov w0, #2
  sub x16, x29, #92
  str w0, [x16]
  mov w0, #3
  sub x16, x29, #88
  str w0, [x16]
  mov w0, #4
  sub x16, x29, #84
  str w0, [x16]
  mov w0, #5
  sub x16, x29, #80
  str w0, [x16]
  mov w0, #6
  sub x16, x29, #76
  str w0, [x16]
  mov w0, #7
  sub x16, x29, #72
  str w0, [x16]
  mov w0, #8
  sub x16, x29, #68
  str w0, [x16]
  sub x16, x29, #128
  str wzr, [x16]
  sub x16, x29, #124
  str wzr, [x16]
  sub x16, x29, #120
  str wzr, [x16]
  sub x16, x29, #116
  str wzr, [x16]
  sub x16, x29, #112
  str wzr, [x16]
  sub x16, x29, #108
  str wzr, [x16]
  sub x16, x29, #104
  str wzr, [x16]
  sub x16, x29, #100
  str wzr, [x16]
  mov w0, #1
  sub x16, x29, #128
  str w0, [x16]
  mov w0, #2
  sub x16, x29, #124
  str w0, [x16]
  mov w0, #3
  sub x16, x29, #120
  str w0, [x16]
  mov w0, #5
  sub x16, x29, #112
  str w0, [x16]
  sub x0, x29, #32
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #3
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
  sub x16, x29, #104
  str w0, [x16]
  mov w0, #8
  sub x16, x29, #100
  str w0, [x16]
  sub x16, x29, #160
  str wzr, [x16]
  sub x16, x29, #156
  str wzr, [x16]
  sub x16, x29, #152
  str wzr, [x16]
  sub x16, x29, #148
  str wzr, [x16]
  sub x16, x29, #144
  str wzr, [x16]
  sub x16, x29, #140
  str wzr, [x16]
  sub x16, x29, #136
  str wzr, [x16]
  sub x16, x29, #132
  str wzr, [x16]
  sub x0, x29, #128
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #2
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
  sub x16, x29, #160
  str w0, [x16]
  sub x0, x29, #96
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #2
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
  sub x16, x29, #156
  str w0, [x16]
  mov w0, #3
  sub x16, x29, #152
  str w0, [x16]
  mov w0, #4
  sub x16, x29, #148
  str w0, [x16]
  mov w0, #5
  sub x16, x29, #144
  str w0, [x16]
  mov w0, #6
  sub x16, x29, #140
  str w0, [x16]
  mov w0, #7
  sub x16, x29, #136
  str w0, [x16]
  mov w0, #8
  sub x16, x29, #132
  str w0, [x16]
  sub x0, x29, #160
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #3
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
  sub x0, x29, #160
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
  sub x0, x29, #160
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
  sub x0, x29, #128
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #3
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
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  b .Lret_main_0
  mov w0, #0
.Lret_main_0:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size main, .-main
