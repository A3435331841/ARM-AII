	.arch armv8-a

	.text
	.global getint,getch,getfloat,getarray,getfarray
	.global putint,putch,putfloat,putarray,putfarray,putf
	.global starttime,stoptime

	.global dependent_computation
	.type dependent_computation, %function
dependent_computation:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #352
.Ldependent_computation_entry:
	sub x8, x29, #304
	sub x17, x29, #8
	str x8, [x17]
	str w0, [x8]
	sub x8, x29, #312
	sub x17, x29, #16
	str x8, [x17]
	movz w8, #1
	sub x17, x29, #24
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #16
	ldr x9, [x17]
	sub x17, x29, #24
	ldr w8, [x17]
	str w8, [x9]
	sub x8, x29, #320
	sub x17, x29, #32
	str x8, [x17]
	movz w8, #2
	sub x17, x29, #40
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #32
	ldr x9, [x17]
	sub x17, x29, #40
	ldr w8, [x17]
	str w8, [x9]
	sub x8, x29, #328
	sub x17, x29, #48
	str x8, [x17]
	movz w8, #3
	sub x17, x29, #56
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #48
	ldr x9, [x17]
	sub x17, x29, #56
	ldr w8, [x17]
	str w8, [x9]
	sub x8, x29, #336
	sub x17, x29, #64
	str x8, [x17]
	movz w8, #4
	sub x17, x29, #72
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #64
	ldr x9, [x17]
	sub x17, x29, #72
	ldr w8, [x17]
	str w8, [x9]
	sub x8, x29, #344
	sub x17, x29, #80
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #88
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #80
	ldr x9, [x17]
	sub x17, x29, #88
	ldr w8, [x17]
	str w8, [x9]
	b .Ldependent_computation_while.cond0
.Ldependent_computation_while.cond0:
	sub x17, x29, #80
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #96
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #104
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	cmp w8,w9
	cset w8,lt
	sub x17, x29, #112
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	cmp w8,#0
	b.eq .Ldependent_computation_while.end2
	b .Ldependent_computation_while.body1
.Ldependent_computation_while.body1:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #120
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #32
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #128
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #136
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #16
	ldr x9, [x17]
	sub x17, x29, #136
	ldr w8, [x17]
	str w8, [x9]
	sub x17, x29, #32
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #144
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #48
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #152
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #160
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #32
	ldr x9, [x17]
	sub x17, x29, #160
	ldr w8, [x17]
	str w8, [x9]
	sub x17, x29, #48
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #168
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #64
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #176
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #184
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #48
	ldr x9, [x17]
	sub x17, x29, #184
	ldr w8, [x17]
	str w8, [x9]
	sub x17, x29, #64
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #192
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #200
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #208
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #64
	ldr x9, [x17]
	sub x17, x29, #208
	ldr w8, [x17]
	str w8, [x9]
	sub x17, x29, #80
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #216
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #224
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	movz w9, #1
	add w8,w8,w9
	sub x17, x29, #232
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #80
	ldr x9, [x17]
	sub x17, x29, #232
	ldr w8, [x17]
	str w8, [x9]
	b .Ldependent_computation_while.cond0
.Ldependent_computation_while.end2:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #240
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #32
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #248
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #256
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #48
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #264
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #272
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #64
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #280
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #288
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #288
	ldr w0, [x17]
	b .dependent_computation_exit
.dependent_computation_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret

	.global independent_computation
	.type independent_computation, %function
independent_computation:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #448
.Lindependent_computation_entry:
	sub x8, x29, #368
	sub x17, x29, #8
	str x8, [x17]
	str w0, [x8]
	sub x8, x29, #376
	sub x17, x29, #16
	str x8, [x17]
	movz w8, #1
	sub x17, x29, #24
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #16
	ldr x9, [x17]
	sub x17, x29, #24
	ldr w8, [x17]
	str w8, [x9]
	sub x8, x29, #384
	sub x17, x29, #32
	str x8, [x17]
	movz w8, #2
	sub x17, x29, #40
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #32
	ldr x9, [x17]
	sub x17, x29, #40
	ldr w8, [x17]
	str w8, [x9]
	sub x8, x29, #392
	sub x17, x29, #48
	str x8, [x17]
	movz w8, #3
	sub x17, x29, #56
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #48
	ldr x9, [x17]
	sub x17, x29, #56
	ldr w8, [x17]
	str w8, [x9]
	sub x8, x29, #400
	sub x17, x29, #64
	str x8, [x17]
	movz w8, #4
	sub x17, x29, #72
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #64
	ldr x9, [x17]
	sub x17, x29, #72
	ldr w8, [x17]
	str w8, [x9]
	sub x8, x29, #408
	sub x17, x29, #80
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #88
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #80
	ldr x9, [x17]
	sub x17, x29, #88
	ldr w8, [x17]
	str w8, [x9]
	b .Lindependent_computation_while.cond3
