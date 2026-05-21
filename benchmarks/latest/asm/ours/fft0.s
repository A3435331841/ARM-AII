	.arch armv8-a

	.data
	.global mod
	.align 2
mod:
	.word 998244353
	.data
	.global maxlen
	.align 2
maxlen:
	.word 2097152
	.comm d, 4, 8
	.comm temp, 8388608, 8
	.comm a, 8388608, 8
	.comm b, 8388608, 8
	.comm c, 8388608, 8
	.text
	.global getint,getch,getfloat,getarray,getfarray
	.global putint,putch,putfloat,putarray,putfarray,putf
	.global starttime,stoptime

	.global multiply
	.type multiply, %function
multiply:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #288
.Lmultiply_entry:
	sub x8, x29, #272
	sub x17, x29, #8
	str x8, [x17]
	str w0, [x8]
	sub x8, x29, #280
	sub x17, x29, #16
	str x8, [x17]
	str w1, [x8]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #24
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#0
	b.ne .Lmultiply_if.end1
	b .Lmultiply_if.then0
.Lmultiply_if.then0:
	movz w8, #0
	mov w0,w8
	b .multiply_exit
.Lmultiply_if.end1:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #56
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#1
	b.ne .Lmultiply_if.end3
	b .Lmultiply_if.then2
.Lmultiply_if.then2:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #80
	str w8, [x17]
	mov w14,w8
	adrp x8, mod
	add x8,x8,:lo12:mod
	sub x17, x29, #88
	str x8, [x17]
	sub x17, x29, #88
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #96
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	sdiv w10,w8,w9
	msub w8,w10,w9,w8
	mov w0,w8
	b .multiply_exit
.Lmultiply_if.end3:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #112
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #120
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#1
	sub x17, x29, #136
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #112
	ldr w0, [x17]
	sub x17, x29, #136
	ldr w1, [x17]
	bl multiply
	sub x17, x29, #144
	str w0, [x17]
	sub x17, x29, #144
	ldr w8, [x17]
	sub x17, x29, #144
	ldr w9, [x17]
	add w8,w8,w9
	sub x17, x29, #152
	str w8, [x17]
	mov w14,w8
	adrp x8, mod
	add x8,x8,:lo12:mod
	sub x17, x29, #160
	str x8, [x17]
	sub x17, x29, #160
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #168
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	sdiv w10,w8,w9
	msub w8,w10,w9,w8
	sub x17, x29, #176
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #184
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	mov w11,w8
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w10,w10,w8,lt
	asr w10,w10,#1
	lsl w10,w10,#1
	sub w8,w11,w10
	sub x17, x29, #200
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	cmp w8,#1
	b.ne .Lmultiply_if.else6
	b .Lmultiply_if.then4
.Lmultiply_if.then4:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #224
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #176
	ldr w8, [x17]
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #232
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	adrp x8, mod
	add x8,x8,:lo12:mod
	sub x17, x29, #240
	str x8, [x17]
	sub x17, x29, #240
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #248
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	sdiv w10,w8,w9
	msub w8,w10,w9,w8
	mov w0,w8
	b .multiply_exit
.Lmultiply_if.else6:
	sub x17, x29, #176
	ldr w0, [x17]
	b .multiply_exit
.multiply_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret

	.global power
	.type power, %function
power:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #176
.Lpower_entry:
	sub x8, x29, #168
	sub x17, x29, #8
	str x8, [x17]
	str w0, [x8]
	sub x8, x29, #176
	sub x17, x29, #16
	str x8, [x17]
	str w1, [x8]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #24
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#0
	b.ne .Lpower_if.end8
	b .Lpower_if.then7
.Lpower_if.then7:
	movz w8, #1
	mov w0,w8
	b .power_exit
.Lpower_if.end8:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #56
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #64
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#1
	sub x17, x29, #80
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #56
	ldr w0, [x17]
	sub x17, x29, #80
	ldr w1, [x17]
	bl power
	sub x17, x29, #88
	str w0, [x17]
	sub x17, x29, #88
	ldr w0, [x17]
	sub x17, x29, #88
	ldr w1, [x17]
	bl multiply
	sub x17, x29, #96
	str w0, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #104
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	mov w11,w8
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w10,w10,w8,lt
	asr w10,w10,#1
	lsl w10,w10,#1
	sub w8,w11,w10
	sub x17, x29, #120
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	cmp w8,#1
	b.ne .Lpower_if.else11
	b .Lpower_if.then9
