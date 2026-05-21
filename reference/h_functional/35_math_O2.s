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
	fmov	s2, s0
	fcmpe	s0, s1
	bgt	.L27
	fmov	s4, 4.0e+0
	fadd	s1, s0, s0
	fmov	s0, 1.25e-1
	fmov	d5, 5.0e-1
	fadd	s4, s2, s4
	mov	w0, 10
	fmul	s0, s2, s0
	fmov	s3, 5.0e-1
	fdiv	s1, s1, s4
	fcvt	d0, s0
	fadd	d0, d0, d5
	fcvt	d1, s1
	fadd	d1, d1, d0
	fcvt	s0, d1
	.p2align 3,,7
.L26:
	fdiv	s1, s2, s0
	subs	w0, w0, #1
	fadd	s0, s1, s0
	fmul	s0, s0, s3
	bne	.L26
	ret
	.p2align 2,,3
.L27:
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
	fmov	s6, 1.0e+0
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	fmsub	s0, s0, s0, s6
	mov	x29, sp
	bl	_Z7my_sqrtf
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	fdiv	s0, s6, s0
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
	fsub	s17, s1, s0
	fmov	s2, 5.0e-1
	fmov	s3, s0
	fmov	s7, s1
	fmadd	s16, s17, s2, s0
	cmp	w0, 1
	beq	.L44
	movi	v0.2s, #0
	cmp	w0, 2
	beq	.L45
	ret
	.p2align 2,,3
.L44:
	fmov	s2, 1.0e+0
	fmov	s0, 4.0e+0
	fmov	s4, 6.0e+0
	fdiv	s16, s2, s16
	fdiv	s3, s2, s3
	fdiv	s1, s2, s1
	fmadd	s3, s16, s0, s3
	fadd	s0, s1, s3
	fmul	s0, s0, s17
	fdiv	s0, s0, s4
	ret
	.p2align 2,,3
.L45:
	fmov	s6, 1.0e+0
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	fmsub	s0, s3, s3, s6
	mov	x29, sp
	bl	_Z7my_sqrtf
	fmov	s1, s0
	fmsub	s0, s16, s16, s6
	fmov	s16, s1
	bl	_Z7my_sqrtf
	fmov	s2, s0
	fdiv	s1, s6, s16
	fmsub	s0, s7, s7, s6
	fmov	s3, 4.0e+0
	fdiv	s2, s6, s2
	fmadd	s7, s2, s3, s1
	bl	_Z7my_sqrtf
	fdiv	s0, s6, s0
	fmov	s1, 6.0e+0
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	fadd	s0, s0, s7
	fmul	s0, s0, s17
	fdiv	s0, s0, s1
	ret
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
	fmov	s19, s2
	fmov	s18, s3
	mov	x29, sp
	stp	d8, d9, [sp, 32]
	.cfi_offset 72, -32
	.cfi_offset 73, -24
	fsub	s8, s1, s0
	fmov	s9, s1
	stp	d10, d11, [sp, 48]
	.cfi_offset 74, -16
	.cfi_offset 75, -8
	fmov	s10, 5.0e-1
	fmov	s20, s0
	fmadd	s8, s8, s10, s0
	str	x19, [sp, 16]
	.cfi_offset 19, -48
	mov	w19, w0
	fmov	s1, s8
	bl	_Z7simpsonffi
	fmov	s21, s0
	fmov	s1, s9
	fmov	s0, s8
	mov	w0, w19
	bl	_Z7simpsonffi
	fadd	s2, s21, s0
	fmov	s11, s0
	fmov	s1, 1.5e+1
	fmul	s1, s19, s1
	fsub	s4, s2, s18
	fcmpe	s4, #0.0
	fneg	s0, s4
	fcsel	s0, s4, s0, gt
	fcmpe	s1, s0
	bge	.L52
	fmul	s10, s19, s10
	fmov	s3, s21
	fmov	s0, s20
	fmov	s1, s8
	mov	w0, w19
	fmov	s2, s10
	bl	_Z4asr5ffffi
	fmov	s4, s0
	fmov	s2, s10
	fmov	s3, s11
	fmov	s1, s9
	fmov	s0, s8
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
.L52:
	.cfi_restore_state
	fcvt	d0, s4
	fmov	d1, 1.5e+1
	fcvt	d2, s2
	ldr	x19, [sp, 16]
	fdiv	d0, d0, d1
	ldp	d8, d9, [sp, 32]
	ldp	d10, d11, [sp, 48]
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 74
	.cfi_restore 75
	.cfi_restore 72
	.cfi_restore 73
	.cfi_def_cfa_offset 0
	fadd	d0, d0, d2
	fcvt	s0, d0
	ret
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
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	fmov	s20, s2
	fmov	s18, s0
	fmov	s19, s1
	mov	x29, sp
	mov	w1, w0
	bl	_Z7simpsonffi
	fmov	s3, s0
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	fmov	s2, s20
	fmov	s1, s19
	fmov	s0, s18
	mov	w0, w1
	b	_Z4asr5ffffi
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
	bgt	.L63
	fmul	s1, s0, s0
	fmov	s7, 6.0e+0
	fmov	s6, 2.4e+1
	fmov	s2, 1.0e+0
	fmov	s16, 5.0e-1
	mov	w1, 3
	fadd	s5, s0, s2
	mov	w0, 5
	fmul	s3, s0, s1
	fmul	s4, s1, s1
	fmadd	s5, s1, s16, s5
	fdiv	s3, s3, s7
	fdiv	s4, s4, s6
	fadd	s3, s3, s5
	fadd	s3, s3, s4
	b	.L62
	.p2align 2,,3
