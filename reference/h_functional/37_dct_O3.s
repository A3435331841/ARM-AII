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
	fmov	s2, w0
	mov	w0, 4059
	fadd	s0, s0, s2
	movk	w0, 0x40c9, lsl 16
	fmov	s1, w0
	fcmpe	s0, s1
	bgt	.L55
	mov	w0, 4059
	movk	w0, 0xc0c9, lsl 16
	fmov	s1, w0
	fcmpe	s0, s1
	bmi	.L55
.L56:
	mov	w0, 4059
	movk	w0, 0x4049, lsl 16
	fmov	s1, w0
	fcmpe	s0, s1
	bgt	.L74
.L58:
	mov	w0, 4059
	movk	w0, 0xc049, lsl 16
	fmov	s1, w0
	fcmpe	s0, s1
	bmi	.L75
.L60:
	fcmpe	s0, #0.0
	fneg	s1, s0
	mov	w0, 14269
	movk	w0, 0x3586, lsl 16
	fmov	s2, w0
	fcsel	s1, s0, s1, gt
	fcmpe	s1, s2
	bls	.L77
	fmov	s3, 3.0e+0
	fdiv	s0, s0, s3
	fcmpe	s0, #0.0
	fneg	s1, s0
	fcsel	s1, s0, s1, gt
	fcmpe	s1, s2
	bls	.L78
	fdiv	s0, s0, s3
	fcmpe	s0, #0.0
	fneg	s1, s0
	fcsel	s1, s0, s1, gt
	fcmpe	s1, s2
	bls	.L79
	fdiv	s0, s0, s3
	fcmpe	s0, #0.0
	fneg	s1, s0
	fcsel	s1, s0, s1, gt
	fcmpe	s1, s2
	bls	.L80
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
.L77:
	ret
	.p2align 2,,3
.L55:
	mov	w0, 4059
	movk	w0, 0x40c9, lsl 16
	fmov	s2, w0
	fdiv	s1, s0, s2
	fcvtzs	s1, s1
	scvtf	s1, s1
	fmsub	s0, s1, s2, s0
	b	.L56
	.p2align 2,,3
.L75:
	mov	w0, 4059
	movk	w0, 0x40c9, lsl 16
	fmov	s1, w0
	fadd	s0, s0, s1
	b	.L60
	.p2align 2,,3
.L74:
	mov	w0, 4059
	movk	w0, 0x40c9, lsl 16
	fmov	s1, w0
	fsub	s0, s0, s1
	b	.L58
	.p2align 2,,3
.L80:
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
.L79:
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
.L78:
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
	ret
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
	ble	.L115
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	sub	w1, w1, #1
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	mov	x19, x0
	add	x0, x0, 32
	mov	w20, w2
	mov	w2, 32
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -16
	.cfi_offset 22, -8
	umaddl	x21, w1, w2, x0
	.p2align 3,,7
.L87:
	ldr	s0, [x19]
	bl	putfloat
	cmp	w20, 1
	ble	.L85
	mov	w0, 32
	bl	putch
	ldr	s0, [x19, 4]
	bl	putfloat
	cmp	w20, 2
	beq	.L85
	mov	w0, 32
	bl	putch
	ldr	s0, [x19, 8]
	bl	putfloat
	cmp	w20, 3
	beq	.L85
	mov	w0, 32
	bl	putch
	ldr	s0, [x19, 12]
	bl	putfloat
	cmp	w20, 4
	beq	.L85
	mov	w0, 32
	bl	putch
	ldr	s0, [x19, 16]
	bl	putfloat
	cmp	w20, 5
	beq	.L85
	mov	w0, 32
	bl	putch
	ldr	s0, [x19, 20]
	bl	putfloat
	cmp	w20, 6
	beq	.L85
	mov	w0, 32
	bl	putch
	ldr	s0, [x19, 24]
	bl	putfloat
	cmp	w20, 7
	beq	.L85
	mov	w0, 32
	bl	putch
	ldr	s0, [x19, 28]
	bl	putfloat
	cmp	w20, 8
	beq	.L85
	mov	w0, 32
	bl	putch
	ldr	s0, [x19, 32]
	bl	putfloat
	cmp	w20, 9
	beq	.L85
	mov	x22, 9
