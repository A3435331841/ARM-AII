	.arch armv8-a
	.file	"95_float.cpp"
	.text
	.section	.rodata
	.align	2
	.type	_ZL6RADIUS, %object
	.size	_ZL6RADIUS, 4
_ZL6RADIUS:
	.word	1085276160
	.align	2
	.type	_ZL2PI, %object
	.size	_ZL2PI, 4
_ZL2PI:
	.word	1078530011
	.align	2
	.type	_ZL3EPS, %object
	.size	_ZL3EPS, 4
_ZL3EPS:
	.word	897988541
	.align	2
	.type	_ZL6PI_HEX, %object
	.size	_ZL6PI_HEX, 4
_ZL6PI_HEX:
	.word	1078530011
	.align	2
	.type	_ZL4HEX2, %object
	.size	_ZL4HEX2, 4
_ZL4HEX2:
	.word	1033895936
	.align	2
	.type	_ZL4FACT, %object
	.size	_ZL4FACT, 4
_ZL4FACT:
	.word	-956241920
	.align	2
	.type	_ZL5EVAL1, %object
	.size	_ZL5EVAL1, 4
_ZL5EVAL1:
	.word	1119752446
	.align	2
	.type	_ZL5EVAL2, %object
	.size	_ZL5EVAL2, 4
_ZL5EVAL2:
	.word	1107966695
	.align	2
	.type	_ZL5EVAL3, %object
	.size	_ZL5EVAL3, 4
_ZL5EVAL3:
	.word	1107966695
	.align	2
	.type	_ZL5CONV1, %object
	.size	_ZL5CONV1, 4
_ZL5CONV1:
	.word	1130954752
	.align	2
	.type	_ZL5CONV2, %object
	.size	_ZL5CONV2, 4
_ZL5CONV2:
	.word	1166012416
	.align	2
	.type	_ZL3MAX, %object
	.size	_ZL3MAX, 4
_ZL3MAX:
	.word	1000000000
	.align	2
	.type	_ZL3TWO, %object
	.size	_ZL3TWO, 4
_ZL3TWO:
	.word	2
	.align	2
	.type	_ZL5THREE, %object
	.size	_ZL5THREE, 4
_ZL5THREE:
	.word	3
	.align	2
	.type	_ZL4FIVE, %object
	.size	_ZL4FIVE, 4
_ZL4FIVE:
	.word	5
	.text
	.align	2
	.global	_Z9float_absf
	.type	_Z9float_absf, %function
_Z9float_absf:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	s0, [sp, 12]
	ldr	s0, [sp, 12]
	fcmpe	s0, #0.0
	bmi	.L5
	b	.L6
.L5:
	ldr	s0, [sp, 12]
	fneg	s0, s0
	b	.L4
.L6:
	ldr	s0, [sp, 12]
.L4:
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z9float_absf, .-_Z9float_absf
	.align	2
	.global	_Z11circle_areai
	.type	_Z11circle_areai, %function
_Z11circle_areai:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	ldr	s0, [sp, 12]
	scvtf	s0, s0
	mov	w0, 4059
	movk	w0, 0x4049, lsl 16
	fmov	s1, w0
	fmul	s1, s0, s1
	ldr	s0, [sp, 12]
	scvtf	s0, s0
	fmul	s1, s1, s0
	ldr	w0, [sp, 12]
	mul	w0, w0, w0
	scvtf	s0, w0
	mov	w0, 4059
	movk	w0, 0x4049, lsl 16
	fmov	s2, w0
	fmul	s0, s0, s2
	fadd	s1, s1, s0
	fmov	s0, 2.0e+0
	fdiv	s0, s1, s0
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z11circle_areai, .-_Z11circle_areai
	.align	2
	.global	_Z8float_eqff
	.type	_Z8float_eqff, %function
_Z8float_eqff:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	s0, [sp, 28]
	str	s1, [sp, 24]
	ldr	s1, [sp, 28]
	ldr	s0, [sp, 24]
	fsub	s0, s1, s0
	bl	_Z9float_absf
	mov	w0, 14269
	movk	w0, 0x3586, lsl 16
	fmov	s1, w0
	fcmpe	s0, s1
	cset	w0, mi
	and	w0, w0, 255
	cmp	w0, 0
	beq	.L10
	mov	w0, 1
	b	.L11
.L10:
	mov	w0, 0
.L11:
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z8float_eqff, .-_Z8float_eqff
	.align	2
	.global	_Z5errorv
	.type	_Z5errorv, %function
_Z5errorv:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	mov	w0, 101
	bl	putch
	mov	w0, 114
	bl	putch
	mov	w0, 114
	bl	putch
	mov	w0, 111
	bl	putch
	mov	w0, 114
	bl	putch
	mov	w0, 10
	bl	putch
	nop
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	_Z5errorv, .-_Z5errorv
	.align	2
	.global	_Z2okv
	.type	_Z2okv, %function
_Z2okv:
.LFB4:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	mov	w0, 111
	bl	putch
	mov	w0, 107
	bl	putch
	mov	w0, 10
	bl	putch
	nop
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE4:
	.size	_Z2okv, .-_Z2okv
	.align	2
	.global	_Z6asserti
	.type	_Z6asserti, %function
