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
	sub sp, sp, #192
.Ldependent_computation_entry:
	sub x8, x29, #192
	sub x17, x29, #8
	str x8, [x17]
	str w0, [x8]
	movz w8, #1
	sub x17, x29, #16
	str w8, [x17]
	mov w14,w8
	movz w8, #2
	sub x17, x29, #24
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #3
	sub x17, x29, #32
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #4
	sub x17, x29, #40
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
	sub x17, x29, #48
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #56
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
	sub x17, x29, #64
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #4
	sub x17, x29, #72
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #3
	sub x17, x29, #80
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #88
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #96
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Ldependent_computation_while.cond0
.Ldependent_computation_while.cond0:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #104
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #64
	ldr w8, [x17]
	mov w9,w14
	cmp w8,w9
	b.ge .Ldependent_computation_while.end2
	b .Ldependent_computation_while.body1
.Ldependent_computation_while.body1:
	sub x17, x29, #96
	ldr w8, [x17]
	sub x17, x29, #88
	ldr w9, [x17]
	add w8,w8,w9
	sub x17, x29, #120
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #88
	ldr w8, [x17]
	sub x17, x29, #80
	ldr w9, [x17]
	add w8,w8,w9
	sub x17, x29, #128
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #80
	ldr w8, [x17]
	sub x17, x29, #72
	ldr w9, [x17]
	add w8,w8,w9
	sub x17, x29, #136
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #72
	ldr w8, [x17]
	sub x17, x29, #120
	ldr w9, [x17]
	add w8,w8,w9
	sub x17, x29, #144
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #64
	ldr w8, [x17]
	add w8,w8,#1
	sub x17, x29, #152
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	sub x17, x29, #64
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #144
	ldr w8, [x17]
	sub x17, x29, #72
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #136
	ldr w8, [x17]
	sub x17, x29, #80
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #128
	ldr w8, [x17]
	sub x17, x29, #88
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #120
	ldr w8, [x17]
	sub x17, x29, #96
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Ldependent_computation_while.cond0
.Ldependent_computation_while.end2:
	sub x17, x29, #96
	ldr w8, [x17]
	sub x17, x29, #88
	ldr w9, [x17]
	add w8,w8,w9
	sub x17, x29, #160
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	sub x17, x29, #80
	ldr w9, [x17]
	add w8,w8,w9
	sub x17, x29, #168
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	sub x17, x29, #72
	ldr w9, [x17]
	add w8,w8,w9
	mov w0,w8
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
	sub sp, sp, #192
.Lindependent_computation_entry:
	sub x8, x29, #192
	sub x17, x29, #8
	str x8, [x17]
	str w0, [x8]
	movz w8, #1
	sub x17, x29, #16
	str w8, [x17]
	mov w14,w8
	movz w8, #2
	sub x17, x29, #24
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #3
	sub x17, x29, #32
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #4
	sub x17, x29, #40
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
	sub x17, x29, #48
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #56
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
	sub x17, x29, #64
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #4
	sub x17, x29, #72
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #3
	sub x17, x29, #80
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #88
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #96
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lindependent_computation_while.cond3
.Lindependent_computation_while.cond3:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #104
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #64
	ldr w8, [x17]
	mov w9,w14
	cmp w8,w9
	b.ge .Lindependent_computation_while.end5
	b .Lindependent_computation_while.body4
.Lindependent_computation_while.body4:
	sub x17, x29, #64
	ldr w8, [x17]
	add w8,w8,#1
	sub x17, x29, #120
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	sub x17, x29, #64
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #128
	ldr w8, [x17]
	sub x17, x29, #72
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #136
	ldr w8, [x17]
	sub x17, x29, #80
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #144
	ldr w8, [x17]
	sub x17, x29, #88
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #152
	ldr w8, [x17]
	sub x17, x29, #96
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lindependent_computation_while.cond3
.Lindependent_computation_while.end5:
	sub x17, x29, #96
	ldr w8, [x17]
	sub x17, x29, #88
	ldr w9, [x17]
	add w8,w8,w9
	sub x17, x29, #160
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	sub x17, x29, #80
	ldr w9, [x17]
	add w8,w8,w9
	sub x17, x29, #168
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	sub x17, x29, #72
	ldr w9, [x17]
	add w8,w8,w9
	mov w0,w8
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
	sub sp, sp, #112
.Lmain_entry:
	bl getint
	sub x17, x29, #8
	str w0, [x17]
	bl starttime
	sub x17, x29, #16
	str w0, [x17]
	sub x17, x29, #8
	ldr w0, [x17]
	bl dependent_computation
	sub x17, x29, #24
	str w0, [x17]
	sub x17, x29, #8
	ldr w0, [x17]
	bl independent_computation
	sub x17, x29, #32
	str w0, [x17]
	bl stoptime
	sub x17, x29, #40
	str w0, [x17]
	sub x17, x29, #24
	ldr w0, [x17]
	bl putint
	sub x17, x29, #48
	str w0, [x17]
	movz w8, #10
	sub x17, x29, #56
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #56
	ldr w0, [x17]
	bl putch
	sub x17, x29, #64
	str w0, [x17]
	sub x17, x29, #32
	ldr w0, [x17]
	bl putint
	sub x17, x29, #72
	str w0, [x17]
	movz w8, #10
	sub x17, x29, #80
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #80
	ldr w0, [x17]
	bl putch
	sub x17, x29, #88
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
