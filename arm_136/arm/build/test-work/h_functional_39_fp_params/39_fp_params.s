  .arch armv8-a
  .file "program.sy"


  .bss
  .global k
  .align 2
k:
  .zero 4

  .text

  .global params_f40
  .type params_f40, %function
params_f40:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #208
  sub x16, x29, #4
  str s0, [x16]
  sub x16, x29, #8
  str s1, [x16]
  sub x16, x29, #12
  str s2, [x16]
  sub x16, x29, #16
  str s3, [x16]
  sub x16, x29, #20
  str s4, [x16]
  sub x16, x29, #24
  str s5, [x16]
  sub x16, x29, #28
  str s6, [x16]
  sub x16, x29, #32
  str s7, [x16]
  add x16, x29, #16
  ldr s16, [x16]
  sub x16, x29, #36
  str s16, [x16]
  add x16, x29, #24
  ldr s16, [x16]
  sub x16, x29, #40
  str s16, [x16]
  add x16, x29, #32
  ldr s16, [x16]
  sub x16, x29, #44
  str s16, [x16]
  add x16, x29, #40
  ldr s16, [x16]
  sub x16, x29, #48
  str s16, [x16]
  add x16, x29, #48
  ldr s16, [x16]
  sub x16, x29, #52
  str s16, [x16]
  add x16, x29, #56
  ldr s16, [x16]
  sub x16, x29, #56
  str s16, [x16]
  add x16, x29, #64
  ldr s16, [x16]
  sub x16, x29, #60
  str s16, [x16]
  add x16, x29, #72
  ldr s16, [x16]
  sub x16, x29, #64
  str s16, [x16]
  add x16, x29, #80
  ldr s16, [x16]
  sub x16, x29, #68
  str s16, [x16]
  add x16, x29, #88
  ldr s16, [x16]
  sub x16, x29, #72
  str s16, [x16]
  add x16, x29, #96
  ldr s16, [x16]
  sub x16, x29, #76
  str s16, [x16]
  add x16, x29, #104
  ldr s16, [x16]
  sub x16, x29, #80
  str s16, [x16]
  add x16, x29, #112
  ldr s16, [x16]
  sub x16, x29, #84
  str s16, [x16]
  add x16, x29, #120
  ldr s16, [x16]
  sub x16, x29, #88
  str s16, [x16]
  add x16, x29, #128
  ldr s16, [x16]
  sub x16, x29, #92
  str s16, [x16]
  add x16, x29, #136
  ldr s16, [x16]
  sub x16, x29, #96
  str s16, [x16]
  add x16, x29, #144
  ldr s16, [x16]
  sub x16, x29, #100
  str s16, [x16]
  add x16, x29, #152
  ldr s16, [x16]
  sub x16, x29, #104
  str s16, [x16]
  add x16, x29, #160
  ldr s16, [x16]
  sub x16, x29, #108
  str s16, [x16]
  add x16, x29, #168
  ldr s16, [x16]
  sub x16, x29, #112
  str s16, [x16]
  add x16, x29, #176
  ldr s16, [x16]
  sub x16, x29, #116
  str s16, [x16]
  add x16, x29, #184
  ldr s16, [x16]
  sub x16, x29, #120
  str s16, [x16]
  add x16, x29, #192
  ldr s16, [x16]
  sub x16, x29, #124
  str s16, [x16]
  add x16, x29, #200
  ldr s16, [x16]
  sub x16, x29, #128
  str s16, [x16]
  add x16, x29, #208
  ldr s16, [x16]
  sub x16, x29, #132
  str s16, [x16]
  add x16, x29, #216
  ldr s16, [x16]
  sub x16, x29, #136
  str s16, [x16]
  add x16, x29, #224
  ldr s16, [x16]
  sub x16, x29, #140
  str s16, [x16]
  add x16, x29, #232
  ldr s16, [x16]
  sub x16, x29, #144
  str s16, [x16]
  add x16, x29, #240
  ldr s16, [x16]
  sub x16, x29, #148
  str s16, [x16]
  add x16, x29, #248
  ldr s16, [x16]
  sub x16, x29, #152
  str s16, [x16]
  add x16, x29, #256
  ldr s16, [x16]
  sub x16, x29, #156
  str s16, [x16]
  add x16, x29, #264
  ldr s16, [x16]
  sub x16, x29, #160
  str s16, [x16]
  sub x16, x29, #160
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov w0, #0
  scvtf s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fcmp s1, s0
  cset w0, ne
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse1
  sub x9, x29, #200
  mov x10, #40
  add x10, x9, x10
.Lzero_3:
  str wzr, [x9], #4
  cmp x9, x10
  b.lt .Lzero_3
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #8
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #12
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #16
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #200
  str s0, [x16]
  sub x16, x29, #20
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #24
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #28
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #32
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #196
  str s0, [x16]
  sub x16, x29, #36
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #40
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #44
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #48
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #192
  str s0, [x16]
  sub x16, x29, #52
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #56
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #60
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #64
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #188
  str s0, [x16]
  sub x16, x29, #68
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #72
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #76
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #80
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #184
  str s0, [x16]
  sub x16, x29, #84
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #88
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #92
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #96
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #180
  str s0, [x16]
  sub x16, x29, #100
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #104
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #108
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #112
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #176
  str s0, [x16]
  sub x16, x29, #116
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #120
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #124
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #128
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #172
  str s0, [x16]
  sub x16, x29, #132
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #136
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #140
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #144
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #168
  str s0, [x16]
  sub x16, x29, #148
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #152
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #156
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #160
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #164
  str s0, [x16]
  sub x0, x29, #200
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #10
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr x1, [x16]
  bl putfarray
  add sp, sp, #32
  sub x0, x29, #200
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  b .Lret_params_f40_0
  b .Lend_if2
.Lelse1:
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #8
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #12
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #160
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #156
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #152
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #148
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #144
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #140
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #136
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #132
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #128
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #124
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #120
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #116
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #112
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #108
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #104
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #100
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #96
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #92
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #88
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #84
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #80
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #76
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #72
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #68
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #64
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #60
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #56
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #52
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #48
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #44
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #40
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #36
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #32
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #28
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #24
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #20
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #16
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #12
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #8
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  add x16, sp, #16
  ldr s1, [x16]
  add x16, sp, #32
  ldr s2, [x16]
  add x16, sp, #48
  ldr s3, [x16]
  add x16, sp, #64
  ldr s4, [x16]
  add x16, sp, #80
  ldr s5, [x16]
  add x16, sp, #96
  ldr s6, [x16]
  add x16, sp, #112
  ldr s7, [x16]
  add x16, sp, #128
  ldr s16, [x16]
  mov x16, sp
  str s16, [x16]
  add x16, sp, #144
  ldr s16, [x16]
  add x16, sp, #8
  str s16, [x16]
  add x16, sp, #160
  ldr s16, [x16]
  add x16, sp, #16
  str s16, [x16]
  add x16, sp, #176
  ldr s16, [x16]
  add x16, sp, #24
  str s16, [x16]
  add x16, sp, #192
  ldr s16, [x16]
  add x16, sp, #32
  str s16, [x16]
  add x16, sp, #208
  ldr s16, [x16]
  add x16, sp, #40
  str s16, [x16]
  add x16, sp, #224
  ldr s16, [x16]
  add x16, sp, #48
  str s16, [x16]
  add x16, sp, #240
  ldr s16, [x16]
  add x16, sp, #56
  str s16, [x16]
  add x16, sp, #256
  ldr s16, [x16]
  add x16, sp, #64
  str s16, [x16]
  add x16, sp, #272
  ldr s16, [x16]
  add x16, sp, #72
  str s16, [x16]
  add x16, sp, #288
  ldr s16, [x16]
  add x16, sp, #80
  str s16, [x16]
  add x16, sp, #304
  ldr s16, [x16]
  add x16, sp, #88
  str s16, [x16]
  add x16, sp, #320
  ldr s16, [x16]
  add x16, sp, #96
  str s16, [x16]
  add x16, sp, #336
  ldr s16, [x16]
  add x16, sp, #104
  str s16, [x16]
  add x16, sp, #352
  ldr s16, [x16]
  add x16, sp, #112
  str s16, [x16]
  add x16, sp, #368
  ldr s16, [x16]
  add x16, sp, #120
  str s16, [x16]
  add x16, sp, #384
  ldr s16, [x16]
  add x16, sp, #128
  str s16, [x16]
  add x16, sp, #400
  ldr s16, [x16]
  add x16, sp, #136
  str s16, [x16]
  add x16, sp, #416
  ldr s16, [x16]
  add x16, sp, #144
  str s16, [x16]
  add x16, sp, #432
  ldr s16, [x16]
  add x16, sp, #152
  str s16, [x16]
  add x16, sp, #448
  ldr s16, [x16]
  add x16, sp, #160
  str s16, [x16]
  add x16, sp, #464
  ldr s16, [x16]
  add x16, sp, #168
  str s16, [x16]
  add x16, sp, #480
  ldr s16, [x16]
  add x16, sp, #176
  str s16, [x16]
  add x16, sp, #496
  ldr s16, [x16]
  add x16, sp, #184
  str s16, [x16]
  add x16, sp, #512
  ldr s16, [x16]
  add x16, sp, #192
  str s16, [x16]
  add x16, sp, #528
  ldr s16, [x16]
  add x16, sp, #200
  str s16, [x16]
  add x16, sp, #544
  ldr s16, [x16]
  add x16, sp, #208
  str s16, [x16]
  add x16, sp, #560
  ldr s16, [x16]
  add x16, sp, #216
  str s16, [x16]
  add x16, sp, #576
  ldr s16, [x16]
  add x16, sp, #224
  str s16, [x16]
  add x16, sp, #592
  ldr s16, [x16]
  add x16, sp, #232
  str s16, [x16]
  add x16, sp, #608
  ldr s16, [x16]
  add x16, sp, #240
  str s16, [x16]
  add x16, sp, #624
  ldr s16, [x16]
  add x16, sp, #248
  str s16, [x16]
  bl params_f40
  add sp, sp, #640
  b .Lret_params_f40_0