.L73:
	fmul	s1, s1, s1
.L62:
	add	w2, w0, w0, lsr 31
	tbz	x0, 0, .L61
	fmul	s2, s2, s0
.L61:
	fmov	s0, s1
	subs	w1, w1, #1
	asr	w0, w2, 1
	bne	.L73
	mov	w0, 1123024896
	fmov	s0, w0
	fdiv	s0, s2, s0
	fadd	s0, s0, s3
	ret
	.p2align 2,,3
.L63:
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
	bmi	.L85
	fcvtzs	w0, s0
	scvtf	s1, w0
	fsub	s0, s0, s1
	cmp	w0, 0
	blt	.L78
	fmov	s17, 1.0e+0
	beq	.L80
	mov	w1, 63572
	fmov	s17, 1.0e+0
	movk	w1, 0x402d, lsl 16
	fmov	s1, w1
	.p2align 3,,7
.L79:
	tbz	x0, 0, .L83
	fmul	s17, s17, s1
.L83:
	fmul	s1, s1, s1
	asr	w0, w0, 1
	cbnz	w0, .L79
.L80:
	bl	_Z3eeef
	fmul	s0, s0, s17
	ldp	x29, x30, [sp], 16
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L85:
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
.L78:
	.cfi_restore_state
	mov	w1, 63572
	neg	w0, w0
	movk	w1, 0x402d, lsl 16
	fmov	s2, 1.0e+0
	fmov	s1, w1
	.p2align 3,,7
.L82:
	tbz	x0, 0, .L81
	fmul	s2, s2, s1
.L81:
	fmul	s1, s1, s1
	asr	w0, w0, 1
	cbnz	w0, .L82
	fmov	s17, 1.0e+0
	fdiv	s17, s17, s2
	b	.L80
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
	fmov	s1, s0
	fmov	s0, 1.0e+0
	fmov	s5, 5.0e-1
	fmov	s7, 4.0e+0
	fmov	s3, 6.0e+0
	mov	w0, 52343
	movk	w0, 0x322b, lsl 16
	fmov	s2, w0
	fsub	s6, s1, s0
	mov	w0, 1
	fdiv	s4, s0, s1
	fmadd	s5, s6, s5, s0
	fdiv	s5, s0, s5
	fmadd	s5, s5, s7, s0
	fadd	s4, s4, s5
	fmul	s4, s4, s6
	fdiv	s3, s4, s3
	b	_Z4asr5ffffi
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
	fmov	s22, 1.0e+0
	fmov	s23, 5.0e-1
	fmov	s27, 4.0e+0
	fmov	s26, 6.0e+0
	fsub	s5, s1, s22
	fmov	s24, s0
	fdiv	s3, s22, s1
	fmov	s0, s22
	mov	w0, 52343
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	movk	w0, 0x322b, lsl 16
	fmadd	s4, s5, s23, s22
	fmov	s2, w0
	mov	x29, sp
	fmov	s25, w0
	mov	w0, 1
	fdiv	s4, s22, s4
	fmadd	s4, s4, s27, s22
	fadd	s3, s3, s4
	fmul	s3, s3, s5
	fdiv	s3, s3, s26
	bl	_Z4asr5ffffi
	fmov	s4, s0
	fsub	s5, s24, s22
	fmov	s0, s22
	fdiv	s3, s22, s24
	fmov	s1, s24
	fmov	s2, s25
	mov	w0, 1
	fmov	s24, s4
	fmadd	s23, s5, s23, s22
	fdiv	s23, s22, s23
	fmadd	s22, s23, s27, s22
	fadd	s3, s3, s22
	fmul	s3, s3, s5
	fdiv	s3, s3, s26
	bl	_Z4asr5ffffi
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	fdiv	s0, s24, s0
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
	fmov	s2, s0
	fmov	s22, s1
	fmov	s0, 1.0e+0
	fmov	s5, 5.0e-1
	fmov	s7, 4.0e+0
	fmov	s3, 6.0e+0
	mov	w0, 52343
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	fmov	s1, s2
	movk	w0, 0x322b, lsl 16
	fmov	s2, w0
	mov	x29, sp
	mov	w0, 1
	fdiv	s4, s0, s1
	fsub	s6, s1, s0
	fmadd	s5, s6, s5, s0
	fdiv	s5, s0, s5
	fmadd	s5, s5, s7, s0
	fadd	s4, s4, s5
	fmul	s4, s4, s6
	fdiv	s3, s4, s3
	bl	_Z4asr5ffffi
	fmul	s0, s22, s0
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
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
	cbz	w0, .L116
	str	x19, [sp, 16]
	.cfi_offset 19, -96
	mov	w19, w0
	mov	w0, 52343
	stp	d10, d11, [sp, 48]
	.cfi_offset 75, -56
	.cfi_offset 74, -64
	movk	w0, 0x322b, lsl 16
	fmov	s10, 1.0e+0
	stp	d12, d13, [sp, 64]
	.cfi_offset 77, -40
	.cfi_offset 76, -48
	fmov	s13, 5.0e-1
	fmov	s12, w0
	stp	d8, d9, [sp, 32]
	.cfi_offset 73, -72
	.cfi_offset 72, -80
	stp	d14, d15, [sp, 80]
	.cfi_offset 79, -24
	.cfi_offset 78, -32
	.p2align 3,,7
