	.arch armv8-a

	.data
	.global N
	.align 2
N:
	.word 2048
	.data
	.global KSIZE
	.align 2
KSIZE:
	.word 5
	.comm state, 4, 8
	.comm repeat_factor, 4, 8
	.comm N_eff, 4, 8
	.comm In, 16777216, 8
	.comm Out, 16777216, 8
	.comm K, 100, 8
	.text
	.global getint,getch,getfloat,getarray,getfarray
	.global putint,putch,putfloat,putarray,putfarray,putf
	.global starttime,stoptime

	.global get_random
	.type get_random, %function
get_random:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #224
.Lget_random_entry:
	adrp x8, state
	add x8,x8,:lo12:state
	sub x17, x29, #8
	str x8, [x17]
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #16
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	mov w11,w8
	cmp w8,#0
	movz w10, #2047
	add w10,w8,w10
	csel w10,w10,w8,lt
	asr w10,w10,#11
	lsl w10,w10,#11
	sub w8,w11,w10
	sub x17, x29, #32
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
	sub x17, x29, #40
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	adrp x8, state
	add x8,x8,:lo12:state
	sub x17, x29, #48
	str x8, [x17]
	adrp x8, state
	add x8,x8,:lo12:state
	sub x17, x29, #56
	str x8, [x17]
	adrp x8, state
	add x8,x8,:lo12:state
	sub x17, x29, #64
	str x8, [x17]
	adrp x8, state
	add x8,x8,:lo12:state
	sub x17, x29, #72
	str x8, [x17]
	movz w8, #128
	sub x17, x29, #80
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #65535
	sub x17, x29, #88
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #96
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
	sub x17, x29, #104
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #32
	ldr w8, [x17]
	sub x17, x29, #112
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lget_random_while.cond0
.Lget_random_while.cond0:
	sub x17, x29, #104
	ldr w8, [x17]
	sub x17, x29, #112
	ldr w9, [x17]
	cmp w8,w9
	b.ge .Lget_random_while.end2
	b .Lget_random_while.body1
.Lget_random_while.body1:
	sub x17, x29, #48
	ldr x9, [x17]
	ldr w8, [x9]
	add w8,w8,#128
	sub x17, x29, #56
	ldr x9, [x17]
	str w8, [x9]
	sub x17, x29, #64
	ldr x9, [x17]
	ldr w8, [x9]
	mov w11,w8
	movz w9, #32769
	movk w9, #32768, lsl #16
	smull x9,w8,w9
	lsr x9,x9,#32
	add w9,w8,w9
	asr w9,w9,#15
	sub w8,w9,w8,asr #31
	movz w10, #65535
	msub w8,w8,w10,w11
	sub x17, x29, #72
	ldr x9, [x17]
	str w8, [x9]
	sub x17, x29, #104
	ldr w8, [x17]
	add w8,w8,#1
	sub x17, x29, #160
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	sub x17, x29, #104
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lget_random_while.cond0
.Lget_random_while.end2:
	adrp x8, state
	add x8,x8,:lo12:state
	sub x17, x29, #168
	str x8, [x17]
	sub x17, x29, #168
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #176
	str w8, [x17]
	mov w14,w8
	movz w8, #65535
	sub x17, x29, #184
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w11,w8
	movz w9, #32769
	movk w9, #32768, lsl #16
	smull x9,w8,w9
	lsr x9,x9,#32
	add w9,w8,w9
	asr w9,w9,#15
	sub w8,w9,w8,asr #31
	movz w10, #65535
	msub w8,w8,w10,w11
	sub x17, x29, #192
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	adrp x8, state
	add x8,x8,:lo12:state
	sub x17, x29, #200
	str x8, [x17]
	sub x17, x29, #200
	ldr x9, [x17]
	sub x17, x29, #192
	ldr w8, [x17]
	str w8, [x9]
	adrp x8, state
	add x8,x8,:lo12:state
	sub x17, x29, #208
	str x8, [x17]
	sub x17, x29, #208
	ldr x9, [x17]
	ldr w8, [x9]
	mov w0,w8
	b .get_random_exit