.Lend_if2:
  fmov s0, wzr
.Lret_params_f40_0:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size params_f40, .-params_f40

  .global params_f40_i24
  .type params_f40_i24, %function
params_f40_i24:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #336
  sub x16, x29, #4
  str w0, [x16]
  sub x16, x29, #8
  str w1, [x16]
  sub x16, x29, #12
  str w2, [x16]
  sub x16, x29, #16
  str s0, [x16]
  sub x16, x29, #20
  str w3, [x16]
  sub x16, x29, #24
  str w4, [x16]
  sub x16, x29, #28
  str w5, [x16]
  sub x16, x29, #32
  str s1, [x16]
  sub x16, x29, #36
  str s2, [x16]
  sub x16, x29, #40
  str s3, [x16]
  sub x16, x29, #44
  str w6, [x16]
  sub x16, x29, #48
  str s4, [x16]
  sub x16, x29, #52
  str s5, [x16]
  sub x16, x29, #56
  str w7, [x16]
  sub x16, x29, #60
  str s6, [x16]
  add x16, x29, #16
  ldr w9, [x16]
  sub x16, x29, #64
  str w9, [x16]
  sub x16, x29, #68
  str s7, [x16]
  add x16, x29, #24
  ldr s16, [x16]
  sub x16, x29, #72
  str s16, [x16]
  add x16, x29, #32
  ldr s16, [x16]
  sub x16, x29, #76
  str s16, [x16]
  add x16, x29, #40
  ldr s16, [x16]
  sub x16, x29, #80
  str s16, [x16]
  add x16, x29, #48
  ldr s16, [x16]
  sub x16, x29, #84
  str s16, [x16]
  add x16, x29, #56
  ldr s16, [x16]
  sub x16, x29, #88
  str s16, [x16]
  add x16, x29, #64
  ldr w9, [x16]
  sub x16, x29, #92
  str w9, [x16]
  add x16, x29, #72
  ldr s16, [x16]
  sub x16, x29, #96
  str s16, [x16]
  add x16, x29, #80
  ldr w9, [x16]
  sub x16, x29, #100
  str w9, [x16]
  add x16, x29, #88
  ldr w9, [x16]
  sub x16, x29, #104
  str w9, [x16]
  add x16, x29, #96
  ldr s16, [x16]
  sub x16, x29, #108
  str s16, [x16]
  add x16, x29, #104
  ldr s16, [x16]
  sub x16, x29, #112
  str s16, [x16]
  add x16, x29, #112
  ldr s16, [x16]
  sub x16, x29, #116
  str s16, [x16]
  add x16, x29, #120
  ldr s16, [x16]
  sub x16, x29, #120
  str s16, [x16]
  add x16, x29, #128
  ldr s16, [x16]
  sub x16, x29, #124
  str s16, [x16]
  add x16, x29, #136
  ldr w9, [x16]
  sub x16, x29, #128
  str w9, [x16]
  add x16, x29, #144
  ldr s16, [x16]
  sub x16, x29, #132
  str s16, [x16]
  add x16, x29, #152
  ldr w9, [x16]
  sub x16, x29, #136
  str w9, [x16]
  add x16, x29, #160
  ldr s16, [x16]
  sub x16, x29, #140
  str s16, [x16]
  add x16, x29, #168
  ldr s16, [x16]
  sub x16, x29, #144
  str s16, [x16]
  add x16, x29, #176
  ldr s16, [x16]
  sub x16, x29, #148
  str s16, [x16]
  add x16, x29, #184
  ldr s16, [x16]
  sub x16, x29, #152
  str s16, [x16]
  add x16, x29, #192
  ldr w9, [x16]
  sub x16, x29, #156
  str w9, [x16]
  add x16, x29, #200
  ldr w9, [x16]
  sub x16, x29, #160
  str w9, [x16]
  add x16, x29, #208
  ldr s16, [x16]
  sub x16, x29, #164
  str s16, [x16]
  add x16, x29, #216
  ldr s16, [x16]
  sub x16, x29, #168
  str s16, [x16]
  add x16, x29, #224
  ldr s16, [x16]
  sub x16, x29, #172
  str s16, [x16]
  add x16, x29, #232
  ldr w9, [x16]
  sub x16, x29, #176
  str w9, [x16]
  add x16, x29, #240
  ldr s16, [x16]
  sub x16, x29, #180
  str s16, [x16]
  add x16, x29, #248
  ldr w9, [x16]
  sub x16, x29, #184
  str w9, [x16]
  add x16, x29, #256
  ldr w9, [x16]
  sub x16, x29, #188
  str w9, [x16]
  add x16, x29, #264
  ldr s16, [x16]
  sub x16, x29, #192
  str s16, [x16]
  add x16, x29, #272
  ldr s16, [x16]
  sub x16, x29, #196
  str s16, [x16]
  add x16, x29, #280
  ldr s16, [x16]
  sub x16, x29, #200
  str s16, [x16]
  add x16, x29, #288
  ldr s16, [x16]
  sub x16, x29, #204
  str s16, [x16]
  add x16, x29, #296
  ldr w9, [x16]
  sub x16, x29, #208
  str w9, [x16]
  add x16, x29, #304
  ldr w9, [x16]
  sub x16, x29, #212
  str w9, [x16]
  add x16, x29, #312
  ldr w9, [x16]
  sub x16, x29, #216
  str w9, [x16]
  add x16, x29, #320
  ldr s16, [x16]
  sub x16, x29, #220
  str s16, [x16]
  add x16, x29, #328
  ldr s16, [x16]
  sub x16, x29, #224
  str s16, [x16]
  add x16, x29, #336
  ldr s16, [x16]
  sub x16, x29, #228
  str s16, [x16]
  add x16, x29, #344
  ldr s16, [x16]
  sub x16, x29, #232
  str s16, [x16]
  add x16, x29, #352
  ldr s16, [x16]
  sub x16, x29, #236
  str s16, [x16]
  add x16, x29, #360
  ldr s16, [x16]
  sub x16, x29, #240
  str s16, [x16]
  add x16, x29, #368
  ldr w9, [x16]
  sub x16, x29, #244
  str w9, [x16]
  add x16, x29, #376
  ldr s16, [x16]
  sub x16, x29, #248
  str s16, [x16]
  add x16, x29, #384
  ldr w9, [x16]
  sub x16, x29, #252
  str w9, [x16]
  add x16, x29, #392
  ldr s16, [x16]
  sub x16, x29, #256
  str s16, [x16]
  sub x16, x29, #4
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
  cbz w0, .Lelse5
  sub x9, x29, #296
  mov x10, #40
  add x10, x9, x10
.Lzero_7:
  str wzr, [x9], #4
  cmp x9, x10
  b.lt .Lzero_7
  sub x16, x29, #172
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #76
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #248
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #48
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #296
  str s0, [x16]
  sub x16, x29, #16
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #148
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #88
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #40
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #292
  str s0, [x16]
  sub x16, x29, #32
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #120
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #168
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #80
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #288
  str s0, [x16]
  sub x16, x29, #72
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #200
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #164
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #36
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #284
  str s0, [x16]
  sub x16, x29, #144
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #240
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #220
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #224
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #280
  str s0, [x16]
  sub x16, x29, #108
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #140
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #228
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #116
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #276
  str s0, [x16]
  sub x16, x29, #196
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #124
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #232
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #192
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #272
  str s0, [x16]
  sub x16, x29, #52
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #204
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #68
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #180
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #268
  str s0, [x16]
  sub x16, x29, #96
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #112
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #152
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #256
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #264
  str s0, [x16]
  sub x16, x29, #236
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #60
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #84
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #132
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #260
  str s0, [x16]
  sub x16, x29, #328
  str wzr, [x16]
  sub x16, x29, #324
  str wzr, [x16]
  sub x16, x29, #320
  str wzr, [x16]
  sub x16, x29, #316
  str wzr, [x16]
  sub x16, x29, #312
  str wzr, [x16]
  sub x16, x29, #308
  str wzr, [x16]
  sub x16, x29, #304
  str wzr, [x16]
  sub x16, x29, #300
  str wzr, [x16]
  sub x16, x29, #56
  ldr w0, [x16]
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
  sub x16, x29, #8
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub x16, x29, #328
  str w0, [x16]
  sub x16, x29, #208
  ldr w0, [x16]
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
  sub x16, x29, #324
  str w0, [x16]
  sub x16, x29, #12
  ldr w0, [x16]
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
  sub x16, x29, #128
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub x16, x29, #320
  str w0, [x16]
  sub x16, x29, #160
  ldr w0, [x16]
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
  sub x16, x29, #184
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub x16, x29, #316
  str w0, [x16]
  sub x16, x29, #176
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
  sub x16, x29, #252
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub x16, x29, #312
  str w0, [x16]
  sub x16, x29, #244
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
  sub x16, x29, #136
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub x16, x29, #308
  str w0, [x16]
  sub x16, x29, #156
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #64
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #216
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub x16, x29, #304
  str w0, [x16]
  sub x16, x29, #212
  ldr w0, [x16]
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
  sub x16, x29, #4
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub x16, x29, #300
  str w0, [x16]
  sub x0, x29, #296
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #10
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr x1, [x16]
  bl putfarray
  add sp, sp, #32
  sub x0, x29, #328
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #8
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr x1, [x16]
  bl putarray
  add sp, sp, #32
  mov w0, #0
  sub x16, x29, #332
  str w0, [x16]