.L102:
	bl	getfloat
	fmov	s8, s0
	bl	getfloat
	fcmpe	s8, #0.0
	fmov	s11, s0
	bgt	.L103
	fneg	s0, s8
	bl	putfloat
	mov	w0, 32
	bl	putch
	fmul	s0, s8, s8
	bl	putfloat
	mov	w0, 32
	bl	putch
	fmov	s0, s8
	bl	_Z7my_sqrtf
	bl	putfloat
	mov	w0, 32
	bl	putch
	fmov	s0, s8
	bl	_Z6my_expf
	bl	putfloat
	mov	w0, 32
	bl	putch
	fcmpe	s8, #0.0
	bgt	.L113
	mov	w0, 45
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w0, 45
	bl	putch
	mov	w0, 32
	bl	putch
	fcmpe	s8, #0.0
	bgt	.L108
	mov	w0, 45
	bl	putch
.L111:
	mov	w0, 10
	bl	putch
	subs	w19, w19, #1
	bne	.L102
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
.L116:
	mov	w0, 0
	ldp	x29, x30, [sp], 112
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L103:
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
	fmov	s0, s8
	bl	putfloat
	mov	w0, 32
	bl	putch
	fmul	s0, s8, s8
	bl	putfloat
	mov	w0, 32
	bl	putch
	fmov	s0, s8
	bl	_Z7my_sqrtf
	bl	putfloat
	mov	w0, 32
	bl	putch
	fmov	s0, s8
	bl	_Z6my_expf
	bl	putfloat
	mov	w0, 32
	bl	putch
.L113:
	fsub	s4, s8, s10
	fmov	s14, 4.0e+0
	fdiv	s9, s10, s8
	fmov	s15, 6.0e+0
	fmov	s2, s12
	fmov	s1, s8
	mov	w0, 1
	fmov	s0, 1.0e+0
	fmadd	s3, s4, s13, s10
	fdiv	s3, s10, s3
	fmadd	s3, s3, s14, s10
	fadd	s9, s9, s3
	fmul	s9, s9, s4
	fdiv	s9, s9, s15
	fmov	s3, s9
	bl	_Z4asr5ffffi
	str	s0, [sp, 108]
	bl	putfloat
	mov	w0, 32
	bl	putch
	fcmpe	s11, #0.0
	bgt	.L106
	mov	w0, 45
	bl	putch
	mov	w0, 32
	bl	putch
.L108:
	fsub	s1, s8, s10
	fmov	s3, 4.0e+0
	fdiv	s9, s10, s8
	fmov	s2, 6.0e+0
	fmadd	s0, s1, s13, s10
	fdiv	s0, s10, s0
	fmadd	s0, s0, s3, s10
	fadd	s9, s9, s0
	fmul	s9, s9, s1
	fdiv	s9, s9, s2
.L110:
	fmov	s3, s9
	fmov	s1, s8
	fmov	s2, s12
	fmov	s0, 1.0e+0
	mov	w0, 1
	bl	_Z4asr5ffffi
	fmul	s0, s11, s0
	bl	_Z6my_expf
	bl	putfloat
	b	.L111
	.p2align 2,,3
.L106:
	fsub	s6, s11, s10
	fmov	s1, s11
	fdiv	s3, s10, s11
	fmov	s2, s12
	fmov	s0, 1.0e+0
	mov	w0, 1
	fmadd	s4, s6, s13, s10
	fdiv	s4, s10, s4
	fmadd	s4, s4, s14, s10
	fadd	s3, s3, s4
	fmul	s3, s3, s6
	fdiv	s3, s3, s15
	bl	_Z4asr5ffffi
	ldr	s1, [sp, 108]
	fdiv	s0, s0, s1
	bl	putfloat
	mov	w0, 32
	bl	putch
	b	.L110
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