.Lpower_if.then9:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #144
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #96
	ldr w0, [x17]
	sub x17, x29, #144
	ldr w1, [x17]
	bl multiply
	sub x17, x29, #152
	str w0, [x17]
	sub x17, x29, #152
	ldr w0, [x17]
	b .power_exit
.Lpower_if.else11:
	sub x17, x29, #96
	ldr w0, [x17]
	b .power_exit
.power_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret

	.global memmove
	.type memmove, %function
memmove:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #176
.Lmemmove_entry:
	sub x8, x29, #152
	sub x17, x29, #8
	str x8, [x17]
	str x0, [x8]
	sub x8, x29, #160
	sub x17, x29, #16
	str x8, [x17]
	str w1, [x8]
	sub x8, x29, #168
	sub x17, x29, #24
	str x8, [x17]
	str x2, [x8]
	sub x8, x29, #176
	sub x17, x29, #32
	str x8, [x17]
	str w3, [x8]
	movz w8, #0
	sub x17, x29, #40
	str w8, [x17]
	mov w14,w8
	movz w8, #1
	sub x17, x29, #48
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
	sub x17, x29, #56
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lmemmove_while.cond12
.Lmemmove_while.cond12:
	sub x17, x29, #32
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #64
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #56
	ldr w8, [x17]
	mov w9,w14
	cmp w8,w9
	b.ge .Lmemmove_while.end14
	b .Lmemmove_while.body13
.Lmemmove_while.body13:
	sub x17, x29, #24
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #80
	str x8, [x17]
	sub x17, x29, #80
	ldr x9, [x17]
	sub x17, x29, #56
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #88
	str x8, [x17]
	sub x17, x29, #88
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #96
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #104
	str x8, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #56
	ldr w9, [x17]
	add w8,w8,w9
	sub x17, x29, #120
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #104
	ldr x9, [x17]
	sub x17, x29, #120
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #128
	str x8, [x17]
	sub x17, x29, #128
	ldr x9, [x17]
	sub x17, x29, #96
	ldr w8, [x17]
	str w8, [x9]
	sub x17, x29, #56
	ldr w8, [x17]
	add w8,w8,#1
	sub x17, x29, #136
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	sub x17, x29, #56
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lmemmove_while.cond12
.Lmemmove_while.end14:
	sub x17, x29, #56
	ldr w0, [x17]
	b .memmove_exit
.memmove_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret

	.global fft
	.type fft, %function
fft:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #1104
.Lfft_entry:
	sub x8, x29, #1064
	sub x17, x29, #8
	str x8, [x17]
	str x0, [x8]
	sub x8, x29, #1072
	sub x17, x29, #16
	str x8, [x17]
	str w1, [x8]
	sub x8, x29, #1080
	sub x17, x29, #24
	str x8, [x17]
	str w2, [x8]
	sub x8, x29, #1088
	sub x17, x29, #32
	str x8, [x17]
	str w3, [x8]
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #40
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#1
	b.ne .Lfft_if.end16
	b .Lfft_if.then15
.Lfft_if.then15:
	movz w8, #1
	mov w0,w8
	b .fft_exit
.Lfft_if.end16:
	sub x8, x29, #1096
	sub x17, x29, #72
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #72
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	adrp x8, temp
	add x8,x8,:lo12:temp
	sub x17, x29, #88
	str x8, [x17]
	adrp x8, temp
	add x8,x8,:lo12:temp
	sub x17, x29, #96
	str x8, [x17]
	movz w8, #2
	sub x17, x29, #104
	str w8, [x17]
	mov w14,w8
	movz w8, #0
	sub x17, x29, #112
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #120
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #128
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #136
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #144
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lfft_while.cond17
.Lfft_while.cond17:
	sub x17, x29, #72
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #152
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #160
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	cmp w8,w9
	b.ge .Lfft_while.end19
	b .Lfft_while.body18
.Lfft_while.body18:
	sub x17, x29, #72
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	mov w11,w8
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w10,w10,w8,lt
	asr w10,w10,#1
	lsl w10,w10,#1
	sub w8,w11,w10
	sub x17, x29, #184
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#0
	b.ne .Lfft_if.else22
	b .Lfft_if.then20
.Lfft_if.then20:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #200
	str x8, [x17]
	sub x17, x29, #72
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #208
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #216
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #224
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #200
	ldr x9, [x17]
	sub x17, x29, #224
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #232
	str x8, [x17]
	sub x17, x29, #232
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #240
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #72
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#1
	sub x17, x29, #256
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #96
	ldr x9, [x17]
	sub x17, x29, #256
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #264
	str x8, [x17]
	sub x17, x29, #264
	ldr x9, [x17]
	sub x17, x29, #240
	ldr w8, [x17]
	str w8, [x9]
	b .Lfft_if.end21