.Lwcond8:
  sub x16, x29, #332
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #8
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend9
  sub x0, x29, #328
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #332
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
  sub x0, x29, #296
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #332
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr s0, [x16]
  mov x16, sp
  ldr w1, [x16]
  scvtf s1, w1
  add sp, sp, #16
  fsub s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #328
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #332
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
  ldr s1, [x16]
  add sp, sp, #16
  fcvtzs w9, s1
  mov x16, x2
  str w9, [x16]
  sub x16, x29, #332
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
  sub x16, x29, #332
  str w1, [x16]
  b .Lwcond8
.Lwend9:
  sub x0, x29, #328
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  scvtf s0, w0
  b .Lret_params_f40_i24_4
  b .Lend_if6
.Lelse5:
  sub x16, x29, #256
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #252
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #248
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #244
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #240
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #236
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #232
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #228
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #224
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #220
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #216
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #212
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #208
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #204
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #200
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #196
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #192
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #188
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #184
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #180
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #176
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #172
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #168
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #164
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #160
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #156
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #152
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #148
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #144
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #140
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #136
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #132
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #128
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #124
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #120
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #116
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #112
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #108
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #104
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #100
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #96
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #92
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #88
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #84
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #80
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #76
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #72
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #68
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #64
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #60
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #56
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #52
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #48
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #44
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #40
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #36
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #32
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #28
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #24
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #20
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #16
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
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
  sub x16, x29, #20
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  add x16, sp, #32
  ldr w2, [x16]
  add x16, sp, #48
  ldr s0, [x16]
  add x16, sp, #64
  ldr w3, [x16]
  add x16, sp, #80
  ldr w4, [x16]
  add x16, sp, #96
  ldr w5, [x16]
  add x16, sp, #112
  ldr s1, [x16]
  add x16, sp, #128
  ldr s2, [x16]
  add x16, sp, #144
  ldr s3, [x16]
  add x16, sp, #160
  ldr w6, [x16]
  add x16, sp, #176
  ldr s4, [x16]
  add x16, sp, #192
  ldr s5, [x16]
  add x16, sp, #208
  ldr w7, [x16]
  add x16, sp, #224
  ldr s6, [x16]
  add x16, sp, #256
  ldr s7, [x16]
  add x16, sp, #240
  ldr w9, [x16]
  mov x16, sp
  str w9, [x16]
  add x16, sp, #272
  ldr s16, [x16]
  add x16, sp, #8
  str s16, [x16]
  add x16, sp, #288
  ldr s16, [x16]
  add x16, sp, #16
  str s16, [x16]
  add x16, sp, #304
  ldr s16, [x16]
  add x16, sp, #24
  str s16, [x16]
  add x16, sp, #320
  ldr s16, [x16]
  add x16, sp, #32
  str s16, [x16]
  add x16, sp, #336
  ldr s16, [x16]
  add x16, sp, #40
  str s16, [x16]
  add x16, sp, #352
  ldr w9, [x16]
  add x16, sp, #48
  str w9, [x16]
  add x16, sp, #368
  ldr s16, [x16]
  add x16, sp, #56
  str s16, [x16]
  add x16, sp, #384
  ldr w9, [x16]
  add x16, sp, #64
  str w9, [x16]
  add x16, sp, #400
  ldr w9, [x16]
  add x16, sp, #72
  str w9, [x16]
  add x16, sp, #416
  ldr s16, [x16]
  add x16, sp, #80
  str s16, [x16]
  add x16, sp, #432
  ldr s16, [x16]
  add x16, sp, #88
  str s16, [x16]
  add x16, sp, #448
  ldr s16, [x16]
  add x16, sp, #96
  str s16, [x16]
  add x16, sp, #464
  ldr s16, [x16]
  add x16, sp, #104
  str s16, [x16]
  add x16, sp, #480
  ldr s16, [x16]
  add x16, sp, #112
  str s16, [x16]
  add x16, sp, #496
  ldr w9, [x16]
  add x16, sp, #120
  str w9, [x16]
  add x16, sp, #512
  ldr s16, [x16]
  add x16, sp, #128
  str s16, [x16]
  add x16, sp, #528
  ldr w9, [x16]
  add x16, sp, #136
  str w9, [x16]
  add x16, sp, #544
  ldr s16, [x16]
  add x16, sp, #144
  str s16, [x16]
  add x16, sp, #560
  ldr s16, [x16]
  add x16, sp, #152
  str s16, [x16]
  add x16, sp, #576
  ldr s16, [x16]
  add x16, sp, #160
  str s16, [x16]
  add x16, sp, #592
  ldr s16, [x16]
  add x16, sp, #168
  str s16, [x16]
  add x16, sp, #608
  ldr w9, [x16]
  add x16, sp, #176
  str w9, [x16]
  add x16, sp, #624
  ldr w9, [x16]
  add x16, sp, #184
  str w9, [x16]
  add x16, sp, #640
  ldr s16, [x16]
  add x16, sp, #192
  str s16, [x16]
  add x16, sp, #656
  ldr s16, [x16]
  add x16, sp, #200
  str s16, [x16]
  add x16, sp, #672
  ldr s16, [x16]
  add x16, sp, #208
  str s16, [x16]
  add x16, sp, #688
  ldr w9, [x16]
  add x16, sp, #216
  str w9, [x16]
  add x16, sp, #704
  ldr s16, [x16]
  add x16, sp, #224
  str s16, [x16]
  add x16, sp, #720
  ldr w9, [x16]
  add x16, sp, #232
  str w9, [x16]
  add x16, sp, #736
  ldr w9, [x16]
  add x16, sp, #240
  str w9, [x16]
  add x16, sp, #752
  ldr s16, [x16]
  add x16, sp, #248
  str s16, [x16]
  add x16, sp, #768
  ldr s16, [x16]
  add x16, sp, #256
  str s16, [x16]
  add x16, sp, #784
  ldr s16, [x16]
  add x16, sp, #264
  str s16, [x16]
  add x16, sp, #800
  ldr s16, [x16]
  add x16, sp, #272
  str s16, [x16]
  add x16, sp, #816
  ldr w9, [x16]
  add x16, sp, #280
  str w9, [x16]
  add x16, sp, #832
  ldr w9, [x16]
  add x16, sp, #288
  str w9, [x16]
  add x16, sp, #848
  ldr w9, [x16]
  add x16, sp, #296
  str w9, [x16]
  add x16, sp, #864
  ldr s16, [x16]
  add x16, sp, #304
  str s16, [x16]
  add x16, sp, #880
  ldr s16, [x16]
  add x16, sp, #312
  str s16, [x16]
  add x16, sp, #896
  ldr s16, [x16]
  add x16, sp, #320
  str s16, [x16]
  add x16, sp, #912
  ldr s16, [x16]
  add x16, sp, #328
  str s16, [x16]
  add x16, sp, #928
  ldr s16, [x16]
  add x16, sp, #336
  str s16, [x16]
  add x16, sp, #944
  ldr s16, [x16]
  add x16, sp, #344
  str s16, [x16]
  add x16, sp, #960
  ldr w9, [x16]
  add x16, sp, #352
  str w9, [x16]
  add x16, sp, #976
  ldr s16, [x16]
  add x16, sp, #360
  str s16, [x16]
  add x16, sp, #992
  ldr w9, [x16]
  add x16, sp, #368
  str w9, [x16]
  add x16, sp, #1008
  ldr s16, [x16]
  add x16, sp, #376
  str s16, [x16]
  bl params_f40_i24
  add sp, sp, #1024
  b .Lret_params_f40_i24_4
.Lend_if6:
  fmov s0, wzr
.Lret_params_f40_i24_4:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size params_f40_i24, .-params_f40_i24

  .global params_fa40
  .type params_fa40, %function
params_fa40:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #368
  sub x16, x29, #8
  str x0, [x16]
  sub x16, x29, #16
  str x1, [x16]
  sub x16, x29, #24
  str x2, [x16]
  sub x16, x29, #32
  str x3, [x16]
  sub x16, x29, #40
  str x4, [x16]
  sub x16, x29, #48
  str x5, [x16]
  sub x16, x29, #56
  str x6, [x16]
  sub x16, x29, #64
  str x7, [x16]
  add x16, x29, #16
  ldr x9, [x16]
  sub x16, x29, #72
  str x9, [x16]
  add x16, x29, #24
  ldr x9, [x16]
  sub x16, x29, #80
  str x9, [x16]
  add x16, x29, #32
  ldr x9, [x16]
  sub x16, x29, #88
  str x9, [x16]
  add x16, x29, #40
  ldr x9, [x16]
  sub x16, x29, #96
  str x9, [x16]
  add x16, x29, #48
  ldr x9, [x16]
  sub x16, x29, #104
  str x9, [x16]
  add x16, x29, #56
  ldr x9, [x16]
  sub x16, x29, #112
  str x9, [x16]
  add x16, x29, #64
  ldr x9, [x16]
  sub x16, x29, #120
  str x9, [x16]
  add x16, x29, #72
  ldr x9, [x16]
  sub x16, x29, #128
  str x9, [x16]
  add x16, x29, #80
  ldr x9, [x16]
  sub x16, x29, #136
  str x9, [x16]
  add x16, x29, #88
  ldr x9, [x16]
  sub x16, x29, #144
  str x9, [x16]
  add x16, x29, #96
  ldr x9, [x16]
  sub x16, x29, #152
  str x9, [x16]
  add x16, x29, #104
  ldr x9, [x16]
  sub x16, x29, #160
  str x9, [x16]
  add x16, x29, #112
  ldr x9, [x16]
  sub x16, x29, #168
  str x9, [x16]
  add x16, x29, #120
  ldr x9, [x16]
  sub x16, x29, #176
  str x9, [x16]
  add x16, x29, #128
  ldr x9, [x16]
  sub x16, x29, #184
  str x9, [x16]
  add x16, x29, #136
  ldr x9, [x16]
  sub x16, x29, #192
  str x9, [x16]
  add x16, x29, #144
  ldr x9, [x16]
  sub x16, x29, #200
  str x9, [x16]
  add x16, x29, #152
  ldr x9, [x16]
  sub x16, x29, #208
  str x9, [x16]
  add x16, x29, #160
  ldr x9, [x16]
  sub x16, x29, #216
  str x9, [x16]
  add x16, x29, #168
  ldr x9, [x16]
  sub x16, x29, #224
  str x9, [x16]
  add x16, x29, #176
  ldr x9, [x16]
  sub x16, x29, #232
  str x9, [x16]
  add x16, x29, #184
  ldr x9, [x16]
  sub x16, x29, #240
  str x9, [x16]
  add x16, x29, #192
  ldr x9, [x16]
  sub x16, x29, #248
  str x9, [x16]
  add x16, x29, #200
  ldr x9, [x16]
  sub x16, x29, #256
  str x9, [x16]
  add x16, x29, #208
  ldr x9, [x16]
  sub x16, x29, #264
  str x9, [x16]
  add x16, x29, #216
  ldr x9, [x16]
  sub x16, x29, #272
  str x9, [x16]
  add x16, x29, #224
  ldr x9, [x16]
  sub x16, x29, #280
  str x9, [x16]
  add x16, x29, #232
  ldr x9, [x16]
  sub x16, x29, #288
  str x9, [x16]
  add x16, x29, #240
  ldr x9, [x16]
  sub x16, x29, #296
  str x9, [x16]
  add x16, x29, #248
  ldr x9, [x16]
  sub x16, x29, #304
  str x9, [x16]
  add x16, x29, #256
  ldr x9, [x16]
  sub x16, x29, #312
  str x9, [x16]
  add x16, x29, #264
  ldr x9, [x16]
  sub x16, x29, #320
  str x9, [x16]
  sub x9, x29, #360
  mov x10, #40
  add x10, x9, x10