.L86:
	mov	w0, 32
	bl	putch
	ldr	s0, [x19, x22, lsl 2]
	add	x22, x22, 1
	bl	putfloat
	cmp	w20, w22
	bgt	.L86
	.p2align 3,,7
.L85:
	add	x19, x19, 32
	mov	w0, 10
	bl	putch
	cmp	x19, x21
	bne	.L87
	ldp	x19, x20, [sp, 16]
	mov	w0, 10
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	b	putch
.L115:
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
	ble	.L198
	sxtw	x5, w3
	cmp	w5, 0
	ble	.L198
	scvtf	s21, w2
	mov	x12, x0
	mov	w0, 4059
	scvtf	s20, w5
	movk	w0, 0x4049, lsl 16
	fmov	s7, w0
	mov	x9, x1
	mov	w0, 14269
	fdiv	s21, s7, s21
	mov	w1, 4059
	mov	w8, w2
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	movk	w1, 0x40c9, lsl 16
	movk	w0, 0x3586, lsl 16
	fmov	s3, w1
	fmov	s5, w0
	mov	x11, 0
	mov	w10, 0
	mov	x29, sp
	fcvt	d21, s21
.L121:
	scvtf	d22, w10
	add	x6, x12, x11, lsl 2
	mov	x4, 0
	.p2align 3,,7
.L171:
	movi	v6.2s, #0
	scvtf	d19, w4
	mov	w1, 4059
	mov	w0, 4059
	mov	x3, x9
	movk	w1, 0x3fc9, lsl 16
	movk	w0, 0xc0c9, lsl 16
	fmov	s17, w1
	fmov	s18, w0
	mov	w7, 0
	str	s6, [x6, x4, lsl 2]
	.p2align 3,,7
.L122:
	scvtf	d4, w7
	fmov	d0, 5.0e-1
	mov	w0, 4059
	mov	x1, 0
	movk	w0, 0xc049, lsl 16
	fmov	s16, w0
	fadd	d4, d4, d0
	fmul	d4, d4, d21
	fmul	d4, d4, d22
	fcvt	s4, d4
	fadd	s4, s4, s17
	.p2align 3,,7
.L169:
	fcmpe	s4, s3
	mov	w2, w1
	ldr	s23, [x3, x1, lsl 2]
	bgt	.L123
	fcmpe	s4, s18
	bmi	.L123
	fmov	s1, s4
.L124:
	fcmpe	s1, s7
	bgt	.L190
.L126:
	fcmpe	s1, s16
	bmi	.L191
.L128:
	fcmpe	s1, #0.0
	fneg	s0, s1
	fcsel	s0, s1, s0, gt
	fcmpe	s0, s5
	bls	.L131
	fmov	s24, 3.0e+0
	fdiv	s1, s1, s24
	fcmpe	s1, #0.0
	fneg	s0, s1
	fcsel	s0, s1, s0, gt
	fcmpe	s0, s5
	bls	.L133
	fdiv	s1, s1, s24
	fcmpe	s1, #0.0
	fneg	s0, s1
	fcsel	s0, s1, s0, gt
	fcmpe	s0, s5
	bls	.L135
	fdiv	s1, s1, s24
	fcmpe	s1, #0.0
	fneg	s0, s1
	fcsel	s0, s1, s0, gt
	fcmpe	s0, s5
	bls	.L137
	fdiv	s1, s1, s24
	fcmpe	s1, #0.0
	fneg	s0, s1
	fcsel	s0, s1, s0, gt
	fcmpe	s0, s5
	bls	.L139
	fdiv	s1, s1, s24
	fcmpe	s1, #0.0
	fneg	s0, s1
	fcsel	s0, s1, s0, gt
	fcmpe	s0, s5
	bls	.L141
	fdiv	s1, s1, s24
	fcmpe	s1, #0.0
	fneg	s0, s1
	fcsel	s0, s1, s0, gt
	fcmpe	s0, s5
	bls	.L143
	fdiv	s1, s1, s24
	fcmpe	s1, #0.0
	fneg	s0, s1
	fcsel	s0, s1, s0, gt
	fcmpe	s0, s5
	bls	.L145
	fdiv	s0, s1, s24
	bl	_Z11my_sin_implf
	fmov	s1, 4.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s1, s0, s24, s1
