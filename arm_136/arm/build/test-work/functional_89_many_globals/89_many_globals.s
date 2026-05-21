  .arch armv8-a
  .file "program.sy"


  .bss
  .global a0
  .align 2
a0:
  .zero 4

  .bss
  .global a1
  .align 2
a1:
  .zero 4

  .bss
  .global a2
  .align 2
a2:
  .zero 4

  .bss
  .global a3
  .align 2
a3:
  .zero 4

  .bss
  .global a4
  .align 2
a4:
  .zero 4

  .bss
  .global a5
  .align 2
a5:
  .zero 4

  .bss
  .global a6
  .align 2
a6:
  .zero 4

  .bss
  .global a7
  .align 2
a7:
  .zero 4

  .bss
  .global a8
  .align 2
a8:
  .zero 4

  .bss
  .global a9
  .align 2
a9:
  .zero 4

  .bss
  .global a10
  .align 2
a10:
  .zero 4

  .bss
  .global a11
  .align 2
a11:
  .zero 4

  .bss
  .global a12
  .align 2
a12:
  .zero 4

  .bss
  .global a13
  .align 2
a13:
  .zero 4

  .bss
  .global a14
  .align 2
a14:
  .zero 4

  .bss
  .global a15
  .align 2
a15:
  .zero 4

  .bss
  .global a16
  .align 2
a16:
  .zero 4

  .bss
  .global a17
  .align 2
a17:
  .zero 4

  .bss
  .global a18
  .align 2
a18:
  .zero 4

  .bss
  .global a19
  .align 2
a19:
  .zero 4

  .bss
  .global a20
  .align 2
a20:
  .zero 4

  .bss
  .global a21
  .align 2
a21:
  .zero 4

  .bss
  .global a22
  .align 2
a22:
  .zero 4

  .bss
  .global a23
  .align 2
a23:
  .zero 4

  .bss
  .global a24
  .align 2
a24:
  .zero 4

  .bss
  .global a25
  .align 2
a25:
  .zero 4

  .bss
  .global a26
  .align 2
a26:
  .zero 4

  .bss
  .global a27
  .align 2
a27:
  .zero 4

  .bss
  .global a28
  .align 2
a28:
  .zero 4

  .bss
  .global a29
  .align 2
a29:
  .zero 4

  .bss
  .global a30
  .align 2
a30:
  .zero 4

  .bss
  .global a31
  .align 2
a31:
  .zero 4

  .bss
  .global a32
  .align 2
a32:
  .zero 4

  .bss
  .global a33
  .align 2
a33:
  .zero 4

  .bss
  .global a34
  .align 2
a34:
  .zero 4

  .bss
  .global a35
  .align 2
a35:
  .zero 4

  .bss
  .global a36
  .align 2
a36:
  .zero 4

  .bss
  .global a37
  .align 2
a37:
  .zero 4

  .bss
  .global a38
  .align 2
a38:
  .zero 4

  .bss
  .global a39
  .align 2
a39:
  .zero 4

  .text

  .global testParam8
  .type testParam8, %function
testParam8:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #32
  sub x16, x29, #4
  str w0, [x16]
  sub x16, x29, #8
  str w1, [x16]
  sub x16, x29, #12
  str w2, [x16]
  sub x16, x29, #16
  str w3, [x16]
  sub x16, x29, #20
  str w4, [x16]
  sub x16, x29, #24
  str w5, [x16]
  sub x16, x29, #28
  str w6, [x16]
  sub x16, x29, #32
  str w7, [x16]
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
  b .Lret_testParam8_0
  mov w0, #0
.Lret_testParam8_0:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size testParam8, .-testParam8

  .global testParam16
  .type testParam16, %function