.get_random_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret

	.global idx
	.type idx, %function
idx:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #96
.Lidx_entry:
	sub x8, x29, #80
	sub x17, x29, #8
	str x8, [x17]
	str w0, [x8]
	sub x8, x29, #88
	sub x17, x29, #16
	str x8, [x17]
	str w1, [x8]
	sub x8, x29, #96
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
	mul w8,w8,w9
	sub x17, x29, #48
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #56
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	add w8,w8,w9
	mov w0,w8
	b .idx_exit
.idx_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret

	.global init_matrix
	.type init_matrix, %function
init_matrix:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #464
.Linit_matrix_entry:
	sub x8, x29, #440
	sub x17, x29, #8
	str x8, [x17]
	str x0, [x8]
	sub x8, x29, #448
	sub x17, x29, #16
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #16
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	adrp x8, N_eff
	add x8,x8,:lo12:N_eff
	sub x17, x29, #32
	str x8, [x17]
	adrp x8, N_eff
	add x8,x8,:lo12:N_eff
	sub x17, x29, #40
	str x8, [x17]
	adrp x8, N_eff
	add x8,x8,:lo12:N_eff
	sub x17, x29, #48
	str x8, [x17]
	adrp x8, N_eff
	add x8,x8,:lo12:N_eff
	sub x17, x29, #56
	str x8, [x17]
	adrp x8, N_eff
	add x8,x8,:lo12:N_eff
	sub x17, x29, #64
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #72
	str w8, [x17]
	mov w14,w8
	movz w8, #2
	sub x17, x29, #80
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #65535
	sub x17, x29, #88
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #96
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #65535
	movk w8, #65535, lsl #16
	sub x17, x29, #112
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #120
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #128
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Linit_matrix_while.cond3
.Linit_matrix_while.cond3:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #136
	str w8, [x17]
	mov w14,w8
	adrp x8, N_eff
	add x8,x8,:lo12:N_eff
	sub x17, x29, #144
	str x8, [x17]
	sub x17, x29, #144
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #152
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	cmp w8,w9
	b.ge .Linit_matrix_while.end5
	b .Linit_matrix_while.body4
.Linit_matrix_while.body4:
	sub x8, x29, #456
	sub x17, x29, #168
	str x8, [x17]
	sub x17, x29, #168
	ldr x9, [x17]
	sub x17, x29, #72
	ldr w8, [x17]
	str w8, [x9]
	mov w12,w8
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #176
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #32
	ldr x9, [x17]
	ldr w8, [x9]
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#1
	sub x17, x29, #192
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	cmp w8,w9
	b.ge .Linit_matrix_while.cond12
	b .Linit_matrix_while.cond9
.Linit_matrix_while.cond9:
	sub x17, x29, #168
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #208
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #56
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #216
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	cmp w8,w9
	b.ge .Linit_matrix_if.end7
	b .Linit_matrix_while.body10
.Linit_matrix_while.body10:
	bl get_random
	sub x17, x29, #232
	str w0, [x17]
	sub x17, x29, #232
	ldr w8, [x17]
	mov w11,w8
	movz w9, #32769
	movk w9, #32768, lsl #16
	smull x9,w8,w9
	lsr x9,x9,#32
	add w9,w8,w9
	asr w9,w9,#15
	sub w8,w9,w8,asr #31
	movz w10, #65535
	msub w8,w8,w10,w11
	sub x17, x29, #240
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #248
	str x8, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #256
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #168
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #264
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #64
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #272
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #256
	ldr w8, [x17]
	mov w9,w14
	mov w10,w15
	madd w8,w8,w9,w10
	sub x17, x29, #288
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #248
	ldr x9, [x17]
	sub x17, x29, #288
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #296
	str x8, [x17]
	sub x17, x29, #296
	ldr x9, [x17]
	sub x17, x29, #240
	ldr w8, [x17]
	str w8, [x9]
	sub x17, x29, #168
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #168
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Linit_matrix_while.cond9
.Linit_matrix_while.cond12:
	sub x17, x29, #168
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #320
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #40
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #328
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	cmp w8,w9
	b.ge .Linit_matrix_if.end7
	b .Linit_matrix_while.body13
