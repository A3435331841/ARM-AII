	.arch armv8-a
	.file	"37_dct.cpp"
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
	.global	_Z1pf
	.type	_Z1pf, %function
_Z1pf:
.LFB1:
	.cfi_startproc
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
	ret
	.cfi_endproc
.LFE1:
	.size	_Z1pf, .-_Z1pf
	.align	2
	.p2align 4,,11
	.global	_Z11my_sin_implf
	.type	_Z11my_sin_implf, %function
_Z11my_sin_implf:
.LFB2:
	.cfi_startproc
	fcmpe	s0, #0.0
	fneg	s2, s0
	mov	w0, 14269
	movk	w0, 0x3586, lsl 16
	fmov	s1, w0
	fcsel	s2, s0, s2, gt
	fcmpe	s2, s1
	bls	.L20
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
	bls	.L10
	fdiv	s0, s0, s8
	fcmpe	s0, #0.0
	fneg	s2, s0
	fcsel	s2, s0, s2, gt
	fcmpe	s2, s1
	bls	.L12
	fdiv	s0, s0, s8
	fcmpe	s0, #0.0
	fneg	s2, s0
	fcsel	s2, s0, s2, gt
	fcmpe	s2, s1
	bls	.L14
	fdiv	s0, s0, s8
	bl	_Z11my_sin_implf
	fmov	s1, 4.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s8, s1
.L14:
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
.L12:
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
.L10:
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
.L20:
	ret
	.cfi_endproc
.LFE2:
	.size	_Z11my_sin_implf, .-_Z11my_sin_implf
	.align	2
	.p2align 4,,11
	.global	_Z6my_sinf
	.type	_Z6my_sinf, %function
_Z6my_sinf:
.LFB3:
	.cfi_startproc
	mov	w0, 4059
	movk	w0, 0x40c9, lsl 16
	fmov	s1, w0
	fcmpe	s0, s1
	bgt	.L24
	mov	w0, 4059
	movk	w0, 0xc0c9, lsl 16
	fmov	s1, w0
	fcmpe	s0, s1
	bmi	.L24
.L25:
	mov	w0, 4059
	movk	w0, 0x4049, lsl 16
	fmov	s1, w0
	fcmpe	s0, s1
	bgt	.L44
.L27:
	mov	w0, 4059
	movk	w0, 0xc049, lsl 16
	fmov	s1, w0
	fcmpe	s0, s1
	bmi	.L45
.L29:
	fcmpe	s0, #0.0
	fneg	s1, s0
	mov	w0, 14269
	movk	w0, 0x3586, lsl 16
	fmov	s2, w0
	fcsel	s1, s0, s1, gt
	fcmpe	s1, s2
	bls	.L48
	fmov	s3, 3.0e+0
	fdiv	s0, s0, s3
	fcmpe	s0, #0.0
	fneg	s1, s0
	fcsel	s1, s0, s1, gt
	fcmpe	s1, s2
	bls	.L49
	fdiv	s0, s0, s3
	fcmpe	s0, #0.0
	fneg	s1, s0
	fcsel	s1, s0, s1, gt
	fcmpe	s1, s2
	bls	.L50
	fdiv	s0, s0, s3
	fcmpe	s0, #0.0
	fneg	s1, s0
	fcsel	s1, s0, s1, gt
	fcmpe	s1, s2
	bls	.L51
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
.L48:
	ret
	.p2align 2,,3
.L24:
	mov	w0, 4059
	movk	w0, 0x40c9, lsl 16
	fmov	s2, w0
	fdiv	s1, s0, s2
	fcvtzs	s1, s1
	scvtf	s1, s1
	fmsub	s0, s1, s2, s0
	b	.L25
	.p2align 2,,3
.L45:
	mov	w0, 4059
	movk	w0, 0x40c9, lsl 16
	fmov	s1, w0
	fadd	s0, s0, s1
	b	.L29
	.p2align 2,,3
.L44:
	mov	w0, 4059
	movk	w0, 0x40c9, lsl 16
	fmov	s1, w0
	fsub	s0, s0, s1
	b	.L27
	.p2align 2,,3
