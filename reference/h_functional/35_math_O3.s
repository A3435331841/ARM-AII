	.arch armv8-a
	.file	"35_math.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z7my_fabsf
	.type	_Z7my_fabsf, %function
_Z7my_fabsf:
.LFB0:
	.cfi_startproc
	fcmpe	s0, #0.0
	fneg	s1, s0
	fcsel	s0, s0, s1, gt
	ret
	.cfi_endproc
.LFE0:
	.size	_Z7my_fabsf, .-_Z7my_fabsf
	.align	2
	.p2align 4,,11
	.global	_Z6my_powfi
	.type	_Z6my_powfi, %function
_Z6my_powfi:
.LFB1:
	.cfi_startproc
	fmov	s1, s0
	cmp	w0, 0
	blt	.L6
	fmov	s0, 1.0e+0
	beq	.L5
	.p2align 3,,7
.L7:
	tbz	x0, 0, .L11
	fmul	s0, s0, s1
.L11:
	fmul	s1, s1, s1
	asr	w0, w0, 1
	cbnz	w0, .L7
.L5:
	ret
	.p2align 2,,3
.L6:
	neg	w0, w0
	fmov	s2, 1.0e+0
	.p2align 3,,7
.L10:
	tbz	x0, 0, .L9
	fmul	s2, s2, s1
.L9:
	fmul	s1, s1, s1
	asr	w0, w0, 1
	cbnz	w0, .L10
	fmov	s0, 1.0e+0
	fdiv	s0, s0, s2
	ret
	.cfi_endproc
.LFE1:
	.size	_Z6my_powfi, .-_Z6my_powfi
	.align	2
	.p2align 4,,11
	.global	_Z7my_sqrtf
	.type	_Z7my_sqrtf, %function
_Z7my_sqrtf:
.LFB2:
	.cfi_startproc
	mov	w0, 1120403456
	fmov	s1, w0
	fcmpe	s0, s1
	bgt	.L32
	fmov	s4, 4.0e+0
	fadd	s2, s0, s0
	fmov	s3, 1.25e-1
	fmov	d5, 5.0e-1
	fadd	s4, s0, s4
	fmov	s1, 5.0e-1
	fmul	s3, s0, s3
	fdiv	s2, s2, s4
	fcvt	d3, s3
	fadd	d3, d3, d5
	fcvt	d2, s2
	fadd	d2, d2, d3
	fcvt	s2, d2
	fdiv	s3, s0, s2
	fadd	s2, s3, s2
	fmul	s2, s2, s1
	fdiv	s3, s0, s2
	fadd	s3, s3, s2
	fmul	s3, s3, s1
	fdiv	s2, s0, s3
	fadd	s2, s2, s3
	fmul	s2, s2, s1
	fdiv	s3, s0, s2
	fadd	s3, s3, s2
	fmul	s3, s3, s1
	fdiv	s2, s0, s3
	fadd	s2, s2, s3
	fmul	s2, s2, s1
	fdiv	s3, s0, s2
	fadd	s3, s3, s2
	fmul	s3, s3, s1
	fdiv	s2, s0, s3
	fadd	s2, s2, s3
	fmul	s2, s2, s1
	fdiv	s3, s0, s2
	fadd	s3, s3, s2
	fmul	s3, s3, s1
	fdiv	s2, s0, s3
	fadd	s2, s2, s3
	fmul	s2, s2, s1
	fdiv	s0, s0, s2
	fadd	s0, s0, s2
	fmul	s0, s0, s1
	ret
	.p2align 2,,3
.L32:
	fdiv	s0, s0, s1
	fcmpe	s0, s1
	bgt	.L33
	fmov	s4, 4.0e+0
	fadd	s2, s0, s0
	fmov	s3, 1.25e-1
	fmov	d5, 5.0e-1
	fadd	s4, s0, s4
	fmov	s1, 5.0e-1
	fmul	s3, s0, s3
	fdiv	s2, s2, s4
	fcvt	d3, s3
	fadd	d3, d3, d5
	fcvt	d2, s2
	fadd	d2, d2, d3
	fcvt	s2, d2
	fdiv	s3, s0, s2
	fadd	s2, s3, s2
	fmul	s2, s2, s1
	fdiv	s3, s0, s2
	fadd	s3, s3, s2
	fmul	s3, s3, s1
	fdiv	s2, s0, s3
	fadd	s2, s2, s3
	fmul	s2, s2, s1
	fdiv	s3, s0, s2
	fadd	s3, s3, s2
	fmul	s3, s3, s1
	fdiv	s2, s0, s3
	fadd	s2, s2, s3
	fmul	s2, s2, s1
	fdiv	s3, s0, s2
	fadd	s3, s3, s2
	fmul	s3, s3, s1
	fdiv	s2, s0, s3
	fadd	s2, s2, s3
	fmul	s2, s2, s1
	fdiv	s3, s0, s2
	fadd	s3, s3, s2
	fmul	s3, s3, s1
	fdiv	s2, s0, s3
	fadd	s2, s2, s3
	fmul	s2, s2, s1
	fdiv	s0, s0, s2
	fadd	s0, s0, s2
	fmul	s0, s0, s1
.L40:
	fmov	s1, 1.0e+1
	fmul	s0, s0, s1
	ret
	.p2align 2,,3
.L33:
	fdiv	s0, s0, s1
	fcmpe	s0, s1
	bgt	.L34
	fmov	s4, 4.0e+0
	fadd	s2, s0, s0
	fmov	s3, 1.25e-1
	fmov	d5, 5.0e-1
	fadd	s4, s0, s4
	fmov	s1, 5.0e-1
	fmul	s3, s0, s3
	fdiv	s2, s2, s4
	fcvt	d3, s3
	fadd	d3, d3, d5
	fcvt	d2, s2
	fadd	d2, d2, d3
	fcvt	s2, d2
	fdiv	s3, s0, s2
	fadd	s2, s3, s2
	fmul	s2, s2, s1
	fdiv	s3, s0, s2
	fadd	s3, s3, s2
	fmul	s3, s3, s1
	fdiv	s2, s0, s3
	fadd	s2, s2, s3
	fmul	s2, s2, s1
	fdiv	s3, s0, s2
	fadd	s3, s3, s2
	fmul	s3, s3, s1
	fdiv	s2, s0, s3
	fadd	s2, s2, s3
	fmul	s2, s2, s1
	fdiv	s3, s0, s2
	fadd	s3, s3, s2
	fmul	s3, s3, s1
	fdiv	s2, s0, s3
	fadd	s2, s2, s3
	fmul	s2, s2, s1
	fdiv	s3, s0, s2
	fadd	s3, s3, s2
	fmul	s3, s3, s1
	fdiv	s2, s0, s3
	fadd	s2, s2, s3
	fmul	s2, s2, s1
	fdiv	s0, s0, s2
	fadd	s0, s0, s2
	fmul	s0, s0, s1
	fmov	s1, 1.0e+1
	fmul	s0, s0, s1
	b	.L40
.L34:
	fdiv	s0, s0, s1
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	bl	_Z7my_sqrtf
	fmov	s1, 1.0e+1
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	fmul	s0, s0, s1
	fmov	s1, 1.0e+1
	fmul	s0, s0, s1
	fmov	s1, 1.0e+1
	fmul	s0, s0, s1
	ret
	.cfi_endproc