.Lzero_11:
  str wzr, [x9], #4
  cmp x9, x10
  b.lt .Lzero_11
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #16
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #24
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #32
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #360
  str s0, [x16]
  sub x16, x29, #40
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #48
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #56
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #64
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #356
  str s0, [x16]
  sub x16, x29, #72
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #80
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #88
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #96
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #352
  str s0, [x16]
  sub x16, x29, #104
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #112
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #120
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #128
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #348
  str s0, [x16]
  sub x16, x29, #136
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #144
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #152
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #160
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #344
  str s0, [x16]
  sub x16, x29, #168
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #176
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #184
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #192
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #340
  str s0, [x16]
  sub x16, x29, #200
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #208
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #216
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #224
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #336
  str s0, [x16]
  sub x16, x29, #232
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #240
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #248
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #256
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #332
  str s0, [x16]
  sub x16, x29, #264
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #272
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #280
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #288
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #328
  str s0, [x16]
  sub x16, x29, #296
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #304
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #312
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #320
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #324
  str s0, [x16]
  sub x16, x29, #320
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov w0, #0
  scvtf s0, w0
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fcmp s1, s0
  cset w0, ne
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ne
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #0
  fmov s0, w0
  mov x16, sp
  ldr w1, [x16]
  scvtf s1, w1
  add sp, sp, #16
  fcmp s1, s0
  cset w0, ne
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #0
  fmov s0, w0
  mov x16, sp
  ldr w1, [x16]
  scvtf s1, w1
  add sp, sp, #16
  fcmp s1, s0
  cset w0, ne
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse12
  sub x0, x29, #360
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #10
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr x1, [x16]
  bl putfarray
  add sp, sp, #32
  sub x0, x29, #360
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  b .Lret_params_fa40_10
  b .Lend_if13
.Lelse12:
  sub x0, x29, #360
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #320
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #312
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #304
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #296
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #288
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #280
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #272
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #264
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #256
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #248
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #240
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #232
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #224
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #216
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #208
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #200
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #192
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #184
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #176
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #168
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #160
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #152
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #144
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #136
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #128
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #120
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #112
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #104
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #96
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #88
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #80
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #72
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #64
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #56
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #48
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #40
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #32
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #24
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #16
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  add x16, sp, #16
  ldr x1, [x16]
  add x16, sp, #32
  ldr x2, [x16]
  add x16, sp, #48
  ldr x3, [x16]
  add x16, sp, #64
  ldr x4, [x16]
  add x16, sp, #80
  ldr x5, [x16]
  add x16, sp, #96
  ldr x6, [x16]
  add x16, sp, #112
  ldr x7, [x16]
  add x16, sp, #128
  ldr x9, [x16]
  mov x16, sp
  str x9, [x16]
  add x16, sp, #144
  ldr x9, [x16]
  add x16, sp, #8
  str x9, [x16]
  add x16, sp, #160
  ldr x9, [x16]
  add x16, sp, #16
  str x9, [x16]
  add x16, sp, #176
  ldr x9, [x16]
  add x16, sp, #24
  str x9, [x16]
  add x16, sp, #192
  ldr x9, [x16]
  add x16, sp, #32
  str x9, [x16]
  add x16, sp, #208
  ldr x9, [x16]
  add x16, sp, #40
  str x9, [x16]
  add x16, sp, #224
  ldr x9, [x16]
  add x16, sp, #48
  str x9, [x16]
  add x16, sp, #240
  ldr x9, [x16]
  add x16, sp, #56
  str x9, [x16]
  add x16, sp, #256
  ldr x9, [x16]
  add x16, sp, #64
  str x9, [x16]
  add x16, sp, #272
  ldr x9, [x16]
  add x16, sp, #72
  str x9, [x16]
  add x16, sp, #288
  ldr x9, [x16]
  add x16, sp, #80
  str x9, [x16]
  add x16, sp, #304
  ldr x9, [x16]
  add x16, sp, #88
  str x9, [x16]
  add x16, sp, #320
  ldr x9, [x16]
  add x16, sp, #96
  str x9, [x16]
  add x16, sp, #336
  ldr x9, [x16]
  add x16, sp, #104
  str x9, [x16]
  add x16, sp, #352
  ldr x9, [x16]
  add x16, sp, #112
  str x9, [x16]
  add x16, sp, #368
  ldr x9, [x16]
  add x16, sp, #120
  str x9, [x16]
  add x16, sp, #384
  ldr x9, [x16]
  add x16, sp, #128
  str x9, [x16]
  add x16, sp, #400
  ldr x9, [x16]
  add x16, sp, #136
  str x9, [x16]
  add x16, sp, #416
  ldr x9, [x16]
  add x16, sp, #144
  str x9, [x16]
  add x16, sp, #432
  ldr x9, [x16]
  add x16, sp, #152
  str x9, [x16]
  add x16, sp, #448
  ldr x9, [x16]
  add x16, sp, #160
  str x9, [x16]
  add x16, sp, #464
  ldr x9, [x16]
  add x16, sp, #168
  str x9, [x16]
  add x16, sp, #480
  ldr x9, [x16]
  add x16, sp, #176
  str x9, [x16]
  add x16, sp, #496
  ldr x9, [x16]
  add x16, sp, #184
  str x9, [x16]
  add x16, sp, #512
  ldr x9, [x16]
  add x16, sp, #192
  str x9, [x16]
  add x16, sp, #528
  ldr x9, [x16]
  add x16, sp, #200
  str x9, [x16]
  add x16, sp, #544
  ldr x9, [x16]
  add x16, sp, #208
  str x9, [x16]
  add x16, sp, #560
  ldr x9, [x16]
  add x16, sp, #216
  str x9, [x16]
  add x16, sp, #576
  ldr x9, [x16]
  add x16, sp, #224
  str x9, [x16]
  add x16, sp, #592
  ldr x9, [x16]
  add x16, sp, #232
  str x9, [x16]
  add x16, sp, #608
  ldr x9, [x16]
  add x16, sp, #240
  str x9, [x16]
  add x16, sp, #624
  ldr x9, [x16]
  add x16, sp, #248
  str x9, [x16]
  bl params_fa40
  add sp, sp, #640
  b .Lret_params_fa40_10
.Lend_if13:
  fmov s0, wzr
.Lret_params_fa40_10:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size params_fa40, .-params_fa40

  .global params_mix
  .type params_mix, %function
