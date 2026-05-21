	.arch armv8-a
	.file	"37_dct.cpp"
	.text
	.section	.rodata
	.align	2
	.type	_ZL9MAX_DIM_X, %object
	.size	_ZL9MAX_DIM_X, 4
_ZL9MAX_DIM_X:
	.word	8
	.align	2
	.type	_ZL9MAX_DIM_Y, %object
	.size	_ZL9MAX_DIM_Y, 4
_ZL9MAX_DIM_Y:
	.word	8
	.global	test_block
	.bss
	.align	3
	.type	test_block, %object
	.size	test_block, 256
test_block:
	.zero	256
	.global	test_dct
	.align	3
	.type	test_dct, %object
	.size	test_dct, 256
test_dct:
	.zero	256
	.global	test_idct
	.align	3
	.type	test_idct, %object
	.size	test_idct, 256
test_idct:
	.zero	256
	.section	.rodata
	.align	2
	.type	_ZL2PI, %object
	.size	_ZL2PI, 4
_ZL2PI:
	.word	1078530011
	.align	2
	.type	_ZL6TWO_PI, %object
	.size	_ZL6TWO_PI, 4
_ZL6TWO_PI:
	.word	1086918619
	.align	2
	.type	_ZL7EPSILON, %object
	.size	_ZL7EPSILON, 4
_ZL7EPSILON:
	.word	897988541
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
	.global	_Z1pf
	.type	_Z1pf, %function
_Z1pf:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	s0, [sp, 12]
	ldr	s1, [sp, 12]
	fmov	s0, 3.0e+0
	fmul	s1, s1, s0
	ldr	s2, [sp, 12]
	fmov	s0, 4.0e+0
	fmul	s2, s2, s0
	ldr	s0, [sp, 12]
	fmul	s2, s2, s0
	ldr	s0, [sp, 12]
	fmul	s0, s2, s0
	fsub	s0, s1, s0
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z1pf, .-_Z1pf
	.align	2
	.global	_Z11my_sin_implf
	.type	_Z11my_sin_implf, %function
_Z11my_sin_implf:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	s0, [sp, 28]
	ldr	s0, [sp, 28]
	bl	_Z7my_fabsf
	mov	w0, 14269
	movk	w0, 0x3586, lsl 16
	fmov	s1, w0
	fcmpe	s0, s1
	cset	w0, ls
	and	w0, w0, 255
	cmp	w0, 0
	beq	.L10
	ldr	s0, [sp, 28]
	b	.L11
.L10:
	fmov	s0, 3.0e+0
	ldr	s1, [sp, 28]
	fdiv	s0, s1, s0
	bl	_Z11my_sin_implf
	bl	_Z1pf
	nop
.L11:
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z11my_sin_implf, .-_Z11my_sin_implf
	.align	2
	.global	_Z6my_sinf
	.type	_Z6my_sinf, %function
_Z6my_sinf:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	s0, [sp, 28]
	ldr	s0, [sp, 28]
	mov	w0, 4059
	movk	w0, 0x40c9, lsl 16
	fmov	s1, w0
	fcmpe	s0, s1
	bgt	.L13
	ldr	s0, [sp, 28]
	mov	w0, 4059
	movk	w0, 0xc0c9, lsl 16
	fmov	s1, w0
	fcmpe	s0, s1
	bmi	.L13
	b	.L14
.L13:
	mov	w0, 4059
	movk	w0, 0x40c9, lsl 16
	fmov	s1, w0
	ldr	s0, [sp, 28]
	fdiv	s0, s0, s1
	fcvtzs	s0, s0
	str	s0, [sp, 44]
	ldr	s0, [sp, 44]
	scvtf	s0, s0
	mov	w0, 4059
	movk	w0, 0x40c9, lsl 16
	fmov	s1, w0
	fmul	s0, s0, s1
	ldr	s1, [sp, 28]
	fsub	s0, s1, s0
	str	s0, [sp, 28]
.L14:
	ldr	s0, [sp, 28]
	mov	w0, 4059
	movk	w0, 0x4049, lsl 16
	fmov	s1, w0
	fcmpe	s0, s1
	bgt	.L21
	b	.L16
.L21:
	ldr	s0, [sp, 28]
	mov	w0, 4059
	movk	w0, 0x40c9, lsl 16
	fmov	s1, w0
	fsub	s0, s0, s1
	str	s0, [sp, 28]