.Lfft_if.else22:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #272
	str x8, [x17]
	sub x17, x29, #72
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #280
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #288
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #296
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #272
	ldr x9, [x17]
	sub x17, x29, #296
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #304
	str x8, [x17]
	sub x17, x29, #304
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #312
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#1
	sub x17, x29, #328
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #72
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#1
	sub x17, x29, #344
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #352
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #88
	ldr x9, [x17]
	sub x17, x29, #352
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #360
	str x8, [x17]
	sub x17, x29, #360
	ldr x9, [x17]
	sub x17, x29, #312
	ldr w8, [x17]
	str w8, [x9]
	b .Lfft_if.end21
.Lfft_if.end21:
	sub x17, x29, #72
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #72
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lfft_while.cond17
.Lfft_while.end19:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #384
	str x8, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #392
	str w8, [x17]
	mov w14,w8
	adrp x8, temp
	add x8,x8,:lo12:temp
	sub x17, x29, #400
	str x8, [x17]
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #408
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #384
	ldr x0, [x17]
	sub x17, x29, #392
	ldr w1, [x17]
	sub x17, x29, #400
	ldr x2, [x17]
	sub x17, x29, #408
	ldr w3, [x17]
	bl memmove
	sub x17, x29, #416
	str w0, [x17]
	sub x17, x29, #8
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #424
	str x8, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #432
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #440
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#1
	sub x17, x29, #456
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #32
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #464
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w12
	sub x17, x29, #472
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #464
	ldr w0, [x17]
	sub x17, x29, #472
	ldr w1, [x17]
	bl multiply
	sub x17, x29, #480
	str w0, [x17]
	sub x17, x29, #424
	ldr x0, [x17]
	sub x17, x29, #432
	ldr w1, [x17]
	sub x17, x29, #456
	ldr w2, [x17]
	sub x17, x29, #480
	ldr w3, [x17]
	bl fft
	sub x17, x29, #488
	str w0, [x17]
	sub x17, x29, #8
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #496
	str x8, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #504
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #512
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#1
	sub x17, x29, #528
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #504
	ldr w8, [x17]
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #536
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w12
	sub x17, x29, #544
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#1
	sub x17, x29, #560
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #32
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #568
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w12
	sub x17, x29, #576
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #568
	ldr w0, [x17]
	sub x17, x29, #576
	ldr w1, [x17]
	bl multiply
	sub x17, x29, #584
	str w0, [x17]
	sub x17, x29, #496
	ldr x0, [x17]
	sub x17, x29, #536
	ldr w1, [x17]
	sub x17, x29, #560
	ldr w2, [x17]
	sub x17, x29, #584
	ldr w3, [x17]
	bl fft
	sub x17, x29, #592
	str w0, [x17]
	movz w8, #0
	sub x17, x29, #72
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	movz w8, #1
	sub x17, x29, #608
	str w8, [x17]
	mov w14,w8
	adrp x8, mod
	add x8,x8,:lo12:mod
	sub x17, x29, #616
	str x8, [x17]
	adrp x8, mod
	add x8,x8,:lo12:mod
	sub x17, x29, #624
	str x8, [x17]
	adrp x8, mod
	add x8,x8,:lo12:mod
	sub x17, x29, #632
	str x8, [x17]
	movz w8, #2
	sub x17, x29, #640
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #648
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #656
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #664
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lfft_while.cond23
.Lfft_while.cond23:
	sub x17, x29, #72
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #672
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #680
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#1
	sub x17, x29, #696
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #672
	ldr w8, [x17]
	mov w9,w14
	cmp w8,w9
	b.ge .Lfft_while.end25
	b .Lfft_while.body24