.Lindependent_computation_while.cond3:
	sub x17, x29, #80
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #96
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #104
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	cmp w8,w9
	cset w8,lt
	sub x17, x29, #112
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	cmp w8,#0
	b.eq .Lindependent_computation_while.end5
	b .Lindependent_computation_while.body4
.Lindependent_computation_while.body4:
	sub x8, x29, #416
	sub x17, x29, #120
	str x8, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #128
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #32
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #136
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #144
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #120
	ldr x9, [x17]
	sub x17, x29, #144
	ldr w8, [x17]
	str w8, [x9]
	sub x8, x29, #424
	sub x17, x29, #152
	str x8, [x17]
	sub x17, x29, #32
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #160
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #48
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #168
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #176
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #152
	ldr x9, [x17]
	sub x17, x29, #176
	ldr w8, [x17]
	str w8, [x9]
	sub x8, x29, #432
	sub x17, x29, #184
	str x8, [x17]
	sub x17, x29, #48
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #192
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #64
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #200
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #208
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #184
	ldr x9, [x17]
	sub x17, x29, #208
	ldr w8, [x17]
	str w8, [x9]
	sub x8, x29, #440
	sub x17, x29, #216
	str x8, [x17]
	sub x17, x29, #64
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #224
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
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
	sub x17, x29, #216
	ldr x9, [x17]
	sub x17, x29, #240
	ldr w8, [x17]
	str w8, [x9]
	sub x17, x29, #120
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #248
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #16
	ldr x9, [x17]
	sub x17, x29, #248
	ldr w8, [x17]
	str w8, [x9]
	sub x17, x29, #152
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #256
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #32
	ldr x9, [x17]
	sub x17, x29, #256
	ldr w8, [x17]
	str w8, [x9]
	sub x17, x29, #184
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #264
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #48
	ldr x9, [x17]
	sub x17, x29, #264
	ldr w8, [x17]
	str w8, [x9]
	sub x17, x29, #216
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #272
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #64
	ldr x9, [x17]
	sub x17, x29, #272
	ldr w8, [x17]
	str w8, [x9]
	sub x17, x29, #80
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #280
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #288
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	movz w9, #1
	add w8,w8,w9
	sub x17, x29, #296
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #80
	ldr x9, [x17]
	sub x17, x29, #296
	ldr w8, [x17]
	str w8, [x9]
	b .Lindependent_computation_while.cond3
.Lindependent_computation_while.end5:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #304
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #32
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #312
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #320
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #48
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #328
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #336
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #64
	ldr x9, [x17]
	ldr w8, [x9]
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
	sub x17, x29, #352
	ldr w0, [x17]
	b .independent_computation_exit
.independent_computation_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret

	.global main
	.type main, %function
main:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #192
.Lmain_entry:
	sub x8, x29, #168
	sub x17, x29, #8
	str x8, [x17]
	sub x8, x29, #176
	sub x17, x29, #16
	str x8, [x17]
	sub x8, x29, #184
	sub x17, x29, #24
	str x8, [x17]
	bl getint
	sub x17, x29, #32
	str w0, [x17]
	sub x17, x29, #24
	ldr x9, [x17]
	sub x17, x29, #32
	ldr w8, [x17]
	str w8, [x9]
	bl starttime
	sub x17, x29, #40
	str w0, [x17]
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #48
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #48
	ldr w0, [x17]
	bl dependent_computation
	sub x17, x29, #56
	str w0, [x17]
	sub x17, x29, #8
	ldr x9, [x17]
	sub x17, x29, #56
	ldr w8, [x17]
	str w8, [x9]
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #64
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #64
	ldr w0, [x17]
	bl independent_computation
	sub x17, x29, #72
	str w0, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	sub x17, x29, #72
	ldr w8, [x17]
	str w8, [x9]
	bl stoptime
	sub x17, x29, #80
	str w0, [x17]
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #88
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #88
	ldr w0, [x17]
	bl putint
	sub x17, x29, #96
	str w0, [x17]
	movz w8, #10
	sub x17, x29, #104
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #104
	ldr w0, [x17]
	bl putch
	sub x17, x29, #112
	str w0, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #120
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #120
	ldr w0, [x17]
	bl putint
	sub x17, x29, #128
	str w0, [x17]
	movz w8, #10
	sub x17, x29, #136
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #136
	ldr w0, [x17]
	bl putch
	sub x17, x29, #144
	str w0, [x17]
	movz w8, #0
	sub x17, x29, #152
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #152
	ldr w0, [x17]
	b .main_exit
.main_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret
	.ident "SysY2022 Compiler"
	.section .note.GNU-stack,"",@progbits