params_mix:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #496
  sub x16, x29, #4
  str s0, [x16]
  sub x16, x29, #16
  str x0, [x16]
  sub x16, x29, #20
  str w1, [x16]
  sub x16, x29, #32
  str x2, [x16]
  sub x16, x29, #36
  str s1, [x16]
  sub x16, x29, #40
  str w3, [x16]
  sub x16, x29, #44
  str s2, [x16]
  sub x16, x29, #48
  str s3, [x16]
  sub x16, x29, #56
  str x4, [x16]
  sub x16, x29, #64
  str x5, [x16]
  sub x16, x29, #68
  str w6, [x16]
  sub x16, x29, #72
  str w7, [x16]
  add x16, x29, #16
  ldr x9, [x16]
  sub x16, x29, #80
  str x9, [x16]
  add x16, x29, #24
  ldr x9, [x16]
  sub x16, x29, #88
  str x9, [x16]
  add x16, x29, #32
  ldr x9, [x16]
  sub x16, x29, #96
  str x9, [x16]
  add x16, x29, #40
  ldr w9, [x16]
  sub x16, x29, #100
  str w9, [x16]
  add x16, x29, #48
  ldr x9, [x16]
  sub x16, x29, #112
  str x9, [x16]
  add x16, x29, #56
  ldr x9, [x16]
  sub x16, x29, #120
  str x9, [x16]
  sub x16, x29, #124
  str s4, [x16]
  sub x16, x29, #128
  str s5, [x16]
  sub x16, x29, #132
  str s6, [x16]
  add x16, x29, #64
  ldr x9, [x16]
  sub x16, x29, #144
  str x9, [x16]
  add x16, x29, #72
  ldr w9, [x16]
  sub x16, x29, #148
  str w9, [x16]
  sub x16, x29, #152
  str s7, [x16]
  add x16, x29, #80
  ldr s16, [x16]
  sub x16, x29, #156
  str s16, [x16]
  add x16, x29, #88
  ldr s16, [x16]
  sub x16, x29, #160
  str s16, [x16]
  add x16, x29, #96
  ldr x9, [x16]
  sub x16, x29, #168
  str x9, [x16]
  add x16, x29, #104
  ldr x9, [x16]
  sub x16, x29, #176
  str x9, [x16]
  add x16, x29, #112
  ldr x9, [x16]
  sub x16, x29, #184
  str x9, [x16]
  add x16, x29, #120
  ldr x9, [x16]
  sub x16, x29, #192
  str x9, [x16]
  add x16, x29, #128
  ldr x9, [x16]
  sub x16, x29, #200
  str x9, [x16]
  add x16, x29, #136
  ldr s16, [x16]
  sub x16, x29, #204
  str s16, [x16]
  add x16, x29, #144
  ldr s16, [x16]
  sub x16, x29, #208
  str s16, [x16]
  add x16, x29, #152
  ldr x9, [x16]
  sub x16, x29, #216
  str x9, [x16]
  add x16, x29, #160
  ldr w9, [x16]
  sub x16, x29, #220
  str w9, [x16]
  add x16, x29, #168
  ldr x9, [x16]
  sub x16, x29, #232
  str x9, [x16]
  add x16, x29, #176
  ldr x9, [x16]
  sub x16, x29, #240
  str x9, [x16]
  add x16, x29, #184
  ldr s16, [x16]
  sub x16, x29, #244
  str s16, [x16]
  add x16, x29, #192
  ldr s16, [x16]
  sub x16, x29, #248
  str s16, [x16]
  add x16, x29, #200
  ldr x9, [x16]
  sub x16, x29, #256
  str x9, [x16]
  add x16, x29, #208
  ldr x9, [x16]
  sub x16, x29, #264
  str x9, [x16]
  add x16, x29, #216
  ldr w9, [x16]
  sub x16, x29, #268
  str w9, [x16]
  add x16, x29, #224
  ldr w9, [x16]
  sub x16, x29, #272
  str w9, [x16]
  add x16, x29, #232
  ldr s16, [x16]
  sub x16, x29, #276
  str s16, [x16]
  add x16, x29, #240
  ldr s16, [x16]
  sub x16, x29, #280
  str s16, [x16]
  add x16, x29, #248
  ldr x9, [x16]
  sub x16, x29, #288
  str x9, [x16]
  add x16, x29, #256
  ldr w9, [x16]
  sub x16, x29, #292
  str w9, [x16]
  add x16, x29, #264
  ldr x9, [x16]
  sub x16, x29, #304
  str x9, [x16]
  add x16, x29, #272
  ldr w9, [x16]
  sub x16, x29, #308
  str w9, [x16]
  add x16, x29, #280
  ldr x9, [x16]
  sub x16, x29, #320
  str x9, [x16]
  add x16, x29, #288
  ldr x9, [x16]
  sub x16, x29, #328
  str x9, [x16]
  add x16, x29, #296
  ldr s16, [x16]
  sub x16, x29, #332
  str s16, [x16]
  add x16, x29, #304
  ldr s16, [x16]
  sub x16, x29, #336
  str s16, [x16]
  add x16, x29, #312
  ldr x9, [x16]
  sub x16, x29, #344
  str x9, [x16]
  add x16, x29, #320
  ldr w9, [x16]
  sub x16, x29, #348
  str w9, [x16]
  add x16, x29, #328
  ldr x9, [x16]
  sub x16, x29, #360
  str x9, [x16]
  add x16, x29, #336
  ldr x9, [x16]
  sub x16, x29, #368
  str x9, [x16]
  add x16, x29, #344
  ldr s16, [x16]
  sub x16, x29, #372
  str s16, [x16]
  add x16, x29, #352
  ldr w9, [x16]
  sub x16, x29, #376
  str w9, [x16]
  add x16, x29, #360
  ldr s16, [x16]
  sub x16, x29, #380
  str s16, [x16]
  add x16, x29, #368
  ldr x9, [x16]
  sub x16, x29, #392
  str x9, [x16]
  add x16, x29, #376
  ldr x9, [x16]
  sub x16, x29, #400
  str x9, [x16]
  add x16, x29, #384
  ldr s16, [x16]
  sub x16, x29, #404
  str s16, [x16]
  add x16, x29, #392
  ldr w9, [x16]
  sub x16, x29, #408
  str w9, [x16]
  sub x9, x29, #448
  mov x10, #40
  add x10, x9, x10
.Lzero_15:
  str wzr, [x9], #4
  cmp x9, x10
  b.lt .Lzero_15
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #32
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #36
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #44
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #448
  str s0, [x16]
  sub x16, x29, #48
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #56
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #80
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #112
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #444
  str s0, [x16]
  sub x16, x29, #120
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #124
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #128
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #132
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #440
  str s0, [x16]
  sub x16, x29, #144
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #152
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #156
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #160
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #436
  str s0, [x16]
  sub x16, x29, #176
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #200
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #204
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #208
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #432
  str s0, [x16]
  sub x16, x29, #232
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #240
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #244
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #248
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #428
  str s0, [x16]
  sub x16, x29, #276
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #280
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #304
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #332
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #424
  str s0, [x16]
  sub x16, x29, #336
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #344
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #368
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #372
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #420
  str s0, [x16]
  sub x16, x29, #380
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #392
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #400
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #404
  ldr s0, [x16]
  mov x16, sp
  ldr s1, [x16]
  add sp, sp, #16
  fadd s0, s1, s0
  sub x16, x29, #416
  str s0, [x16]
  sub x9, x29, #488
  mov x10, #40
  add x10, x9, x10
.Lzero_16:
  str wzr, [x9], #4
  cmp x9, x10
  b.lt .Lzero_16
  sub x16, x29, #16
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x16, x29, #20
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #40
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub x16, x29, #488
  str w0, [x16]
  sub x16, x29, #64
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x16, x29, #68
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #72
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub x16, x29, #484
  str w0, [x16]
  sub x16, x29, #88
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x16, x29, #96
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x16, x29, #480
  str w0, [x16]
  sub x16, x29, #148
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #168
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #184
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub x16, x29, #476
  str w0, [x16]
  sub x16, x29, #192
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x16, x29, #216
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #220
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub x16, x29, #472
  str w0, [x16]
  sub x16, x29, #256
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x16, x29, #264
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #268
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub x16, x29, #468
  str w0, [x16]
  sub x16, x29, #272
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #288
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #292
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub x16, x29, #464
  str w0, [x16]
  sub x16, x29, #308
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #320
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #328
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub x16, x29, #460
  str w0, [x16]
  sub x16, x29, #348
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #360
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #376
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #408
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub x16, x29, #456
  str w0, [x16]
  sub x16, x29, #408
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
  cbz w0, .Lelse17
  sub x0, x29, #448
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #10
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr x1, [x16]
  bl putfarray
  add sp, sp, #32
  sub x0, x29, #488
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #10
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr x1, [x16]
  bl putarray
  add sp, sp, #32
  mov w0, #0
  sub x16, x29, #492
  str w0, [x16]
.Lwcond19:
  sub x16, x29, #492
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
  cbz w0, .Lwend20
  sub x0, x29, #488
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #492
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
  sub x0, x29, #448
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #492
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr s0, [x16]
  mov x16, sp
  ldr w1, [x16]
  scvtf s1, w1
  add sp, sp, #16
  fsub s0, s1, s0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #488
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #492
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
  ldr s1, [x16]
  add sp, sp, #16
  fcvtzs w9, s1
  mov x16, x2
  str w9, [x16]
  sub x16, x29, #492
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
  sub x16, x29, #492
  str w1, [x16]
  b .Lwcond19
.Lwend20:
  sub x0, x29, #488
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #448
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #8
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr s0, [x16]
  mov x16, sp
  ldr w1, [x16]
  scvtf s1, w1
  add sp, sp, #16
  fmul s0, s1, s0
  fcvtzs w0, s0
  b .Lret_params_mix_14
  b .Lend_if18
