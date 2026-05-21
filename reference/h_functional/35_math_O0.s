	.arch armv8-a
	.file	"35_math.cpp"
	.text
	.section	.rodata
	.align	2
	.type	_ZL1e, %object
	.size	_ZL1e, 4
_ZL1e:
	.word	1076754516
	.text
	.align	2
	.global	_Z7my_fabsf
	.type	_Z7my_fabsf, %function
_Z7my_fabsf:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	s0, [sp, 12]
	ldr	s0, [sp, 12]
	fcmpe	s0, #0.0
	bgt	.L5
	b	.L6
.L5:
	ldr	s0, [sp, 12]
	b	.L4
.L6:
	ldr	s0, [sp, 12]
	fneg	s0, s0
.L4:
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z7my_fabsf, .-_Z7my_fabsf
	.align	2
	.global	_Z6my_powfi
	.type	_Z6my_powfi, %function
_Z6my_powfi:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	s0, [sp, 28]
	str	w0, [sp, 24]
	ldr	w0, [sp, 24]
	cmp	w0, 0
	bge	.L8
	ldr	w0, [sp, 24]
	neg	w0, w0
	ldr	s0, [sp, 28]
	bl	_Z6my_powfi
	fmov	s1, s0
	fmov	s0, 1.0e+0
	fdiv	s0, s0, s1
	b	.L9
.L8:
	fmov	s0, 1.0e+0
	str	s0, [sp, 44]
	b	.L10
.L12:
	ldr	w0, [sp, 24]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L11
	ldr	s1, [sp, 44]
	ldr	s0, [sp, 28]
	fmul	s0, s1, s0
	str	s0, [sp, 44]
.L11:
	ldr	s0, [sp, 28]
	fmul	s0, s0, s0
	str	s0, [sp, 28]
	ldr	w0, [sp, 24]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 24]
.L10:
	ldr	w0, [sp, 24]
	cmp	w0, 0
	bne	.L12
	ldr	s0, [sp, 44]
.L9:
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z6my_powfi, .-_Z6my_powfi
	.align	2
	.global	_Z7my_sqrtf
	.type	_Z7my_sqrtf, %function
_Z7my_sqrtf:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	s0, [sp, 28]
	ldr	s0, [sp, 28]
	mov	w0, 1120403456
	fmov	s1, w0
	fcmpe	s0, s1
	bgt	.L19
	b	.L20
.L19:
	mov	w0, 1120403456
	fmov	s1, w0
	ldr	s0, [sp, 28]
	fdiv	s0, s0, s1
	bl	_Z7my_sqrtf
	fcvt	d1, s0
	fmov	d0, 1.0e+1
	fmul	d0, d1, d0
	fcvt	s0, d0
	b	.L16
.L20:
	fmov	s0, 8.0e+0
	ldr	s1, [sp, 28]
	fdiv	s0, s1, s0
	fcvt	d1, s0
	fmov	d0, 5.0e-1
	fadd	d1, d1, d0
	ldr	s0, [sp, 28]
	fadd	s2, s0, s0
	ldr	s3, [sp, 28]
	fmov	s0, 4.0e+0
	fadd	s0, s3, s0
	fdiv	s0, s2, s0
	fcvt	d0, s0
	fadd	d0, d1, d0
	fcvt	s0, d0
	str	s0, [sp, 40]
	mov	w0, 10
	str	w0, [sp, 44]
	b	.L17
.L18:
	ldr	s0, [sp, 40]
	ldr	s1, [sp, 28]
	fdiv	s1, s1, s0
	ldr	s0, [sp, 40]
	fadd	s1, s1, s0
	fmov	s0, 2.0e+0
	fdiv	s0, s1, s0
	str	s0, [sp, 40]
	ldr	w0, [sp, 44]
	sub	w0, w0, #1
	str	w0, [sp, 44]
.L17:
	ldr	w0, [sp, 44]
	cmp	w0, 0
	bne	.L18
	ldr	s0, [sp, 40]
.L16:
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z7my_sqrtf, .-_Z7my_sqrtf
	.align	2
	.global	_Z2F1f
	.type	_Z2F1f, %function
_Z2F1f:
.LFB3:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	s0, [sp, 12]
	ldr	s0, [sp, 12]
	fmov	s1, 1.0e+0
	fdiv	s0, s1, s0
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	_Z2F1f, .-_Z2F1f
	.align	2
	.global	_Z2F2f
	.type	_Z2F2f, %function