.L145:
	fmov	s0, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s0, s1, s0
	fmul	s0, s0, s1
	fmul	s0, s0, s1
	fnmsub	s1, s1, s2, s0
.L143:
	fmov	s0, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s0, s1, s0
	fmul	s0, s0, s1
	fmul	s0, s0, s1
	fnmsub	s1, s1, s2, s0
.L141:
	fmov	s0, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s0, s1, s0
	fmul	s0, s0, s1
	fmul	s0, s0, s1
	fnmsub	s1, s1, s2, s0
.L139:
	fmov	s0, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s0, s1, s0
	fmul	s0, s0, s1
	fmul	s0, s0, s1
	fnmsub	s1, s1, s2, s0
.L137:
	fmov	s0, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s0, s1, s0
	fmul	s0, s0, s1
	fmul	s0, s0, s1
	fnmsub	s1, s1, s2, s0
.L135:
	fmov	s0, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s0, s1, s0
	fmul	s0, s0, s1
	fmul	s0, s0, s1
	fnmsub	s1, s1, s2, s0
.L133:
	fmov	s0, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s0, s1, s0
	fmul	s0, s0, s1
	fmul	s0, s0, s1
	fnmsub	s1, s1, s2, s0
.L131:
	fdiv	s0, s7, s20
	scvtf	d2, w2
	fmov	d24, 5.0e-1
	fmul	s23, s23, s1
	fadd	d1, d2, d24
	fcvt	d0, s0
	fmul	d0, d0, d1
	fmul	d0, d0, d19
	fcvt	s0, d0
	fadd	s0, s0, s17
	fcmpe	s0, s3
	bgt	.L146
	fcmpe	s0, s18
	bmi	.L146
.L147:
	fcmpe	s0, s7
	bgt	.L192
.L149:
	fcmpe	s0, s16
	bmi	.L193
.L151:
	fcmpe	s0, #0.0
	fneg	s1, s0
	fcsel	s1, s0, s1, gt
	fcmpe	s1, s5
	bls	.L154
	fmov	s24, 3.0e+0
	fdiv	s0, s0, s24
	fcmpe	s0, #0.0
	fneg	s1, s0
	fcsel	s1, s0, s1, gt
	fcmpe	s1, s5
	bls	.L156
	fdiv	s0, s0, s24
	fcmpe	s0, #0.0
	fneg	s1, s0
	fcsel	s1, s0, s1, gt
	fcmpe	s1, s5
	bls	.L158
	fdiv	s0, s0, s24
	fcmpe	s0, #0.0
	fneg	s1, s0
	fcsel	s1, s0, s1, gt
	fcmpe	s1, s5
	bls	.L160
	fdiv	s0, s0, s24
	fcmpe	s0, #0.0
	fneg	s1, s0
	fcsel	s1, s0, s1, gt
	fcmpe	s1, s5
	bls	.L162
	fdiv	s0, s0, s24
	fcmpe	s0, #0.0
	fneg	s1, s0
	fcsel	s1, s0, s1, gt
	fcmpe	s1, s5
	bls	.L164
	fdiv	s0, s0, s24
	fcmpe	s0, #0.0
	fneg	s1, s0
	fcsel	s1, s0, s1, gt
	fcmpe	s1, s5
	bls	.L166
	fdiv	s0, s0, s24
	fcmpe	s0, #0.0
	fneg	s1, s0
	fcsel	s1, s0, s1, gt
	fcmpe	s1, s5
	bls	.L168
	fdiv	s0, s0, s24
	bl	_Z11my_sin_implf
	fmov	s2, s0
	fmov	s1, 4.0e+0
	fmul	s0, s0, s1
	fmul	s0, s0, s2
	fmul	s0, s0, s2
	fnmsub	s0, s2, s24, s0