.Lfft_while.body24:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #712
	str x8, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #720
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #72
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #728
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #736
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #712
	ldr x9, [x17]
	sub x17, x29, #736
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #744
	str x8, [x17]
	sub x17, x29, #744
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #752
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #760
	str x8, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #768
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #72
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #776
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #784
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#1
	sub x17, x29, #800
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #808
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #760
	ldr x9, [x17]
	sub x17, x29, #808
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #816
	str x8, [x17]
	sub x17, x29, #816
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #824
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #664
	ldr w0, [x17]
	sub x17, x29, #824
	ldr w1, [x17]
	bl multiply
	sub x17, x29, #832
	str w0, [x17]
	sub x17, x29, #752
	ldr w8, [x17]
	sub x17, x29, #832
	ldr w9, [x17]
	add w8,w8,w9
	sub x17, x29, #840
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #616
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #848
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	sdiv w10,w8,w9
	msub w8,w10,w9,w8
	sub x17, x29, #856
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #864
	str x8, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #872
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #72
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #880
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #888
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #864
	ldr x9, [x17]
	sub x17, x29, #888
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #896
	str x8, [x17]
	sub x17, x29, #896
	ldr x9, [x17]
	sub x17, x29, #856
	ldr w8, [x17]
	str w8, [x9]
	sub x17, x29, #664
	ldr w0, [x17]
	sub x17, x29, #824
	ldr w1, [x17]
	bl multiply
	sub x17, x29, #904
	str w0, [x17]
	sub x17, x29, #752
	ldr w8, [x17]
	sub x17, x29, #904
	ldr w9, [x17]
	sub w8,w8,w9
	sub x17, x29, #912
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #624
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #920
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #928
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #632
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #936
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	sdiv w10,w8,w9
	msub w8,w10,w9,w8
	sub x17, x29, #944
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #952
	str x8, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #960
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #72
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #968
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #976
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#1
	sub x17, x29, #992
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #1000
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #952
	ldr x9, [x17]
	sub x17, x29, #1000
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #1008
	str x8, [x17]
	sub x17, x29, #1008
	ldr x9, [x17]
	sub x17, x29, #944
	ldr w8, [x17]
	str w8, [x9]
	sub x17, x29, #32
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #1016
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #664
	ldr w0, [x17]
	sub x17, x29, #1016
	ldr w1, [x17]
	bl multiply
	sub x17, x29, #1024
	str w0, [x17]
	sub x17, x29, #72
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #72
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	sub x17, x29, #1024
	ldr w8, [x17]
	sub x17, x29, #664
	str w8, [x17]
	mov w14,w8
	b .Lfft_while.cond23
.Lfft_while.end25:
	movz w8, #0
	mov w0,w8
	b .fft_exit
.fft_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret

	.global main
	.type main, %function
main:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #944
.Lmain_entry:
	adrp x8, a
	add x8,x8,:lo12:a
	sub x17, x29, #8
	str x8, [x17]
	sub x17, x29, #8
	ldr x0, [x17]
	bl getarray
	sub x17, x29, #16
	str w0, [x17]
	adrp x8, b
	add x8,x8,:lo12:b
	sub x17, x29, #24
	str x8, [x17]
	sub x17, x29, #24
	ldr x0, [x17]
	bl getarray
	sub x17, x29, #32
	str w0, [x17]
	bl starttime
	sub x17, x29, #40
	str w0, [x17]
	movz w8, #1
	sub x17, x29, #48
	str w8, [x17]
	mov w14,w8
	adrp x8, d
	add x8,x8,:lo12:d
	sub x17, x29, #56
	str x8, [x17]
	sub x17, x29, #56
	ldr x9, [x17]
	sub x17, x29, #48
	ldr w8, [x17]
	str w8, [x9]
	adrp x8, d
	add x8,x8,:lo12:d
	sub x17, x29, #64
	str x8, [x17]
	adrp x8, d
	add x8,x8,:lo12:d
	sub x17, x29, #72
	str x8, [x17]
	movz w8, #2
	sub x17, x29, #80
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lmain_while.cond26
.Lmain_while.cond26:
	adrp x8, d
	add x8,x8,:lo12:d
	sub x17, x29, #88
	str x8, [x17]
	sub x17, x29, #88
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #96
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #16
	ldr w8, [x17]
	sub x17, x29, #32
	ldr w9, [x17]
	add w8,w8,w9
	sub x17, x29, #104
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	sub w8,w8,#1
	sub x17, x29, #120
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #96
	ldr w8, [x17]
	mov w9,w14
	cmp w8,w9
	b.ge .Lmain_while.end28
	b .Lmain_while.body27
.Lmain_while.body27:
	sub x17, x29, #64
	ldr x9, [x17]
	ldr w8, [x9]
	movz w9, #2
	mul w8,w8,w9
	sub x17, x29, #72
	ldr x9, [x17]
	str w8, [x9]
	b .Lmain_while.cond26
