	.arch armv8-a

	.comm matrix, 80000000, 8
	.comm a, 400000, 8
	.text
	.global getint,getch,getfloat,getarray,getfarray
	.global putint,putch,putfloat,putarray,putfarray,putf
	.global starttime,stoptime

	.global transpose
	.type transpose, %function
transpose:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #512
.Ltranspose_entry:
	sub x8, x29, #480
	sub x17, x29, #8
	str x8, [x17]
	str w0, [x8]
	sub x8, x29, #488
	sub x17, x29, #16
	str x8, [x17]
	str x1, [x8]
	sub x8, x29, #496
	sub x17, x29, #24
	str x8, [x17]
	str w2, [x8]
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #32
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #40
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	sdiv w8,w8,w9
	sub x17, x29, #48
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x8, x29, #504
	sub x17, x29, #56
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #56
	ldr x9, [x17]
	str w8, [x9]
	sub x8, x29, #512
	sub x17, x29, #72
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #72
	ldr x9, [x17]
	str w8, [x9]
	movz w8, #0
	sub x17, x29, #88
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #96
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #104
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #112
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Ltranspose_while.cond0
.Ltranspose_while.cond0:
	sub x17, x29, #56
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #48
	ldr w9, [x17]
	cmp w8,w9
	b.ge .Ltranspose_while.end2
	b .Ltranspose_while.body1
.Ltranspose_while.body1:
	sub x17, x29, #72
	ldr x9, [x17]
	sub x17, x29, #88
	ldr w8, [x17]
	str w8, [x9]
	mov w12,w8
	b .Ltranspose_while.cond3
.Ltranspose_while.cond3:
	sub x17, x29, #72
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #136
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #144
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	cmp w8,w9
	b.ge .Ltranspose_while.end5
	b .Ltranspose_while.body4
.Ltranspose_while.body4:
	sub x17, x29, #56
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #160
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #72
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #168
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	cmp w8,w9
	b.ge .Ltranspose_if.end7
	b .Ltranspose_if.then6
.Ltranspose_if.then6:
	sub x17, x29, #72
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #72
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Ltranspose_while.cond3
.Ltranspose_if.end7:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #200
	str x8, [x17]
	sub x17, x29, #56
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #208
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #216
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	mul w8,w8,w9
	sub x17, x29, #224
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #72
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #232
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #240
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #200
	ldr x9, [x17]
	sub x17, x29, #240
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #248
	str x8, [x17]
	sub x17, x29, #248
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #256
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #16
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #264
	str x8, [x17]
	sub x17, x29, #56
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #272
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #280
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	mul w8,w8,w9
	sub x17, x29, #288
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #72
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #296
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #304
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #264
	ldr x9, [x17]
	sub x17, x29, #304
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #312
	str x8, [x17]
	sub x17, x29, #312
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #320
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #16
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #328
	str x8, [x17]
	mov w8,w12
	sub x17, x29, #48
	ldr w9, [x17]
	mul w8,w8,w9
	sub x17, x29, #344
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #56
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #352
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #360
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #328
	ldr x9, [x17]
	sub x17, x29, #360
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #368
	str x8, [x17]
	sub x17, x29, #368
	ldr x9, [x17]
	sub x17, x29, #320
	ldr w8, [x17]
	str w8, [x9]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #376
	str x8, [x17]
	sub x17, x29, #56
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #384
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #392
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	mul w8,w8,w9
	sub x17, x29, #400
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #72
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #408
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #416
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #376
	ldr x9, [x17]
	sub x17, x29, #416
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #424
	str x8, [x17]
	sub x17, x29, #424
	ldr x9, [x17]
	sub x17, x29, #256
	ldr w8, [x17]
	str w8, [x9]
	sub x17, x29, #72
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #72
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Ltranspose_while.cond3
.Ltranspose_while.end5:
	sub x17, x29, #56
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #56
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Ltranspose_while.cond0
.Ltranspose_while.end2:
	movz w8, #65535
	movk w8, #65535, lsl #16
	mov w0,w8
	b .transpose_exit
.transpose_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret

	.global main
	.type main, %function
main:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #544
.Lmain_entry:
	bl getint
	sub x17, x29, #8
	str w0, [x17]
	adrp x8, a
	add x8,x8,:lo12:a
	sub x17, x29, #16
	str x8, [x17]
	sub x17, x29, #16
	ldr x0, [x17]
	bl getarray
	sub x17, x29, #24
	str w0, [x17]
	bl starttime
	sub x17, x29, #32
	str w0, [x17]
	sub x8, x29, #536
	sub x17, x29, #40
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #40
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	adrp x8, matrix
	add x8,x8,:lo12:matrix
	sub x17, x29, #56
	str x8, [x17]
	adrp x8, matrix
	add x8,x8,:lo12:matrix
	sub x17, x29, #64
	str x8, [x17]
	movz w8, #4
	sub x17, x29, #72
	str w8, [x17]
	mov w14,w8
	movz w8, #0
	sub x17, x29, #80
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #4
	sub x17, x29, #88
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #96
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lmain_while.cond8
.Lmain_while.cond8:
	sub x17, x29, #40
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #8
	ldr w9, [x17]
	cmp w8,w9
	b.ge .Lmain_while.end10
	b .Lmain_while.body9