.L168:
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
.L166:
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
.L164:
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
.L162:
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
.L160:
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
.L158:
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
.L156:
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
.L154:
	fmadd	s6, s23, s0, s6
	add	x1, x1, 1
	str	s6, [x6, x4, lsl 2]
	cmp	x1, x5
	bne	.L169
	add	w0, w7, 1
	add	x3, x3, 32
	cmp	w8, w0
	beq	.L170
	mov	w7, w0
	b	.L122
	.p2align 2,,3
.L146:
	fdiv	s1, s0, s3
	fcvtzs	s1, s1
	scvtf	s1, s1
	fmsub	s0, s1, s3, s0
	b	.L147
	.p2align 2,,3
.L123:
	fdiv	s1, s4, s3
	fcvtzs	s1, s1
	scvtf	s1, s1
	fmsub	s1, s1, s3, s4
	b	.L124
	.p2align 2,,3
.L190:
	fsub	s1, s1, s3
	b	.L126
	.p2align 2,,3
.L193:
	fadd	s0, s0, s3
	b	.L151
	.p2align 2,,3
.L192:
	fsub	s0, s0, s3
	b	.L149
	.p2align 2,,3
.L191:
	fadd	s1, s1, s3
	b	.L128
	.p2align 2,,3
.L170:
	add	x4, x4, 1
	cmp	x4, x5
	bne	.L171
	add	x11, x11, 8
	add	w0, w10, 1
	cmp	w10, w7
	beq	.L118
	mov	w10, w0
	b	.L121
.L118:
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
.L198:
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
	ble	.L320
	mov	w8, w3
	cmp	w3, 0
	ble	.L320
	sub	w10, w2, #2
	mov	x12, x1
	add	x1, x1, 64
	mov	w9, w2
	mov	w2, 32
	mov	x18, x0
	mov	w0, 4059
	scvtf	d22, w9
	movk	w0, 0x40c9, lsl 16
	umaddl	x10, w10, w2, x1
	scvtf	d21, w8
	mov	w3, 4059
	fmov	s3, w0
	sxtw	x14, w8
	mov	w0, 4059
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	movk	w3, 0x4049, lsl 16
	movk	w0, 0xc049, lsl 16
	fmov	s7, w3
	mov	x15, 0
	fmov	s16, w0
	mov	w13, 0
	mov	x29, sp
.L204:
	add	x6, x18, x15, lsl 2
	mov	x5, 0
	.p2align 3,,7
.L261:
	ldr	s4, [x12]
	fmov	s0, 2.5e-1
	mov	w11, w5
	fmul	s4, s4, s0
	str	s4, [x6, x5, lsl 2]
	cmp	w9, 1
	beq	.L205
	add	x4, x12, 32
	fmov	d1, 5.0e-1
	mov	x0, x4
	.p2align 3,,7
.L206:
	ldr	s0, [x0], 32
	fcvt	d4, s4
	fcvt	d0, s0
	fmadd	d4, d0, d1, d4
	fcvt	s4, d4
	str	s4, [x6, x5, lsl 2]
	cmp	x10, x0
	bne	.L206
	cmp	w8, 1
	beq	.L263
