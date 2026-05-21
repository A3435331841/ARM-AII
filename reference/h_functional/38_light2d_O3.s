	.arch armv8-a
	.file	"38_light2d.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z4randv
	.type	_Z4randv, %function
_Z4randv:
.LFB0:
	.cfi_startproc
	adrp	x2, .LANCHOR0
	mov	w5, 57186
	movk	w5, 0x130, lsl 16
	mov	w4, 23333
	ldr	w1, [x2, #:lo12:.LANCHOR0]
	mov	w0, 36553
	movk	w0, 0x1579, lsl 16
	mov	w3, 57607
	movk	w3, 0x5f5, lsl 16
	madd	w1, w1, w5, w4
	smull	x0, w1, w0
	asr	x0, x0, 55
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w3, w1
	tbz	w0, #31, .L4
	add	w0, w0, w3
.L4:
	str	w0, [x2, #:lo12:.LANCHOR0]
	ret
	.cfi_endproc
.LFE0:
	.size	_Z4randv, .-_Z4randv
	.align	2
	.p2align 4,,11
	.global	_Z7my_fabsf
	.type	_Z7my_fabsf, %function
_Z7my_fabsf:
.LFB1:
	.cfi_startproc
	fcmpe	s0, #0.0
	fneg	s1, s0
	fcsel	s0, s0, s1, gt
	ret
	.cfi_endproc
.LFE1:
	.size	_Z7my_fabsf, .-_Z7my_fabsf
	.align	2
	.p2align 4,,11
	.global	_Z7my_sqrtf
	.type	_Z7my_sqrtf, %function
_Z7my_sqrtf:
.LFB2:
	.cfi_startproc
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
	.cfi_endproc
.LFE2:
	.size	_Z7my_sqrtf, .-_Z7my_sqrtf
	.align	2
	.p2align 4,,11
	.global	_Z1pf
	.type	_Z1pf, %function
_Z1pf:
.LFB3:
	.cfi_startproc
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
	ret
	.cfi_endproc
.LFE3:
	.size	_Z1pf, .-_Z1pf
	.align	2
	.p2align 4,,11
	.global	_Z11my_sin_implf
	.type	_Z11my_sin_implf, %function
_Z11my_sin_implf:
.LFB4:
	.cfi_startproc
	fcmpe	s0, #0.0
	fneg	s2, s0
	mov	w0, 14269
	movk	w0, 0x3586, lsl 16
	fmov	s1, w0
	fcsel	s2, s0, s2, gt
	fcmpe	s2, s1
	bls	.L25
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	d8, [sp, 16]
	.cfi_offset 72, -16
	fmov	s8, 3.0e+0
	fdiv	s0, s0, s8
	fcmpe	s0, #0.0
	fneg	s2, s0
	fcsel	s2, s0, s2, gt
	fcmpe	s2, s1
	bls	.L15
	fdiv	s0, s0, s8
	fcmpe	s0, #0.0
	fneg	s2, s0
	fcsel	s2, s0, s2, gt
	fcmpe	s2, s1
	bls	.L17
	fdiv	s0, s0, s8
	fcmpe	s0, #0.0
	fneg	s2, s0
	fcsel	s2, s0, s2, gt
	fcmpe	s2, s1
	bls	.L19
	fdiv	s0, s0, s8
	bl	_Z11my_sin_implf
	fmov	s1, 4.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s8, s1
.L19:
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
.L17:
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
.L15:
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	ldr	d8, [sp, 16]
	fmul	s1, s0, s1
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 72
	.cfi_def_cfa_offset 0
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
	ret
	.p2align 2,,3
.L25:
	ret
	.cfi_endproc
.LFE4:
	.size	_Z11my_sin_implf, .-_Z11my_sin_implf
	.align	2
	.p2align 4,,11
	.global	_Z6my_sinf
	.type	_Z6my_sinf, %function
_Z6my_sinf:
.LFB5:
	.cfi_startproc
	mov	w0, 4059
	movk	w0, 0x40c9, lsl 16
	fmov	s1, w0
	fcmpe	s0, s1
	bgt	.L29
	mov	w0, 4059
	movk	w0, 0xc0c9, lsl 16
	fmov	s1, w0
	fcmpe	s0, s1
	bmi	.L29
.L30:
	mov	w0, 4059
	movk	w0, 0x4049, lsl 16
	fmov	s1, w0
	fcmpe	s0, s1
	bgt	.L49
.L32:
	mov	w0, 4059
	movk	w0, 0xc049, lsl 16
	fmov	s1, w0
	fcmpe	s0, s1
	bmi	.L50
.L34:
	fcmpe	s0, #0.0
	fneg	s1, s0
	mov	w0, 14269
	movk	w0, 0x3586, lsl 16
	fmov	s2, w0
	fcsel	s1, s0, s1, gt
	fcmpe	s1, s2
	bls	.L53
	fmov	s3, 3.0e+0
	fdiv	s0, s0, s3
	fcmpe	s0, #0.0
	fneg	s1, s0
	fcsel	s1, s0, s1, gt
	fcmpe	s1, s2
	bls	.L54
	fdiv	s0, s0, s3
	fcmpe	s0, #0.0
	fneg	s1, s0
	fcsel	s1, s0, s1, gt
	fcmpe	s1, s2
	bls	.L55
	fdiv	s0, s0, s3
	fcmpe	s0, #0.0
	fneg	s1, s0
	fcsel	s1, s0, s1, gt
	fcmpe	s1, s2
	bls	.L56
	fdiv	s0, s0, s3
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	bl	_Z11my_sin_implf
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s3, s1
	fmov	s1, 4.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
	fmov	s2, 3.0e+0
	fmov	s1, 4.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
	fmov	s2, 3.0e+0
	fmov	s1, 4.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
	ret
	.p2align 2,,3
.L53:
	ret
	.p2align 2,,3
.L29:
	mov	w0, 4059
	movk	w0, 0x40c9, lsl 16
	fmov	s2, w0
	fdiv	s1, s0, s2
	fcvtzs	s1, s1
	scvtf	s1, s1
	fmsub	s0, s1, s2, s0
	b	.L30
	.p2align 2,,3
.L50:
	mov	w0, 4059
	movk	w0, 0x40c9, lsl 16
	fmov	s1, w0
	fadd	s0, s0, s1
	b	.L34
	.p2align 2,,3
.L49:
	mov	w0, 4059
	movk	w0, 0x40c9, lsl 16
	fmov	s1, w0
	fsub	s0, s0, s1
	b	.L32
	.p2align 2,,3
.L56:
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
.L55:
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
.L54:
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
	ret
	.cfi_endproc
.LFE5:
	.size	_Z6my_sinf, .-_Z6my_sinf
	.align	2
	.p2align 4,,11
	.global	_Z6my_cosf
	.type	_Z6my_cosf, %function
_Z6my_cosf:
.LFB6:
	.cfi_startproc
	mov	w0, 4059
	movk	w0, 0x3fc9, lsl 16
	fmov	s2, w0
	mov	w0, 4059
	fadd	s0, s0, s2
	movk	w0, 0x40c9, lsl 16
	fmov	s1, w0
	fcmpe	s0, s1
	bgt	.L60
	mov	w0, 4059
	movk	w0, 0xc0c9, lsl 16
	fmov	s1, w0
	fcmpe	s0, s1
	bmi	.L60
.L61:
	mov	w0, 4059
	movk	w0, 0x4049, lsl 16
	fmov	s1, w0
	fcmpe	s0, s1
	bgt	.L79
.L63:
	mov	w0, 4059
	movk	w0, 0xc049, lsl 16
	fmov	s1, w0
	fcmpe	s0, s1
	bmi	.L80
.L65:
	fcmpe	s0, #0.0
	fneg	s1, s0
	mov	w0, 14269
	movk	w0, 0x3586, lsl 16
	fmov	s2, w0
	fcsel	s1, s0, s1, gt
	fcmpe	s1, s2
	bls	.L82
	fmov	s3, 3.0e+0
	fdiv	s0, s0, s3
	fcmpe	s0, #0.0
	fneg	s1, s0
	fcsel	s1, s0, s1, gt
	fcmpe	s1, s2
	bls	.L83
	fdiv	s0, s0, s3
	fcmpe	s0, #0.0
	fneg	s1, s0
	fcsel	s1, s0, s1, gt
	fcmpe	s1, s2
	bls	.L84
	fdiv	s0, s0, s3
	fcmpe	s0, #0.0
	fneg	s1, s0
	fcsel	s1, s0, s1, gt
	fcmpe	s1, s2
	bls	.L85
	fdiv	s0, s0, s3
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	bl	_Z11my_sin_implf
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s3, s1
	fmov	s1, 4.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
	fmov	s2, 3.0e+0
	fmov	s1, 4.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
	fmov	s2, 3.0e+0
	fmov	s1, 4.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
	ret
	.p2align 2,,3
.L82:
	ret
	.p2align 2,,3
.L60:
	mov	w0, 4059
	movk	w0, 0x40c9, lsl 16
	fmov	s2, w0
	fdiv	s1, s0, s2
	fcvtzs	s1, s1
	scvtf	s1, s1
	fmsub	s0, s1, s2, s0
	b	.L61
	.p2align 2,,3
.L80:
	mov	w0, 4059
	movk	w0, 0x40c9, lsl 16
	fmov	s1, w0
	fadd	s0, s0, s1
	b	.L65
	.p2align 2,,3
.L79:
	mov	w0, 4059
	movk	w0, 0x40c9, lsl 16
	fmov	s1, w0
	fsub	s0, s0, s1
	b	.L63
	.p2align 2,,3
.L85:
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
.L84:
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
.L83:
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
	ret
	.cfi_endproc
.LFE6:
	.size	_Z6my_cosf, .-_Z6my_cosf
	.align	2
	.p2align 4,,11
	.global	_Z10circle_sdffffff
	.type	_Z10circle_sdffffff, %function
_Z10circle_sdffffff:
.LFB7:
	.cfi_startproc
	fsub	s3, s1, s3
	fsub	s1, s0, s2
	fmov	s7, 4.0e+0
	fmov	s6, 1.25e-1
	fmov	d16, 5.0e-1
	fmov	s5, 5.0e-1
	fmul	s3, s3, s3
	fmadd	s1, s1, s1, s3
	fadd	s7, s1, s7
	fadd	s2, s1, s1
	fmul	s6, s1, s6
	fdiv	s2, s2, s7
	fcvt	d6, s6
	fadd	d6, d6, d16
	fcvt	d2, s2
	fadd	d2, d2, d6
	fcvt	s2, d2
	fdiv	s0, s1, s2
	fadd	s0, s0, s2
	fmul	s0, s0, s5
	fdiv	s2, s1, s0
	fadd	s2, s2, s0
	fmul	s2, s2, s5
	fdiv	s0, s1, s2
	fadd	s0, s0, s2
	fmul	s0, s0, s5
	fdiv	s3, s1, s0
	fadd	s3, s3, s0
	fmul	s3, s3, s5
	fdiv	s2, s1, s3
	fadd	s2, s2, s3
	fmul	s2, s2, s5
	fdiv	s3, s1, s2
	fadd	s3, s3, s2
	fmul	s3, s3, s5
	fdiv	s2, s1, s3
	fadd	s2, s2, s3
	fmul	s2, s2, s5
	fdiv	s3, s1, s2
	fadd	s3, s3, s2
	fmul	s3, s3, s5
	fdiv	s2, s1, s3
	fadd	s2, s2, s3
	fmul	s2, s2, s5
	fdiv	s1, s1, s2
	fadd	s1, s1, s2
	fnmsub	s0, s1, s5, s4
	ret
	.cfi_endproc
.LFE7:
	.size	_Z10circle_sdffffff, .-_Z10circle_sdffffff
	.align	2
	.p2align 4,,11
	.global	_Z5sceneffPf
	.type	_Z5sceneffPf, %function
_Z5sceneffPf:
.LFB8:
	.cfi_startproc
	mov	w1, 52429
	mov	w2, 39322
	movk	w1, 0x3ecc, lsl 16
	movk	w2, 0x3f19, lsl 16
	fmov	s5, w1
	fmov	s7, w2
	fmov	s2, 4.0e+0
	fmov	s4, 1.25e-1
	fsub	s3, s1, s5
	fsub	s1, s1, s7
	fsub	s5, s0, s5
	fsub	s0, s0, s7
	fmov	d19, 5.0e-1
	fmov	s6, 5.0e-1
	mov	w2, 52429
	mov	w1, 52429
	fmul	s3, s3, s3
	fmul	s1, s1, s1
	fmadd	s0, s0, s0, s1
	fmadd	s5, s5, s5, s3
	movk	w2, 0xbdcc, lsl 16
	movk	w1, 0xbd4c, lsl 16
	fmov	s7, w2
	fmov	s16, w1
	fmov	s17, 3.0e+0
	fadd	s18, s0, s2
	fadd	s20, s5, s2
	fadd	s3, s5, s5
	fadd	s2, s0, s0
	fmul	s1, s5, s4
	fmul	s4, s0, s4
	fdiv	s3, s3, s20
	fdiv	s2, s2, s18
	fcvt	d1, s1
	fcvt	d4, s4
	fadd	d1, d1, d19
	fadd	d4, d4, d19
	fcvt	d3, s3
	fcvt	d2, s2
	fadd	d3, d3, d1
	fadd	d2, d2, d4
	fcvt	s3, d3
	fcvt	s2, d2
	fdiv	s4, s5, s3
	fdiv	s1, s0, s2
	fadd	s3, s4, s3
	fadd	s2, s1, s2
	fmul	s3, s3, s6
	fmul	s2, s2, s6
	fdiv	s4, s5, s3
	fdiv	s1, s0, s2
	fadd	s4, s4, s3
	fadd	s1, s1, s2
	fmul	s4, s4, s6
	fmul	s1, s1, s6
	fdiv	s3, s5, s4
	fdiv	s2, s0, s1
	fadd	s3, s3, s4
	fadd	s2, s2, s1
	fmul	s3, s3, s6
	fmul	s2, s2, s6
	fdiv	s4, s5, s3
	fdiv	s1, s0, s2
	fadd	s4, s4, s3
	fadd	s1, s1, s2
	fmul	s4, s4, s6
	fmul	s1, s1, s6
	fdiv	s3, s5, s4
	fdiv	s2, s0, s1
	fadd	s3, s3, s4
	fadd	s2, s2, s1
	fmul	s3, s3, s6
	fmul	s2, s2, s6
	fdiv	s4, s5, s3
	fdiv	s1, s0, s2
	fadd	s4, s4, s3
	fadd	s1, s1, s2
	fmul	s4, s4, s6
	fmul	s1, s1, s6
	fdiv	s3, s5, s4
	fdiv	s2, s0, s1
	fadd	s3, s3, s4
	fadd	s2, s2, s1
	fmul	s3, s3, s6
	fmul	s2, s2, s6
	fdiv	s4, s5, s3
	fdiv	s1, s0, s2
	fadd	s4, s4, s3
	fadd	s1, s1, s2
	fmul	s4, s4, s6
	fmul	s1, s1, s6
	fdiv	s3, s5, s4
	fdiv	s2, s0, s1
	fadd	s3, s3, s4
	fadd	s2, s2, s1
	fmul	s3, s3, s6
	fmul	s2, s2, s6
	fdiv	s1, s5, s3
	fdiv	s0, s0, s2
	fadd	s1, s1, s3
	fadd	s0, s0, s2
	fmadd	s7, s1, s6, s7
	fmadd	s16, s0, s6, s16
	fcmpe	s16, s7
	bgt	.L90
	movi	v17.2s, #0
	fmov	s7, s16
.L90:
	stp	s7, s17, [x0]
	ret
	.cfi_endproc
.LFE8:
	.size	_Z5sceneffPf, .-_Z5sceneffPf
	.align	2
	.p2align 4,,11
	.global	_Z5traceffff
	.type	_Z5traceffff, %function
_Z5traceffff:
.LFB9:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	adrp	x1, :got:__stack_chk_guard
	movi	v21.2s, #0
	fmov	s26, s0
	fmov	s25, s1
	fmov	s24, s2
	stp	x29, x30, [sp, 16]
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	add	x29, sp, 16
	fmov	s23, s3
	ldr	x1, [x1, #:got_lo12:__stack_chk_guard]
	mov	x0, sp
	mov	w3, 10
	fmov	s27, 2.0e+0
	ldr	x2, [x1]
	str	x2, [sp, 8]
	mov	x2, 0
	mov	w1, 14269
	movk	w1, 0x3586, lsl 16
	fmov	s22, w1
	.p2align 3,,7
.L96:
	fmadd	s1, s23, s21, s25
	fmadd	s0, s24, s21, s26
	bl	_Z5sceneffPf
	ldr	s4, [sp]
	fcmpe	s4, s22
	bmi	.L99
	fadd	s21, s21, s4
	subs	w3, w3, #1
	beq	.L98
	fcmpe	s21, s27
	bmi	.L96
.L98:
	movi	v0.2s, #0
.L92:
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 8]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L103
	ldp	x29, x30, [sp, 16]
	add	sp, sp, 32
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L99:
	.cfi_restore_state
	ldr	s0, [sp, 4]
	b	.L92
.L103:
	bl	__stack_chk_fail
	.cfi_endproc
.LFE9:
	.size	_Z5traceffff, .-_Z5traceffff
	.align	2
	.p2align 4,,11
	.global	_Z6sampleff
	.type	_Z6sampleff, %function
_Z6sampleff:
.LFB10:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	adrp	x0, :got:__stack_chk_guard
	adrp	x7, .LANCHOR0
	movi	v28.2s, #0
	fmov	s27, s0
	fmov	s26, s1
	stp	x29, x30, [sp, 16]
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	add	x29, sp, 16
	mov	w8, 57186
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	mov	x5, sp
	ldr	w4, [x7, #:lo12:.LANCHOR0]
	mov	w6, 0
	ldr	x1, [x0]
	str	x1, [sp, 8]
	mov	x1, 0
	mov	w0, 4059
	mov	w1, 48161
	movk	w0, 0x40c9, lsl 16
	movk	w1, 0x4cbe, lsl 16
	fmov	s30, w0
	fmov	s31, w1
	mov	w0, 14269
	mov	w1, 4059
	movk	w0, 0x3586, lsl 16
	movk	w1, 0x3fc9, lsl 16
	fmov	s25, w0
	fmov	s29, w1
	movk	w8, 0x130, lsl 16
	.p2align 3,,7
.L111:
	mov	w0, 23333
	mov	w1, 36553
	movk	w1, 0x1579, lsl 16
	mov	w2, 57607
	madd	w0, w4, w8, w0
	movk	w2, 0x5f5, lsl 16
	smull	x1, w0, w1
	asr	x1, x1, 55
	sub	w4, w1, w0, asr 31
	msub	w4, w4, w2, w0
	tbz	w4, #31, .L119
	add	w4, w4, w2
.L119:
	scvtf	s4, w4
	scvtf	s0, w6
	fmov	s1, 2.4e+1
	str	w4, [x7, #:lo12:.LANCHOR0]
	movi	v21.2s, #0
	mov	w3, 10
	fmov	s24, 2.0e+0
	fdiv	s4, s4, s31
	fadd	s4, s4, s0
	fmul	s4, s4, s30
	fdiv	s4, s4, s1
	fadd	s0, s4, s29
	bl	_Z6my_sinf
	fmov	s23, s0
	fmov	s0, s4
	bl	_Z6my_sinf
	fmov	s22, s0
	.p2align 3,,7
.L110:
	fmadd	s1, s21, s22, s26
	fmadd	s0, s21, s23, s27
	mov	x0, x5
	bl	_Z5sceneffPf
	ldr	s2, [sp]
	fcmpe	s2, s25
	bmi	.L114
	fadd	s21, s21, s2
	subs	w3, w3, #1
	beq	.L113
	fcmpe	s21, s24
	bmi	.L110
.L113:
	movi	v0.2s, #0
.L109:
	add	w6, w6, 1
	fadd	s28, s28, s0
	cmp	w6, 24
	bne	.L111
	adrp	x0, :got:__stack_chk_guard
	fmov	s0, 2.4e+1
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	fdiv	s0, s28, s0
	ldr	x2, [sp, 8]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L120
	ldp	x29, x30, [sp, 16]
	add	sp, sp, 32
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L114:
	.cfi_restore_state
	ldr	s0, [sp, 4]
	b	.L109
.L120:
	bl	__stack_chk_fail
	.cfi_endproc
.LFE10:
	.size	_Z6sampleff, .-_Z6sampleff
	.align	2
	.p2align 4,,11
	.global	_Z9write_pgmv
	.type	_Z9write_pgmv, %function
_Z9write_pgmv:
.LFB11:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	w0, 80
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	mov	w20, 255
	str	x21, [sp, 32]
	.cfi_offset 21, -32
	mov	w21, 0
	str	d10, [sp, 40]
	stp	d8, d9, [sp, 48]
	.cfi_offset 74, -24
	.cfi_offset 72, -16
	.cfi_offset 73, -8
	bl	putch
	mov	w0, 50
	bl	putch
	mov	w0, 10
	bl	putch
	mov	w0, 12
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, 12
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, 255
	bl	putint
	mov	w0, 10
	bl	putch
	mov	x0, 246290604621824
	fmov	s9, 1.2e+1
	movk	x0, 0x406f, lsl 48
	fmov	d10, x0
	.p2align 3,,7
.L122:
	scvtf	s8, w21
	mov	w19, 0
	fdiv	s8, s8, s9
	.p2align 3,,7
.L123:
	scvtf	s0, w19
	fmov	s1, s8
	add	w19, w19, 1
	fdiv	s0, s0, s9
	bl	_Z6sampleff
	fcvt	d0, s0
	fmul	d0, d0, d10
	fcvtzs	w0, d0
	cmp	w0, 255
	csel	w0, w0, w20, le
	bl	putint
	mov	w0, 32
	bl	putch
	cmp	w19, 12
	bne	.L123
	add	w21, w21, 1
	mov	w0, 10
	bl	putch
	cmp	w21, 12
	bne	.L122
	ldp	x19, x20, [sp, 16]
	ldr	x21, [sp, 32]
	ldr	d10, [sp, 40]
	ldp	d8, d9, [sp, 48]
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 19
	.cfi_restore 20
	.cfi_restore 74
	.cfi_restore 72
	.cfi_restore 73
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE11:
	.size	_Z9write_pgmv, .-_Z9write_pgmv
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB12:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	bl	_Z9write_pgmv
	mov	w0, 0
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE12:
	.size	main, .-main
	.global	seed
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	seed, %object
	.size	seed, 4
seed:
	.zero	4
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