.L16:
	ldr	s0, [sp, 28]
	mov	w0, 4059
	movk	w0, 0xc049, lsl 16
	fmov	s1, w0
	fcmpe	s0, s1
	bmi	.L22
	b	.L18
.L22:
	ldr	s0, [sp, 28]
	mov	w0, 4059
	movk	w0, 0x40c9, lsl 16
	fmov	s1, w0
	fadd	s0, s0, s1
	str	s0, [sp, 28]
.L18:
	ldr	s0, [sp, 28]
	bl	_Z11my_sin_implf
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	_Z6my_sinf, .-_Z6my_sinf
	.align	2
	.global	_Z6my_cosf
	.type	_Z6my_cosf, %function
_Z6my_cosf:
.LFB4:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	s0, [sp, 28]
	ldr	s0, [sp, 28]
	mov	w0, 4059
	movk	w0, 0x3fc9, lsl 16
	fmov	s1, w0
	fadd	s0, s0, s1
	bl	_Z6my_sinf
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE4:
	.size	_Z6my_cosf, .-_Z6my_cosf
	.align	2
	.global	_Z9write_matPA8_fii
	.type	_Z9write_matPA8_fii, %function
_Z9write_matPA8_fii:
.LFB5:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	x0, [sp, 24]
	str	w1, [sp, 20]
	str	w2, [sp, 16]
	str	wzr, [sp, 40]
	b	.L26
.L29:
	ldrsw	x0, [sp, 40]
	lsl	x0, x0, 5
	ldr	x1, [sp, 24]
	add	x0, x1, x0
	ldr	s0, [x0]
	bl	putfloat
	mov	w0, 1
	str	w0, [sp, 44]
	b	.L27
.L28:
	mov	w0, 32
	bl	putch
	ldrsw	x0, [sp, 40]
	lsl	x0, x0, 5
	ldr	x1, [sp, 24]
	add	x0, x1, x0
	ldrsw	x1, [sp, 44]
	ldr	s0, [x0, x1, lsl 2]
	bl	putfloat
	ldr	w0, [sp, 44]
	add	w0, w0, 1
	str	w0, [sp, 44]
.L27:
	ldr	w1, [sp, 44]
	ldr	w0, [sp, 16]
	cmp	w1, w0
	blt	.L28
	mov	w0, 10
	bl	putch
	ldr	w0, [sp, 40]
	add	w0, w0, 1
	str	w0, [sp, 40]
.L26:
	ldr	w1, [sp, 40]
	ldr	w0, [sp, 20]
	cmp	w1, w0
	blt	.L29
	mov	w0, 10
	bl	putch
	nop
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE5:
	.size	_Z9write_matPA8_fii, .-_Z9write_matPA8_fii
	.align	2
	.global	_Z3dctPA8_fS0_ii
	.type	_Z3dctPA8_fS0_ii, %function
_Z3dctPA8_fS0_ii:
.LFB6:
	.cfi_startproc
	stp	x29, x30, [sp, -80]!
	.cfi_def_cfa_offset 80
	.cfi_offset 29, -80
	.cfi_offset 30, -72
	mov	x29, sp
	stp	d8, d9, [sp, 16]
	.cfi_offset 72, -64
	.cfi_offset 73, -56
	str	x0, [sp, 56]
	str	x1, [sp, 48]
	str	w2, [sp, 44]
	str	w3, [sp, 40]
	str	wzr, [sp, 64]
	b	.L31
.L38:
	str	wzr, [sp, 68]
	b	.L32
.L37:
	ldrsw	x0, [sp, 64]
	lsl	x0, x0, 5
	ldr	x1, [sp, 56]
	add	x0, x1, x0
	ldrsw	x1, [sp, 68]
	str	wzr, [x0, x1, lsl 2]
	str	wzr, [sp, 72]
	b	.L33
.L36:
	str	wzr, [sp, 76]
	b	.L34
