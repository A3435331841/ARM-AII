	.arch armv8-a
	.file	"36_rotate.cpp"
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
	.global	_Z10read_imagev
	.type	_Z10read_imagev, %function
_Z10read_imagev:
.LFB5:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp
	bl	getch
	cmp	w0, 80
	bne	.L56
	bl	getch
	cmp	w0, 50
	bne	.L56
	stp	x19, x20, [sp, 16]
	.cfi_offset 20, -40
	.cfi_offset 19, -48
	adrp	x19, .LANCHOR0
	stp	x21, x22, [sp, 32]
	.cfi_offset 22, -24
	.cfi_offset 21, -32
	bl	getint
	add	x22, x19, :lo12:.LANCHOR0
	str	w0, [x19, #:lo12:.LANCHOR0]
	bl	getint
	ldr	w1, [x19, #:lo12:.LANCHOR0]
	str	w0, [x22, 4]
	cmp	w1, 1024
	mov	w1, 1024
	ccmp	w0, w1, 0, le
	bgt	.L69
	bl	getint
	cmp	w0, 255
	bne	.L69
	ldr	w0, [x22, 4]
	mov	w21, 0
	str	x23, [sp, 48]
	.cfi_offset 23, -16
	adrp	x23, image
	add	x23, x23, :lo12:image
	cmp	w0, 0
	ble	.L60
	.p2align 3,,7
.L57:
	ldr	w1, [x22]
	mov	w19, 0
	cmp	w1, 0
	ble	.L61
	.p2align 3,,7
.L59:
	madd	w20, w1, w21, w19
	bl	getint
	ldr	w1, [x22]
	add	w19, w19, 1
	str	w0, [x23, w20, sxtw 2]
	cmp	w1, w19
	bgt	.L59
.L61:
	ldr	w0, [x22, 4]
	add	w21, w21, 1
	cmp	w0, w21
	bgt	.L57
.L60:
	mov	w0, 0
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
	ldp	x21, x22, [sp, 32]
	.cfi_restore 22
	.cfi_restore 21
	ldr	x23, [sp, 48]
	.cfi_restore 23
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
.L69:
	.cfi_def_cfa_offset 64
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
	ldp	x21, x22, [sp, 32]
	.cfi_restore 22
	.cfi_restore 21
.L56:
	mov	w0, -1
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE5:
	.size	_Z10read_imagev, .-_Z10read_imagev
	.align	2
	.p2align 4,,11
	.global	_Z6rotateiif
	.type	_Z6rotateiif, %function
_Z6rotateiif:
.LFB6:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	fmov	s4, s0
	mov	w4, w0
	mov	x29, sp
	bl	_Z6my_sinf
	fmov	s5, s0
	mov	w0, 4059
	movk	w0, 0x3fc9, lsl 16
	fmov	s0, w0
	fadd	s0, s4, s0
	bl	_Z6my_sinf
	adrp	x0, .LANCHOR0
	add	x2, x0, :lo12:.LANCHOR0
	ldr	w5, [x0, #:lo12:.LANCHOR0]
	ldr	w6, [x2, 4]
	add	w2, w5, w5, lsr 31
	add	w3, w6, w6, lsr 31
	asr	w2, w2, 1
	asr	w3, w3, 1
	sub	w4, w4, w2
	sub	w1, w1, w3
	scvtf	s2, w2
	scvtf	s4, w4
	scvtf	s3, w3
	scvtf	s1, w1
	fmul	s6, s1, s0
	fmul	s1, s1, s5
	fnmsub	s1, s4, s0, s1
	fmadd	s5, s4, s5, s6
	fadd	s1, s2, s1
	fadd	s0, s3, s5
	fcvtzs	w0, s1
	fcvtzs	w1, s0
	orr	w2, w0, w1
	cmp	w2, 0
	ccmp	w5, w0, 4, ge
	ccmp	w6, w1, 4, gt
	bgt	.L74
	mov	w0, 0
	ldp	x29, x30, [sp], 16
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L74:
	.cfi_restore_state
	madd	w5, w5, w1, w0
	adrp	x0, image
	add	x0, x0, :lo12:image
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ldr	w0, [x0, w5, sxtw 2]
	ret
	.cfi_endproc
.LFE6:
	.size	_Z6rotateiif, .-_Z6rotateiif
	.align	2
	.p2align 4,,11
	.global	_Z9write_pgmf
	.type	_Z9write_pgmf, %function
_Z9write_pgmf:
.LFB7:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	w0, 80
	mov	x29, sp
	str	d8, [sp, 40]
	.cfi_offset 72, -8
	fmov	s8, s0
	str	x21, [sp, 32]
	.cfi_offset 21, -16
	bl	putch
	mov	w0, 50
	bl	putch
	mov	w0, 10
	bl	putch
	adrp	x0, .LANCHOR0
	add	x21, x0, :lo12:.LANCHOR0
	ldr	w0, [x0, #:lo12:.LANCHOR0]
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	w0, [x21, 4]
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, 255
	bl	putint
	mov	w0, 10
	bl	putch
	ldr	w0, [x21, 4]
	cmp	w0, 0
	ble	.L75
	stp	x19, x20, [sp, 16]
	.cfi_offset 20, -24
	.cfi_offset 19, -32
	mov	w20, 0
	.p2align 3,,7
.L76:
	ldr	w0, [x21]
	mov	w19, 0
	cmp	w0, 0
	ble	.L79
	.p2align 3,,7
.L78:
	fmov	s0, s8
	mov	w1, w20
	mov	w0, w19
	add	w19, w19, 1
	bl	_Z6rotateiif
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	w0, [x21]
	cmp	w0, w19
	bgt	.L78
.L79:
	mov	w0, 10
	bl	putch
	ldr	w0, [x21, 4]
	add	w20, w20, 1
	cmp	w0, w20
	bgt	.L76
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
.L75:
	ldr	x21, [sp, 32]
	ldr	d8, [sp, 40]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 72
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE7:
	.size	_Z9write_pgmf, .-_Z9write_pgmf
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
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
	str	d8, [sp, 16]
	.cfi_offset 72, -16
	bl	getfloat
	fmov	s8, s0
	bl	getch
	bl	_Z10read_imagev
	tbnz	w0, #31, .L90
	fmov	s0, s8
	bl	_Z9write_pgmf
	mov	w0, 0
.L88:
	ldr	d8, [sp, 16]
	ldp	x29, x30, [sp], 32
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 72
	.cfi_def_cfa_offset 0
	ret
.L90:
	.cfi_restore_state
	mov	w0, -1
	b	.L88
	.cfi_endproc
.LFE8:
	.size	main, .-main
	.global	height
	.global	width
	.global	image
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	width, %object
	.size	width, 4
width:
	.zero	4
	.type	height, %object
	.size	height, 4
height:
	.zero	4
	.type	image, %object
	.size	image, 4194304
image:
	.zero	4194304
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