testParam16:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #64
  sub x16, x29, #4
  str w0, [x16]
  sub x16, x29, #8
  str w1, [x16]
  sub x16, x29, #12
  str w2, [x16]
  sub x16, x29, #16
  str w3, [x16]
  sub x16, x29, #20
  str w4, [x16]
  sub x16, x29, #24
  str w5, [x16]
  sub x16, x29, #28
  str w6, [x16]
  sub x16, x29, #32
  str w7, [x16]
  add x16, x29, #16
  ldr w9, [x16]
  sub x16, x29, #36
  str w9, [x16]
  add x16, x29, #24
  ldr w9, [x16]
  sub x16, x29, #40
  str w9, [x16]
  add x16, x29, #32
  ldr w9, [x16]
  sub x16, x29, #44
  str w9, [x16]
  add x16, x29, #40
  ldr w9, [x16]
  sub x16, x29, #48
  str w9, [x16]
  add x16, x29, #48
  ldr w9, [x16]
  sub x16, x29, #52
  str w9, [x16]
  add x16, x29, #56
  ldr w9, [x16]
  sub x16, x29, #56
  str w9, [x16]
  add x16, x29, #64
  ldr w9, [x16]
  sub x16, x29, #60
  str w9, [x16]
  add x16, x29, #72
  ldr w9, [x16]
  sub x16, x29, #64
  str w9, [x16]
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
  sub w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #20
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #24
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #28
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #32
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #36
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
  b .Lret_testParam16_1
  mov w0, #0
.Lret_testParam16_1:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size testParam16, .-testParam16

  .global testParam32
  .type testParam32, %function
testParam32:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #128
  sub x16, x29, #4
  str w0, [x16]
  sub x16, x29, #8
  str w1, [x16]
  sub x16, x29, #12
  str w2, [x16]
  sub x16, x29, #16
  str w3, [x16]
  sub x16, x29, #20
  str w4, [x16]
  sub x16, x29, #24
  str w5, [x16]
  sub x16, x29, #28
  str w6, [x16]
  sub x16, x29, #32
  str w7, [x16]
  add x16, x29, #16
  ldr w9, [x16]
  sub x16, x29, #36
  str w9, [x16]
  add x16, x29, #24
  ldr w9, [x16]
  sub x16, x29, #40
  str w9, [x16]
  add x16, x29, #32
  ldr w9, [x16]
  sub x16, x29, #44
  str w9, [x16]
  add x16, x29, #40
  ldr w9, [x16]
  sub x16, x29, #48
  str w9, [x16]
  add x16, x29, #48
  ldr w9, [x16]
  sub x16, x29, #52
  str w9, [x16]
  add x16, x29, #56
  ldr w9, [x16]
  sub x16, x29, #56
  str w9, [x16]
  add x16, x29, #64
  ldr w9, [x16]
  sub x16, x29, #60
  str w9, [x16]
  add x16, x29, #72
  ldr w9, [x16]
  sub x16, x29, #64
  str w9, [x16]
  add x16, x29, #80
  ldr w9, [x16]
  sub x16, x29, #68
  str w9, [x16]
  add x16, x29, #88
  ldr w9, [x16]
  sub x16, x29, #72
  str w9, [x16]
  add x16, x29, #96
  ldr w9, [x16]
  sub x16, x29, #76
  str w9, [x16]
  add x16, x29, #104
  ldr w9, [x16]
  sub x16, x29, #80
  str w9, [x16]
  add x16, x29, #112
  ldr w9, [x16]
  sub x16, x29, #84
  str w9, [x16]
  add x16, x29, #120
  ldr w9, [x16]
  sub x16, x29, #88
  str w9, [x16]
  add x16, x29, #128
  ldr w9, [x16]
  sub x16, x29, #92
  str w9, [x16]
  add x16, x29, #136
  ldr w9, [x16]
  sub x16, x29, #96
  str w9, [x16]
  add x16, x29, #144
  ldr w9, [x16]
  sub x16, x29, #100
  str w9, [x16]
  add x16, x29, #152
  ldr w9, [x16]
  sub x16, x29, #104
  str w9, [x16]
  add x16, x29, #160
  ldr w9, [x16]
  sub x16, x29, #108
  str w9, [x16]
  add x16, x29, #168
  ldr w9, [x16]
  sub x16, x29, #112
  str w9, [x16]
  add x16, x29, #176
  ldr w9, [x16]
  sub x16, x29, #116
  str w9, [x16]
  add x16, x29, #184
  ldr w9, [x16]
  sub x16, x29, #120
  str w9, [x16]
  add x16, x29, #192
  ldr w9, [x16]
  sub x16, x29, #124
  str w9, [x16]
  add x16, x29, #200
  ldr w9, [x16]
  sub x16, x29, #128
  str w9, [x16]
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
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #36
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
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #76
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #80
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #84
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #88
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #92
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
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
  b .Lret_testParam32_2
  mov w0, #0
.Lret_testParam32_2:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size testParam32, .-testParam32

  .global main
  .type main, %function
main:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  mov w0, #0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a0
  add  x2, x2, :lo12:a0
  mov x16, x2
  str w1, [x16]
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a1
  add  x2, x2, :lo12:a1
  mov x16, x2
  str w1, [x16]
  mov w0, #2
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a2
  add  x2, x2, :lo12:a2
  mov x16, x2
  str w1, [x16]
  mov w0, #3
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a3
  add  x2, x2, :lo12:a3
  mov x16, x2
  str w1, [x16]
  mov w0, #4
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a4
  add  x2, x2, :lo12:a4
  mov x16, x2
  str w1, [x16]
  mov w0, #5
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a5
  add  x2, x2, :lo12:a5
  mov x16, x2
  str w1, [x16]
  mov w0, #6
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a6
  add  x2, x2, :lo12:a6
  mov x16, x2
  str w1, [x16]
  mov w0, #7
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a7
  add  x2, x2, :lo12:a7
  mov x16, x2
  str w1, [x16]
  mov w0, #8
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a8
  add  x2, x2, :lo12:a8
  mov x16, x2
  str w1, [x16]
  mov w0, #9
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a9
  add  x2, x2, :lo12:a9
  mov x16, x2
  str w1, [x16]
  mov w0, #0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a10
  add  x2, x2, :lo12:a10
  mov x16, x2
  str w1, [x16]
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a11
  add  x2, x2, :lo12:a11
  mov x16, x2
  str w1, [x16]
  mov w0, #2
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a12
  add  x2, x2, :lo12:a12
  mov x16, x2
  str w1, [x16]
  mov w0, #3
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a13
  add  x2, x2, :lo12:a13
  mov x16, x2
  str w1, [x16]
  mov w0, #4
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a14
  add  x2, x2, :lo12:a14
  mov x16, x2
  str w1, [x16]
  mov w0, #5
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a15
  add  x2, x2, :lo12:a15
  mov x16, x2
  str w1, [x16]
  mov w0, #6
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a16
  add  x2, x2, :lo12:a16
  mov x16, x2
  str w1, [x16]
  mov w0, #7
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a17
  add  x2, x2, :lo12:a17
  mov x16, x2
  str w1, [x16]
  mov w0, #8
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a18
  add  x2, x2, :lo12:a18
  mov x16, x2
  str w1, [x16]
  mov w0, #9
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a19
  add  x2, x2, :lo12:a19
  mov x16, x2
  str w1, [x16]
  mov w0, #0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a20
  add  x2, x2, :lo12:a20
  mov x16, x2
  str w1, [x16]
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a21
  add  x2, x2, :lo12:a21
  mov x16, x2
  str w1, [x16]
  mov w0, #2
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a22
  add  x2, x2, :lo12:a22
  mov x16, x2
  str w1, [x16]
  mov w0, #3
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a23
  add  x2, x2, :lo12:a23
  mov x16, x2
  str w1, [x16]
  mov w0, #4
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a24
  add  x2, x2, :lo12:a24
  mov x16, x2
  str w1, [x16]
  mov w0, #5
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a25
  add  x2, x2, :lo12:a25
  mov x16, x2
  str w1, [x16]
  mov w0, #6
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a26
  add  x2, x2, :lo12:a26
  mov x16, x2
  str w1, [x16]
  mov w0, #7
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a27
  add  x2, x2, :lo12:a27
  mov x16, x2
  str w1, [x16]
  mov w0, #8
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a28
  add  x2, x2, :lo12:a28
  mov x16, x2
  str w1, [x16]
  mov w0, #9
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a29
  add  x2, x2, :lo12:a29
  mov x16, x2
  str w1, [x16]
  mov w0, #0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a30
  add  x2, x2, :lo12:a30
  mov x16, x2
  str w1, [x16]
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a31
  add  x2, x2, :lo12:a31
  mov x16, x2
  str w1, [x16]
  mov w0, #4
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a32
  add  x2, x2, :lo12:a32
  mov x16, x2
  str w1, [x16]
  mov w0, #5
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a33
  add  x2, x2, :lo12:a33
  mov x16, x2
  str w1, [x16]
  mov w0, #6
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a34
  add  x2, x2, :lo12:a34
  mov x16, x2
  str w1, [x16]
  mov w0, #7
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a35
  add  x2, x2, :lo12:a35
  mov x16, x2
  str w1, [x16]
  mov w0, #8
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a36
  add  x2, x2, :lo12:a36
  mov x16, x2
  str w1, [x16]
  mov w0, #9
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a37
  add  x2, x2, :lo12:a37
  mov x16, x2
  str w1, [x16]
  mov w0, #0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a38
  add  x2, x2, :lo12:a38
  mov x16, x2
  str w1, [x16]
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a39
  add  x2, x2, :lo12:a39
  mov x16, x2
  str w1, [x16]
  adrp x9, a7
  add  x9, x9, :lo12:a7
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a6
  add  x9, x9, :lo12:a6
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a5
  add  x9, x9, :lo12:a5
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a4
  add  x9, x9, :lo12:a4
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a3
  add  x9, x9, :lo12:a3
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a2
  add  x9, x9, :lo12:a2
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a1
  add  x9, x9, :lo12:a1
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a0
  add  x9, x9, :lo12:a0
  mov x16, x9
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
  ldr w3, [x16]
  add x16, sp, #64
  ldr w4, [x16]
  add x16, sp, #80
  ldr w5, [x16]
  add x16, sp, #96
  ldr w6, [x16]
  add x16, sp, #112
  ldr w7, [x16]
  bl testParam8
  add sp, sp, #128
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a0
  add  x2, x2, :lo12:a0
  mov x16, x2
  str w1, [x16]
  adrp x9, a0
  add  x9, x9, :lo12:a0
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putint
  add sp, sp, #16
  adrp x9, a15
  add  x9, x9, :lo12:a15
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a14
  add  x9, x9, :lo12:a14
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a13
  add  x9, x9, :lo12:a13
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a12
  add  x9, x9, :lo12:a12
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a11
  add  x9, x9, :lo12:a11
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a10
  add  x9, x9, :lo12:a10
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a9
  add  x9, x9, :lo12:a9
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a8
  add  x9, x9, :lo12:a8
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a39
  add  x9, x9, :lo12:a39
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a38
  add  x9, x9, :lo12:a38
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a37
  add  x9, x9, :lo12:a37
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a36
  add  x9, x9, :lo12:a36
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a35
  add  x9, x9, :lo12:a35
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a34
  add  x9, x9, :lo12:a34
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a33
  add  x9, x9, :lo12:a33
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a32
  add  x9, x9, :lo12:a32
  mov x16, x9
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
  ldr w3, [x16]
  add x16, sp, #64
  ldr w4, [x16]
  add x16, sp, #80
  ldr w5, [x16]
  add x16, sp, #96
  ldr w6, [x16]
  add x16, sp, #112
  ldr w7, [x16]
  add x16, sp, #128
  ldr w9, [x16]
  mov x16, sp
  str w9, [x16]
  add x16, sp, #144
  ldr w9, [x16]
  add x16, sp, #8
  str w9, [x16]
  add x16, sp, #160
  ldr w9, [x16]
  add x16, sp, #16
  str w9, [x16]
  add x16, sp, #176
  ldr w9, [x16]
  add x16, sp, #24
  str w9, [x16]
  add x16, sp, #192
  ldr w9, [x16]
  add x16, sp, #32
  str w9, [x16]
  add x16, sp, #208
  ldr w9, [x16]
  add x16, sp, #40
  str w9, [x16]
  add x16, sp, #224
  ldr w9, [x16]
  add x16, sp, #48
  str w9, [x16]
  add x16, sp, #240
  ldr w9, [x16]
  add x16, sp, #56
  str w9, [x16]
  bl testParam16
  add sp, sp, #256
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a0
  add  x2, x2, :lo12:a0
  mov x16, x2
  str w1, [x16]
  adrp x9, a0
  add  x9, x9, :lo12:a0
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putint
  add sp, sp, #16
  adrp x9, a31
  add  x9, x9, :lo12:a31
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a30
  add  x9, x9, :lo12:a30
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a29
  add  x9, x9, :lo12:a29
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a28
  add  x9, x9, :lo12:a28
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a27
  add  x9, x9, :lo12:a27
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a26
  add  x9, x9, :lo12:a26
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a25
  add  x9, x9, :lo12:a25
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a24
  add  x9, x9, :lo12:a24
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a23
  add  x9, x9, :lo12:a23
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a22
  add  x9, x9, :lo12:a22
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a21
  add  x9, x9, :lo12:a21
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a20
  add  x9, x9, :lo12:a20
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a19
  add  x9, x9, :lo12:a19
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a18
  add  x9, x9, :lo12:a18
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a17
  add  x9, x9, :lo12:a17
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a16
  add  x9, x9, :lo12:a16
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a15
  add  x9, x9, :lo12:a15
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a14
  add  x9, x9, :lo12:a14
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a13
  add  x9, x9, :lo12:a13
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a12
  add  x9, x9, :lo12:a12
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a11
  add  x9, x9, :lo12:a11
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a10
  add  x9, x9, :lo12:a10
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a9
  add  x9, x9, :lo12:a9
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a8
  add  x9, x9, :lo12:a8
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a7
  add  x9, x9, :lo12:a7
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a6
  add  x9, x9, :lo12:a6
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a5
  add  x9, x9, :lo12:a5
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a4
  add  x9, x9, :lo12:a4
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a3
  add  x9, x9, :lo12:a3
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a2
  add  x9, x9, :lo12:a2
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a1
  add  x9, x9, :lo12:a1
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, a0
  add  x9, x9, :lo12:a0
  mov x16, x9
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
  ldr w3, [x16]
  add x16, sp, #64
  ldr w4, [x16]
  add x16, sp, #80
  ldr w5, [x16]
  add x16, sp, #96
  ldr w6, [x16]
  add x16, sp, #112
  ldr w7, [x16]
  add x16, sp, #128
  ldr w9, [x16]
  mov x16, sp
  str w9, [x16]
  add x16, sp, #144
  ldr w9, [x16]
  add x16, sp, #8
  str w9, [x16]
  add x16, sp, #160
  ldr w9, [x16]
  add x16, sp, #16
  str w9, [x16]
  add x16, sp, #176
  ldr w9, [x16]
  add x16, sp, #24
  str w9, [x16]
  add x16, sp, #192
  ldr w9, [x16]
  add x16, sp, #32
  str w9, [x16]
  add x16, sp, #208
  ldr w9, [x16]
  add x16, sp, #40
  str w9, [x16]
  add x16, sp, #224
  ldr w9, [x16]
  add x16, sp, #48
  str w9, [x16]
  add x16, sp, #240
  ldr w9, [x16]
  add x16, sp, #56
  str w9, [x16]
  add x16, sp, #256
  ldr w9, [x16]
  add x16, sp, #64
  str w9, [x16]
  add x16, sp, #272
  ldr w9, [x16]
  add x16, sp, #72
  str w9, [x16]
  add x16, sp, #288
  ldr w9, [x16]
  add x16, sp, #80
  str w9, [x16]
  add x16, sp, #304
  ldr w9, [x16]
  add x16, sp, #88
  str w9, [x16]
  add x16, sp, #320
  ldr w9, [x16]
  add x16, sp, #96
  str w9, [x16]
  add x16, sp, #336
  ldr w9, [x16]
  add x16, sp, #104
  str w9, [x16]
  add x16, sp, #352
  ldr w9, [x16]
  add x16, sp, #112
  str w9, [x16]
  add x16, sp, #368
  ldr w9, [x16]
  add x16, sp, #120
  str w9, [x16]
  add x16, sp, #384
  ldr w9, [x16]
  add x16, sp, #128
  str w9, [x16]
  add x16, sp, #400
  ldr w9, [x16]
  add x16, sp, #136
  str w9, [x16]
  add x16, sp, #416
  ldr w9, [x16]
  add x16, sp, #144
  str w9, [x16]
  add x16, sp, #432
  ldr w9, [x16]
  add x16, sp, #152
  str w9, [x16]
  add x16, sp, #448
  ldr w9, [x16]
  add x16, sp, #160
  str w9, [x16]
  add x16, sp, #464
  ldr w9, [x16]
  add x16, sp, #168
  str w9, [x16]
  add x16, sp, #480
  ldr w9, [x16]
  add x16, sp, #176
  str w9, [x16]
  add x16, sp, #496
  ldr w9, [x16]
  add x16, sp, #184
  str w9, [x16]
  bl testParam32
  add sp, sp, #512
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, a0
  add  x2, x2, :lo12:a0
  mov x16, x2
  str w1, [x16]
  adrp x9, a0
  add  x9, x9, :lo12:a0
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
  b .Lret_main_3
  mov w0, #0
.Lret_main_3:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size main, .-main