.LFE2:
	.size	_Z7my_sqrtf, .-_Z7my_sqrtf
	.align	2
	.p2align 4,,11
	.global	_Z2F1f
	.type	_Z2F1f, %function
_Z2F1f:
.LFB3:
	.cfi_startproc
	fmov	s1, 1.0e+0
	fdiv	s0, s1, s0
	ret
	.cfi_endproc
.LFE3:
	.size	_Z2F1f, .-_Z2F1f
	.align	2
	.p2align 4,,11
	.global	_Z2F2f
	.type	_Z2F2f, %function
_Z2F2f:
.LFB4:
	.cfi_startproc
	fmov	s2, 1.0e+0
	mov	w0, 1120403456
	fmsub	s0, s0, s0, s2
	fmov	s1, w0
	fcmpe	s0, s1
	bgt	.L54
	fmov	s4, 4.0e+0
	fadd	s2, s0, s0
	fmov	s3, 1.25e-1
	fmov	d5, 5.0e-1
	fadd	s4, s0, s4
	fmov	s1, 5.0e-1
	fmul	s3, s0, s3
	fdiv	s2, s2, s4
	fcvt	d3, s3
	fadd	d3, d3, d5
	fcvt	d2, s2
	fadd	d2, d2, d3
	fcvt	s2, d2
	fdiv	s3, s0, s2
	fadd	s2, s3, s2
	fmul	s2, s2, s1
	fdiv	s3, s0, s2
	fadd	s3, s3, s2
	fmul	s3, s3, s1
	fdiv	s2, s0, s3
	fadd	s2, s2, s3
	fmul	s2, s2, s1
	fdiv	s3, s0, s2
	fadd	s3, s3, s2
	fmul	s3, s3, s1
	fdiv	s2, s0, s3
	fadd	s2, s2, s3
	fmul	s2, s2, s1
	fdiv	s3, s0, s2
	fadd	s3, s3, s2
	fmul	s3, s3, s1
	fdiv	s2, s0, s3
	fadd	s2, s2, s3
	fmul	s2, s2, s1
	fdiv	s3, s0, s2
	fadd	s3, s3, s2
	fmul	s3, s3, s1
	fdiv	s2, s0, s3
	fadd	s2, s2, s3
	fmul	s2, s2, s1
	fdiv	s0, s0, s2
	fadd	s0, s0, s2
	fmul	s0, s0, s1
	fmov	s1, 1.0e+0
	fdiv	s0, s1, s0
	ret
	.p2align 2,,3
.L54:
	fdiv	s0, s0, s1
	fcmpe	s0, s1
	bgt	.L55
	fmov	s4, 4.0e+0
	fadd	s2, s0, s0
	fmov	s3, 1.25e-1
	fmov	d5, 5.0e-1
	fadd	s4, s0, s4
	fmov	s1, 5.0e-1
	fmul	s3, s0, s3
	fdiv	s2, s2, s4
	fcvt	d3, s3
	fadd	d3, d3, d5
	fcvt	d2, s2
	fadd	d2, d2, d3
	fcvt	s2, d2
	fdiv	s3, s0, s2
	fadd	s2, s3, s2
	fmul	s2, s2, s1
	fdiv	s3, s0, s2
	fadd	s3, s3, s2
	fmul	s3, s3, s1
	fdiv	s2, s0, s3
	fadd	s2, s2, s3
	fmul	s2, s2, s1
	fdiv	s3, s0, s2
	fadd	s3, s3, s2
	fmul	s3, s3, s1
	fdiv	s2, s0, s3
	fadd	s2, s2, s3
	fmul	s2, s2, s1
	fdiv	s3, s0, s2
	fadd	s3, s3, s2
	fmul	s3, s3, s1
	fdiv	s2, s0, s3
	fadd	s2, s2, s3
	fmul	s2, s2, s1
	fdiv	s3, s0, s2
	fadd	s3, s3, s2
	fmul	s3, s3, s1
	fdiv	s2, s0, s3
	fadd	s2, s2, s3
	fmul	s2, s2, s1
	fdiv	s0, s0, s2
	fadd	s0, s0, s2
	fmul	s0, s0, s1
.L62:
	fmov	s1, 1.0e+1
	fmul	s0, s0, s1
	fmov	s1, 1.0e+0
	fdiv	s0, s1, s0
	ret
	.p2align 2,,3
.L55:
	fdiv	s0, s0, s1
	fcmpe	s0, s1
	bgt	.L56
	fmov	s4, 4.0e+0
	fadd	s2, s0, s0
	fmov	s3, 1.25e-1
	fmov	d5, 5.0e-1
	fadd	s4, s0, s4
	fmov	s1, 5.0e-1
	fmul	s3, s0, s3
	fdiv	s2, s2, s4
	fcvt	d3, s3
	fadd	d3, d3, d5
	fcvt	d2, s2
	fadd	d2, d2, d3
	fcvt	s2, d2
	fdiv	s3, s0, s2
	fadd	s2, s3, s2
	fmul	s2, s2, s1
	fdiv	s3, s0, s2
	fadd	s3, s3, s2
	fmul	s3, s3, s1
	fdiv	s2, s0, s3
	fadd	s2, s2, s3
	fmul	s2, s2, s1
	fdiv	s3, s0, s2
	fadd	s3, s3, s2
	fmul	s3, s3, s1
	fdiv	s2, s0, s3
	fadd	s2, s2, s3
	fmul	s2, s2, s1
	fdiv	s3, s0, s2
	fadd	s3, s3, s2
	fmul	s3, s3, s1
	fdiv	s2, s0, s3
	fadd	s2, s2, s3
	fmul	s2, s2, s1
	fdiv	s3, s0, s2
	fadd	s3, s3, s2
	fmul	s3, s3, s1
	fdiv	s2, s0, s3
	fadd	s2, s2, s3
	fmul	s2, s2, s1
	fdiv	s0, s0, s2
	fadd	s0, s0, s2
	fmul	s0, s0, s1
	fmov	s1, 1.0e+1
	fmul	s0, s0, s1
	b	.L62
.L56:
	fdiv	s0, s0, s1
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	bl	_Z7my_sqrtf
	fmov	s1, 1.0e+1
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	fmul	s0, s0, s1
	fmov	s1, 1.0e+1
	fmul	s0, s0, s1
	fmov	s1, 1.0e+1
	fmul	s0, s0, s1
	fmov	s1, 1.0e+0
	fdiv	s0, s1, s0
	ret
	.cfi_endproc
.LFE4:
	.size	_Z2F2f, .-_Z2F2f
	.align	2
	.p2align 4,,11
	.global	_Z7simpsonffi
	.type	_Z7simpsonffi, %function
_Z7simpsonffi:
.LFB5:
	.cfi_startproc
	fsub	s16, s1, s0
	fmov	s4, 5.0e-1
	fmov	s2, s0
	fmov	s6, s1
	fmadd	s7, s16, s4, s0
	cmp	w0, 1
	beq	.L88
	movi	v0.2s, #0
	cmp	w0, 2
	beq	.L89
	ret
	.p2align 2,,3