.Linit_matrix_while.body13:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #344
	str x8, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #352
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #168
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #360
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #48
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #368
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #352
	ldr w8, [x17]
	mov w9,w14
	mov w10,w15
	madd w8,w8,w9,w10
	sub x17, x29, #384
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #344
	ldr x9, [x17]
	sub x17, x29, #384
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #392
	str x8, [x17]
	sub x17, x29, #392
	ldr x9, [x17]
	sub x17, x29, #112
	ldr w8, [x17]
	str w8, [x9]
	sub x17, x29, #168
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #168
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Linit_matrix_while.cond12
.Linit_matrix_if.end7:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #16
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Linit_matrix_while.cond3
.Linit_matrix_while.end5:
	b .init_matrix_exit
.init_matrix_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret

	.global init_kernel
	.type init_kernel, %function
init_kernel:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #160
.Linit_kernel_entry:
	sub x8, x29, #152
	sub x17, x29, #8
	str x8, [x17]
	str x0, [x8]
	movz w8, #0
	sub x17, x29, #16
	str w8, [x17]
	mov w14,w8
	movz w8, #3
	sub x17, x29, #24
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #32
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #40
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
	sub x17, x29, #48
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Linit_kernel_while.cond15
.Linit_kernel_while.cond15:
	adrp x8, KSIZE
	add x8,x8,:lo12:KSIZE
	sub x17, x29, #56
	str x8, [x17]
	sub x17, x29, #56
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #64
	str w8, [x17]
	mov w14,w8
	adrp x8, KSIZE
	add x8,x8,:lo12:KSIZE
	sub x17, x29, #72
	str x8, [x17]
	sub x17, x29, #72
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #80
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	mul w8,w8,w9
	sub x17, x29, #88
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #48
	ldr w8, [x17]
	mov w9,w14
	cmp w8,w9
	b.ge .Linit_kernel_while.end17
	b .Linit_kernel_while.body16
.Linit_kernel_while.body16:
	sub x17, x29, #48
	ldr w8, [x17]
	movz w9, #3
	sdiv w10,w8,w9
	msub w8,w10,w9,w8
	sub x17, x29, #104
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	sub w8,w8,#1
	sub x17, x29, #112
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #120
	str x8, [x17]
	sub x17, x29, #120
	ldr x9, [x17]
	sub x17, x29, #48
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #128
	str x8, [x17]
	sub x17, x29, #128
	ldr x9, [x17]
	sub x17, x29, #112
	ldr w8, [x17]
	str w8, [x9]
	sub x17, x29, #48
	ldr w8, [x17]
	add w8,w8,#1
	sub x17, x29, #136
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	sub x17, x29, #48
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Linit_kernel_while.cond15
.Linit_kernel_while.end17:
	b .init_kernel_exit
.init_kernel_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret

	.global conv2d
	.type conv2d, %function