.Lmain_while.body9:
	sub x17, x29, #40
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #120
	str w8, [x17]
	mov w14,w8
	mov w8,w12
	sub x17, x29, #128
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #56
	ldr x9, [x17]
	sub x17, x29, #128
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #136
	str x8, [x17]
	sub x17, x29, #136
	ldr x9, [x17]
	sub x17, x29, #120
	ldr w8, [x17]
	str w8, [x9]
	sub x17, x29, #40
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	mov w11,w8
	cmp w8,#0
	movz w10, #3
	add w10,w8,w10
	csel w10,w10,w8,lt
	asr w10,w10,#2
	lsl w10,w10,#2
	sub w8,w11,w10
	sub x17, x29, #152
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	cmp w8,#0
	b.ne .Lmain_if.end12
	b .Lmain_if.then11
.Lmain_if.then11:
	sub x17, x29, #40
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #168
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #64
	ldr x9, [x17]
	sub x17, x29, #168
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #176
	str x8, [x17]
	sub x17, x29, #176
	ldr x9, [x17]
	sub x17, x29, #88
	ldr w8, [x17]
	str w8, [x9]
	b .Lmain_if.end12
.Lmain_if.end12:
	sub x17, x29, #40
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #40
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lmain_while.cond8
.Lmain_while.end10:
	movz w8, #0
	sub x17, x29, #40
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	adrp x8, matrix
	add x8,x8,:lo12:matrix
	sub x17, x29, #208
	str x8, [x17]
	adrp x8, a
	add x8,x8,:lo12:a
	sub x17, x29, #216
	str x8, [x17]
	movz w8, #1
	sub x17, x29, #224
	str w8, [x17]
	mov w14,w8
	b .Lmain_while.cond13
.Lmain_while.cond13:
	sub x17, x29, #40
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #24
	ldr w9, [x17]
	cmp w8,w9
	b.ge .Lmain_while.end15
	b .Lmain_while.body14
.Lmain_while.body14:
	sub x17, x29, #40
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #248
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #216
	ldr x9, [x17]
	sub x17, x29, #248
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #256
	str x8, [x17]
	sub x17, x29, #256
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #264
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #8
	ldr w0, [x17]
	sub x17, x29, #208
	ldr x1, [x17]
	sub x17, x29, #264
	ldr w2, [x17]
	bl transpose
	sub x17, x29, #272
	str w0, [x17]
	sub x17, x29, #40
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #40
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lmain_while.cond13
.Lmain_while.end15:
	sub x8, x29, #544
	sub x17, x29, #296
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #296
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	movz w8, #0
	sub x17, x29, #40
	ldr x9, [x17]
	str w8, [x9]
	adrp x8, matrix
	add x8,x8,:lo12:matrix
	sub x17, x29, #320
	str x8, [x17]
	movz w8, #1
	sub x17, x29, #328
	str w8, [x17]
	mov w14,w8
	b .Lmain_while.cond16
.Lmain_while.cond16:
	sub x17, x29, #40
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #24
	ldr w9, [x17]
	cmp w8,w9
	b.ge .Lmain_while.end18
	b .Lmain_while.body17
.Lmain_while.body17:
	sub x17, x29, #296
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #352
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #40
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #360
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w12
	sub x17, x29, #368
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	mul w8,w8,w9
	sub x17, x29, #376
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w12
	sub x17, x29, #384
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #320
	ldr x9, [x17]
	sub x17, x29, #384
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #392
	str x8, [x17]
	sub x17, x29, #392
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #400
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #376
	ldr w8, [x17]
	mov w9,w14
	sub x17, x29, #352
	ldr w10, [x17]
	madd w8,w8,w9,w10
	sub x17, x29, #416
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #296
	ldr x9, [x17]
	str w8, [x9]
	mov w8,w12
	add w8,w8,#1
	sub x17, x29, #40
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lmain_while.cond16
.Lmain_while.end18:
	sub x17, x29, #296
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #440
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#0
	b.ge .Lmain_if.end20
	b .Lmain_if.then19
.Lmain_if.then19:
	sub x17, x29, #296
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	neg w8,w8
	sub x17, x29, #296
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lmain_if.end20
.Lmain_if.end20:
	bl stoptime
	sub x17, x29, #480
	str w0, [x17]
	sub x17, x29, #296
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #488
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #488
	ldr w0, [x17]
	bl putint
	sub x17, x29, #496
	str w0, [x17]
	movz w8, #10
	sub x17, x29, #504
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #504
	ldr w0, [x17]
	bl putch
	sub x17, x29, #512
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
