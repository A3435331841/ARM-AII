  .arch armv8-a
  .file "program.sy"


  .text

  .global main
  .type main, %function
main:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #496
  sub x9, x29, #120
  mov x10, #60
  add x10, x9, x10
.Lzero_1:
  str wzr, [x9], #4
  cmp x9, x10
  b.lt .Lzero_1
  sub x9, x29, #180
  mov x10, #60
  add x10, x9, x10
.Lzero_2:
  str wzr, [x9], #4
  cmp x9, x10
  b.lt .Lzero_2
  mov w0, #1
  sub x16, x29, #180
  str w0, [x16]
  mov w0, #2
  sub x16, x29, #176
  str w0, [x16]
  mov w0, #3
  sub x16, x29, #172
  str w0, [x16]
  mov w0, #4
  sub x16, x29, #168
  str w0, [x16]
  mov w0, #5
  sub x16, x29, #164
  str w0, [x16]
  mov w0, #6
  sub x16, x29, #160
  str w0, [x16]
  mov w0, #7
  sub x16, x29, #156
  str w0, [x16]
  mov w0, #8
  sub x16, x29, #152
  str w0, [x16]
  mov w0, #9
  sub x16, x29, #148
  str w0, [x16]
  mov w0, #10
  sub x16, x29, #144
  str w0, [x16]
  mov w0, #11
  sub x16, x29, #140
  str w0, [x16]
  mov w0, #12
  sub x16, x29, #136
  str w0, [x16]
  mov w0, #13
  sub x16, x29, #132
  str w0, [x16]
  mov w0, #14
  sub x16, x29, #128
  str w0, [x16]
  mov w0, #15
  sub x16, x29, #124
  str w0, [x16]
  sub x9, x29, #240
  mov x10, #60
  add x10, x9, x10
.Lzero_3:
  str wzr, [x9], #4
  cmp x9, x10
  b.lt .Lzero_3
  mov w0, #1
  sub x16, x29, #240
  str w0, [x16]
  mov w0, #2
  sub x16, x29, #236
  str w0, [x16]
  mov w0, #3
  sub x16, x29, #232
  str w0, [x16]
  mov w0, #4
  sub x16, x29, #228
  str w0, [x16]
  mov w0, #5
  sub x16, x29, #224
  str w0, [x16]
  mov w0, #6
  sub x16, x29, #220
  str w0, [x16]
  mov w0, #7
  sub x16, x29, #216
  str w0, [x16]
  mov w0, #8
  sub x16, x29, #212
  str w0, [x16]
  mov w0, #9
  sub x16, x29, #208
  str w0, [x16]
  mov w0, #10
  sub x16, x29, #204
  str w0, [x16]
  mov w0, #11
  sub x16, x29, #200
  str w0, [x16]
  mov w0, #12
  sub x16, x29, #196
  str w0, [x16]
  mov w0, #13
  sub x16, x29, #192
  str w0, [x16]
  mov w0, #14
  sub x16, x29, #188
  str w0, [x16]
  mov w0, #15
  sub x16, x29, #184
  str w0, [x16]
  sub x9, x29, #300
  mov x10, #60
  add x10, x9, x10
.Lzero_4:
  str wzr, [x9], #4
  cmp x9, x10
  b.lt .Lzero_4
  mov w0, #1
  sub x16, x29, #300
  str w0, [x16]
  mov w0, #2
  sub x16, x29, #296
  str w0, [x16]
  mov w0, #3
  sub x16, x29, #292
  str w0, [x16]
  mov w0, #4
  sub x16, x29, #288
  str w0, [x16]
  mov w0, #5
  sub x16, x29, #284
  str w0, [x16]
  mov w0, #6
  sub x16, x29, #280
  str w0, [x16]
  mov w0, #7
  sub x16, x29, #276
  str w0, [x16]
  mov w0, #8
  sub x16, x29, #272
  str w0, [x16]
  mov w0, #9
  sub x16, x29, #268
  str w0, [x16]
  mov w0, #10
  sub x16, x29, #264
  str w0, [x16]
  mov w0, #11
  sub x16, x29, #260
  str w0, [x16]
  mov w0, #12
  sub x16, x29, #256
  str w0, [x16]
  mov w0, #13
  sub x16, x29, #252
  str w0, [x16]
  mov w0, #14
  sub x16, x29, #248
  str w0, [x16]
  mov w0, #15
  sub x16, x29, #244
  str w0, [x16]
  sub x9, x29, #380
  mov x10, #60
  add x10, x9, x10
.Lzero_5:
  str wzr, [x9], #4
  cmp x9, x10
  b.lt .Lzero_5
  mov w0, #1
  sub x16, x29, #380
  str w0, [x16]
  mov w0, #2
  sub x16, x29, #376
  str w0, [x16]
  mov w0, #3
  sub x16, x29, #372
  str w0, [x16]
  mov w0, #4
  sub x16, x29, #368
  str w0, [x16]
  mov w0, #7
  sub x16, x29, #356
  str w0, [x16]
  mov w0, #10
  sub x16, x29, #344
  str w0, [x16]
  mov w0, #11
  sub x16, x29, #340
  str w0, [x16]
  mov w0, #12
  sub x16, x29, #336
  str w0, [x16]
  sub x9, x29, #488
  mov x10, #96
  add x10, x9, x10
.Lzero_6:
  str wzr, [x9], #4
  cmp x9, x10
  b.lt .Lzero_6
  mov w0, #1
  sub x16, x29, #488
  str w0, [x16]
  mov w0, #2
  sub x16, x29, #484
  str w0, [x16]
  mov w0, #3
  sub x16, x29, #480
  str w0, [x16]
  mov w0, #4
  sub x16, x29, #476
  str w0, [x16]
  mov w0, #5
  sub x16, x29, #440
  str w0, [x16]
  mov w0, #4
  b .Lret_main_0
  mov w0, #0
.Lret_main_0:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size main, .-main