conv2d:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #848
.Lconv2d_entry:
	sub x8, x29, #792
	sub x17, x29, #8
	str x8, [x17]
	str x0, [x8]
	sub x8, x29, #800
	sub x17, x29, #16
	str x8, [x17]
	str x1, [x8]
	sub x8, x29, #808
	sub x17, x29, #24
	str x8, [x17]
	str x2, [x8]
	adrp x8, KSIZE
	add x8,x8,:lo12:KSIZE
	sub x17, x29, #32
	str x8, [x17]
	sub x17, x29, #32
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #40
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#1
	sub x17, x29, #56
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x8, x29, #816
	sub x17, x29, #64
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #64
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	adrp x8, N_eff
	add x8,x8,:lo12:N_eff
	sub x17, x29, #80
	str x8, [x17]
	adrp x8, N_eff
	add x8,x8,:lo12:N_eff
	sub x17, x29, #88
	str x8, [x17]
	adrp x8, KSIZE
	add x8,x8,:lo12:KSIZE
	sub x17, x29, #96
	str x8, [x17]
	adrp x8, N_eff
	add x8,x8,:lo12:N_eff
	sub x17, x29, #104
	str x8, [x17]
	adrp x8, KSIZE
	add x8,x8,:lo12:KSIZE
	sub x17, x29, #112
	str x8, [x17]
	adrp x8, N_eff
	add x8,x8,:lo12:N_eff
	sub x17, x29, #120
	str x8, [x17]
	adrp x8, N_eff
	add x8,x8,:lo12:N_eff
	sub x17, x29, #128
	str x8, [x17]
	adrp x8, N_eff
	add x8,x8,:lo12:N_eff
	sub x17, x29, #136
	str x8, [x17]
	adrp x8, KSIZE
	add x8,x8,:lo12:KSIZE
	sub x17, x29, #144
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #152
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
	sub x17, x29, #160
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
	sub x17, x29, #168
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
	sub x17, x29, #176
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
	sub x17, x29, #184
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
	sub x17, x29, #192
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
	sub x17, x29, #200
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #208
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #216
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #224
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #232
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #240
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lconv2d_while.cond18
.Lconv2d_while.cond18:
	sub x17, x29, #64
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #248
	str w8, [x17]
	mov w14,w8
	adrp x8, repeat_factor
	add x8,x8,:lo12:repeat_factor
	sub x17, x29, #256
	str x8, [x17]
	sub x17, x29, #256
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #264
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	cmp w8,w9
	b.ge .Lconv2d_while.end20
	b .Lconv2d_while.body19
.Lconv2d_while.body19:
	sub x8, x29, #824
	sub x17, x29, #280
	str x8, [x17]
	sub x17, x29, #280
	ldr x9, [x17]
	sub x17, x29, #152
	ldr w8, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lconv2d_while.cond21
.Lconv2d_while.cond21:
	sub x17, x29, #280
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #288
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #80
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #296
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	cmp w8,w9
	b.ge .Lconv2d_while.end23
	b .Lconv2d_while.body22
.Lconv2d_while.body22:
	sub x8, x29, #832
	sub x17, x29, #312
	str x8, [x17]
	sub x17, x29, #312
	ldr x9, [x17]
	sub x17, x29, #160
	ldr w8, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lconv2d_while.cond24
.Lconv2d_while.cond24:
	sub x17, x29, #312
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #320
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #88
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #328
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	cmp w8,w9
	b.ge .Lconv2d_while.end26
	b .Lconv2d_while.body25
.Lconv2d_while.body25:
	sub x8, x29, #840
	sub x17, x29, #344
	str x8, [x17]
	sub x17, x29, #344
	ldr x9, [x17]
	sub x17, x29, #168
	ldr w8, [x17]
	str w8, [x9]
	mov w12,w8
	sub x8, x29, #848
	sub x17, x29, #352
	str x8, [x17]
	sub x17, x29, #352
	ldr x9, [x17]
	sub x17, x29, #176
	ldr w8, [x17]
	str w8, [x9]
	b .Lconv2d_while.cond27
.Lconv2d_while.cond27:
	sub x17, x29, #352
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #360
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #96
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #368
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	cmp w8,w9
	b.ge .Lconv2d_while.end29
	b .Lconv2d_while.body28
.Lconv2d_while.body28:
	sub x17, x29, #280
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #384
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #352
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #392
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #400
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	sub x17, x29, #56
	ldr w9, [x17]
	sub w8,w8,w9
	sub x17, x29, #408
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	sub x17, x29, #416
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
	sub x17, x29, #424
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lconv2d_while.cond30
.Lconv2d_while.cond30:
	sub x17, x29, #112
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #432
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #424
	ldr w8, [x17]
	mov w9,w14
	cmp w8,w9
	b.ge .Lconv2d_while.end32
	b .Lconv2d_while.body31