_Z6asserti:
.LFB5:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	cmp	w0, 0
	bne	.L15
	bl	_Z5errorv
	b	.L17
.L15:
	bl	_Z2okv
.L17:
	nop
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE5:
	.size	_Z6asserti, .-_Z6asserti
	.align	2
	.global	_Z10assert_noti
	.type	_Z10assert_noti, %function
_Z10assert_noti:
.LFB6:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	cmp	w0, 0
	beq	.L19
	bl	_Z5errorv
	b	.L21
.L19:
	bl	_Z2okv
.L21:
	nop
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE6:
	.size	_Z10assert_noti, .-_Z10assert_noti
	.align	2
	.global	main
	.type	main, %function
main:
.LFB7:
	.cfi_startproc
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	stp	x29, x30, [sp, 80]
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	add	x29, sp, 80
	str	d8, [sp, 96]
	.cfi_offset 72, -16
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 72]
	mov	x1, 0
	mov	w0, 59392
	movk	w0, 0xc700, lsl 16
	fmov	s1, w0
	mov	w0, 1033895936
	fmov	s0, w0
	bl	_Z8float_eqff
	bl	_Z10assert_noti
	mov	w0, 15079
	movk	w0, 0x420a, lsl 16
	fmov	s1, w0
	mov	w0, 4350
	movk	w0, 0x42be, lsl 16
	fmov	s0, w0
	bl	_Z8float_eqff
	bl	_Z10assert_noti
	mov	w0, 15079
	movk	w0, 0x420a, lsl 16
	fmov	s1, w0
	mov	w0, 15079
	movk	w0, 0x420a, lsl 16
	fmov	s0, w0
	bl	_Z8float_eqff
	bl	_Z6asserti
	mov	w0, 5
	bl	_Z11circle_areai
	fmov	s8, s0
	mov	w0, 5
	bl	_Z11circle_areai
	fmov	s1, s0
	fmov	s0, s8
	bl	_Z8float_eqff
	bl	_Z6asserti
	mov	w0, 61440
	movk	w0, 0x457f, lsl 16
	fmov	s1, w0
	mov	w0, 1130954752
	fmov	s0, w0
	bl	_Z8float_eqff
	bl	_Z10assert_noti
	bl	_Z2okv
	bl	_Z2okv
	bl	_Z2okv
	mov	w0, 1
	str	w0, [sp, 8]
	str	wzr, [sp, 12]
	stp	xzr, xzr, [sp, 32]
	stp	xzr, xzr, [sp, 48]
	str	xzr, [sp, 64]
	fmov	s0, 1.0e+0
	str	s0, [sp, 32]
	fmov	s0, 2.0e+0
	str	s0, [sp, 36]
	add	x0, sp, 32
	bl	getfarray
	str	w0, [sp, 16]
	b	.L23
.L24:
	bl	getfloat
	str	s0, [sp, 20]
	ldr	s0, [sp, 20]
	mov	w0, 4059
	movk	w0, 0x4049, lsl 16
	fmov	s1, w0
	fmul	s0, s0, s1
	ldr	s1, [sp, 20]
	fmul	s0, s1, s0
	str	s0, [sp, 24]
	ldr	s0, [sp, 20]
	fcvtzs	w0, s0
	bl	_Z11circle_areai
	str	s0, [sp, 28]
	ldrsw	x0, [sp, 12]
	lsl	x0, x0, 2
	add	x1, sp, 32
	ldr	s1, [x1, x0]
	ldr	s0, [sp, 20]
	fadd	s0, s1, s0
	ldrsw	x0, [sp, 12]
	lsl	x0, x0, 2
	add	x1, sp, 32
	str	s0, [x1, x0]
	ldr	s0, [sp, 24]
	bl	putfloat
	mov	w0, 32
	bl	putch
	ldr	s0, [sp, 28]
	fcvtzs	w0, s0
	bl	putint
	mov	w0, 10
	bl	putch
	ldr	w0, [sp, 8]
	scvtf	d1, w0
	fmov	d0, 1.0e+1
	fmul	d0, d1, d0
	fcvtzs	w0, d0
	str	w0, [sp, 8]
	ldr	w0, [sp, 12]
	add	w0, w0, 1
	str	w0, [sp, 12]
.L23:
	ldr	w1, [sp, 8]
	mov	w0, 51711
	movk	w0, 0x3b9a, lsl 16
	cmp	w1, w0
	ble	.L24
	add	x0, sp, 32
	mov	x1, x0
	ldr	w0, [sp, 16]
	bl	putfarray
	mov	w0, 0
	mov	w1, w0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 72]
	ldr	x2, [x0]
	subs	x3, x3, x2
	mov	x2, 0
	beq	.L26
	bl	__stack_chk_fail
.L26:
	mov	w0, w1
	ldr	d8, [sp, 96]
	ldp	x29, x30, [sp, 80]
	add	sp, sp, 112
	.cfi_restore 29
	.cfi_restore 30
	.cfi_restore 72
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE7:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
