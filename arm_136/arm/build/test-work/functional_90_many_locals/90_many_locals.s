  .arch armv8-a
  .file "program.sy"


  .text

  .global foo
  .type foo, %function
foo:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #144
  sub x9, x29, #64
  mov x10, #64
  add x10, x9, x10
.Lzero_1:
  str wzr, [x9], #4
  cmp x9, x10
  b.lt .Lzero_1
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
  mov w0, #0
  sub x16, x29, #48
  str w0, [x16]
  mov w0, #1
  sub x16, x29, #44
  str w0, [x16]
  mov w0, #2
  sub x16, x29, #40
  str w0, [x16]
  mov w0, #3
  sub x16, x29, #36
  str w0, [x16]
  mov w0, #0
  sub x16, x29, #32
  str w0, [x16]
  mov w0, #1
  sub x16, x29, #28
  str w0, [x16]
  mov w0, #2
  sub x16, x29, #24
  str w0, [x16]
  mov w0, #3
  sub x16, x29, #20
  str w0, [x16]
  mov w0, #0
  sub x16, x29, #16
  str w0, [x16]
  mov w0, #1
  sub x16, x29, #12
  str w0, [x16]
  mov w0, #2
  sub x16, x29, #8
  str w0, [x16]
  mov w0, #3
  sub x16, x29, #4
  str w0, [x16]
  mov w0, #3
  sub x16, x29, #68
  str w0, [x16]
  mov w0, #7
  sub x16, x29, #72
  str w0, [x16]
  mov w0, #5
  sub x16, x29, #76
  str w0, [x16]
  mov w0, #6
  sub x16, x29, #80
  str w0, [x16]
  mov w0, #1
  sub x16, x29, #84
  str w0, [x16]
  mov w0, #0
  sub x16, x29, #88
  str w0, [x16]
  mov w0, #3
  sub x16, x29, #92
  str w0, [x16]
  mov w0, #5
  sub x16, x29, #96
  str w0, [x16]
  mov w0, #4
  sub x16, x29, #100
  str w0, [x16]
  mov w0, #2
  sub x16, x29, #104
  str w0, [x16]
  mov w0, #7
  sub x16, x29, #108
  str w0, [x16]
  mov w0, #9
  sub x16, x29, #112
  str w0, [x16]
  mov w0, #8
  sub x16, x29, #116
  str w0, [x16]
  mov w0, #1
  sub x16, x29, #120
  str w0, [x16]
  mov w0, #4
  sub x16, x29, #124
  str w0, [x16]
  mov w0, #6
  sub x16, x29, #128
  str w0, [x16]
  sub x16, x29, #68
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #72
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #76
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #80
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #84
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #88
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #92
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #96
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub x16, x29, #132
  str w0, [x16]
  sub x16, x29, #100
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #104
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #108
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #112
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #116
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #120
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #124
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #128
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub x16, x29, #136
  str w0, [x16]
  sub x16, x29, #132
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #136
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x0, x29, #64
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #68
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
  b .Lret_foo_0
  mov w0, #0
.Lret_foo_0:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size foo, .-foo

  .global main
  .type main, %function
main:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #112
  mov w0, #3
  sub x16, x29, #4
  str w0, [x16]
  mov w0, #7
  sub x16, x29, #8
  str w0, [x16]
  mov w0, #5
  sub x16, x29, #12
  str w0, [x16]
  mov w0, #6
  sub x16, x29, #16
  str w0, [x16]
  mov w0, #1
  sub x16, x29, #20
  str w0, [x16]
  mov w0, #0
  sub x16, x29, #24
  str w0, [x16]
  mov w0, #3
  sub x16, x29, #28
  str w0, [x16]
  mov w0, #5
  sub x16, x29, #32
  str w0, [x16]
  mov w0, #4
  sub x16, x29, #36
  str w0, [x16]
  mov w0, #2
  sub x16, x29, #40
  str w0, [x16]
  mov w0, #7
  sub x16, x29, #44
  str w0, [x16]
  mov w0, #9
  sub x16, x29, #48
  str w0, [x16]
  mov w0, #8
  sub x16, x29, #52
  str w0, [x16]
  mov w0, #1
  sub x16, x29, #56
  str w0, [x16]
  mov w0, #4
  sub x16, x29, #60
  str w0, [x16]
  mov w0, #6
  sub x16, x29, #64
  str w0, [x16]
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
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #12
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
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
  sub x16, x29, #20
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #24
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #28
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #32
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub x16, x29, #68
  str w0, [x16]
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
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #44
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #48
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #52
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #56
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #60
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #64
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub x16, x29, #72
  str w0, [x16]
  sub x16, x29, #68
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  bl foo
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
  sub x16, x29, #68
  str w1, [x16]
  mov w0, #4
  sub x16, x29, #76
  str w0, [x16]
  mov w0, #7
  sub x16, x29, #80
  str w0, [x16]
  mov w0, #2
  sub x16, x29, #84
  str w0, [x16]
  mov w0, #5
  sub x16, x29, #88
  str w0, [x16]
  mov w0, #8
  sub x16, x29, #92
  str w0, [x16]
  mov w0, #0
  sub x16, x29, #96
  str w0, [x16]
  mov w0, #6
  sub x16, x29, #100
  str w0, [x16]
  mov w0, #3
  sub x16, x29, #104
  str w0, [x16]
  sub x16, x29, #72
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  bl foo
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
  sub x16, x29, #72
  str w1, [x16]
  sub x16, x29, #36
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #4
  str w1, [x16]
  sub x16, x29, #40
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #8
  str w1, [x16]
  sub x16, x29, #44
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #12
  str w1, [x16]
  sub x16, x29, #48
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #16
  str w1, [x16]
  sub x16, x29, #52
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #20
  str w1, [x16]
  sub x16, x29, #56
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #24
  str w1, [x16]
  sub x16, x29, #60
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #28
  str w1, [x16]
  sub x16, x29, #64
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #32
  str w1, [x16]
  sub x16, x29, #76
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #80
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #84
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #88
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #92
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #96
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #100
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #104
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub x16, x29, #108
  str w0, [x16]
  sub x16, x29, #68
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #72
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #108
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub x16, x29, #112
  str w0, [x16]
  sub x16, x29, #112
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
  mov w0, #0
  b .Lret_main_2
  mov w0, #0
.Lret_main_2:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size main, .-main