.L262:
	ldr	s1, [x12, 4]
	fmov	d0, 5.0e-1
	fcvt	d4, s4
	fcvt	d1, s1
	fmadd	d4, d1, d0, d4
	fcvt	s4, d4
	str	s4, [x6, x5, lsl 2]
	cmp	w8, 2
	beq	.L208
	ldr	s1, [x12, 8]
	fcvt	d4, s4
	fcvt	d1, s1
	fmadd	d4, d1, d0, d4
	fcvt	s4, d4
	str	s4, [x6, x5, lsl 2]
	cmp	w8, 3
	beq	.L208
	ldr	s1, [x12, 12]
	fcvt	d4, s4
	fcvt	d1, s1
	fmadd	d4, d1, d0, d4
	fcvt	s4, d4
	str	s4, [x6, x5, lsl 2]
	cmp	w8, 4
	beq	.L208
	ldr	s1, [x12, 16]
	fcvt	d4, s4
	fcvt	d1, s1
	fmadd	d4, d1, d0, d4
	fcvt	s4, d4
	str	s4, [x6, x5, lsl 2]
	cmp	w8, 5
	beq	.L208
	ldr	s1, [x12, 20]
	fcvt	d4, s4
	fcvt	d1, s1
	fmadd	d4, d1, d0, d4
	fcvt	s4, d4
	str	s4, [x6, x5, lsl 2]
	cmp	w8, 6
	beq	.L208
	ldr	s1, [x12, 24]
	fcvt	d4, s4
	fcvt	d1, s1
	fmadd	d4, d1, d0, d4
	fcvt	s4, d4
	str	s4, [x6, x5, lsl 2]
	cmp	w8, 7
	beq	.L208
	ldr	s1, [x12, 28]
	fcvt	d4, s4
	fcvt	d1, s1
	fmadd	d4, d1, d0, d4
	fcvt	s4, d4
	str	s4, [x6, x5, lsl 2]
	cmp	w8, 8
	beq	.L208
	ldr	s1, [x12, 32]
	fcvt	d4, s4
	fcvt	d1, s1
	fmadd	d4, d1, d0, d4
	fcvt	s4, d4
	str	s4, [x6, x5, lsl 2]
	cmp	w8, 9
	beq	.L208
	mov	x0, 9
.L209:
	ldr	s1, [x12, x0, lsl 2]
	fcvt	d4, s4
	add	x0, x0, 1
	fcvt	d1, s1
	fmadd	d4, d1, d0, d4
	fcvt	s4, d4
	str	s4, [x6, x5, lsl 2]
	cmp	w8, w0
	bgt	.L209
.L208:
	cmp	w9, 1
	beq	.L210
	add	x4, x12, 32
.L263:
	mov	w1, 4059
	mov	w0, 4059
	movk	w1, 0x3fc9, lsl 16
	movk	w0, 0xc0c9, lsl 16
	fmov	s17, w1
	fmov	s20, w0
	mov	w7, 1
	.p2align 3,,7
.L211:
	cmp	w8, 1
	beq	.L260
	scvtf	s5, w9
	scvtf	d1, w13
	fmov	d2, 5.0e-1
	scvtf	d0, w7
	sub	w3, w8, #2
	scvtf	s19, w8
	scvtf	d18, w11
	mov	w0, 14269
	fdiv	s5, s7, s5
	fadd	d1, d1, d2
	add	x3, x3, 2
	movk	w0, 0x3586, lsl 16
	mov	x1, 1
	fmov	s6, w0
	fcvt	d5, s5
	fmul	d5, d5, d1
	fmul	d5, d5, d0
	fcvt	s5, d5
	fadd	s5, s5, s17
	.p2align 3,,7
.L258:
	fcmpe	s5, s3
	mov	w2, w1
	ldr	s23, [x4, x1, lsl 2]
	bgt	.L212
	fcmpe	s5, s20
	bmi	.L212
	fmov	s1, s5
.L213:
	fcmpe	s1, s7
	bgt	.L281
.L215:
	fcmpe	s1, s16
	bmi	.L282