.Lmain_while.end28:
	adrp x8, a
	add x8,x8,:lo12:a
	sub x17, x29, #152
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #160
	str w8, [x17]
	mov w14,w8
	adrp x8, d
	add x8,x8,:lo12:d
	sub x17, x29, #168
	str x8, [x17]
	sub x17, x29, #168
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #176
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #5
	sub x17, x29, #184
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	adrp x8, mod
	add x8,x8,:lo12:mod
	sub x17, x29, #192
	str x8, [x17]
	sub x17, x29, #192
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #200
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	sub w8,w8,#1
	sub x17, x29, #216
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	adrp x8, d
	add x8,x8,:lo12:d
	sub x17, x29, #224
	str x8, [x17]
	sub x17, x29, #224
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #232
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	sdiv w8,w8,w9
	sub x17, x29, #240
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #184
	ldr w0, [x17]
	sub x17, x29, #240
	ldr w1, [x17]
	bl power
	sub x17, x29, #248
	str w0, [x17]
	sub x17, x29, #152
	ldr x0, [x17]
	sub x17, x29, #160
	ldr w1, [x17]
	sub x17, x29, #176
	ldr w2, [x17]
	sub x17, x29, #248
	ldr w3, [x17]
	bl fft
	sub x17, x29, #256
	str w0, [x17]
	adrp x8, b
	add x8,x8,:lo12:b
	sub x17, x29, #264
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #272
	str w8, [x17]
	mov w14,w8
	adrp x8, d
	add x8,x8,:lo12:d
	sub x17, x29, #280
	str x8, [x17]
	sub x17, x29, #280
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #288
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #5
	sub x17, x29, #296
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	adrp x8, mod
	add x8,x8,:lo12:mod
	sub x17, x29, #304
	str x8, [x17]
	sub x17, x29, #304
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #312
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	sub w8,w8,#1
	sub x17, x29, #328
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	adrp x8, d
	add x8,x8,:lo12:d
	sub x17, x29, #336
	str x8, [x17]
	sub x17, x29, #336
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #344
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	sdiv w8,w8,w9
	sub x17, x29, #352
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #296
	ldr w0, [x17]
	sub x17, x29, #352
	ldr w1, [x17]
	bl power
	sub x17, x29, #360
	str w0, [x17]
	sub x17, x29, #264
	ldr x0, [x17]
	sub x17, x29, #272
	ldr w1, [x17]
	sub x17, x29, #288
	ldr w2, [x17]
	sub x17, x29, #360
	ldr w3, [x17]
	bl fft
	sub x17, x29, #368
	str w0, [x17]
	sub x8, x29, #944
	sub x17, x29, #376
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #376
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	adrp x8, a
	add x8,x8,:lo12:a
	sub x17, x29, #392
	str x8, [x17]
	adrp x8, b
	add x8,x8,:lo12:b
	sub x17, x29, #400
	str x8, [x17]
	adrp x8, a
	add x8,x8,:lo12:a
	sub x17, x29, #408
	str x8, [x17]
	movz w8, #1
	sub x17, x29, #416
	str w8, [x17]
	mov w14,w8
	b .Lmain_while.cond29
.Lmain_while.cond29:
	sub x17, x29, #376
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #424
	str w8, [x17]
	mov w14,w8
	adrp x8, d
	add x8,x8,:lo12:d
	sub x17, x29, #432
	str x8, [x17]
	sub x17, x29, #432
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #440
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	cmp w8,w9
	b.ge .Lmain_while.end31
	b .Lmain_while.body30