_Z2F2f:
.LFB4:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	s0, [sp, 28]
	ldr	s0, [sp, 28]
	fmul	s0, s0, s0
	fmov	s1, 1.0e+0
	fsub	s0, s1, s0
	bl	_Z7my_sqrtf
	fmov	s1, s0
	fmov	s0, 1.0e+0
	fdiv	s0, s0, s1
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE4:
	.size	_Z2F2f, .-_Z2F2f
	.align	2
	.global	_Z7simpsonffi
	.type	_Z7simpsonffi, %function
_Z7simpsonffi:
.LFB5:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp
	str	d8, [sp, 16]
	.cfi_offset 72, -48
	str	s0, [sp, 44]
	str	s1, [sp, 40]
	str	w0, [sp, 36]
	ldr	s1, [sp, 40]
	ldr	s0, [sp, 44]
	fsub	s1, s1, s0
	fmov	s0, 2.0e+0
	fdiv	s0, s1, s0
	ldr	s1, [sp, 44]
	fadd	s0, s1, s0
	str	s0, [sp, 60]
	ldr	w0, [sp, 36]
	cmp	w0, 1
	bne	.L26
	ldr	s0, [sp, 44]
	bl	_Z2F1f
	fmov	s8, s0
	ldr	s0, [sp, 60]
	bl	_Z2F1f
	fmov	s1, s0
	fmov	s0, 4.0e+0
	fmul	s0, s1, s0
	fadd	s8, s8, s0
	ldr	s0, [sp, 40]
	bl	_Z2F1f
	fadd	s1, s8, s0
	ldr	s2, [sp, 40]
	ldr	s0, [sp, 44]
	fsub	s0, s2, s0
	fmul	s1, s1, s0
	fmov	s0, 6.0e+0
	fdiv	s0, s1, s0
	b	.L27
.L26:
	ldr	w0, [sp, 36]
	cmp	w0, 2
	bne	.L28
	ldr	s0, [sp, 44]
	bl	_Z2F2f
	fmov	s8, s0
	ldr	s0, [sp, 60]
	bl	_Z2F2f
	fmov	s1, s0
	fmov	s0, 4.0e+0
	fmul	s0, s1, s0
	fadd	s8, s8, s0
	ldr	s0, [sp, 40]
	bl	_Z2F2f
	fadd	s1, s8, s0
	ldr	s2, [sp, 40]
	ldr	s0, [sp, 44]
	fsub	s0, s2, s0
	fmul	s1, s1, s0
	fmov	s0, 6.0e+0
	fdiv	s0, s1, s0
	b	.L27
.L28:
	movi	v0.2s, #0
.L27:
	ldr	d8, [sp, 16]
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 72
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE5:
	.size	_Z7simpsonffi, .-_Z7simpsonffi
	.align	2
	.global	_Z4asr5ffffi
	.type	_Z4asr5ffffi, %function
_Z4asr5ffffi:
.LFB6:
	.cfi_startproc
	stp	x29, x30, [sp, -80]!
	.cfi_def_cfa_offset 80
	.cfi_offset 29, -80
	.cfi_offset 30, -72
	mov	x29, sp
	str	d8, [sp, 16]
	.cfi_offset 72, -64
	str	s0, [sp, 60]
	str	s1, [sp, 56]
	str	s2, [sp, 52]
	str	s3, [sp, 48]
	str	w0, [sp, 44]
	ldr	s1, [sp, 56]
	ldr	s0, [sp, 60]
	fsub	s1, s1, s0
	fmov	s0, 2.0e+0
	fdiv	s0, s1, s0
	ldr	s1, [sp, 60]
	fadd	s0, s1, s0
	str	s0, [sp, 68]
	ldr	w0, [sp, 44]
	ldr	s1, [sp, 68]
	ldr	s0, [sp, 60]
	bl	_Z7simpsonffi
	str	s0, [sp, 72]
	ldr	w0, [sp, 44]
	ldr	s1, [sp, 56]
	ldr	s0, [sp, 68]
	bl	_Z7simpsonffi
	str	s0, [sp, 76]
	ldr	s1, [sp, 72]
	ldr	s0, [sp, 76]
	fadd	s1, s1, s0
	ldr	s0, [sp, 48]
	fsub	s0, s1, s0
	bl	_Z7my_fabsf
	fmov	s2, s0
	ldr	s1, [sp, 52]
	fmov	s0, 1.5e+1
	fmul	s0, s1, s0
	fcmpe	s2, s0
	cset	w0, ls
	and	w0, w0, 255
	cmp	w0, 0
	beq	.L30
	ldr	s1, [sp, 72]
	ldr	s0, [sp, 76]
	fadd	s0, s1, s0
	fcvt	d1, s0
	ldr	s2, [sp, 72]
	ldr	s0, [sp, 76]
	fadd	s2, s2, s0
	ldr	s0, [sp, 48]
	fsub	s0, s2, s0
	fcvt	d2, s0
	fmov	d0, 1.5e+1
	fdiv	d0, d2, d0
	fadd	d0, d1, d0
	fcvt	s0, d0
	b	.L31