.L51:
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
.L50:
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
.L49:
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
	ret
	.cfi_endproc
.LFE3:
	.size	_Z6my_sinf, .-_Z6my_sinf
	.align	2
	.p2align 4,,11
	.global	_Z6my_cosf
	.type	_Z6my_cosf, %function
_Z6my_cosf:
.LFB4:
	.cfi_startproc
	mov	w0, 4059
	movk	w0, 0x3fc9, lsl 16
	fmov	s1, w0
	fadd	s0, s0, s1
	b	_Z6my_sinf
	.cfi_endproc
.LFE4:
	.size	_Z6my_cosf, .-_Z6my_cosf
	.align	2
	.p2align 4,,11
	.global	_Z9write_matPA8_fii
	.type	_Z9write_matPA8_fii, %function
_Z9write_matPA8_fii:
.LFB5:
	.cfi_startproc
	cmp	w1, 0
	ble	.L63
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	sub	w1, w1, #1
	add	x3, x0, 36
	mov	x29, sp
	mov	w4, 32
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	sub	w20, w2, #2
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	umaddl	x22, w1, w4, x3
	add	x21, x0, 4
	str	x23, [sp, 48]
	.cfi_offset 23, -16
	mov	w23, w2
	add	x2, x0, 8
	add	x20, x2, w20, uxtw 2
	.p2align 3,,7
.L59:
	ldr	s0, [x21, -4]
	bl	putfloat
	cmp	w23, 1
	ble	.L57
	mov	x19, x21
	.p2align 3,,7
.L58:
	mov	w0, 32
	bl	putch
	ldr	s0, [x19], 4
	bl	putfloat
	cmp	x19, x20
	bne	.L58
.L57:
	mov	w0, 10
	add	x21, x21, 32
	bl	putch
	add	x20, x20, 32
	cmp	x21, x22
	bne	.L59
	ldp	x19, x20, [sp, 16]
	mov	w0, 10
	ldp	x21, x22, [sp, 32]
	ldr	x23, [sp, 48]
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 23
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	b	putch
.L63:
	mov	w0, 10
	b	putch
	.cfi_endproc
.LFE5:
	.size	_Z9write_matPA8_fii, .-_Z9write_matPA8_fii
	.align	2
	.p2align 4,,11
	.global	_Z3dctPA8_fS0_ii
	.type	_Z3dctPA8_fS0_ii, %function
_Z3dctPA8_fS0_ii:
.LFB6:
	.cfi_startproc
	cmp	w2, 0
	ble	.L78
	mov	x8, x1
	mov	x4, x0
	mov	w1, 4059
	mov	w0, 4059
	mov	w7, w2
	mov	w9, w3
	movk	w1, 0x4049, lsl 16
	movk	w0, 0x3fc9, lsl 16
	fmov	s18, w1
	fmov	s7, w0
	mov	w10, 0
	fmov	d16, 5.0e-1
.L79:
	cmp	w9, 0
	ble	.L83
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
.L73:
	scvtf	s20, w7
	scvtf	d21, w10
	scvtf	s19, w9
	sxtw	x5, w9
	mov	x3, 0
	fdiv	s20, s18, s20
	fcvt	d20, s20
	.p2align 3,,7
.L72:
	movi	v5.2s, #0
	scvtf	d17, w3
	mov	x2, x8
	mov	w6, 0
	str	s5, [x4, x3, lsl 2]
	.p2align 3,,7
.L69:
	scvtf	d6, w6
	mov	x1, 0
	fadd	d6, d6, d16
	fmul	d6, d6, d20
	fmul	d6, d6, d21
	fcvt	s6, d6
	fadd	s6, s6, s7
	.p2align 3,,7
.L70:
	fmov	s0, s6
	ldr	s4, [x2, x1, lsl 2]
	bl	_Z6my_sinf
	fmul	s4, s4, s0
	fdiv	s1, s18, s19
	scvtf	d2, w1
	add	x1, x1, 1
	fadd	d2, d2, d16
	fcvt	d0, s1
	fmul	d0, d0, d2
	fmul	d0, d0, d17
	fcvt	s0, d0
	fadd	s0, s0, s7
	bl	_Z6my_sinf
	fmadd	s5, s4, s0, s5
	str	s5, [x4, x3, lsl 2]
	cmp	x5, x1
	bne	.L70
	add	w6, w6, 1
	add	x2, x2, 32
	cmp	w7, w6
	bne	.L69
	add	x3, x3, 1
	cmp	x3, x5
	bne	.L72
	add	w10, w10, 1
	add	x4, x4, 32
	cmp	w7, w10
	beq	.L66