.Lmain_while.body30:
	sub x17, x29, #376
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #456
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #392
	ldr x9, [x17]
	sub x17, x29, #456
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #464
	str x8, [x17]
	sub x17, x29, #464
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #472
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w12
	sub x17, x29, #480
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #400
	ldr x9, [x17]
	sub x17, x29, #480
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #488
	str x8, [x17]
	sub x17, x29, #488
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #496
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #472
	ldr w0, [x17]
	sub x17, x29, #496
	ldr w1, [x17]
	bl multiply
	sub x17, x29, #504
	str w0, [x17]
	sub x17, x29, #376
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #512
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #408
	ldr x9, [x17]
	sub x17, x29, #512
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #520
	str x8, [x17]
	sub x17, x29, #520
	ldr x9, [x17]
	sub x17, x29, #504
	ldr w8, [x17]
	str w8, [x9]
	sub x17, x29, #376
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #376
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lmain_while.cond29
.Lmain_while.end31:
	adrp x8, a
	add x8,x8,:lo12:a
	sub x17, x29, #544
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #552
	str w8, [x17]
	mov w14,w8
	adrp x8, d
	add x8,x8,:lo12:d
	sub x17, x29, #560
	str x8, [x17]
	sub x17, x29, #560
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #568
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #5
	sub x17, x29, #576
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	adrp x8, mod
	add x8,x8,:lo12:mod
	sub x17, x29, #584
	str x8, [x17]
	sub x17, x29, #584
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #592
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	sub w8,w8,#1
	sub x17, x29, #608
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	adrp x8, mod
	add x8,x8,:lo12:mod
	sub x17, x29, #616
	str x8, [x17]
	sub x17, x29, #616
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #624
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	sub w8,w8,#1
	sub x17, x29, #640
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	adrp x8, d
	add x8,x8,:lo12:d
	sub x17, x29, #648
	str x8, [x17]
	sub x17, x29, #648
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #656
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	sdiv w8,w8,w9
	sub x17, x29, #664
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #608
	ldr w8, [x17]
	mov w9,w14
	sub w8,w8,w9
	sub x17, x29, #672
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #576
	ldr w0, [x17]
	sub x17, x29, #672
	ldr w1, [x17]
	bl power
	sub x17, x29, #680
	str w0, [x17]
	sub x17, x29, #544
	ldr x0, [x17]
	sub x17, x29, #552
	ldr w1, [x17]
	sub x17, x29, #568
	ldr w2, [x17]
	sub x17, x29, #680
	ldr w3, [x17]
	bl fft
	sub x17, x29, #688
	str w0, [x17]
	movz w8, #0
	sub x17, x29, #376
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	adrp x8, a
	add x8,x8,:lo12:a
	sub x17, x29, #704
	str x8, [x17]
	adrp x8, d
	add x8,x8,:lo12:d
	sub x17, x29, #712
	str x8, [x17]
	adrp x8, mod
	add x8,x8,:lo12:mod
	sub x17, x29, #720
	str x8, [x17]
	adrp x8, a
	add x8,x8,:lo12:a
	sub x17, x29, #728
	str x8, [x17]
	movz w8, #2
	sub x17, x29, #736
	str w8, [x17]
	mov w14,w8
	movz w8, #1
	sub x17, x29, #744
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lmain_while.cond32
.Lmain_while.cond32:
	sub x17, x29, #376
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #752
	str w8, [x17]
	mov w14,w8
	adrp x8, d
	add x8,x8,:lo12:d
	sub x17, x29, #760
	str x8, [x17]
	sub x17, x29, #760
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #768
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	cmp w8,w9
	b.ge .Lmain_while.end34
	b .Lmain_while.body33
.Lmain_while.body33:
	sub x17, x29, #376
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #784
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #704
	ldr x9, [x17]
	sub x17, x29, #784
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #792
	str x8, [x17]
	sub x17, x29, #792
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #800
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #712
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #808
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #720
	ldr x9, [x17]
	ldr w8, [x9]
	sub w8,w8,#2
	sub x17, x29, #824
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #808
	ldr w0, [x17]
	sub x17, x29, #824
	ldr w1, [x17]
	bl power
	sub x17, x29, #832
	str w0, [x17]
	sub x17, x29, #800
	ldr w0, [x17]
	sub x17, x29, #832
	ldr w1, [x17]
	bl multiply
	sub x17, x29, #840
	str w0, [x17]
	sub x17, x29, #376
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #848
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #728
	ldr x9, [x17]
	sub x17, x29, #848
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #856
	str x8, [x17]
	sub x17, x29, #856
	ldr x9, [x17]
	sub x17, x29, #840
	ldr w8, [x17]
	str w8, [x9]
	sub x17, x29, #376
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #376
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lmain_while.cond32
.Lmain_while.end34:
	bl stoptime
	sub x17, x29, #880
	str w0, [x17]
	sub x17, x29, #16
	ldr w8, [x17]
	sub x17, x29, #32
	ldr w9, [x17]
	add w8,w8,w9
	sub x17, x29, #888
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	sub w8,w8,#1
	sub x17, x29, #904
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	adrp x8, a
	add x8,x8,:lo12:a
	sub x17, x29, #912
	str x8, [x17]
	sub x17, x29, #904
	ldr w0, [x17]
	sub x17, x29, #912
	ldr x1, [x17]
	bl putarray
	sub x17, x29, #920
	str w0, [x17]
	movz w8, #0
	mov w0,w8
	b .main_exit
.main_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret
	.ident "SysY2022 Compiler"
	.section .note.GNU-stack,"",@progbits