.L30:
	fmov	s0, 2.0e+0
	ldr	s1, [sp, 52]
	fdiv	s0, s1, s0
	ldr	w0, [sp, 44]
	ldr	s3, [sp, 72]
	fmov	s2, s0
	ldr	s1, [sp, 68]
	ldr	s0, [sp, 60]
	bl	_Z4asr5ffffi
	fmov	s8, s0
	fmov	s0, 2.0e+0
	ldr	s1, [sp, 52]
	fdiv	s0, s1, s0
	ldr	w0, [sp, 44]
	ldr	s3, [sp, 76]
	fmov	s2, s0
	ldr	s1, [sp, 56]
	ldr	s0, [sp, 68]
	bl	_Z4asr5ffffi
	fadd	s0, s8, s0
.L31:
	ldr	d8, [sp, 16]
	ldp	x29, x30, [sp], 80
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 72
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE6:
	.size	_Z4asr5ffffi, .-_Z4asr5ffffi
	.align	2
	.global	_Z4asr4fffi
	.type	_Z4asr4fffi, %function
_Z4asr4fffi:
.LFB7:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	s0, [sp, 28]
	str	s1, [sp, 24]
	str	s2, [sp, 20]
	str	w0, [sp, 16]
	ldr	w0, [sp, 16]
	ldr	s1, [sp, 24]
	ldr	s0, [sp, 28]
	bl	_Z7simpsonffi
	ldr	w0, [sp, 16]
	fmov	s3, s0
	ldr	s2, [sp, 20]
	ldr	s1, [sp, 24]
	ldr	s0, [sp, 28]
	bl	_Z4asr5ffffi
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE7:
	.size	_Z4asr4fffi, .-_Z4asr4fffi
	.align	2
	.global	_Z3eeef
	.type	_Z3eeef, %function
