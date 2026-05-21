	.arch armv8-a
	.file	"36_rotate.cpp"
	.text
	.section	.rodata
	.align	2
	.type	_ZL9MAX_WIDTH, %object
	.size	_ZL9MAX_WIDTH, 4
_ZL9MAX_WIDTH:
	.word	1024
	.align	2
	.type	_ZL10MAX_HEIGHT, %object
	.size	_ZL10MAX_HEIGHT, 4
_ZL10MAX_HEIGHT:
	.word	1024
	.global	image
	.bss
	.align	3
	.type	image, %object
	.size	image, 4194304
image:
	.zero	4194304
	.global	width
	.align	2
	.type	width, %object
	.size	width, 4
width:
	.zero	4
	.global	height
	.align	2
	.type	height, %object
	.size	height, 4
height:
	.zero	4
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
	.global	_Z10read_imagev
	.type	_Z10read_imagev, %function
_Z10read_imagev:
.LFB5:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	x19, [sp, 16]
	.cfi_offset 19, -32
	bl	getch
	cmp	w0, 80
	bne	.L26
	bl	getch
	cmp	w0, 50
	beq	.L27
.L26:
	mov	w0, 1
	b	.L28
.L27:
	mov	w0, 0
.L28:
	cmp	w0, 0
	beq	.L29
	mov	w0, -1
	b	.L30
.L29:
	bl	getint
	mov	w1, w0
	adrp	x0, width
	add	x0, x0, :lo12:width
	str	w1, [x0]
	bl	getint
	mov	w1, w0
	adrp	x0, height
	add	x0, x0, :lo12:height
	str	w1, [x0]
	adrp	x0, width
	add	x0, x0, :lo12:width
	ldr	w0, [x0]
	cmp	w0, 1024
	bgt	.L31
	adrp	x0, height
	add	x0, x0, :lo12:height
	ldr	w0, [x0]
	cmp	w0, 1024
	bgt	.L31
	bl	getint
	cmp	w0, 255
	beq	.L32
.L31:
	mov	w0, 1
	b	.L33
.L32:
	mov	w0, 0
.L33:
	cmp	w0, 0
	beq	.L34
	mov	w0, -1
	b	.L30
.L34:
	str	wzr, [sp, 40]
	b	.L35
.L38:
	str	wzr, [sp, 44]
	b	.L36
.L37:
	adrp	x0, width
	add	x0, x0, :lo12:width
	ldr	w1, [x0]
	ldr	w0, [sp, 40]
	mul	w1, w1, w0
	ldr	w0, [sp, 44]
	add	w19, w1, w0
	bl	getint
	mov	w2, w0
	adrp	x0, image
	add	x0, x0, :lo12:image
	sxtw	x1, w19
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 44]
	add	w0, w0, 1
	str	w0, [sp, 44]
.L36:
	adrp	x0, width
	add	x0, x0, :lo12:width
	ldr	w0, [x0]
	ldr	w1, [sp, 44]
	cmp	w1, w0
	blt	.L37
	ldr	w0, [sp, 40]
	add	w0, w0, 1
	str	w0, [sp, 40]
.L35:
	adrp	x0, height
	add	x0, x0, :lo12:height
	ldr	w0, [x0]
	ldr	w1, [sp, 40]
	cmp	w1, w0
	blt	.L38
	mov	w0, 0
.L30:
	ldr	x19, [sp, 16]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE5:
	.size	_Z10read_imagev, .-_Z10read_imagev
	.align	2
	.global	_Z6rotateiif
	.type	_Z6rotateiif, %function