.L35:
	ldrsw	x0, [sp, 64]
	lsl	x0, x0, 5
	ldr	x1, [sp, 56]
	add	x0, x1, x0
	ldrsw	x1, [sp, 68]
	ldr	s8, [x0, x1, lsl 2]
	ldrsw	x0, [sp, 72]
	lsl	x0, x0, 5
	ldr	x1, [sp, 48]
	add	x0, x1, x0
	ldrsw	x1, [sp, 76]
	ldr	s9, [x0, x1, lsl 2]
	ldr	s0, [sp, 44]
	scvtf	s0, s0
	mov	w0, 4059
	movk	w0, 0x4049, lsl 16
	fmov	s1, w0
	fdiv	s0, s1, s0
	fcvt	d1, s0
	ldr	w0, [sp, 72]
	scvtf	d2, w0
	fmov	d0, 5.0e-1
	fadd	d0, d2, d0
	fmul	d1, d1, d0
	ldr	w0, [sp, 64]
	scvtf	d0, w0
	fmul	d0, d1, d0
	fcvt	s0, d0
	bl	_Z6my_cosf
	fmul	s9, s9, s0
	ldr	s0, [sp, 40]
	scvtf	s0, s0
	mov	w0, 4059
	movk	w0, 0x4049, lsl 16
	fmov	s1, w0
	fdiv	s0, s1, s0
	fcvt	d1, s0
	ldr	w0, [sp, 76]
	scvtf	d2, w0
	fmov	d0, 5.0e-1
	fadd	d0, d2, d0
	fmul	d1, d1, d0
	ldr	w0, [sp, 68]
	scvtf	d0, w0
	fmul	d0, d1, d0
	fcvt	s0, d0
	bl	_Z6my_cosf
	fmul	s0, s9, s0
	ldrsw	x0, [sp, 64]
	lsl	x0, x0, 5
	ldr	x1, [sp, 56]
	add	x0, x1, x0
	fadd	s0, s8, s0
	ldrsw	x1, [sp, 68]
	str	s0, [x0, x1, lsl 2]
	ldr	w0, [sp, 76]
	add	w0, w0, 1
	str	w0, [sp, 76]
.L34:
	ldr	w1, [sp, 76]
	ldr	w0, [sp, 40]
	cmp	w1, w0
	blt	.L35
	ldr	w0, [sp, 72]
	add	w0, w0, 1
	str	w0, [sp, 72]
.L33:
	ldr	w1, [sp, 72]
	ldr	w0, [sp, 44]
	cmp	w1, w0
	blt	.L36
	ldr	w0, [sp, 68]
	add	w0, w0, 1
	str	w0, [sp, 68]
.L32:
	ldr	w1, [sp, 68]
	ldr	w0, [sp, 40]
	cmp	w1, w0
	blt	.L37
	ldr	w0, [sp, 64]
	add	w0, w0, 1
	str	w0, [sp, 64]
.L31:
	ldr	w1, [sp, 64]
	ldr	w0, [sp, 44]
	cmp	w1, w0
	blt	.L38
	nop
	nop
	ldp	d8, d9, [sp, 16]
	ldp	x29, x30, [sp], 80
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 72
	.cfi_restore 73
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE6:
	.size	_Z3dctPA8_fS0_ii, .-_Z3dctPA8_fS0_ii
	.align	2
	.global	_Z4idctPA8_fS0_ii
	.type	_Z4idctPA8_fS0_ii, %function
_Z4idctPA8_fS0_ii:
.LFB7:
	.cfi_startproc
	stp	x29, x30, [sp, -80]!
	.cfi_def_cfa_offset 80
	.cfi_offset 29, -80
	.cfi_offset 30, -72
	mov	x29, sp
	stp	d8, d9, [sp, 16]
	.cfi_offset 72, -64
	.cfi_offset 73, -56
	str	x0, [sp, 56]
	str	x1, [sp, 48]
	str	w2, [sp, 44]
	str	w3, [sp, 40]
	str	wzr, [sp, 64]
	b	.L40
.L51:
	str	wzr, [sp, 68]
	b	.L41
.L50:
	ldr	x0, [sp, 48]
	ldr	s1, [x0]
	ldrsw	x0, [sp, 64]
	lsl	x0, x0, 5
	ldr	x1, [sp, 56]
	add	x0, x1, x0
	fmov	s0, 2.5e-1
	fmul	s0, s1, s0
	ldrsw	x1, [sp, 68]
	str	s0, [x0, x1, lsl 2]
	mov	w0, 1
	str	w0, [sp, 72]
	b	.L42