.L217:
	fcmpe	s1, #0.0
	fneg	s0, s1
	fcsel	s0, s1, s0, gt
	fcmpe	s0, s6
	bls	.L220
	fmov	s24, 3.0e+0
	fdiv	s1, s1, s24
	fcmpe	s1, #0.0
	fneg	s0, s1
	fcsel	s0, s1, s0, gt
	fcmpe	s0, s6
	bls	.L222
	fdiv	s1, s1, s24
	fcmpe	s1, #0.0
	fneg	s0, s1
	fcsel	s0, s1, s0, gt
	fcmpe	s0, s6
	bls	.L224
	fdiv	s1, s1, s24
	fcmpe	s1, #0.0
	fneg	s0, s1
	fcsel	s0, s1, s0, gt
	fcmpe	s0, s6
	bls	.L226
	fdiv	s1, s1, s24
	fcmpe	s1, #0.0
	fneg	s0, s1
	fcsel	s0, s1, s0, gt
	fcmpe	s0, s6
	bls	.L228
	fdiv	s1, s1, s24
	fcmpe	s1, #0.0
	fneg	s0, s1
	fcsel	s0, s1, s0, gt
	fcmpe	s0, s6
	bls	.L230
	fdiv	s1, s1, s24
	fcmpe	s1, #0.0
	fneg	s0, s1
	fcsel	s0, s1, s0, gt
	fcmpe	s0, s6
	bls	.L232
	fdiv	s1, s1, s24
	fcmpe	s1, #0.0
	fneg	s0, s1
	fcsel	s0, s1, s0, gt
	fcmpe	s0, s6
	bls	.L234
	fdiv	s0, s1, s24
	bl	_Z11my_sin_implf
	fmov	s1, 4.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s1, s0, s24, s1
.L234:
	fmov	s0, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s0, s1, s0
	fmul	s0, s0, s1
	fmul	s0, s0, s1
	fnmsub	s1, s1, s2, s0
.L232:
	fmov	s0, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s0, s1, s0
	fmul	s0, s0, s1
	fmul	s0, s0, s1
	fnmsub	s1, s1, s2, s0
.L230:
	fmov	s0, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s0, s1, s0
	fmul	s0, s0, s1
	fmul	s0, s0, s1
	fnmsub	s1, s1, s2, s0
.L228:
	fmov	s0, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s0, s1, s0
	fmul	s0, s0, s1
	fmul	s0, s0, s1
	fnmsub	s1, s1, s2, s0
.L226:
	fmov	s0, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s0, s1, s0
	fmul	s0, s0, s1
	fmul	s0, s0, s1
	fnmsub	s1, s1, s2, s0
.L224:
	fmov	s0, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s0, s1, s0
	fmul	s0, s0, s1
	fmul	s0, s0, s1
	fnmsub	s1, s1, s2, s0
.L222:
	fmov	s0, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s0, s1, s0
	fmul	s0, s0, s1
	fmul	s0, s0, s1
	fnmsub	s1, s1, s2, s0
.L220:
	fdiv	s0, s7, s19
	fmov	d2, 5.0e-1
	fmul	s23, s23, s1
	scvtf	d24, w2
	fadd	d1, d18, d2
	fcvt	d0, s0
	fmul	d0, d0, d1
	fmul	d0, d0, d24
	fcvt	s0, d0
	fadd	s0, s0, s17
	fcmpe	s0, s3
	bgt	.L235
	fcmpe	s0, s20
	bmi	.L235
.L236:
	fcmpe	s0, s7
	bgt	.L283
.L238:
	fcmpe	s0, s16
	bmi	.L284
.L240:
	fcmpe	s0, #0.0
	fneg	s1, s0
	fcsel	s1, s0, s1, gt
	fcmpe	s1, s6
	bls	.L243
	fmov	s24, 3.0e+0
	fdiv	s0, s0, s24
	fcmpe	s0, #0.0
	fneg	s1, s0
	fcsel	s1, s0, s1, gt
	fcmpe	s1, s6
	bls	.L245
	fdiv	s0, s0, s24
	fcmpe	s0, #0.0
	fneg	s1, s0
	fcsel	s1, s0, s1, gt
	fcmpe	s1, s6
	bls	.L247
	fdiv	s0, s0, s24
	fcmpe	s0, #0.0
	fneg	s1, s0
	fcsel	s1, s0, s1, gt
	fcmpe	s1, s6
	bls	.L249
	fdiv	s0, s0, s24
	fcmpe	s0, #0.0
	fneg	s1, s0
	fcsel	s1, s0, s1, gt
	fcmpe	s1, s6
	bls	.L251
	fdiv	s0, s0, s24
	fcmpe	s0, #0.0
	fneg	s1, s0
	fcsel	s1, s0, s1, gt
	fcmpe	s1, s6
	bls	.L253
	fdiv	s0, s0, s24
	fcmpe	s0, #0.0
	fneg	s1, s0
	fcsel	s1, s0, s1, gt
	fcmpe	s1, s6
	bls	.L255
	fdiv	s0, s0, s24
	fcmpe	s0, #0.0
	fneg	s1, s0
	fcsel	s1, s0, s1, gt
	fcmpe	s1, s6
	bls	.L257
	fdiv	s0, s0, s24
	bl	_Z11my_sin_implf
	fmov	s2, s0
	fmov	s1, 4.0e+0
	fmul	s0, s0, s1
	fmul	s0, s0, s2
	fmul	s0, s0, s2
	fnmsub	s0, s2, s24, s0