.Lelse17:
  sub x16, x29, #404
  ldr s0, [x16]
  fcvtzs w0, s0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #408
  ldr w0, [x16]
  scvtf s0, w0
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #400
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #392
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #380
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #376
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #372
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #368
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #360
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #348
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #344
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #336
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #332
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #328
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #320
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #308
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #304
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #292
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #288
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #280
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #276
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #272
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #268
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #264
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #256
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #248
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #244
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #240
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #232
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #220
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #216
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #208
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #204
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #200
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #192
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #184
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #176
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #168
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #160
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #156
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #152
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #148
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #144
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #132
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #128
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #124
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #120
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #112
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #100
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #96
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #88
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #80
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #72
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #68
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #64
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #56
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #48
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #44
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x16, x29, #40
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #36
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #448
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #20
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x0, x29, #488
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #4
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  add x16, sp, #16
  ldr x0, [x16]
  add x16, sp, #32
  ldr w1, [x16]
  add x16, sp, #48
  ldr x2, [x16]
  add x16, sp, #64
  ldr s1, [x16]
  add x16, sp, #80
  ldr w3, [x16]
  add x16, sp, #96
  ldr s2, [x16]
  add x16, sp, #112
  ldr s3, [x16]
  add x16, sp, #128
  ldr x4, [x16]
  add x16, sp, #144
  ldr x5, [x16]
  add x16, sp, #160
  ldr w6, [x16]
  add x16, sp, #176
  ldr w7, [x16]
  add x16, sp, #288
  ldr s4, [x16]
  add x16, sp, #304
  ldr s5, [x16]
  add x16, sp, #320
  ldr s6, [x16]
  add x16, sp, #368
  ldr s7, [x16]
  add x16, sp, #192
  ldr x9, [x16]
  mov x16, sp
  str x9, [x16]
  add x16, sp, #208
  ldr x9, [x16]
  add x16, sp, #8
  str x9, [x16]
  add x16, sp, #224
  ldr x9, [x16]
  add x16, sp, #16
  str x9, [x16]
  add x16, sp, #240
  ldr w9, [x16]
  add x16, sp, #24
  str w9, [x16]
  add x16, sp, #256
  ldr x9, [x16]
  add x16, sp, #32
  str x9, [x16]
  add x16, sp, #272
  ldr x9, [x16]
  add x16, sp, #40
  str x9, [x16]
  add x16, sp, #336
  ldr x9, [x16]
  add x16, sp, #48
  str x9, [x16]
  add x16, sp, #352
  ldr w9, [x16]
  add x16, sp, #56
  str w9, [x16]
  add x16, sp, #384
  ldr s16, [x16]
  add x16, sp, #64
  str s16, [x16]
  add x16, sp, #400
  ldr s16, [x16]
  add x16, sp, #72
  str s16, [x16]
  add x16, sp, #416
  ldr x9, [x16]
  add x16, sp, #80
  str x9, [x16]
  add x16, sp, #432
  ldr x9, [x16]
  add x16, sp, #88
  str x9, [x16]
  add x16, sp, #448
  ldr x9, [x16]
  add x16, sp, #96
  str x9, [x16]
  add x16, sp, #464
  ldr x9, [x16]
  add x16, sp, #104
  str x9, [x16]
  add x16, sp, #480
  ldr x9, [x16]
  add x16, sp, #112
  str x9, [x16]
  add x16, sp, #496
  ldr s16, [x16]
  add x16, sp, #120
  str s16, [x16]
  add x16, sp, #512
  ldr s16, [x16]
  add x16, sp, #128
  str s16, [x16]
  add x16, sp, #528
  ldr x9, [x16]
  add x16, sp, #136
  str x9, [x16]
  add x16, sp, #544
  ldr w9, [x16]
  add x16, sp, #144
  str w9, [x16]
  add x16, sp, #560
  ldr x9, [x16]
  add x16, sp, #152
  str x9, [x16]
  add x16, sp, #576
  ldr x9, [x16]
  add x16, sp, #160
  str x9, [x16]
  add x16, sp, #592
  ldr s16, [x16]
  add x16, sp, #168
  str s16, [x16]
  add x16, sp, #608
  ldr s16, [x16]
  add x16, sp, #176
  str s16, [x16]
  add x16, sp, #624
  ldr x9, [x16]
  add x16, sp, #184
  str x9, [x16]
  add x16, sp, #640
  ldr x9, [x16]
  add x16, sp, #192
  str x9, [x16]
  add x16, sp, #656
  ldr w9, [x16]
  add x16, sp, #200
  str w9, [x16]
  add x16, sp, #672
  ldr w9, [x16]
  add x16, sp, #208
  str w9, [x16]
  add x16, sp, #688
  ldr s16, [x16]
  add x16, sp, #216
  str s16, [x16]
  add x16, sp, #704
  ldr s16, [x16]
  add x16, sp, #224
  str s16, [x16]
  add x16, sp, #720
  ldr x9, [x16]
  add x16, sp, #232
  str x9, [x16]
  add x16, sp, #736
  ldr w9, [x16]
  add x16, sp, #240
  str w9, [x16]
  add x16, sp, #752
  ldr x9, [x16]
  add x16, sp, #248
  str x9, [x16]
  add x16, sp, #768
  ldr w9, [x16]
  add x16, sp, #256
  str w9, [x16]
  add x16, sp, #784
  ldr x9, [x16]
  add x16, sp, #264
  str x9, [x16]
  add x16, sp, #800
  ldr x9, [x16]
  add x16, sp, #272
  str x9, [x16]
  add x16, sp, #816
  ldr s16, [x16]
  add x16, sp, #280
  str s16, [x16]
  add x16, sp, #832
  ldr s16, [x16]
  add x16, sp, #288
  str s16, [x16]
  add x16, sp, #848
  ldr x9, [x16]
  add x16, sp, #296
  str x9, [x16]
  add x16, sp, #864
  ldr w9, [x16]
  add x16, sp, #304
  str w9, [x16]
  add x16, sp, #880
  ldr x9, [x16]
  add x16, sp, #312
  str x9, [x16]
  add x16, sp, #896
  ldr x9, [x16]
  add x16, sp, #320
  str x9, [x16]
  add x16, sp, #912
  ldr s16, [x16]
  add x16, sp, #328
  str s16, [x16]
  add x16, sp, #928
  ldr w9, [x16]
  add x16, sp, #336
  str w9, [x16]
  add x16, sp, #944
  ldr s16, [x16]
  add x16, sp, #344
  str s16, [x16]
  add x16, sp, #960
  ldr x9, [x16]
  add x16, sp, #352
  str x9, [x16]
  add x16, sp, #976
  ldr x9, [x16]
  add x16, sp, #360
  str x9, [x16]
  add x16, sp, #992
  ldr s16, [x16]
  add x16, sp, #368
  str s16, [x16]
  add x16, sp, #1008
  ldr w9, [x16]
  add x16, sp, #376
  str w9, [x16]
  bl params_mix
  add sp, sp, #1024
  b .Lret_params_mix_14
.Lend_if18:
  mov w0, #0
.Lret_params_mix_14:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size params_mix, .-params_mix

  .global main
  .type main, %function
main:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #800
  bl getint
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, k
  add  x2, x2, :lo12:k
  mov x16, x2
  str w1, [x16]
  mov w0, #0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #772
  str w1, [x16]
.Lwcond22:
  sub x16, x29, #772
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #40
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend23
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #772
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #12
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
  bl getfarray
  add sp, sp, #16
  sub x16, x29, #772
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
  sub x16, x29, #772
  str w1, [x16]
  b .Lwcond22
.Lwend23:
  mov w0, #0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #772
  str w1, [x16]
.Lwcond24:
  sub x16, x29, #772
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #24
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend25
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #772
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #12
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
  sub x16, x29, #772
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
  sub x16, x29, #772
  str w1, [x16]
  b .Lwcond24