.L88:
	fmov	s0, 1.0e+0
	fmov	s3, 4.0e+0
	fmov	s1, 6.0e+0
	fdiv	s7, s0, s7
	fdiv	s2, s0, s2
	fdiv	s0, s0, s6
	fmadd	s2, s7, s3, s2
	fadd	s0, s0, s2
	fmul	s0, s0, s16
	fdiv	s0, s0, s1
	ret
	.p2align 2,,3
.L89:
	fmov	s0, 1.0e+0
	mov	w0, 1120403456
	fmsub	s2, s2, s2, s0
	fmov	s0, w0
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	fcmpe	s2, s0
	bgt	.L78
	fmov	s3, 4.0e+0
	fadd	s0, s2, s2
	fmov	s1, 1.25e-1
	fmov	d5, 5.0e-1
	fadd	s3, s2, s3
	fmul	s1, s2, s1
	fdiv	s0, s0, s3
	fcvt	d1, s1
	fadd	d1, d1, d5
	fcvt	d0, s0
	fadd	d0, d0, d1
	fcvt	s0, d0
	fdiv	s1, s2, s0
	fadd	s0, s1, s0
	fmul	s0, s0, s4
	fdiv	s1, s2, s0
	fadd	s1, s1, s0
	fmul	s1, s1, s4
	fdiv	s0, s2, s1
	fadd	s0, s0, s1
	fmul	s0, s0, s4
	fdiv	s1, s2, s0
	fadd	s1, s1, s0
	fmul	s1, s1, s4
	fdiv	s0, s2, s1
	fadd	s0, s0, s1
	fmul	s0, s0, s4
	fdiv	s1, s2, s0
	fadd	s1, s1, s0
	fmul	s1, s1, s4
	fdiv	s0, s2, s1
	fadd	s0, s0, s1
	fmul	s0, s0, s4
	fdiv	s1, s2, s0
	fadd	s1, s1, s0
	fmul	s1, s1, s4
	fdiv	s0, s2, s1
	fadd	s0, s0, s1
	fmul	s0, s0, s4
	fdiv	s3, s2, s0
	fadd	s3, s3, s0
	fmul	s3, s3, s4
.L70:
	fmov	s1, 1.0e+0
	mov	w0, 1120403456
	fmsub	s2, s7, s7, s1
	fmov	s0, w0
	fdiv	s7, s1, s3
	fcmpe	s2, s0
	bgt	.L79
	fmov	s4, 4.0e+0
	fadd	s0, s2, s2
	fmov	s1, 1.25e-1
	fmov	d5, 5.0e-1
	fadd	s4, s2, s4
	fmov	s3, 5.0e-1
	fmul	s1, s2, s1
	fdiv	s0, s0, s4
	fcvt	d1, s1
	fadd	d1, d1, d5
	fcvt	d0, s0
	fadd	d0, d0, d1
	fcvt	s0, d0
	fdiv	s1, s2, s0
	fadd	s0, s1, s0
	fmul	s0, s0, s3
	fdiv	s1, s2, s0
	fadd	s1, s1, s0
	fmul	s1, s1, s3
	fdiv	s0, s2, s1
	fadd	s0, s0, s1
	fmul	s0, s0, s3
	fdiv	s1, s2, s0
	fadd	s1, s1, s0
	fmul	s1, s1, s3
	fdiv	s0, s2, s1
	fadd	s0, s0, s1
	fmul	s0, s0, s3
	fdiv	s1, s2, s0
	fadd	s1, s1, s0
	fmul	s1, s1, s3
	fdiv	s0, s2, s1
	fadd	s0, s0, s1
	fmul	s0, s0, s3
	fdiv	s1, s2, s0
	fadd	s1, s1, s0
	fmul	s1, s1, s3
	fdiv	s0, s2, s1
	fadd	s0, s0, s1
	fmul	s0, s0, s3
	fdiv	s2, s2, s0
	fadd	s2, s2, s0
	fmul	s2, s2, s3
.L73:
	fmov	s3, 1.0e+0
	mov	w0, 1120403456
	fmsub	s6, s6, s6, s3
	fmov	s0, w0
	fdiv	s3, s3, s2
	fmov	s2, 4.0e+0
	fcmpe	s6, s0
	fmadd	s7, s3, s2, s7
	bgt	.L80
	fadd	s4, s6, s2
	fadd	s2, s6, s6
	fmov	s3, 1.25e-1
	fmov	d5, 5.0e-1
	fmov	s0, 5.0e-1
	fmul	s3, s6, s3
	fdiv	s2, s2, s4
	fcvt	d3, s3
	fadd	d3, d3, d5
	fcvt	d2, s2
	fadd	d2, d2, d3
	fcvt	s2, d2
	fdiv	s3, s6, s2
	fadd	s2, s3, s2
	fmul	s2, s2, s0
	fdiv	s3, s6, s2
	fadd	s3, s3, s2
	fmul	s3, s3, s0
	fdiv	s2, s6, s3
	fadd	s2, s2, s3
	fmul	s2, s2, s0
	fdiv	s3, s6, s2
	fadd	s3, s3, s2
	fmul	s3, s3, s0
	fdiv	s2, s6, s3
	fadd	s2, s2, s3
	fmul	s2, s2, s0
	fdiv	s3, s6, s2
	fadd	s3, s3, s2
	fmul	s3, s3, s0
	fdiv	s2, s6, s3
	fadd	s2, s2, s3
	fmul	s2, s2, s0
	fdiv	s3, s6, s2
	fadd	s3, s3, s2
	fmul	s3, s3, s0
	fdiv	s2, s6, s3
	fadd	s2, s2, s3
	fmul	s2, s2, s0
	fdiv	s1, s6, s2
	fadd	s1, s1, s2
	fmul	s1, s1, s0
.L76:
	fmov	s0, 1.0e+0
	fmov	s2, 6.0e+0
	ldp	x29, x30, [sp], 16
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	fdiv	s0, s0, s1
	fadd	s0, s0, s7
	fmul	s0, s0, s16
	fdiv	s0, s0, s2
	ret
	.p2align 2,,3
.L78:
	.cfi_restore_state
	fdiv	s0, s2, s0
	bl	_Z7my_sqrtf
	fmov	s1, 1.0e+1
	fmul	s3, s0, s1
	b	.L70
	.p2align 2,,3
.L80:
	fdiv	s0, s6, s0
	bl	_Z7my_sqrtf
	fmov	s1, 1.0e+1
	fmul	s1, s0, s1
	b	.L76
	.p2align 2,,3
.L79:
	fdiv	s0, s2, s0
	bl	_Z7my_sqrtf
	fmov	s1, 1.0e+1
	fmul	s2, s0, s1
	b	.L73
	.cfi_endproc
.LFE5:
	.size	_Z7simpsonffi, .-_Z7simpsonffi
	.align	2
	.p2align 4,,11
	.global	_Z4asr5ffffi
	.type	_Z4asr5ffffi, %function