_Z3eeef:
.LFB8:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp
	str	d8, [sp, 16]
	.cfi_offset 72, -48
	str	s0, [sp, 44]
	ldr	s0, [sp, 44]
	fcvt	d0, s0
	adrp	x0, .LC0
	ldr	d1, [x0, #:lo12:.LC0]
	fcmpe	d0, d1
	bgt	.L38
	b	.L39
.L38:
	fmov	s0, 2.0e+0
	ldr	s1, [sp, 44]
	fdiv	s0, s1, s0
	bl	_Z3eeef
	str	s0, [sp, 60]
	ldr	s0, [sp, 60]
	fmul	s0, s0, s0
	b	.L37
.L39:
	ldr	s1, [sp, 44]
	fmov	s0, 1.0e+0
	fadd	s1, s1, s0
	ldr	s0, [sp, 44]
	fmul	s2, s0, s0
	fmov	s0, 2.0e+0
	fdiv	s0, s2, s0
	fadd	s8, s1, s0
	mov	w0, 3
	ldr	s0, [sp, 44]
	bl	_Z6my_powfi
	fmov	s1, s0
	fmov	s0, 6.0e+0
	fdiv	s0, s1, s0
	fadd	s8, s8, s0
	mov	w0, 4
	ldr	s0, [sp, 44]
	bl	_Z6my_powfi
	fmov	s1, s0
	fmov	s0, 2.4e+1
	fdiv	s0, s1, s0
	fadd	s8, s8, s0
	mov	w0, 5
	ldr	s0, [sp, 44]
	bl	_Z6my_powfi
	mov	w0, 1123024896
	fmov	s1, w0
	fdiv	s0, s0, s1
	fadd	s0, s8, s0
.L37:
	ldr	d8, [sp, 16]
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 72
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE8:
	.size	_Z3eeef, .-_Z3eeef
	.align	2
	.global	_Z6my_expf
	.type	_Z6my_expf, %function
_Z6my_expf:
.LFB9:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	s0, [sp, 28]
	ldr	s0, [sp, 28]
	fcmpe	s0, #0.0
	bmi	.L44
	b	.L45
.L44:
	ldr	s0, [sp, 28]
	fneg	s0, s0
	bl	_Z6my_expf
	fmov	s1, s0
	fmov	s0, 1.0e+0
	fdiv	s0, s0, s1
	b	.L43
.L45:
	ldr	s0, [sp, 28]
	fcvtzs	s0, s0
	str	s0, [sp, 36]
	ldr	s0, [sp, 36]
	scvtf	s0, s0
	ldr	s1, [sp, 28]
	fsub	s0, s1, s0
	str	s0, [sp, 28]
	ldr	w0, [sp, 36]
	mov	w1, 63572
	movk	w1, 0x402d, lsl 16
	fmov	s0, w1
	bl	_Z6my_powfi
	str	s0, [sp, 40]
	ldr	s0, [sp, 28]
	bl	_Z3eeef
	str	s0, [sp, 44]
	ldr	s1, [sp, 40]
	ldr	s0, [sp, 44]
	fmul	s0, s1, s0
.L43:
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE9:
	.size	_Z6my_expf, .-_Z6my_expf
	.align	2
	.global	_Z5my_lnf
	.type	_Z5my_lnf, %function
_Z5my_lnf:
.LFB10:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	s0, [sp, 28]
	mov	w0, 1
	mov	w1, 52343
	movk	w1, 0x322b, lsl 16
	fmov	s2, w1
	ldr	s1, [sp, 28]
	fmov	s0, 1.0e+0
	bl	_Z4asr4fffi
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE10:
	.size	_Z5my_lnf, .-_Z5my_lnf
	.align	2
	.global	_Z6my_logff
	.type	_Z6my_logff, %function
_Z6my_logff:
.LFB11:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	d8, [sp, 16]
	.cfi_offset 72, -32
	str	s0, [sp, 44]
	str	s1, [sp, 40]
	ldr	s0, [sp, 40]
	bl	_Z5my_lnf
	fmov	s8, s0
	ldr	s0, [sp, 44]
	bl	_Z5my_lnf
	fdiv	s0, s8, s0
	ldr	d8, [sp, 16]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 72
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE11:
	.size	_Z6my_logff, .-_Z6my_logff
	.align	2
	.global	_Z7my_powfff
	.type	_Z7my_powfff, %function
_Z7my_powfff:
.LFB12:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	s0, [sp, 28]
	str	s1, [sp, 24]
	ldr	s0, [sp, 28]
	bl	_Z5my_lnf
	fmov	s1, s0
	ldr	s0, [sp, 24]
	fmul	s0, s1, s0
	bl	_Z6my_expf
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE12:
	.size	_Z7my_powfff, .-_Z7my_powfff
	.align	2
	.global	main
	.type	main, %function
main:
.LFB13:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	bl	getint
	str	w0, [sp, 20]
	b	.L53
.L64:
	bl	getfloat
	str	s0, [sp, 24]
	bl	getfloat
	str	s0, [sp, 28]
	ldr	s0, [sp, 24]
	bl	_Z7my_fabsf
	bl	putfloat
	mov	w0, 32
	bl	putch
	mov	w0, 2
	ldr	s0, [sp, 24]
	bl	_Z6my_powfi
	bl	putfloat
	mov	w0, 32
	bl	putch
	ldr	s0, [sp, 24]
	bl	_Z7my_sqrtf
	bl	putfloat
	mov	w0, 32
	bl	putch
	ldr	s0, [sp, 24]
	bl	_Z6my_expf
	bl	putfloat
	mov	w0, 32
	bl	putch
	ldr	s0, [sp, 24]
	fcmpe	s0, #0.0
	bgt	.L66
	b	.L70
.L66:
	ldr	s0, [sp, 24]
	bl	_Z5my_lnf
	bl	putfloat
	b	.L56
.L70:
	mov	w0, 45
	bl	putch
.L56:
	mov	w0, 32
	bl	putch
	ldr	s0, [sp, 24]
	fcmpe	s0, #0.0
	bgt	.L67
	b	.L57
.L67:
	ldr	s0, [sp, 28]
	fcmpe	s0, #0.0
	bgt	.L68
	b	.L57
.L68:
	ldr	s1, [sp, 28]
	ldr	s0, [sp, 24]
	bl	_Z6my_logff
	bl	putfloat
	b	.L60
.L57:
	mov	w0, 45
	bl	putch
.L60:
	mov	w0, 32
	bl	putch
	ldr	s0, [sp, 24]
	fcmpe	s0, #0.0
	bgt	.L69
	b	.L71
.L69:
	ldr	s1, [sp, 28]
	ldr	s0, [sp, 24]
	bl	_Z7my_powfff
	bl	putfloat
	b	.L63
.L71:
	mov	w0, 45
	bl	putch
.L63:
	mov	w0, 10
	bl	putch
	ldr	w0, [sp, 20]
	sub	w0, w0, #1
	str	w0, [sp, 20]
.L53:
	ldr	w0, [sp, 20]
	cmp	w0, 0
	bne	.L64
	mov	w0, 0
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE13:
	.size	main, .-main
	.section	.rodata
	.align	3
.LC0:
	.word	-755914244
	.word	1062232653
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