.L84:
	cmp	w9, 0
	bgt	.L73
	add	w10, w10, 1
	add	x4, x4, 32
	cmp	w7, w10
	bne	.L84
.L66:
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
.L83:
	add	w10, w10, 1
	add	x4, x4, 32
	cmp	w7, w10
	bne	.L79
.L78:
	ret
	.cfi_endproc
.LFE6:
	.size	_Z3dctPA8_fS0_ii, .-_Z3dctPA8_fS0_ii
	.align	2
	.p2align 4,,11
	.global	_Z4idctPA8_fS0_ii
	.type	_Z4idctPA8_fS0_ii, %function
_Z4idctPA8_fS0_ii:
.LFB7:
	.cfi_startproc
	cmp	w2, 0
	ble	.L111
	sub	w10, w2, #2
	mov	w8, w2
	add	x2, x1, 64
	mov	w7, w3
	mov	w3, 32
	mov	x9, x1
	mov	x4, x0
	mov	w1, 4059
	umaddl	x10, w10, w3, x2
	mov	w0, 4059
	movk	w1, 0x4049, lsl 16
	movk	w0, 0x3fc9, lsl 16
	fmov	s17, w1
	fmov	s16, w0
	mov	w12, 0
.L112:
	cmp	w7, 0
	ble	.L116
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
.L98:
	scvtf	d22, w8
	scvtf	d21, w7
	sxtw	x13, w7
	mov	x2, 0
	fmov	s20, 2.5e-1
	.p2align 3,,7
.L97:
	ldr	s4, [x9]
	mov	w11, w2
	fmul	s4, s4, s20
	str	s4, [x4, x2, lsl 2]
	cmp	w8, 1
	beq	.L88
	add	x3, x9, 32
	fmov	d1, 5.0e-1
	mov	x0, x3
	.p2align 3,,7
.L89:
	ldr	s0, [x0], 32
	fcvt	d4, s4
	fcvt	d0, s0
	fmadd	d4, d0, d1, d4
	fcvt	s4, d4
	str	s4, [x4, x2, lsl 2]
	cmp	x10, x0
	bne	.L89
	cmp	w7, 1
	beq	.L101
.L100:
	mov	x0, 1
	fmov	d1, 5.0e-1
	.p2align 3,,7
.L91:
	ldr	s0, [x9, x0, lsl 2]
	fcvt	d4, s4
	add	x0, x0, 1
	fcvt	d0, s0
	fmadd	d4, d0, d1, d4
	fcvt	s4, d4
	str	s4, [x4, x2, lsl 2]
	cmp	w7, w0
	bgt	.L91
	cmp	w8, 1
	beq	.L92
	add	x3, x9, 32
.L101:
	sub	w5, w7, #2
	mov	w6, 1
	add	x5, x5, 2
	.p2align 3,,7
.L93:
	cmp	w7, 1
	beq	.L96
	scvtf	s6, w8
	scvtf	d1, w12
	fmov	d7, 5.0e-1
	scvtf	d0, w6
	scvtf	s19, w7
	scvtf	d18, w11
	mov	x1, 1
	fdiv	s6, s17, s6
	fadd	d1, d1, d7
	fcvt	d6, s6
	fmul	d6, d6, d1
	fmul	d6, d6, d0
	fcvt	s6, d6
	fadd	s6, s6, s16
	.p2align 3,,7
.L94:
	fmov	s0, s6
	ldr	s5, [x3, x1, lsl 2]
	bl	_Z6my_sinf
	fmul	s5, s5, s0
	fdiv	s1, s17, s19
	fadd	d2, d18, d7
	scvtf	d3, w1
	add	x1, x1, 1
	fcvt	d0, s1
	fmul	d0, d0, d2
	fmul	d0, d0, d3
	fcvt	s0, d0
	fadd	s0, s0, s16
	bl	_Z6my_sinf
	fmadd	s4, s5, s0, s4
	str	s4, [x4, x2, lsl 2]
	cmp	x5, x1
	bne	.L94