_Z6rotateiif:
.LFB6:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp
	str	w0, [sp, 28]
	str	w1, [sp, 24]
	str	s0, [sp, 20]
	ldr	s0, [sp, 20]
	bl	_Z6my_sinf
	str	s0, [sp, 32]
	ldr	s0, [sp, 20]
	bl	_Z6my_cosf
	str	s0, [sp, 36]
	adrp	x0, width
	add	x0, x0, :lo12:width
	ldr	w0, [x0]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	adrp	x0, height
	add	x0, x0, :lo12:height
	ldr	w0, [x0]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 44]
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 40]
	sub	w0, w1, w0
	str	w0, [sp, 48]
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 44]
	sub	w0, w1, w0
	str	w0, [sp, 52]
	ldr	s0, [sp, 48]
	scvtf	s1, s0
	ldr	s0, [sp, 36]
	fmul	s1, s1, s0
	ldr	s0, [sp, 52]
	scvtf	s2, s0
	ldr	s0, [sp, 32]
	fmul	s0, s2, s0
	fsub	s1, s1, s0
	ldr	s0, [sp, 40]
	scvtf	s0, s0
	fadd	s0, s1, s0
	fcvtzs	s0, s0
	str	s0, [sp, 56]
	ldr	s0, [sp, 48]
	scvtf	s1, s0
	ldr	s0, [sp, 32]
	fmul	s1, s1, s0
	ldr	s0, [sp, 52]
	scvtf	s2, s0
	ldr	s0, [sp, 36]
	fmul	s0, s2, s0
	fadd	s1, s1, s0
	ldr	s0, [sp, 44]
	scvtf	s0, s0
	fadd	s0, s1, s0
	fcvtzs	s0, s0
	str	s0, [sp, 60]
	ldr	w0, [sp, 56]
	cmp	w0, 0
	blt	.L40
	adrp	x0, width
	add	x0, x0, :lo12:width
	ldr	w0, [x0]
	ldr	w1, [sp, 56]
	cmp	w1, w0
	bge	.L40
	ldr	w0, [sp, 60]
	cmp	w0, 0
	blt	.L40
	adrp	x0, height
	add	x0, x0, :lo12:height
	ldr	w0, [x0]
	ldr	w1, [sp, 60]
	cmp	w1, w0
	blt	.L41
.L40:
	mov	w0, 0
	b	.L42
.L41:
	adrp	x0, width
	add	x0, x0, :lo12:width
	ldr	w1, [x0]
	ldr	w0, [sp, 60]
	mul	w1, w1, w0
	ldr	w0, [sp, 56]
	add	w1, w1, w0
	adrp	x0, image
	add	x0, x0, :lo12:image
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
.L42:
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE6:
	.size	_Z6rotateiif, .-_Z6rotateiif
	.align	2
	.global	_Z9write_pgmf
	.type	_Z9write_pgmf, %function
_Z9write_pgmf:
.LFB7:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	s0, [sp, 28]
	mov	w0, 80
	bl	putch
	mov	w0, 50
	bl	putch
	mov	w0, 10
	bl	putch
	adrp	x0, width
	add	x0, x0, :lo12:width
	ldr	w0, [x0]
	bl	putint
	mov	w0, 32
	bl	putch
	adrp	x0, height
	add	x0, x0, :lo12:height
	ldr	w0, [x0]
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, 255
	bl	putint
	mov	w0, 10
	bl	putch
	str	wzr, [sp, 40]
	b	.L44
.L47:
	str	wzr, [sp, 44]
	b	.L45
.L46:
	ldr	s0, [sp, 28]
	ldr	w1, [sp, 40]
	ldr	w0, [sp, 44]
	bl	_Z6rotateiif
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	w0, [sp, 44]
	add	w0, w0, 1
	str	w0, [sp, 44]
.L45:
	adrp	x0, width
	add	x0, x0, :lo12:width
	ldr	w0, [x0]
	ldr	w1, [sp, 44]
	cmp	w1, w0
	blt	.L46
	mov	w0, 10
	bl	putch
	ldr	w0, [sp, 40]
	add	w0, w0, 1
	str	w0, [sp, 40]
.L44:
	adrp	x0, height
	add	x0, x0, :lo12:height
	ldr	w0, [x0]
	ldr	w1, [sp, 40]
	cmp	w1, w0
	blt	.L47
	nop
	nop
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE7:
	.size	_Z9write_pgmf, .-_Z9write_pgmf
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
	bl	getfloat
	str	s0, [sp, 28]
	bl	getch
	bl	_Z10read_imagev
	lsr	w0, w0, 31
	and	w0, w0, 255
	cmp	w0, 0
	beq	.L49
	mov	w0, -1
	b	.L50
.L49:
	ldr	s0, [sp, 28]
	bl	_Z9write_pgmf
	mov	w0, 0
.L50:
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