.Lconv2d_while.body31:
	sub x17, x29, #312
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #424
	ldr w9, [x17]
	add w8,w8,w9
	sub x17, x29, #456
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	sub x17, x29, #56
	ldr w9, [x17]
	sub w8,w8,w9
	sub x17, x29, #464
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #416
	ldr w8, [x17]
	cmp w8,#0
	b.lt .Lconv2d_if.end34
	b .Lconv2d_and.mid37
.Lconv2d_and.mid37:
	sub x17, x29, #120
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #480
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #416
	ldr w8, [x17]
	mov w9,w14
	cmp w8,w9
	b.ge .Lconv2d_if.end34
	b .Lconv2d_and.mid36
.Lconv2d_and.mid36:
	sub x17, x29, #464
	ldr w8, [x17]
	cmp w8,#0
	b.lt .Lconv2d_if.end34
	b .Lconv2d_and.mid35
.Lconv2d_and.mid35:
	sub x17, x29, #128
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #504
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #464
	ldr w8, [x17]
	mov w9,w14
	cmp w8,w9
	b.ge .Lconv2d_if.end34
	b .Lconv2d_if.then33
.Lconv2d_if.then33:
	sub x17, x29, #344
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #520
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #528
	str x8, [x17]
	sub x17, x29, #136
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #536
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #416
	ldr w8, [x17]
	mov w9,w14
	sub x17, x29, #464
	ldr w10, [x17]
	madd w8,w8,w9,w10
	sub x17, x29, #552
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #528
	ldr x9, [x17]
	sub x17, x29, #552
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #560
	str x8, [x17]
	sub x17, x29, #560
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #568
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #24
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #576
	str x8, [x17]
	sub x17, x29, #352
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #584
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #144
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #592
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	sub x17, x29, #424
	ldr w10, [x17]
	madd w8,w8,w9,w10
	sub x17, x29, #608
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #576
	ldr x9, [x17]
	sub x17, x29, #608
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #616
	str x8, [x17]
	sub x17, x29, #616
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #624
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #568
	ldr w8, [x17]
	mov w9,w14
	sub x17, x29, #520
	ldr w10, [x17]
	madd w8,w8,w9,w10
	sub x17, x29, #640
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #344
	ldr x9, [x17]
	str w8, [x9]
	b .Lconv2d_if.end34
.Lconv2d_if.end34:
	sub x17, x29, #424
	ldr w8, [x17]
	add w8,w8,#1
	sub x17, x29, #648
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	sub x17, x29, #424
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lconv2d_while.cond30
.Lconv2d_while.end32:
	sub x17, x29, #352
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #352
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lconv2d_while.cond27
.Lconv2d_while.end29:
	sub x17, x29, #344
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #672
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #16
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #680
	str x8, [x17]
	sub x17, x29, #280
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #688
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #312
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #696
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #104
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #704
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #688
	ldr w8, [x17]
	mov w9,w14
	mov w10,w15
	madd w8,w8,w9,w10
	sub x17, x29, #720
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #680
	ldr x9, [x17]
	sub x17, x29, #720
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #728
	str x8, [x17]
	sub x17, x29, #728
	ldr x9, [x17]
	sub x17, x29, #672
	ldr w8, [x17]
	str w8, [x9]
	sub x17, x29, #312
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #312
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lconv2d_while.cond24
.Lconv2d_while.end26:
	sub x17, x29, #280
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #280
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lconv2d_while.cond21
.Lconv2d_while.end23:
	sub x17, x29, #64
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #64
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lconv2d_while.cond18
.Lconv2d_while.end20:
	b .conv2d_exit
.conv2d_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret

	.global nonlinear
	.type nonlinear, %function
nonlinear:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #208
.Lnonlinear_entry:
	sub x8, x29, #208
	sub x17, x29, #8
	str x8, [x17]
	str x0, [x8]
	movz w8, #0
	sub x17, x29, #16
	str w8, [x17]
	mov w14,w8
	movz w8, #3
	sub x17, x29, #24
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #7
	sub x17, x29, #32
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #97
	sub x17, x29, #40
	str w8, [x17]
	mov w15,w14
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
	b .Lnonlinear_while.cond38