.L96:
	add	w6, w6, 1
	add	x3, x3, 32
	cmp	w8, w6
	bne	.L93
.L92:
	fcvt	d4, s4
	fadd	d4, d4, d4
	fdiv	d0, d4, d22
	fadd	d0, d0, d0
	fdiv	d0, d0, d21
	fcvt	s0, d0
	str	s0, [x4, x2, lsl 2]
	add	x2, x2, 1
	cmp	x13, x2
	bne	.L97
	add	w12, w12, 1
	add	x4, x4, 32
	cmp	w8, w12
	beq	.L85
.L117:
	cmp	w7, 0
	bgt	.L98
	add	w12, w12, 1
	add	x4, x4, 32
	cmp	w8, w12
	bne	.L117
.L85:
	ldp	x29, x30, [sp], 16
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
.L88:
	.cfi_restore_state
	cmp	w7, 1
	bne	.L100
	b	.L92
.L116:
	.cfi_def_cfa_offset 0
	.cfi_restore 29
	.cfi_restore 30
	add	w12, w12, 1
	add	x4, x4, 32
	cmp	w8, w12
	bne	.L112
.L111:
	ret
	.cfi_endproc
.LFE7:
	.size	_Z4idctPA8_fS0_ii, .-_Z4idctPA8_fS0_ii
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB8:
	.cfi_startproc
	stp	x29, x30, [sp, -80]!
	.cfi_def_cfa_offset 80
	.cfi_offset 29, -80
	.cfi_offset 30, -72
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	stp	x21, x22, [sp, 32]
	stp	x23, x24, [sp, 48]
	.cfi_offset 19, -64
	.cfi_offset 20, -56
	.cfi_offset 21, -48
	.cfi_offset 22, -40
	.cfi_offset 23, -32
	.cfi_offset 24, -24
	adrp	x24, .LANCHOR0
	str	x25, [sp, 64]
	.cfi_offset 25, -16
	bl	getint
	mov	w25, w0
	bl	getint
	mov	w20, w0
	cmp	w25, 0
	ble	.L119
	add	x21, x24, :lo12:.LANCHOR0
	sub	w23, w25, #1
	add	x22, x21, 32
	mov	w0, 32
	umaddl	x23, w23, w0, x22
	.p2align 3,,7
.L120:
	mov	x19, 0
	cmp	w20, 0
	ble	.L122
	.p2align 3,,7
.L121:
	bl	getfloat
	str	s0, [x21, x19, lsl 2]
	add	x19, x19, 1
	cmp	w20, w19
	bgt	.L121
.L122:
	mov	x21, x22
	cmp	x22, x23
	beq	.L119
	add	x22, x22, 32
	b	.L120
	.p2align 2,,3
.L119:
	mov	w3, w20
	add	x19, x24, :lo12:.LANCHOR0
	add	x21, x19, 256
	mov	x1, x19
	mov	x0, x21
	mov	w2, w25
	bl	_Z3dctPA8_fS0_ii
	add	x19, x19, 512
	mov	w2, w20
	mov	w1, w25
	mov	x0, x21
	bl	_Z9write_matPA8_fii
	mov	w3, w20
	mov	x1, x21
	mov	x0, x19
	mov	w2, w25
	bl	_Z4idctPA8_fS0_ii
	mov	w2, w20
	mov	w1, w25
	mov	x0, x19
	bl	_Z9write_matPA8_fii
	mov	w0, 0
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldr	x25, [sp, 64]
	ldp	x29, x30, [sp], 80
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 25
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE8:
	.size	main, .-main
	.global	test_idct
	.global	test_dct
	.global	test_block
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	test_block, %object
	.size	test_block, 256
test_block:
	.zero	256
	.type	test_dct, %object
	.size	test_dct, 256
test_dct:
	.zero	256
	.type	test_idct, %object
	.size	test_idct, 256
test_idct:
	.zero	256
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