_Z4asr5ffffi:
.LFB6:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	fmov	s5, 5.0e-1
	fmov	s19, s2
	mov	x29, sp
	stp	d8, d9, [sp, 32]
	.cfi_offset 72, -32
	.cfi_offset 73, -24
	fsub	s9, s1, s0
	fmov	s8, s0
	str	x19, [sp, 16]
	fmov	s17, s3
	stp	d10, d11, [sp, 48]
	.cfi_offset 19, -48
	.cfi_offset 74, -16
	.cfi_offset 75, -8
	mov	w19, w0
	fmadd	s9, s9, s5, s0
	fmov	s11, s1
	fsub	s7, s9, s0
	fmadd	s6, s7, s5, s0
	cmp	w0, 1
	beq	.L117
	movi	v18.2s, #0
	cmp	w0, 2
	beq	.L118
.L92:
	fmov	s1, s11
	mov	w0, w19
	fmov	s0, s9
	bl	_Z7simpsonffi
	fadd	s1, s0, s18
	fmov	s10, s0
	fmov	s2, 1.5e+1
	fmul	s2, s19, s2
	fsub	s4, s1, s17
	fcmpe	s4, #0.0
	fneg	s0, s4
	fcsel	s0, s4, s0, gt
	fcmpe	s2, s0
	bge	.L111
	fmov	s2, 5.0e-1
	fmov	s0, s8
	fmov	s3, s18
	fmov	s1, s9
	fmul	s8, s19, s2
	mov	w0, w19
	fmov	s2, s8
	bl	_Z4asr5ffffi
	fmov	s4, s0
	fmov	s2, s8
	fmov	s3, s10
	fmov	s1, s11
	fmov	s0, s9
	mov	w0, w19
	fmov	s8, s4
	bl	_Z4asr5ffffi
	fadd	s0, s8, s0
	ldr	x19, [sp, 16]
	ldp	d8, d9, [sp, 32]
	ldp	d10, d11, [sp, 48]
	ldp	x29, x30, [sp], 64
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 74
	.cfi_restore 75
	.cfi_restore 72
	.cfi_restore 73
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L111:
	.cfi_restore_state
	fcvt	d0, s4
	fmov	d2, 1.5e+1
	fcvt	d1, s1
	ldr	x19, [sp, 16]
	fdiv	d0, d0, d2
	ldp	d8, d9, [sp, 32]
	ldp	d10, d11, [sp, 48]
	ldp	x29, x30, [sp], 64
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 74
	.cfi_restore 75
	.cfi_restore 72
	.cfi_restore 73
	.cfi_def_cfa_offset 0
	fadd	d0, d0, d1
	fcvt	s0, d0
	ret
	.p2align 2,,3
.L117:
	.cfi_restore_state
	fmov	s3, 1.0e+0
	fmov	s4, 4.0e+0
	fmov	s2, 6.0e+0
	fdiv	s6, s3, s6
	fdiv	s0, s3, s0
	fdiv	s18, s3, s9
	fmadd	s6, s6, s4, s0
	fadd	s18, s18, s6
	fmul	s18, s18, s7
	fdiv	s18, s18, s2
	b	.L92
	.p2align 2,,3
.L118:
	fmov	s0, 1.0e+0
	mov	w0, 1120403456
	fmsub	s0, s8, s8, s0
	fmov	s1, w0
	fcmpe	s0, s1
	bgt	.L108
	fmov	s3, 4.0e+0
	fadd	s1, s0, s0
	fmov	s2, 1.25e-1
	fmov	d4, 5.0e-1
	fadd	s3, s0, s3
	fmul	s2, s0, s2
	fdiv	s1, s1, s3
	fcvt	d2, s2
	fadd	d2, d2, d4
	fcvt	d1, s1
	fadd	d1, d1, d2
	fcvt	s1, d1
	fdiv	s2, s0, s1
	fadd	s1, s2, s1
	fmul	s1, s1, s5
	fdiv	s2, s0, s1
	fadd	s2, s2, s1
	fmul	s2, s2, s5
	fdiv	s1, s0, s2
	fadd	s1, s1, s2
	fmul	s1, s1, s5
	fdiv	s2, s0, s1
	fadd	s2, s2, s1
	fmul	s2, s2, s5
	fdiv	s1, s0, s2
	fadd	s1, s1, s2
	fmul	s1, s1, s5
	fdiv	s2, s0, s1
	fadd	s2, s2, s1
	fmul	s2, s2, s5
	fdiv	s1, s0, s2
	fadd	s1, s1, s2
	fmul	s1, s1, s5
	fdiv	s2, s0, s1
	fadd	s2, s2, s1
	fmul	s2, s2, s5
	fdiv	s1, s0, s2
	fadd	s1, s1, s2
	fmul	s1, s1, s5
	fdiv	s2, s0, s1
	fadd	s2, s2, s1
	fmul	s2, s2, s5
.L95:
	fmov	s3, 1.0e+0
	mov	w0, 1120403456
	fmsub	s1, s6, s6, s3
	fmov	s0, w0
	fdiv	s6, s3, s2
	fcmpe	s1, s0
	bgt	.L109
	fmov	s4, 4.0e+0
	fadd	s0, s1, s1
	fmov	s2, 1.25e-1
	fmov	d5, 5.0e-1
	fadd	s4, s1, s4
	fmov	s3, 5.0e-1
	fmul	s2, s1, s2
	fdiv	s0, s0, s4
	fcvt	d2, s2
	fadd	d2, d2, d5
	fcvt	d0, s0
	fadd	d0, d0, d2
	fcvt	s0, d0
	fdiv	s2, s1, s0
	fadd	s0, s2, s0
	fmul	s0, s0, s3
	fdiv	s2, s1, s0
	fadd	s2, s2, s0
	fmul	s2, s2, s3
	fdiv	s0, s1, s2
	fadd	s0, s0, s2
	fmul	s0, s0, s3
	fdiv	s2, s1, s0
	fadd	s2, s2, s0
	fmul	s2, s2, s3
	fdiv	s0, s1, s2
	fadd	s0, s0, s2
	fmul	s0, s0, s3
	fdiv	s2, s1, s0
	fadd	s2, s2, s0
	fmul	s2, s2, s3
	fdiv	s0, s1, s2
	fadd	s0, s0, s2
	fmul	s0, s0, s3
	fdiv	s2, s1, s0
	fadd	s2, s2, s0
	fmul	s2, s2, s3
	fdiv	s0, s1, s2
	fadd	s0, s0, s2
	fmul	s0, s0, s3
	fdiv	s1, s1, s0
	fadd	s1, s1, s0
	fmul	s1, s1, s3
.L98:
	fmov	s2, 1.0e+0
	mov	w0, 1120403456
	fmsub	s0, s9, s9, s2
	fmov	s3, w0
	fdiv	s2, s2, s1
	fmov	s1, 4.0e+0
	fcmpe	s0, s3
	fmadd	s6, s2, s1, s6
	bgt	.L110
	fadd	s4, s0, s1
	fadd	s1, s0, s0
	fmov	s2, 1.25e-1
	fmov	d5, 5.0e-1
	fmov	s3, 5.0e-1
	fmul	s2, s0, s2
	fdiv	s1, s1, s4
	fcvt	d2, s2
	fadd	d2, d2, d5
	fcvt	d1, s1
	fadd	d1, d1, d2
	fcvt	s1, d1
	fdiv	s2, s0, s1
	fadd	s1, s2, s1
	fmul	s1, s1, s3
	fdiv	s2, s0, s1
	fadd	s2, s2, s1
	fmul	s2, s2, s3
	fdiv	s1, s0, s2
	fadd	s1, s1, s2
	fmul	s1, s1, s3
	fdiv	s2, s0, s1
	fadd	s2, s2, s1
	fmul	s2, s2, s3
	fdiv	s1, s0, s2
	fadd	s1, s1, s2
	fmul	s1, s1, s3
	fdiv	s2, s0, s1
	fadd	s2, s2, s1
	fmul	s2, s2, s3
	fdiv	s1, s0, s2
	fadd	s1, s1, s2
	fmul	s1, s1, s3
	fdiv	s2, s0, s1
	fadd	s2, s2, s1
	fmul	s2, s2, s3
	fdiv	s1, s0, s2
	fadd	s1, s1, s2
	fmul	s1, s1, s3
	fdiv	s0, s0, s1
	fadd	s0, s0, s1
	fmul	s0, s0, s3