.Lnonlinear_while.cond38:
	adrp x8, N_eff
	add x8,x8,:lo12:N_eff
	sub x17, x29, #64
	str x8, [x17]
	sub x17, x29, #64
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #72
	str w8, [x17]
	mov w14,w8
	adrp x8, N_eff
	add x8,x8,:lo12:N_eff
	sub x17, x29, #80
	str x8, [x17]
	sub x17, x29, #80
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #88
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	mul w8,w8,w9
	sub x17, x29, #96
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #56
	ldr w8, [x17]
	mov w9,w14
	cmp w8,w9
	b.ge .Lnonlinear_while.end40
	b .Lnonlinear_while.body39
.Lnonlinear_while.body39:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #112
	str x8, [x17]
	sub x17, x29, #112
	ldr x9, [x17]
	sub x17, x29, #56
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #120
	str x8, [x17]
	sub x17, x29, #120
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #128
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	mov w9,w14
	mul w8,w8,w9
	sub x17, x29, #136
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #3
	mov w9,w15
	mov w10,w14
	madd w8,w8,w9,w10
	sub x17, x29, #152
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	sub w8,w8,#7
	sub x17, x29, #160
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	mov w11,w8
	movz w9, #2027
	movk w9, #5405, lsl #16
	smull x9,w8,w9
	asr x9,x9,#35
	sub w8,w9,w8,asr #31
	movz w10, #97
	msub w8,w8,w10,w11
	sub x17, x29, #168
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #176
	str x8, [x17]
	sub x17, x29, #176
	ldr x9, [x17]
	sub x17, x29, #56
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #184
	str x8, [x17]
	sub x17, x29, #184
	ldr x9, [x17]
	sub x17, x29, #168
	ldr w8, [x17]
	str w8, [x9]
	sub x17, x29, #56
	ldr w8, [x17]
	add w8,w8,#1
	sub x17, x29, #192
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	sub x17, x29, #56
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lnonlinear_while.cond38
.Lnonlinear_while.end40:
	b .nonlinear_exit
.nonlinear_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret

	.global row_reduce
	.type row_reduce, %function
row_reduce:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #512
.Lrow_reduce_entry:
	sub x8, x29, #488
	sub x17, x29, #8
	str x8, [x17]
	str x0, [x8]
	sub x8, x29, #496
	sub x17, x29, #16
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #16
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	adrp x8, N_eff
	add x8,x8,:lo12:N_eff
	sub x17, x29, #32
	str x8, [x17]
	adrp x8, N_eff
	add x8,x8,:lo12:N_eff
	sub x17, x29, #40
	str x8, [x17]
	adrp x8, N_eff
	add x8,x8,:lo12:N_eff
	sub x17, x29, #48
	str x8, [x17]
	adrp x8, N_eff
	add x8,x8,:lo12:N_eff
	sub x17, x29, #56
	str x8, [x17]
	adrp x8, N_eff
	add x8,x8,:lo12:N_eff
	sub x17, x29, #64
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #72
	str w8, [x17]
	mov w14,w8
	movz w8, #0
	sub x17, x29, #80
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #88
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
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
	b .Lrow_reduce_while.cond41
.Lrow_reduce_while.cond41:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #120
	str w8, [x17]
	mov w14,w8
	adrp x8, N_eff
	add x8,x8,:lo12:N_eff
	sub x17, x29, #128
	str x8, [x17]
	sub x17, x29, #128
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #136
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	cmp w8,w9
	b.ge .Lrow_reduce_while.end43
	b .Lrow_reduce_while.body42
.Lrow_reduce_while.body42:
	sub x8, x29, #504
	sub x17, x29, #152
	str x8, [x17]
	sub x17, x29, #152
	ldr x9, [x17]
	sub x17, x29, #72
	ldr w8, [x17]
	str w8, [x9]
	mov w12,w8
	sub x8, x29, #512
	sub x17, x29, #160
	str x8, [x17]
	sub x17, x29, #160
	ldr x9, [x17]
	sub x17, x29, #80
	ldr w8, [x17]
	str w8, [x9]
	b .Lrow_reduce_while.cond44
