	.arch armv8-a
	.file	"95_float.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z9float_absf
	.type	_Z9float_absf, %function
_Z9float_absf:
.LFB0:
	.cfi_startproc
	fcmpe	s0, #0.0
	bmi	.L4
	ret
	.p2align 2,,3
.L4:
	fneg	s0, s0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z9float_absf, .-_Z9float_absf
	.align	2
	.p2align 4,,11
	.global	_Z11circle_areai
	.type	_Z11circle_areai, %function
_Z11circle_areai:
.LFB1:
	.cfi_startproc
	mov	w1, 4059
	scvtf	s1, w0
	movk	w1, 0x4049, lsl 16
	fmov	s2, w1
	mul	w1, w0, w0
	fmov	s3, 5.0e-1
	fmul	s4, s1, s2
	scvtf	s0, w1
	fmul	s0, s0, s2
	fmadd	s0, s1, s4, s0
	fmul	s0, s0, s3
	ret
	.cfi_endproc
.LFE1:
	.size	_Z11circle_areai, .-_Z11circle_areai
	.align	2
	.p2align 4,,11
	.global	_Z8float_eqff
	.type	_Z8float_eqff, %function
_Z8float_eqff:
.LFB2:
	.cfi_startproc
	fsub	s0, s0, s1
	fcmpe	s0, #0.0
	bmi	.L10
	mov	w0, 14269
	movk	w0, 0x3586, lsl 16
	fmov	s1, w0
	fcmpe	s0, s1
	cset	w0, mi
	ret
	.p2align 2,,3
.L10:
	fneg	s0, s0
	mov	w0, 14269
	movk	w0, 0x3586, lsl 16
	fmov	s1, w0
	fcmpe	s0, s1
	cset	w0, mi
	ret
	.cfi_endproc
.LFE2:
	.size	_Z8float_eqff, .-_Z8float_eqff
	.align	2
	.p2align 4,,11
	.global	_Z5errorv
	.type	_Z5errorv, %function
_Z5errorv:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	w0, 101
	mov	x29, sp
	bl	putch
	mov	w0, 114
	bl	putch
	mov	w0, 114
	bl	putch
	mov	w0, 111
	bl	putch
	mov	w0, 114
	bl	putch
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	mov	w0, 10
	b	putch
	.cfi_endproc
.LFE3:
	.size	_Z5errorv, .-_Z5errorv
	.align	2
	.p2align 4,,11
	.global	_Z2okv
	.type	_Z2okv, %function
_Z2okv:
.LFB4:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	w0, 111
	mov	x29, sp
	bl	putch
	mov	w0, 107
	bl	putch
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	mov	w0, 10
	b	putch
	.cfi_endproc
.LFE4:
	.size	_Z2okv, .-_Z2okv
	.align	2
	.p2align 4,,11
	.global	_Z6asserti
	.type	_Z6asserti, %function
_Z6asserti:
.LFB5:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	cbnz	w0, .L16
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
	ldp	x29, x30, [sp], 16
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	mov	w0, 10
	b	putch
	.p2align 2,,3
.L16:
	.cfi_restore_state
	mov	w0, 111
	bl	putch
	mov	w0, 107
	bl	putch
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	mov	w0, 10
	b	putch
	.cfi_endproc
.LFE5:
	.size	_Z6asserti, .-_Z6asserti
	.align	2
	.p2align 4,,11
	.global	_Z10assert_noti
	.type	_Z10assert_noti, %function
_Z10assert_noti:
.LFB6:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	cbz	w0, .L19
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
	ldp	x29, x30, [sp], 16
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	mov	w0, 10
	b	putch
	.p2align 2,,3
.L19:
	.cfi_restore_state
	mov	w0, 111
	bl	putch
	mov	w0, 107
	bl	putch
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	mov	w0, 10
	b	putch
	.cfi_endproc
.LFE6:
	.size	_Z10assert_noti, .-_Z10assert_noti
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB7:
	.cfi_startproc
	sub	sp, sp, #128
	.cfi_def_cfa_offset 128
	adrp	x0, :got:__stack_chk_guard
	stp	x29, x30, [sp, 48]
	.cfi_offset 29, -80
	.cfi_offset 30, -72
	add	x29, sp, 48
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	stp	x19, x20, [sp, 64]
	.cfi_offset 19, -64
	.cfi_offset 20, -56
	add	x20, sp, 36
	stp	x21, x22, [sp, 80]
	.cfi_offset 21, -48
	.cfi_offset 22, -40
	mov	x22, sp
	mov	x19, x22
	stp	d8, d9, [sp, 96]
	str	d10, [sp, 112]
	.cfi_offset 72, -32
	.cfi_offset 73, -24
	.cfi_offset 74, -16
	ldr	x1, [x0]
	str	x1, [sp, 40]
	mov	x1, 0
	fmov	s10, 5.0e-1
	bl	_Z2okv
	bl	_Z2okv
	bl	_Z2okv
	bl	_Z2okv
	bl	_Z2okv
	bl	_Z2okv
	bl	_Z2okv
	bl	_Z2okv
	stp	xzr, xzr, [sp, 8]
	adrp	x0, .LC0
	stp	xzr, xzr, [sp, 24]
	ldr	d0, [x0, #:lo12:.LC0]
	mov	x0, x22
	str	d0, [sp]
	bl	getfarray
	mov	w21, w0
	mov	w0, 4059
	movk	w0, 0x4049, lsl 16
	fmov	s9, w0
	.p2align 3,,7
.L22:
	bl	getfloat
	fcvtzs	w2, s0
	ldr	s2, [x19]
	fmul	s3, s0, s9
	fadd	s2, s2, s0
	scvtf	s1, w2
	mul	w1, w2, w2
	fmul	s0, s3, s0
	scvtf	s8, w1
	str	s2, [x19], 4
	fmul	s2, s1, s9
	fmul	s8, s8, s9
	fmadd	s8, s1, s2, s8
	bl	putfloat
	mov	w0, 32
	bl	putch
	fmul	s8, s8, s10
	fcvtzs	w0, s8
	bl	putint
	mov	w0, 10
	bl	putch
	cmp	x19, x20
	bne	.L22
	mov	x1, x22
	mov	w0, w21
	bl	putfarray
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 40]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L26
	mov	w0, 0
	ldr	d10, [sp, 112]
	ldp	x29, x30, [sp, 48]
	ldp	x19, x20, [sp, 64]
	ldp	x21, x22, [sp, 80]
	ldp	d8, d9, [sp, 96]
	add	sp, sp, 128
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_restore 74
	.cfi_restore 72
	.cfi_restore 73
	.cfi_def_cfa_offset 0
	ret
.L26:
	.cfi_restore_state
	bl	__stack_chk_fail
	.cfi_endproc
.LFE7:
	.size	main, .-main
	.section	.rodata.cst8,"aM",@progbits,8
	.align	3
.LC0:
	.word	1065353216
	.word	1073741824
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