.Lwend25:
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #39
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #38
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #37
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #36
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #35
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #34
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #33
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #32
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #31
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #30
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #29
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #28
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #27
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #26
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #25
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #24
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #23
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #22
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #21
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #20
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #19
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #18
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #17
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #16
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #15
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #14
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #13
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #12
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #11
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #10
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #9
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #8
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #7
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #6
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #5
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #4
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #3
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #2
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #1
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #0
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  add x16, sp, #16
  ldr s1, [x16]
  add x16, sp, #32
  ldr s2, [x16]
  add x16, sp, #48
  ldr s3, [x16]
  add x16, sp, #64
  ldr s4, [x16]
  add x16, sp, #80
  ldr s5, [x16]
  add x16, sp, #96
  ldr s6, [x16]
  add x16, sp, #112
  ldr s7, [x16]
  add x16, sp, #128
  ldr s16, [x16]
  mov x16, sp
  str s16, [x16]
  add x16, sp, #144
  ldr s16, [x16]
  add x16, sp, #8
  str s16, [x16]
  add x16, sp, #160
  ldr s16, [x16]
  add x16, sp, #16
  str s16, [x16]
  add x16, sp, #176
  ldr s16, [x16]
  add x16, sp, #24
  str s16, [x16]
  add x16, sp, #192
  ldr s16, [x16]
  add x16, sp, #32
  str s16, [x16]
  add x16, sp, #208
  ldr s16, [x16]
  add x16, sp, #40
  str s16, [x16]
  add x16, sp, #224
  ldr s16, [x16]
  add x16, sp, #48
  str s16, [x16]
  add x16, sp, #240
  ldr s16, [x16]
  add x16, sp, #56
  str s16, [x16]
  add x16, sp, #256
  ldr s16, [x16]
  add x16, sp, #64
  str s16, [x16]
  add x16, sp, #272
  ldr s16, [x16]
  add x16, sp, #72
  str s16, [x16]
  add x16, sp, #288
  ldr s16, [x16]
  add x16, sp, #80
  str s16, [x16]
  add x16, sp, #304
  ldr s16, [x16]
  add x16, sp, #88
  str s16, [x16]
  add x16, sp, #320
  ldr s16, [x16]
  add x16, sp, #96
  str s16, [x16]
  add x16, sp, #336
  ldr s16, [x16]
  add x16, sp, #104
  str s16, [x16]
  add x16, sp, #352
  ldr s16, [x16]
  add x16, sp, #112
  str s16, [x16]
  add x16, sp, #368
  ldr s16, [x16]
  add x16, sp, #120
  str s16, [x16]
  add x16, sp, #384
  ldr s16, [x16]
  add x16, sp, #128
  str s16, [x16]
  add x16, sp, #400
  ldr s16, [x16]
  add x16, sp, #136
  str s16, [x16]
  add x16, sp, #416
  ldr s16, [x16]
  add x16, sp, #144
  str s16, [x16]
  add x16, sp, #432
  ldr s16, [x16]
  add x16, sp, #152
  str s16, [x16]
  add x16, sp, #448
  ldr s16, [x16]
  add x16, sp, #160
  str s16, [x16]
  add x16, sp, #464
  ldr s16, [x16]
  add x16, sp, #168
  str s16, [x16]
  add x16, sp, #480
  ldr s16, [x16]
  add x16, sp, #176
  str s16, [x16]
  add x16, sp, #496
  ldr s16, [x16]
  add x16, sp, #184
  str s16, [x16]
  add x16, sp, #512
  ldr s16, [x16]
  add x16, sp, #192
  str s16, [x16]
  add x16, sp, #528
  ldr s16, [x16]
  add x16, sp, #200
  str s16, [x16]
  add x16, sp, #544
  ldr s16, [x16]
  add x16, sp, #208
  str s16, [x16]
  add x16, sp, #560
  ldr s16, [x16]
  add x16, sp, #216
  str s16, [x16]
  add x16, sp, #576
  ldr s16, [x16]
  add x16, sp, #224
  str s16, [x16]
  add x16, sp, #592
  ldr s16, [x16]
  add x16, sp, #232
  str s16, [x16]
  add x16, sp, #608
  ldr s16, [x16]
  add x16, sp, #240
  str s16, [x16]
  add x16, sp, #624
  ldr s16, [x16]
  add x16, sp, #248
  str s16, [x16]
  bl params_f40
  add sp, sp, #640
  sub x16, x29, #776
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #35
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #14
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #2
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #15
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #17
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #36
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #26
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #22
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #19
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #18
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #20
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #21
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #3
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #29
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #13
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #24
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #27
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #16
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #11
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #31
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #12
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #0
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #10
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #14
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #9
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #18
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #34
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #5
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #16
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #21
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #17
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #39
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #8
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #25
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #9
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #23
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #33
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #20
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #13
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #10
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #32
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #7
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #6
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #38
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #11
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #1
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #12
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #30
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #19
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #37
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #0
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #28
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #3
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #22
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #7
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #15
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #8
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #5
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #4
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #1
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #4
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #6
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #2
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #23
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  add x16, sp, #16
  ldr w1, [x16]
  add x16, sp, #32
  ldr w2, [x16]
  add x16, sp, #48
  ldr s0, [x16]
  add x16, sp, #64
  ldr w3, [x16]
  add x16, sp, #80
  ldr w4, [x16]
  add x16, sp, #96
  ldr w5, [x16]
  add x16, sp, #112
  ldr s1, [x16]
  add x16, sp, #128
  ldr s2, [x16]
  add x16, sp, #144
  ldr s3, [x16]
  add x16, sp, #160
  ldr w6, [x16]
  add x16, sp, #176
  ldr s4, [x16]
  add x16, sp, #192
  ldr s5, [x16]
  add x16, sp, #208
  ldr w7, [x16]
  add x16, sp, #224
  ldr s6, [x16]
  add x16, sp, #256
  ldr s7, [x16]
  add x16, sp, #240
  ldr w9, [x16]
  mov x16, sp
  str w9, [x16]
  add x16, sp, #272
  ldr s16, [x16]
  add x16, sp, #8
  str s16, [x16]
  add x16, sp, #288
  ldr s16, [x16]
  add x16, sp, #16
  str s16, [x16]
  add x16, sp, #304
  ldr s16, [x16]
  add x16, sp, #24
  str s16, [x16]
  add x16, sp, #320
  ldr s16, [x16]
  add x16, sp, #32
  str s16, [x16]
  add x16, sp, #336
  ldr s16, [x16]
  add x16, sp, #40
  str s16, [x16]
  add x16, sp, #352
  ldr w9, [x16]
  add x16, sp, #48
  str w9, [x16]
  add x16, sp, #368
  ldr s16, [x16]
  add x16, sp, #56
  str s16, [x16]
  add x16, sp, #384
  ldr w9, [x16]
  add x16, sp, #64
  str w9, [x16]
  add x16, sp, #400
  ldr w9, [x16]
  add x16, sp, #72
  str w9, [x16]
  add x16, sp, #416
  ldr s16, [x16]
  add x16, sp, #80
  str s16, [x16]
  add x16, sp, #432
  ldr s16, [x16]
  add x16, sp, #88
  str s16, [x16]
  add x16, sp, #448
  ldr s16, [x16]
  add x16, sp, #96
  str s16, [x16]
  add x16, sp, #464
  ldr s16, [x16]
  add x16, sp, #104
  str s16, [x16]
  add x16, sp, #480
  ldr s16, [x16]
  add x16, sp, #112
  str s16, [x16]
  add x16, sp, #496
  ldr w9, [x16]
  add x16, sp, #120
  str w9, [x16]
  add x16, sp, #512
  ldr s16, [x16]
  add x16, sp, #128
  str s16, [x16]
  add x16, sp, #528
  ldr w9, [x16]
  add x16, sp, #136
  str w9, [x16]
  add x16, sp, #544
  ldr s16, [x16]
  add x16, sp, #144
  str s16, [x16]
  add x16, sp, #560
  ldr s16, [x16]
  add x16, sp, #152
  str s16, [x16]
  add x16, sp, #576
  ldr s16, [x16]
  add x16, sp, #160
  str s16, [x16]
  add x16, sp, #592
  ldr s16, [x16]
  add x16, sp, #168
  str s16, [x16]
  add x16, sp, #608
  ldr w9, [x16]
  add x16, sp, #176
  str w9, [x16]
  add x16, sp, #624
  ldr w9, [x16]
  add x16, sp, #184
  str w9, [x16]
  add x16, sp, #640
  ldr s16, [x16]
  add x16, sp, #192
  str s16, [x16]
  add x16, sp, #656
  ldr s16, [x16]
  add x16, sp, #200
  str s16, [x16]
  add x16, sp, #672
  ldr s16, [x16]
  add x16, sp, #208
  str s16, [x16]
  add x16, sp, #688
  ldr w9, [x16]
  add x16, sp, #216
  str w9, [x16]
  add x16, sp, #704
  ldr s16, [x16]
  add x16, sp, #224
  str s16, [x16]
  add x16, sp, #720
  ldr w9, [x16]
  add x16, sp, #232
  str w9, [x16]
  add x16, sp, #736
  ldr w9, [x16]
  add x16, sp, #240
  str w9, [x16]
  add x16, sp, #752
  ldr s16, [x16]
  add x16, sp, #248
  str s16, [x16]
  add x16, sp, #768
  ldr s16, [x16]
  add x16, sp, #256
  str s16, [x16]
  add x16, sp, #784
  ldr s16, [x16]
  add x16, sp, #264
  str s16, [x16]
  add x16, sp, #800
  ldr s16, [x16]
  add x16, sp, #272
  str s16, [x16]
  add x16, sp, #816
  ldr w9, [x16]
  add x16, sp, #280
  str w9, [x16]
  add x16, sp, #832
  ldr w9, [x16]
  add x16, sp, #288
  str w9, [x16]
  add x16, sp, #848
  ldr w9, [x16]
  add x16, sp, #296
  str w9, [x16]
  add x16, sp, #864
  ldr s16, [x16]
  add x16, sp, #304
  str s16, [x16]
  add x16, sp, #880
  ldr s16, [x16]
  add x16, sp, #312
  str s16, [x16]
  add x16, sp, #896
  ldr s16, [x16]
  add x16, sp, #320
  str s16, [x16]
  add x16, sp, #912
  ldr s16, [x16]
  add x16, sp, #328
  str s16, [x16]
  add x16, sp, #928
  ldr s16, [x16]
  add x16, sp, #336
  str s16, [x16]
  add x16, sp, #944
  ldr s16, [x16]
  add x16, sp, #344
  str s16, [x16]
  add x16, sp, #960
  ldr w9, [x16]
  add x16, sp, #352
  str w9, [x16]
  add x16, sp, #976
  ldr s16, [x16]
  add x16, sp, #360
  str s16, [x16]
  add x16, sp, #992
  ldr w9, [x16]
  add x16, sp, #368
  str w9, [x16]
  add x16, sp, #1008
  ldr s16, [x16]
  add x16, sp, #376
  str s16, [x16]
  bl params_f40_i24
  add sp, sp, #1024
  sub x16, x29, #780
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #39
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #38
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #37
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #36
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #35
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #34
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #33
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #32
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #31
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #30
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #29
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #28
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #27
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #26
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #25
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #24
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #23
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #22
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #21
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #20
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #19
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #18
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #17
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #16
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #15
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #14
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #13
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #12
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #11
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #10
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #9
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #8
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #7
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #6
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #5
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #4
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #3
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #2
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #1
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #0
  sxtw x0, w0
  mov x9, #12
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
  add x16, sp, #32
  ldr x2, [x16]
  add x16, sp, #48
  ldr x3, [x16]
  add x16, sp, #64
  ldr x4, [x16]
  add x16, sp, #80
  ldr x5, [x16]
  add x16, sp, #96
  ldr x6, [x16]
  add x16, sp, #112
  ldr x7, [x16]
  add x16, sp, #128
  ldr x9, [x16]
  mov x16, sp
  str x9, [x16]
  add x16, sp, #144
  ldr x9, [x16]
  add x16, sp, #8
  str x9, [x16]
  add x16, sp, #160
  ldr x9, [x16]
  add x16, sp, #16
  str x9, [x16]
  add x16, sp, #176
  ldr x9, [x16]
  add x16, sp, #24
  str x9, [x16]
  add x16, sp, #192
  ldr x9, [x16]
  add x16, sp, #32
  str x9, [x16]
  add x16, sp, #208
  ldr x9, [x16]
  add x16, sp, #40
  str x9, [x16]
  add x16, sp, #224
  ldr x9, [x16]
  add x16, sp, #48
  str x9, [x16]
  add x16, sp, #240
  ldr x9, [x16]
  add x16, sp, #56
  str x9, [x16]
  add x16, sp, #256
  ldr x9, [x16]
  add x16, sp, #64
  str x9, [x16]
  add x16, sp, #272
  ldr x9, [x16]
  add x16, sp, #72
  str x9, [x16]
  add x16, sp, #288
  ldr x9, [x16]
  add x16, sp, #80
  str x9, [x16]
  add x16, sp, #304
  ldr x9, [x16]
  add x16, sp, #88
  str x9, [x16]
  add x16, sp, #320
  ldr x9, [x16]
  add x16, sp, #96
  str x9, [x16]
  add x16, sp, #336
  ldr x9, [x16]
  add x16, sp, #104
  str x9, [x16]
  add x16, sp, #352
  ldr x9, [x16]
  add x16, sp, #112
  str x9, [x16]
  add x16, sp, #368
  ldr x9, [x16]
  add x16, sp, #120
  str x9, [x16]
  add x16, sp, #384
  ldr x9, [x16]
  add x16, sp, #128
  str x9, [x16]
  add x16, sp, #400
  ldr x9, [x16]
  add x16, sp, #136
  str x9, [x16]
  add x16, sp, #416
  ldr x9, [x16]
  add x16, sp, #144
  str x9, [x16]
  add x16, sp, #432
  ldr x9, [x16]
  add x16, sp, #152
  str x9, [x16]
  add x16, sp, #448
  ldr x9, [x16]
  add x16, sp, #160
  str x9, [x16]
  add x16, sp, #464
  ldr x9, [x16]
  add x16, sp, #168
  str x9, [x16]
  add x16, sp, #480
  ldr x9, [x16]
  add x16, sp, #176
  str x9, [x16]
  add x16, sp, #496
  ldr x9, [x16]
  add x16, sp, #184
  str x9, [x16]
  add x16, sp, #512
  ldr x9, [x16]
  add x16, sp, #192
  str x9, [x16]
  add x16, sp, #528
  ldr x9, [x16]
  add x16, sp, #200
  str x9, [x16]
  add x16, sp, #544
  ldr x9, [x16]
  add x16, sp, #208
  str x9, [x16]
  add x16, sp, #560
  ldr x9, [x16]
  add x16, sp, #216
  str x9, [x16]
  add x16, sp, #576
  ldr x9, [x16]
  add x16, sp, #224
  str x9, [x16]
  add x16, sp, #592
  ldr x9, [x16]
  add x16, sp, #232
  str x9, [x16]
  add x16, sp, #608
  ldr x9, [x16]
  add x16, sp, #240
  str x9, [x16]
  add x16, sp, #624
  ldr x9, [x16]
  add x16, sp, #248
  str x9, [x16]
  bl params_fa40
  add sp, sp, #640
  sub x16, x29, #784
  str s0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #3
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #35
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #34
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #33
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #32
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #2
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #31
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #30
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #1
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #0
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #29
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #28
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #27
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #23
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #22
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #21
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #26
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #20
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #19
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #25
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #24
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #18
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #17
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #16
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #15
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #23
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #22
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #21
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #20
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #14
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #13
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #19
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #18
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #17
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #12
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #11
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #16
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #10
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #15
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #14
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #13
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #9
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #12
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #11
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #10
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #9
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #8
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #7
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #8
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #7
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #6
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #6
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #5
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #4
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #3
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #5
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #4
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #3
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #2
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #2
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #1
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #1
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  sub x0, x29, #768
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #0
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x0, x29, #480
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #0
  sxtw x0, w0
  mov x9, #12
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  adrp x9, k
  add  x9, x9, :lo12:k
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
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  add x16, sp, #16
  ldr x0, [x16]
  add x16, sp, #32
  ldr w1, [x16]
  add x16, sp, #48
  ldr x2, [x16]
  add x16, sp, #64
  ldr s1, [x16]
  add x16, sp, #80
  ldr w3, [x16]
  add x16, sp, #96
  ldr s2, [x16]
  add x16, sp, #112
  ldr s3, [x16]
  add x16, sp, #128
  ldr x4, [x16]
  add x16, sp, #144
  ldr x5, [x16]
  add x16, sp, #160
  ldr w6, [x16]
  add x16, sp, #176
  ldr w7, [x16]
  add x16, sp, #288
  ldr s4, [x16]
  add x16, sp, #304
  ldr s5, [x16]
  add x16, sp, #320
  ldr s6, [x16]
  add x16, sp, #368
  ldr s7, [x16]
  add x16, sp, #192
  ldr x9, [x16]
  mov x16, sp
  str x9, [x16]
  add x16, sp, #208
  ldr x9, [x16]
  add x16, sp, #8
  str x9, [x16]
  add x16, sp, #224
  ldr x9, [x16]
  add x16, sp, #16
  str x9, [x16]
  add x16, sp, #240
  ldr w9, [x16]
  add x16, sp, #24
  str w9, [x16]
  add x16, sp, #256
  ldr x9, [x16]
  add x16, sp, #32
  str x9, [x16]
  add x16, sp, #272
  ldr x9, [x16]
  add x16, sp, #40
  str x9, [x16]
  add x16, sp, #336
  ldr x9, [x16]
  add x16, sp, #48
  str x9, [x16]
  add x16, sp, #352
  ldr w9, [x16]
  add x16, sp, #56
  str w9, [x16]
  add x16, sp, #384
  ldr s16, [x16]
  add x16, sp, #64
  str s16, [x16]
  add x16, sp, #400
  ldr s16, [x16]
  add x16, sp, #72
  str s16, [x16]
  add x16, sp, #416
  ldr x9, [x16]
  add x16, sp, #80
  str x9, [x16]
  add x16, sp, #432
  ldr x9, [x16]
  add x16, sp, #88
  str x9, [x16]
  add x16, sp, #448
  ldr x9, [x16]
  add x16, sp, #96
  str x9, [x16]
  add x16, sp, #464
  ldr x9, [x16]
  add x16, sp, #104
  str x9, [x16]
  add x16, sp, #480
  ldr x9, [x16]
  add x16, sp, #112
  str x9, [x16]
  add x16, sp, #496
  ldr s16, [x16]
  add x16, sp, #120
  str s16, [x16]
  add x16, sp, #512
  ldr s16, [x16]
  add x16, sp, #128
  str s16, [x16]
  add x16, sp, #528
  ldr x9, [x16]
  add x16, sp, #136
  str x9, [x16]
  add x16, sp, #544
  ldr w9, [x16]
  add x16, sp, #144
  str w9, [x16]
  add x16, sp, #560
  ldr x9, [x16]
  add x16, sp, #152
  str x9, [x16]
  add x16, sp, #576
  ldr x9, [x16]
  add x16, sp, #160
  str x9, [x16]
  add x16, sp, #592
  ldr s16, [x16]
  add x16, sp, #168
  str s16, [x16]
  add x16, sp, #608
  ldr s16, [x16]
  add x16, sp, #176
  str s16, [x16]
  add x16, sp, #624
  ldr x9, [x16]
  add x16, sp, #184
  str x9, [x16]
  add x16, sp, #640
  ldr x9, [x16]
  add x16, sp, #192
  str x9, [x16]
  add x16, sp, #656
  ldr w9, [x16]
  add x16, sp, #200
  str w9, [x16]
  add x16, sp, #672
  ldr w9, [x16]
  add x16, sp, #208
  str w9, [x16]
  add x16, sp, #688
  ldr s16, [x16]
  add x16, sp, #216
  str s16, [x16]
  add x16, sp, #704
  ldr s16, [x16]
  add x16, sp, #224
  str s16, [x16]
  add x16, sp, #720
  ldr x9, [x16]
  add x16, sp, #232
  str x9, [x16]
  add x16, sp, #736
  ldr w9, [x16]
  add x16, sp, #240
  str w9, [x16]
  add x16, sp, #752
  ldr x9, [x16]
  add x16, sp, #248
  str x9, [x16]
  add x16, sp, #768
  ldr w9, [x16]
  add x16, sp, #256
  str w9, [x16]
  add x16, sp, #784
  ldr x9, [x16]
  add x16, sp, #264
  str x9, [x16]
  add x16, sp, #800
  ldr x9, [x16]
  add x16, sp, #272
  str x9, [x16]
  add x16, sp, #816
  ldr s16, [x16]
  add x16, sp, #280
  str s16, [x16]
  add x16, sp, #832
  ldr s16, [x16]
  add x16, sp, #288
  str s16, [x16]
  add x16, sp, #848
  ldr x9, [x16]
  add x16, sp, #296
  str x9, [x16]
  add x16, sp, #864
  ldr w9, [x16]
  add x16, sp, #304
  str w9, [x16]
  add x16, sp, #880
  ldr x9, [x16]
  add x16, sp, #312
  str x9, [x16]
  add x16, sp, #896
  ldr x9, [x16]
  add x16, sp, #320
  str x9, [x16]
  add x16, sp, #912
  ldr s16, [x16]
  add x16, sp, #328
  str s16, [x16]
  add x16, sp, #928
  ldr w9, [x16]
  add x16, sp, #336
  str w9, [x16]
  add x16, sp, #944
  ldr s16, [x16]
  add x16, sp, #344
  str s16, [x16]
  add x16, sp, #960
  ldr x9, [x16]
  add x16, sp, #352
  str x9, [x16]
  add x16, sp, #976
  ldr x9, [x16]
  add x16, sp, #360
  str x9, [x16]
  add x16, sp, #992
  ldr s16, [x16]
  add x16, sp, #368
  str s16, [x16]
  add x16, sp, #1008
  ldr w9, [x16]
  add x16, sp, #376
  str w9, [x16]
  bl params_mix
  add sp, sp, #1024
  sub x16, x29, #788
  str w0, [x16]
  sub x16, x29, #776
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl putfloat
  add sp, sp, #16
  mov w0, #10
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  sub x16, x29, #780
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl putfloat
  add sp, sp, #16
  mov w0, #10
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  sub x16, x29, #784
  ldr s0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str s0, [x16]
  mov x16, sp
  ldr s0, [x16]
  bl putfloat
  add sp, sp, #16
  mov w0, #10
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  sub x16, x29, #788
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
  b .Lret_main_21
  mov w0, #0
.Lret_main_21:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size main, .-main