.L43:
	ldrsw	x0, [sp, 64]
	lsl	x0, x0, 5
	ldr	x1, [sp, 56]
	add	x0, x1, x0
	ldrsw	x1, [sp, 68]
	ldr	s0, [x0, x1, lsl 2]
	fcvt	d1, s0
	ldrsw	x0, [sp, 72]
	lsl	x0, x0, 5
	ldr	x1, [sp, 48]
	add	x0, x1, x0
	ldr	s0, [x0]
	fcvt	d2, s0
	fmov	d0, 5.0e-1
	fmul	d0, d2, d0
	fadd	d0, d1, d0
	ldrsw	x0, [sp, 64]
	lsl	x0, x0, 5
	ldr	x1, [sp, 56]
	add	x0, x1, x0
	fcvt	s0, d0
	ldrsw	x1, [sp, 68]
	str	s0, [x0, x1, lsl 2]
	ldr	w0, [sp, 72]
	add	w0, w0, 1
	str	w0, [sp, 72]
.L42:
	ldr	w1, [sp, 72]
	ldr	w0, [sp, 44]
	cmp	w1, w0
	blt	.L43
	mov	w0, 1
	str	w0, [sp, 76]
	b	.L44
.L45:
	ldrsw	x0, [sp, 64]
	lsl	x0, x0, 5
	ldr	x1, [sp, 56]
	add	x0, x1, x0
	ldrsw	x1, [sp, 68]
	ldr	s0, [x0, x1, lsl 2]
	fcvt	d1, s0
	ldr	x0, [sp, 48]
	ldrsw	x1, [sp, 76]
	ldr	s0, [x0, x1, lsl 2]
	fcvt	d2, s0
	fmov	d0, 5.0e-1
	fmul	d0, d2, d0
	fadd	d0, d1, d0
	ldrsw	x0, [sp, 64]
	lsl	x0, x0, 5
	ldr	x1, [sp, 56]
	add	x0, x1, x0
	fcvt	s0, d0
	ldrsw	x1, [sp, 68]
	str	s0, [x0, x1, lsl 2]
	ldr	w0, [sp, 76]
	add	w0, w0, 1
	str	w0, [sp, 76]
.L44:
	ldr	w1, [sp, 76]
	ldr	w0, [sp, 40]
	cmp	w1, w0
	blt	.L45
	mov	w0, 1
	str	w0, [sp, 72]
	b	.L46
.L49:
	mov	w0, 1
	str	w0, [sp, 76]
	b	.L47
.L48:
	ldrsw	x0, [sp, 64]
	lsl	x0, x0, 5
	ldr	x1, [sp, 56]
	add	x0, x1, x0
	ldrsw	x1, [sp, 68]
	ldr	s8, [x0, x1, lsl 2]
	ldrsw	x0, [sp, 72]
	lsl	x0, x0, 5
	ldr	x1, [sp, 48]
	add	x0, x1, x0
	ldrsw	x1, [sp, 76]
	ldr	s9, [x0, x1, lsl 2]
	ldr	s0, [sp, 44]
	scvtf	s0, s0
	mov	w0, 4059
	movk	w0, 0x4049, lsl 16
	fmov	s1, w0
	fdiv	s0, s1, s0
	fcvt	d1, s0
	ldr	w0, [sp, 64]
	scvtf	d2, w0
	fmov	d0, 5.0e-1
	fadd	d0, d2, d0
	fmul	d1, d1, d0
	ldr	w0, [sp, 72]
	scvtf	d0, w0
	fmul	d0, d1, d0
	fcvt	s0, d0
	bl	_Z6my_cosf
	fmul	s9, s9, s0
	ldr	s0, [sp, 40]
	scvtf	s0, s0
	mov	w0, 4059
	movk	w0, 0x4049, lsl 16
	fmov	s1, w0
	fdiv	s0, s1, s0
	fcvt	d1, s0
	ldr	w0, [sp, 68]
	scvtf	d2, w0
	fmov	d0, 5.0e-1
	fadd	d0, d2, d0
	fmul	d1, d1, d0
	ldr	w0, [sp, 76]
	scvtf	d0, w0
	fmul	d0, d1, d0
	fcvt	s0, d0
	bl	_Z6my_cosf
	fmul	s0, s9, s0
	ldrsw	x0, [sp, 64]
	lsl	x0, x0, 5
	ldr	x1, [sp, 56]
	add	x0, x1, x0
	fadd	s0, s8, s0
	ldrsw	x1, [sp, 68]
	str	s0, [x0, x1, lsl 2]
	ldr	w0, [sp, 76]
	add	w0, w0, 1
	str	w0, [sp, 76]