.L257:
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
.L255:
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
.L253:
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
.L251:
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
.L249:
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
.L247:
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
.L245:
	fmov	s1, 4.0e+0
	fmov	s2, 3.0e+0
	fmul	s1, s0, s1
	fmul	s1, s1, s0
	fmul	s1, s1, s0
	fnmsub	s0, s0, s2, s1
.L243:
	fmadd	s4, s23, s0, s4
	add	x1, x1, 1
	str	s4, [x6, x5, lsl 2]
	cmp	x1, x3
	bne	.L258
.L260:
	add	w7, w7, 1
	add	x4, x4, 32
	cmp	w9, w7
	bne	.L211
.L210:
	fcvt	d4, s4
	fadd	d4, d4, d4
	fdiv	d0, d4, d22
	fadd	d0, d0, d0
	fdiv	d0, d0, d21
	fcvt	s0, d0
	str	s0, [x6, x5, lsl 2]
	add	x5, x5, 1
	cmp	x14, x5
	bne	.L261
	add	w13, w13, 1
	add	x15, x15, 8
	cmp	w9, w13
	bne	.L204
	ldp	x29, x30, [sp], 16
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L212:
	.cfi_restore_state
	fdiv	s1, s5, s3
	fcvtzs	s1, s1
	scvtf	s1, s1
	fmsub	s1, s1, s3, s5
	b	.L213
	.p2align 2,,3
.L235:
	fdiv	s1, s0, s3
	fcvtzs	s1, s1
	scvtf	s1, s1
	fmsub	s0, s1, s3, s0
	b	.L236
	.p2align 2,,3
.L283:
	fsub	s0, s0, s3
	b	.L238
	.p2align 2,,3
.L284:
	fadd	s0, s0, s3
	b	.L240
	.p2align 2,,3
.L282:
	fadd	s1, s1, s3
	b	.L217
	.p2align 2,,3
.L281:
	fsub	s1, s1, s3
	b	.L215
.L205:
	cmp	w8, 1
	bne	.L262
	b	.L210
.L320:
	.cfi_def_cfa_offset 0
	.cfi_restore 29
	.cfi_restore 30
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
	mov	w21, w0
	cmp	w25, 0
	ble	.L324
	cmp	w0, 0
	ble	.L324
	add	x20, x24, :lo12:.LANCHOR0
	sub	w23, w25, #1
	add	x22, x20, 32
	mov	w0, 32
	umaddl	x23, w23, w0, x22
	.p2align 3,,7
.L325:
	mov	x19, 0
	.p2align 3,,7
.L326:
	bl	getfloat
	str	s0, [x20, x19, lsl 2]
	add	x19, x19, 1
	cmp	w21, w19
	bgt	.L326
	mov	x20, x22
	cmp	x22, x23
	beq	.L324
	add	x22, x22, 32
	b	.L325
	.p2align 2,,3
.L324:
	mov	w3, w21
	add	x19, x24, :lo12:.LANCHOR0
	add	x20, x19, 256
	mov	x1, x19
	mov	x0, x20
	mov	w2, w25
	bl	_Z3dctPA8_fS0_ii
	add	x19, x19, 512
	mov	w2, w21
	mov	w1, w25
	mov	x0, x20
	bl	_Z9write_matPA8_fii
	mov	w3, w21
	mov	x1, x20
	mov	x0, x19
	mov	w2, w25
	bl	_Z4idctPA8_fS0_ii
	mov	w2, w21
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
	.align	4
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