.L101:
	fmov	s18, 1.0e+0
	fmov	s1, 6.0e+0
	fdiv	s18, s18, s0
	fadd	s18, s18, s6
	fmul	s18, s18, s7
	fdiv	s18, s18, s1
	b	.L92
	.p2align 2,,3
.L108:
	fdiv	s0, s0, s1
	bl	_Z7my_sqrtf
	fmov	s1, 1.0e+1
	fmul	s2, s0, s1
	b	.L95
	.p2align 2,,3
.L110:
	fdiv	s0, s0, s3
	bl	_Z7my_sqrtf
	fmov	s1, 1.0e+1
	fmul	s0, s0, s1
	b	.L101
	.p2align 2,,3
.L109:
	fdiv	s0, s1, s0
	bl	_Z7my_sqrtf
	fmov	s1, 1.0e+1
	fmul	s1, s0, s1
	b	.L98
	.cfi_endproc
.LFE6:
	.size	_Z4asr5ffffi, .-_Z4asr5ffffi
	.align	2
	.p2align 4,,11
	.global	_Z4asr4fffi
	.type	_Z4asr4fffi, %function
_Z4asr4fffi:
.LFB7:
	.cfi_startproc
	fmov	s18, s0
	fmov	s22, s1
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	fmov	s19, s2
	mov	w1, w0
	mov	x29, sp
	bl	_Z7simpsonffi
	fsub	s20, s22, s18
	fmov	s21, 5.0e-1
	fmov	s17, s0
	fmov	s0, s18
	mov	w0, w1
	fmadd	s20, s20, s21, s18
	fmov	s1, s20
	bl	_Z7simpsonffi
	fmov	s24, s0
	fmov	s1, s22
	fmov	s0, s20
	mov	w0, w1
	bl	_Z7simpsonffi
	fadd	s2, s24, s0
	fmov	s23, s0
	fmov	s1, 1.5e+1
	fmul	s1, s19, s1
	fsub	s4, s2, s17
	fcmpe	s4, #0.0
	fneg	s0, s4
	fcsel	s0, s4, s0, gt
	fcmpe	s1, s0
	bge	.L125
	fmul	s21, s19, s21
	fmov	s3, s24
	fmov	s0, s18
	fmov	s1, s20
	mov	w0, w1
	fmov	s2, s21
	bl	_Z4asr5ffffi
	fmov	s4, s0
	fmov	s2, s21
	fmov	s3, s23
	fmov	s1, s22
	fmov	s0, s20
	mov	w0, w1
	fmov	s20, s4
	bl	_Z4asr5ffffi
	ldp	x29, x30, [sp], 16
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	fadd	s0, s20, s0
	ret
	.p2align 2,,3
.L125:
	.cfi_restore_state
	fcvt	d0, s4
	fmov	d1, 1.5e+1
	fcvt	d2, s2
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	fdiv	d0, d0, d1
	fadd	d0, d0, d2
	fcvt	s0, d0
	ret
	.cfi_endproc
.LFE7:
	.size	_Z4asr4fffi, .-_Z4asr4fffi
	.align	2
	.p2align 4,,11
	.global	_Z3eeef
	.type	_Z3eeef, %function