.Lrow_reduce_while.cond44:
	sub x17, x29, #160
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #168
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #32
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #176
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	cmp w8,w9
	b.ge .Lrow_reduce_while.end46
	b .Lrow_reduce_while.body45
.Lrow_reduce_while.body45:
	sub x17, x29, #152
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #192
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #200
	str x8, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #208
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #160
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #216
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #64
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #224
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #208
	ldr w8, [x17]
	mov w9,w14
	mov w10,w15
	madd w8,w8,w9,w10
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
	sub x17, x29, #192
	ldr w8, [x17]
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #152
	ldr x9, [x17]
	str w8, [x9]
	mov w8,w12
	add w8,w8,#1
	sub x17, x29, #160
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lrow_reduce_while.cond44
.Lrow_reduce_while.end46:
	sub x17, x29, #160
	ldr x9, [x17]
	sub x17, x29, #96
	ldr w8, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lrow_reduce_while.cond47
.Lrow_reduce_while.cond47:
	sub x17, x29, #160
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #288
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #40
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #296
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	cmp w8,w9
	b.ge .Lrow_reduce_while.end49
	b .Lrow_reduce_while.body48
.Lrow_reduce_while.body48:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #312
	str x8, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #320
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #160
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #328
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #48
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #336
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #320
	ldr w8, [x17]
	mov w9,w14
	mov w10,w15
	madd w8,w8,w9,w10
	sub x17, x29, #352
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #312
	ldr x9, [x17]
	sub x17, x29, #352
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #360
	str x8, [x17]
	sub x17, x29, #360
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #368
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #152
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #376
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	sub w8,w8,w9
	sub x17, x29, #384
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #392
	str x8, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #400
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #160
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #408
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #56
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #416
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #400
	ldr w8, [x17]
	mov w9,w14
	mov w10,w15
	madd w8,w8,w9,w10
	sub x17, x29, #432
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #392
	ldr x9, [x17]
	sub x17, x29, #432
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #440
	str x8, [x17]
	sub x17, x29, #440
	ldr x9, [x17]
	sub x17, x29, #384
	ldr w8, [x17]
	str w8, [x9]
	sub x17, x29, #160
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #160
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lrow_reduce_while.cond47
.Lrow_reduce_while.end49:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #16
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lrow_reduce_while.cond41
.Lrow_reduce_while.end43:
	b .row_reduce_exit
.row_reduce_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret

	.global checksum
	.type checksum, %function
checksum:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #160
.Lchecksum_entry:
	sub x8, x29, #152
	sub x17, x29, #8
	str x8, [x17]
	str x0, [x8]
	movz w8, #0
	sub x17, x29, #16
	str w8, [x17]
	mov w14,w8
	movz w8, #0
	sub x17, x29, #24
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #32
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
	sub x17, x29, #40
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
	sub x17, x29, #48
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lchecksum_while.cond50
.Lchecksum_while.cond50:
	adrp x8, N_eff
	add x8,x8,:lo12:N_eff
	sub x17, x29, #56
	str x8, [x17]
	sub x17, x29, #56
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #64
	str w8, [x17]
	mov w14,w8
	adrp x8, N_eff
	add x8,x8,:lo12:N_eff
	sub x17, x29, #72
	str x8, [x17]
	sub x17, x29, #72
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #80
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	mul w8,w8,w9
	sub x17, x29, #88
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #40
	ldr w8, [x17]
	mov w9,w14
	cmp w8,w9
	b.ge .Lchecksum_while.end52
	b .Lchecksum_while.body51
.Lchecksum_while.body51:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #104
	str x8, [x17]
	sub x17, x29, #104
	ldr x9, [x17]
	sub x17, x29, #40
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #112
	str x8, [x17]
	sub x17, x29, #112
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #120
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #48
	ldr w8, [x17]
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #128
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #40
	ldr w8, [x17]
	add w8,w8,#1
	sub x17, x29, #136
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	sub x17, x29, #40
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #128
	ldr w8, [x17]
	sub x17, x29, #48
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lchecksum_while.cond50
.Lchecksum_while.end52:
	sub x17, x29, #48
	ldr w0, [x17]
	b .checksum_exit