.L47:
	ldr	w1, [sp, 76]
	ldr	w0, [sp, 40]
	cmp	w1, w0
	blt	.L48
	ldr	w0, [sp, 72]
	add	w0, w0, 1
	str	w0, [sp, 72]
.L46:
	ldr	w1, [sp, 72]
	ldr	w0, [sp, 44]
	cmp	w1, w0
	blt	.L49
	ldrsw	x0, [sp, 64]
	lsl	x0, x0, 5
	ldr	x1, [sp, 56]
	add	x0, x1, x0
	ldrsw	x1, [sp, 68]
	ldr	s0, [x0, x1, lsl 2]
	fcvt	d0, s0
	fadd	d1, d0, d0
	ldr	w0, [sp, 44]
	scvtf	d0, w0
	fdiv	d0, d1, d0
	fadd	d1, d0, d0
	ldr	w0, [sp, 40]
	scvtf	d0, w0
	fdiv	d0, d1, d0
	ldrsw	x0, [sp, 64]
	lsl	x0, x0, 5
	ldr	x1, [sp, 56]
	add	x0, x1, x0
	fcvt	s0, d0
	ldrsw	x1, [sp, 68]
	str	s0, [x0, x1, lsl 2]
	ldr	w0, [sp, 68]
	add	w0, w0, 1
	str	w0, [sp, 68]
.L41:
	ldr	w1, [sp, 68]
	ldr	w0, [sp, 40]
	cmp	w1, w0
	blt	.L50
	ldr	w0, [sp, 64]
	add	w0, w0, 1
	str	w0, [sp, 64]
.L40:
	ldr	w1, [sp, 64]
	ldr	w0, [sp, 44]
	cmp	w1, w0
	blt	.L51
	nop
	nop
	ldp	d8, d9, [sp, 16]
	ldp	x29, x30, [sp], 80
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 72
	.cfi_restore 73
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE7:
	.size	_Z4idctPA8_fS0_ii, .-_Z4idctPA8_fS0_ii
	.align	2
	.global	main
	.type	main, %function
main:
.LFB8:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	bl	getint
	str	w0, [sp, 24]
	bl	getint
	str	w0, [sp, 28]
	str	wzr, [sp, 16]
	b	.L53
.L56:
	str	wzr, [sp, 20]
	b	.L54
.L55:
	bl	getfloat
	adrp	x0, test_block
	add	x0, x0, :lo12:test_block
	ldrsw	x1, [sp, 20]
	ldrsw	x2, [sp, 16]
	lsl	x2, x2, 3
	add	x1, x2, x1
	str	s0, [x0, x1, lsl 2]
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	str	w0, [sp, 20]
.L54:
	ldr	w1, [sp, 20]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	blt	.L55
	ldr	w0, [sp, 16]
	add	w0, w0, 1
	str	w0, [sp, 16]
.L53:
	ldr	w1, [sp, 16]
	ldr	w0, [sp, 24]
	cmp	w1, w0
	blt	.L56
	ldr	w3, [sp, 28]
	ldr	w2, [sp, 24]
	adrp	x0, test_block
	add	x1, x0, :lo12:test_block
	adrp	x0, test_dct
	add	x0, x0, :lo12:test_dct
	bl	_Z3dctPA8_fS0_ii
	ldr	w2, [sp, 28]
	ldr	w1, [sp, 24]
	adrp	x0, test_dct
	add	x0, x0, :lo12:test_dct
	bl	_Z9write_matPA8_fii
	ldr	w3, [sp, 28]
	ldr	w2, [sp, 24]
	adrp	x0, test_dct
	add	x1, x0, :lo12:test_dct
	adrp	x0, test_idct
	add	x0, x0, :lo12:test_idct
	bl	_Z4idctPA8_fS0_ii
	ldr	w2, [sp, 28]
	ldr	w1, [sp, 24]
	adrp	x0, test_idct
	add	x0, x0, :lo12:test_idct
	bl	_Z9write_matPA8_fii
	mov	w0, 0
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE8:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