_Z3eeef:
.LFB8:
	.cfi_startproc
	adrp	x0, .LC0
	fcvt	d2, s0
	ldr	d1, [x0, #:lo12:.LC0]
	fcmpe	d2, d1
	bgt	.L132
	fmul	s4, s0, s0
	fmov	s7, 6.0e+0
	fmov	s6, 2.4e+1
	fmov	s2, 1.0e+0
	fmov	s16, 5.0e-1
	mov	w0, 1123024896
	fadd	s2, s0, s2
	fmov	s5, w0
	fmul	s1, s4, s0
	fmul	s3, s4, s4
	fmadd	s2, s4, s16, s2
	fdiv	s1, s1, s7
	fmul	s0, s0, s3
	fdiv	s3, s3, s6
	fdiv	s0, s0, s5
	fadd	s1, s1, s2
	fadd	s1, s1, s3
	fadd	s0, s1, s0
	ret
	.p2align 2,,3
.L132:
	fmov	s1, 5.0e-1
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	fmul	s0, s0, s1
	mov	x29, sp
	bl	_Z3eeef
	fmul	s0, s0, s0
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE8:
	.size	_Z3eeef, .-_Z3eeef
	.align	2
	.p2align 4,,11
	.global	_Z6my_expf
	.type	_Z6my_expf, %function
_Z6my_expf:
.LFB9:
	.cfi_startproc
	fcmpe	s0, #0.0
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	bmi	.L148
	fcvtzs	w0, s0
	scvtf	s1, w0
	fsub	s0, s0, s1
	cmp	w0, 0
	blt	.L141
	fmov	s17, 1.0e+0
	beq	.L143
	mov	w1, 63572
	fmov	s17, 1.0e+0
	movk	w1, 0x402d, lsl 16
	fmov	s1, w1
	.p2align 3,,7
.L142:
	tbz	x0, 0, .L146
	fmul	s17, s17, s1
.L146:
	fmul	s1, s1, s1
	asr	w0, w0, 1
	cbnz	w0, .L142
.L143:
	bl	_Z3eeef
	fmul	s0, s0, s17
	ldp	x29, x30, [sp], 16
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L148:
	.cfi_restore_state
	fneg	s0, s0
	bl	_Z6my_expf
	fmov	s1, 1.0e+0
	ldp	x29, x30, [sp], 16
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	fdiv	s0, s1, s0
	ret
	.p2align 2,,3
.L141:
	.cfi_restore_state
	mov	w1, 63572
	neg	w0, w0
	movk	w1, 0x402d, lsl 16
	fmov	s2, 1.0e+0
	fmov	s1, w1
	.p2align 3,,7
.L145:
	tbz	x0, 0, .L144
	fmul	s2, s2, s1
.L144:
	fmul	s1, s1, s1
	asr	w0, w0, 1
	cbnz	w0, .L145
	fmov	s17, 1.0e+0
	fdiv	s17, s17, s2
	b	.L143
	.cfi_endproc
.LFE9:
	.size	_Z6my_expf, .-_Z6my_expf
	.align	2
	.p2align 4,,11
	.global	_Z5my_lnf
	.type	_Z5my_lnf, %function
_Z5my_lnf:
.LFB10:
	.cfi_startproc
	fmov	s4, 1.0e+0
	fmov	s2, 5.0e-1
	fmov	s22, s0
	fmov	s3, 4.0e+0
	fsub	s19, s0, s4
	fmov	s16, 6.0e+0
	fdiv	s7, s4, s0
	mov	w0, 4016
	movk	w0, 0x3421, lsl 16
	fmov	s1, w0
	fmadd	s23, s19, s2, s4
	fsub	s18, s0, s23
	fsub	s17, s23, s4
	fdiv	s5, s4, s23
	fmadd	s0, s18, s2, s23
	fmadd	s6, s17, s2, s4
	fdiv	s0, s4, s0
	fdiv	s6, s4, s6
	fmadd	s2, s5, s3, s4
	fadd	s2, s2, s7
	fmadd	s0, s0, s3, s5
	fmadd	s6, s6, s3, s4
	fmul	s2, s2, s19
	fdiv	s2, s2, s16
	fadd	s21, s7, s0
	fadd	s3, s5, s6
	fmul	s21, s21, s18
	fmul	s3, s3, s17
	fdiv	s21, s21, s16
	fdiv	s3, s3, s16
	fadd	s5, s21, s3
	fsub	s2, s5, s2
	fcmpe	s2, #0.0
	fneg	s0, s2
	fcsel	s0, s2, s0, gt
	fcmpe	s0, s1
	bls	.L165
	fmov	s0, s4
	fmov	s1, s23
	mov	w0, 52343
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	movk	w0, 0x31ab, lsl 16
	fmov	s2, w0
	mov	x29, sp
	mov	w0, 1
	bl	_Z4asr5ffffi
	fmov	s20, s0
	fmov	s3, s21
	fmov	s1, s22
	fmov	s0, s23
	mov	w0, 52343
	movk	w0, 0x31ab, lsl 16
	fmov	s2, w0
	mov	w0, 1
	bl	_Z4asr5ffffi
	fadd	s0, s20, s0
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L165:
	fcvt	d0, s2
	fmov	d1, 1.5e+1
	fcvt	d5, s5
	fdiv	d0, d0, d1
	fadd	d0, d0, d5
	fcvt	s0, d0
	ret
	.cfi_endproc
.LFE10:
	.size	_Z5my_lnf, .-_Z5my_lnf
	.align	2
	.p2align 4,,11
	.global	_Z6my_logff
	.type	_Z6my_logff, %function
_Z6my_logff:
.LFB11:
	.cfi_startproc
	fmov	s4, 1.0e+0
	fmov	s2, 5.0e-1
	fmov	s22, s1
	fmov	s23, s0
	fsub	s19, s1, s4
	fmov	s3, 4.0e+0
	fdiv	s7, s4, s1
	fmov	s17, 6.0e+0
	mov	w0, 4016
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	movk	w0, 0x3421, lsl 16
	fmadd	s24, s19, s2, s4
	fmov	s16, w0
	mov	x29, sp
	fdiv	s5, s4, s24
	fsub	s18, s1, s24
	fsub	s1, s24, s4
	fmadd	s0, s18, s2, s24
	fmadd	s6, s1, s2, s4
	fdiv	s0, s4, s0
	fdiv	s6, s4, s6
	fmadd	s2, s5, s3, s4
	fadd	s2, s2, s7
	fmadd	s0, s0, s3, s5
	fmul	s2, s2, s19
	fmadd	s6, s6, s3, s4
	fdiv	s2, s2, s17
	fadd	s21, s7, s0
	fadd	s3, s5, s6
	fmul	s21, s21, s18
	fmul	s3, s3, s1
	fdiv	s21, s21, s17
	fdiv	s3, s3, s17
	fadd	s1, s21, s3
	fsub	s2, s1, s2
	fcmpe	s2, #0.0
	fneg	s0, s2
	fcsel	s0, s2, s0, gt
	fcmpe	s0, s16
	bls	.L177
	fmov	s0, s4
	fmov	s1, s24
	mov	w0, 52343
	movk	w0, 0x31ab, lsl 16
	fmov	s2, w0
	mov	w0, 1
	bl	_Z4asr5ffffi
	fmov	s20, s0
	fmov	s3, s21
	fmov	s1, s22
	fmov	s0, s24
	mov	w0, 52343
	movk	w0, 0x31ab, lsl 16
	fmov	s2, w0
	mov	w0, 1
	bl	_Z4asr5ffffi
	fadd	s20, s20, s0
	b	.L175
	.p2align 2,,3
.L177:
	fcvt	d20, s2
	fmov	d0, 1.5e+1
	fcvt	d1, s1
	fdiv	d20, d20, d0
	fadd	d20, d20, d1
	fcvt	s20, d20
.L175:
	fmov	s0, 1.0e+0
	fmov	s4, 5.0e-1
	fmov	s7, 4.0e+0
	fmov	s3, 6.0e+0
	fsub	s6, s23, s0
	fmov	s1, s23
	fdiv	s5, s0, s23
	mov	w0, 52343
	movk	w0, 0x322b, lsl 16
	fmov	s2, w0
	mov	w0, 1
	fmadd	s4, s6, s4, s0
	fdiv	s4, s0, s4
	fmadd	s4, s4, s7, s0
	fadd	s5, s5, s4
	fmul	s5, s5, s6
	fdiv	s3, s5, s3
	bl	_Z4asr5ffffi
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	fdiv	s0, s20, s0
	ret
	.cfi_endproc
.LFE11:
	.size	_Z6my_logff, .-_Z6my_logff
	.align	2
	.p2align 4,,11
	.global	_Z7my_powfff
	.type	_Z7my_powfff, %function
_Z7my_powfff:
.LFB12:
	.cfi_startproc
	fmov	s4, 1.0e+0
	fmov	s2, 5.0e-1
	fmov	s22, s0
	fmov	s23, s1
	fsub	s19, s0, s4
	fmov	s18, 4.0e+0
	fdiv	s7, s4, s0
	fmov	s17, 6.0e+0
	mov	w0, 4016
	movk	w0, 0x3421, lsl 16
	fmov	s16, w0
	fmadd	s24, s19, s2, s4
	fdiv	s5, s4, s24
	fsub	s1, s0, s24
	fsub	s0, s24, s4
	fmadd	s3, s1, s2, s24
	fmadd	s6, s0, s2, s4
	fdiv	s3, s4, s3
	fdiv	s6, s4, s6
	fmadd	s2, s5, s18, s4
	fadd	s2, s2, s7
	fmadd	s3, s3, s18, s5
	fmul	s2, s2, s19
	fmadd	s6, s6, s18, s4
	fdiv	s2, s2, s17
	fadd	s21, s7, s3
	fadd	s3, s5, s6
	fmul	s21, s21, s1
	fmul	s3, s3, s0
	fdiv	s21, s21, s17
	fdiv	s3, s3, s17
	fadd	s1, s21, s3
	fsub	s2, s1, s2
	fcmpe	s2, #0.0
	fneg	s0, s2
	fcsel	s0, s2, s0, gt
	fcmpe	s0, s16
	bls	.L186
	fmov	s0, s4
	fmov	s1, s24
	mov	w0, 52343
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	movk	w0, 0x31ab, lsl 16
	fmov	s2, w0
	mov	x29, sp
	mov	w0, 1
	bl	_Z4asr5ffffi
	fmov	s20, s0
	fmov	s3, s21
	fmov	s1, s22
	fmov	s0, s24
	mov	w0, 52343
	movk	w0, 0x31ab, lsl 16
	fmov	s2, w0
	mov	w0, 1
	bl	_Z4asr5ffffi
	fadd	s0, s20, s0
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	fmul	s0, s23, s0
	b	_Z6my_expf
	.p2align 2,,3
.L186:
	fcvt	d0, s2
	fmov	d2, 1.5e+1
	fcvt	d1, s1
	fdiv	d0, d0, d2
	fadd	d0, d0, d1
	fcvt	s0, d0
	fmul	s0, s23, s0
	b	_Z6my_expf
	.cfi_endproc
.LFE12:
	.size	_Z7my_powfff, .-_Z7my_powfff
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB13:
	.cfi_startproc
	stp	x29, x30, [sp, -112]!
	.cfi_def_cfa_offset 112
	.cfi_offset 29, -112
	.cfi_offset 30, -104
	mov	x29, sp
	bl	getint
	cbz	w0, .L243
	str	x19, [sp, 16]
	.cfi_offset 19, -96
	mov	w19, w0
	mov	w0, 52343
	mov	w1, 1120403456
	movk	w0, 0x322b, lsl 16
	stp	d10, d11, [sp, 48]
	.cfi_offset 75, -56
	.cfi_offset 74, -64
	fmov	s11, w1
	fmov	s10, 4.0e+0
	stp	d12, d13, [sp, 64]
	.cfi_offset 77, -40
	.cfi_offset 76, -48
	fmov	s12, w0
	stp	d8, d9, [sp, 32]
	.cfi_offset 73, -72
	.cfi_offset 72, -80
	stp	d14, d15, [sp, 80]
	.cfi_offset 79, -24
	.cfi_offset 78, -32
	.p2align 3,,7
.L193:
	bl	getfloat
	fmov	s8, s0
	bl	getfloat
	fcmpe	s8, #0.0
	fneg	s1, s8
	fmov	s9, s0
	fcsel	s0, s8, s1, gt
	bl	putfloat
	mov	w0, 32
	bl	putch
	fmul	s0, s8, s8
	bl	putfloat
	mov	w0, 32
	bl	putch
	fcmpe	s8, s11
	bgt	.L227
	fadd	s0, s8, s8
	fadd	s3, s8, s10
	fmov	s1, 1.25e-1
	fmov	d4, 5.0e-1
	fmul	s2, s8, s1
	fmov	s1, 5.0e-1
	fdiv	s0, s0, s3
	fcvt	d2, s2
	fadd	d2, d2, d4
	fcvt	d0, s0
	fadd	d0, d0, d2
	fcvt	s0, d0
	fdiv	s2, s8, s0
	fadd	s2, s2, s0
	fmul	s2, s2, s1
	fdiv	s0, s8, s2
	fadd	s0, s0, s2
	fmul	s0, s0, s1
	fdiv	s2, s8, s0
	fadd	s2, s2, s0
	fmul	s2, s2, s1
	fdiv	s0, s8, s2
	fadd	s0, s0, s2
	fmul	s0, s0, s1
	fdiv	s2, s8, s0
	fadd	s2, s2, s0
	fmul	s2, s2, s1
	fdiv	s0, s8, s2
	fadd	s0, s0, s2
	fmul	s0, s0, s1
	fdiv	s2, s8, s0
	fadd	s2, s2, s0
	fmul	s2, s2, s1
	fdiv	s0, s8, s2
	fadd	s0, s0, s2
	fmul	s0, s0, s1
	fdiv	s2, s8, s0
	fadd	s2, s2, s0
	fmul	s2, s2, s1
	fdiv	s0, s8, s2
	fadd	s0, s0, s2
	fmul	s0, s0, s1
.L206:
	bl	putfloat
	mov	w0, 32
	bl	putch
	fcmpe	s8, #0.0
	bmi	.L231
	fcvtzs	w1, s8
	scvtf	s0, w1
	fsub	s0, s8, s0
	cmp	w1, 0
	blt	.L210
	fmov	s14, 1.0e+0
	beq	.L212
	mov	w2, 63572
	fmov	s14, 1.0e+0
	movk	w2, 0x402d, lsl 16
	fmov	s2, w2
	.p2align 3,,7
.L211:
	tbz	x1, 0, .L215
	fmul	s14, s14, s2
.L215:
	fmul	s2, s2, s2
	asr	w1, w1, 1
	cbnz	w1, .L211
.L212:
	bl	_Z3eeef
	fmul	s0, s0, s14
.L209:
	bl	putfloat
	mov	w0, 32
	bl	putch
	fcmpe	s8, #0.0
	bgt	.L232
	mov	w0, 45
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w0, 45
	bl	putch
	mov	w0, 32
	bl	putch
	fcmpe	s8, #0.0
	bgt	.L220
	mov	w0, 45
	bl	putch
.L223:
	mov	w0, 10
	bl	putch
	subs	w19, w19, #1
	bne	.L193
	ldr	x19, [sp, 16]
	.cfi_restore 19
	ldp	d8, d9, [sp, 32]
	.cfi_restore 73
	.cfi_restore 72
	ldp	d10, d11, [sp, 48]
	.cfi_restore 75
	.cfi_restore 74
	ldp	d12, d13, [sp, 64]
	.cfi_restore 77
	.cfi_restore 76
	ldp	d14, d15, [sp, 80]
	.cfi_restore 79
	.cfi_restore 78
.L243:
	mov	w0, 0
	ldp	x29, x30, [sp], 112
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L232:
	.cfi_def_cfa_offset 112
	.cfi_offset 19, -96
	.cfi_offset 29, -112
	.cfi_offset 30, -104
	.cfi_offset 72, -80
	.cfi_offset 73, -72
	.cfi_offset 74, -64
	.cfi_offset 75, -56
	.cfi_offset 76, -48
	.cfi_offset 77, -40
	.cfi_offset 78, -32
	.cfi_offset 79, -24
	fmov	s13, 1.0e+0
	fmov	s5, 5.0e-1
	fmov	s15, 6.0e+0
	fmov	s2, s12
	fsub	s6, s8, s13
	fmov	s0, s13
	fdiv	s14, s13, s8
	fmov	s1, s8
	mov	w0, 1
	fmadd	s3, s6, s5, s13
	fdiv	s3, s13, s3
	fmadd	s3, s3, s10, s13
	fadd	s14, s14, s3
	fmul	s14, s14, s6
	fdiv	s14, s14, s15
	fmov	s3, s14
	bl	_Z4asr5ffffi
	str	s0, [sp, 108]
	bl	putfloat
	mov	w0, 32
	bl	putch
	fcmpe	s9, #0.0
	fmov	s5, 5.0e-1
	bgt	.L218
	mov	w0, 45
	bl	putch
	mov	w0, 32
	bl	putch
.L220:
	fmov	s0, 1.0e+0
	fmov	s1, 5.0e-1
	fmov	s3, 6.0e+0
	fdiv	s14, s0, s8
	fsub	s2, s8, s0
	fmadd	s1, s2, s1, s0
	fdiv	s1, s0, s1
	fmadd	s0, s1, s10, s0
	fadd	s14, s14, s0
	fmul	s14, s14, s2
	fdiv	s14, s14, s3
.L222:
	fmov	s3, s14
	fmov	s1, s8
	fmov	s2, s12
	fmov	s0, 1.0e+0
	mov	w0, 1
	bl	_Z4asr5ffffi
	fmul	s0, s9, s0
	bl	_Z6my_expf
	bl	putfloat
	b	.L223
	.p2align 2,,3
.L231:
	fneg	s0, s8
	bl	_Z6my_expf
	fmov	s1, 1.0e+0
	fdiv	s0, s1, s0
	b	.L209
	.p2align 2,,3
.L227:
	fdiv	s2, s8, s11
	fcmpe	s2, s11
	bgt	.L228
	fadd	s0, s2, s2
	fadd	s5, s2, s10
	fmov	s1, 1.25e-1
	fmov	d4, 5.0e-1
	fmul	s3, s2, s1
	fmov	s1, 5.0e-1
	fdiv	s0, s0, s5
	fcvt	d3, s3
	fadd	d3, d3, d4
	fcvt	d0, s0
	fadd	d0, d0, d3
	fcvt	s0, d0
	fdiv	s3, s2, s0
	fadd	s3, s3, s0
	fmul	s3, s3, s1
	fdiv	s0, s2, s3
	fadd	s0, s0, s3
	fmul	s0, s0, s1
	fdiv	s3, s2, s0
	fadd	s3, s3, s0
	fmul	s3, s3, s1
	fdiv	s0, s2, s3
	fadd	s0, s0, s3
	fmul	s0, s0, s1
	fdiv	s3, s2, s0
	fadd	s3, s3, s0
	fmul	s3, s3, s1
	fdiv	s0, s2, s3
	fadd	s0, s0, s3
	fmul	s0, s0, s1
	fdiv	s3, s2, s0
	fadd	s3, s3, s0
	fmul	s3, s3, s1
	fdiv	s0, s2, s3
	fadd	s0, s0, s3
	fmul	s0, s0, s1
	fdiv	s3, s2, s0
	fadd	s3, s3, s0
	fmul	s3, s3, s1
	fdiv	s0, s2, s3
	fadd	s0, s0, s3
	fmul	s0, s0, s1
.L205:
	fmov	s1, 1.0e+1
	fmul	s0, s0, s1
	b	.L206
	.p2align 2,,3
.L218:
	fsub	s6, s9, s13
	fmov	s1, s9
	fdiv	s3, s13, s9
	fmov	s0, s13
	fmov	s2, s12
	mov	w0, 1
	fmadd	s5, s6, s5, s13
	fdiv	s5, s13, s5
	fmadd	s4, s5, s10, s13
	fadd	s3, s3, s4
	fmul	s3, s3, s6
	fdiv	s3, s3, s15
	bl	_Z4asr5ffffi
	ldr	s1, [sp, 108]
	fdiv	s0, s0, s1
	bl	putfloat
	mov	w0, 32
	bl	putch
	b	.L222
	.p2align 2,,3
.L210:
	mov	w2, 63572
	neg	w1, w1
	movk	w2, 0x402d, lsl 16
	fmov	s2, 1.0e+0
	fmov	s1, w2
	.p2align 3,,7
.L214:
	tbz	x1, 0, .L213
	fmul	s2, s2, s1
.L213:
	fmul	s1, s1, s1
	asr	w1, w1, 1
	cbnz	w1, .L214
	fmov	s14, 1.0e+0
	fdiv	s14, s14, s2
	b	.L212
	.p2align 2,,3
.L228:
	fdiv	s2, s2, s11
	fcmpe	s2, s11
	bgt	.L229
	fadd	s0, s2, s2
	fadd	s5, s2, s10
	fmov	s1, 1.25e-1
	fmov	d4, 5.0e-1
	fmul	s3, s2, s1
	fmov	s1, 5.0e-1
	fdiv	s0, s0, s5
	fcvt	d3, s3
	fadd	d3, d3, d4
	fcvt	d0, s0
	fadd	d0, d0, d3
	fcvt	s0, d0
	fdiv	s3, s2, s0
	fadd	s3, s3, s0
	fmul	s3, s3, s1
	fdiv	s0, s2, s3
	fadd	s0, s0, s3
	fmul	s0, s0, s1
	fdiv	s3, s2, s0
	fadd	s3, s3, s0
	fmul	s3, s3, s1
	fdiv	s0, s2, s3
	fadd	s0, s0, s3
	fmul	s0, s0, s1
	fdiv	s3, s2, s0
	fadd	s3, s3, s0
	fmul	s3, s3, s1
	fdiv	s0, s2, s3
	fadd	s0, s0, s3
	fmul	s0, s0, s1
	fdiv	s3, s2, s0
	fadd	s3, s3, s0
	fmul	s3, s3, s1
	fdiv	s0, s2, s3
	fadd	s0, s0, s3
	fmul	s0, s0, s1
	fdiv	s3, s2, s0
	fadd	s3, s3, s0
	fmul	s3, s3, s1
	fdiv	s0, s2, s3
	fadd	s0, s0, s3
	fmul	s0, s0, s1
.L204:
	fmov	s1, 1.0e+1
	fmul	s0, s0, s1
	b	.L205
.L229:
	fdiv	s2, s2, s11
	fcmpe	s2, s11
	bgt	.L230
	fadd	s0, s2, s2
	fadd	s5, s2, s10
	fmov	s1, 1.25e-1
	fmov	d4, 5.0e-1
	fmul	s3, s2, s1
	fmov	s1, 5.0e-1
	fdiv	s0, s0, s5
	fcvt	d3, s3
	fadd	d3, d3, d4
	fcvt	d0, s0
	fadd	d0, d0, d3
	fcvt	s0, d0
	fdiv	s3, s2, s0
	fadd	s3, s3, s0
	fmul	s3, s3, s1
	fdiv	s0, s2, s3
	fadd	s0, s0, s3
	fmul	s0, s0, s1
	fdiv	s3, s2, s0
	fadd	s3, s3, s0
	fmul	s3, s3, s1
	fdiv	s0, s2, s3
	fadd	s0, s0, s3
	fmul	s0, s0, s1
	fdiv	s3, s2, s0
	fadd	s3, s3, s0
	fmul	s3, s3, s1
	fdiv	s0, s2, s3
	fadd	s0, s0, s3
	fmul	s0, s0, s1
	fdiv	s3, s2, s0
	fadd	s3, s3, s0
	fmul	s3, s3, s1
	fdiv	s0, s2, s3
	fadd	s0, s0, s3
	fmul	s0, s0, s1
	fdiv	s3, s2, s0
	fadd	s3, s3, s0
	fmul	s3, s3, s1
	fdiv	s0, s2, s3
	fadd	s0, s0, s3
	fmul	s0, s0, s1
.L203:
	fmov	s1, 1.0e+1
	fmul	s0, s0, s1
	b	.L204
.L230:
	fdiv	s0, s2, s11
	bl	_Z7my_sqrtf
	fmov	s1, 1.0e+1
	fmul	s0, s0, s1
	b	.L203
	.cfi_endproc
.LFE13:
	.size	main, .-main
	.section	.rodata.cst8,"aM",@progbits,8
	.align	3
.LC0:
	.word	-755914244
	.word	1062232653
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