.checksum_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret

	.global main
	.type main, %function
main:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #256
.Lmain_entry:
	bl getint
	sub x17, x29, #8
	str w0, [x17]
	adrp x8, state
	add x8,x8,:lo12:state
	sub x17, x29, #16
	str x8, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	sub x17, x29, #8
	ldr w8, [x17]
	str w8, [x9]
	bl getint
	sub x17, x29, #24
	str w0, [x17]
	adrp x8, repeat_factor
	add x8,x8,:lo12:repeat_factor
	sub x17, x29, #32
	str x8, [x17]
	sub x17, x29, #32
	ldr x9, [x17]
	sub x17, x29, #24
	ldr w8, [x17]
	str w8, [x9]
	adrp x8, state
	add x8,x8,:lo12:state
	sub x17, x29, #40
	str x8, [x17]
	sub x17, x29, #40
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #48
	str w8, [x17]
	mov w14,w8
	movz w8, #513
	sub x17, x29, #56
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	movz w9, #513
	sdiv w10,w8,w9
	msub w8,w10,w9,w8
	sub x17, x29, #64
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	add w8,w8,#64
	sub x17, x29, #80
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	adrp x8, N_eff
	add x8,x8,:lo12:N_eff
	sub x17, x29, #88
	str x8, [x17]
	sub x17, x29, #88
	ldr x9, [x17]
	sub x17, x29, #80
	ldr w8, [x17]
	str w8, [x9]
	bl starttime
	sub x17, x29, #96
	str w0, [x17]
	adrp x8, In
	add x8,x8,:lo12:In
	sub x17, x29, #104
	str x8, [x17]
	sub x17, x29, #104
	ldr x0, [x17]
	bl init_matrix
	sub x17, x29, #112
	str w0, [x17]
	adrp x8, K
	add x8,x8,:lo12:K
	sub x17, x29, #120
	str x8, [x17]
	sub x17, x29, #120
	ldr x0, [x17]
	bl init_kernel
	sub x17, x29, #128
	str w0, [x17]
	adrp x8, In
	add x8,x8,:lo12:In
	sub x17, x29, #136
	str x8, [x17]
	adrp x8, Out
	add x8,x8,:lo12:Out
	sub x17, x29, #144
	str x8, [x17]
	adrp x8, K
	add x8,x8,:lo12:K
	sub x17, x29, #152
	str x8, [x17]
	sub x17, x29, #136
	ldr x0, [x17]
	sub x17, x29, #144
	ldr x1, [x17]
	sub x17, x29, #152
	ldr x2, [x17]
	bl conv2d
	sub x17, x29, #160
	str w0, [x17]
	adrp x8, Out
	add x8,x8,:lo12:Out
	sub x17, x29, #168
	str x8, [x17]
	sub x17, x29, #168
	ldr x0, [x17]
	bl nonlinear
	sub x17, x29, #176
	str w0, [x17]
	adrp x8, Out
	add x8,x8,:lo12:Out
	sub x17, x29, #184
	str x8, [x17]
	sub x17, x29, #184
	ldr x0, [x17]
	bl row_reduce
	sub x17, x29, #192
	str w0, [x17]
	adrp x8, Out
	add x8,x8,:lo12:Out
	sub x17, x29, #200
	str x8, [x17]
	sub x17, x29, #200
	ldr x0, [x17]
	bl checksum
	sub x17, x29, #208
	str w0, [x17]
	bl stoptime
	sub x17, x29, #216
	str w0, [x17]
	sub x17, x29, #208
	ldr w0, [x17]
	bl putint
	sub x17, x29, #224
	str w0, [x17]
	movz w8, #10
	sub x17, x29, #232
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #232
	ldr w0, [x17]
	bl putch
	sub x17, x29, #240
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
