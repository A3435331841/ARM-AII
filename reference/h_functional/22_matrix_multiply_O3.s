	.arch armv8-a
	.file	"22_matrix_multiply.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z15matrix_multiplyv
	.type	_Z15matrix_multiplyv, %function
_Z15matrix_multiplyv:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	adrp	x1, .LANCHOR0
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	ldr	w19, [x1, #:lo12:.LANCHOR0]
	cmp	w19, 0
	ble	.L1
	add	x0, x1, :lo12:.LANCHOR0
	ldp	w14, w7, [x0, 4]
	cmp	w14, 0
	ble	.L1
	lsr	w18, w7, 2
	adrp	x13, a
	sub	w18, w18, #1
	add	x13, x13, :lo12:a
	add	x18, x18, 1
	adrp	x17, res
	adrp	x30, b
	mov	x11, x13
	lsl	x18, x18, 4
	add	x17, x17, :lo12:res
	add	x10, x30, :lo12:b
	sub	w15, w7, #1
	and	w12, w7, -4
	mov	w16, 0
	stp	x21, x22, [sp, 32]
	.cfi_offset 22, -8
	.cfi_offset 21, -16
	.p2align 3,,7
.L4:
	sxtw	x0, w16
	add	x9, x0, w16, sxtw 1
	add	x8, x30, :lo12:b
	add	x3, x18, x13
	mov	x5, x17
	add	x9, x0, x9, lsl 3
	mov	w6, 0
	lsl	x9, x9, 2
	.p2align 3,,7
.L11:
	cmp	w7, 0
	ble	.L10
	ldr	w2, [x5]
	cmp	w15, 2
	bls	.L12
	movi	v1.4s, 0
	mov	x0, x8
	mov	x1, x13
	.p2align 3,,7
.L6:
	ldr	s0, [x0]
	ldr	s5, [x0, 400]
	ldr	s4, [x0, 800]
	ldr	s3, [x0, 1200]
	add	x0, x0, 1600
	ins	v0.s[1], v5.s[0]
	ldr	q2, [x1], 16
	ins	v0.s[2], v4.s[0]
	ins	v0.s[3], v3.s[0]
	mla	v1.4s, v0.4s, v2.4s
	cmp	x3, x1
	bne	.L6
	addv	s1, v1.4s
	fmov	w0, s1
	add	w2, w2, w0
	mov	w0, w12
	cmp	w7, w12
	beq	.L7
.L5:
	sxtw	x20, w0
	sxtw	x21, w6
	add	x4, x20, w0, sxtw 1
	add	x22, x9, x20
	add	w1, w0, 1
	add	x4, x20, x4, lsl 3
	ldr	w20, [x11, x22, lsl 2]
	add	x4, x21, x4, lsl 2
	ldr	w4, [x10, x4, lsl 2]
	madd	w2, w4, w20, w2
	cmp	w1, w7
	bge	.L7
	sxtw	x1, w1
	add	w0, w0, 2
	add	x20, x9, x1
	add	x4, x1, x1, lsl 1
	add	x1, x1, x4, lsl 3
	ldr	w4, [x11, x20, lsl 2]
	add	x1, x21, x1, lsl 2
	ldr	w1, [x10, x1, lsl 2]
	madd	w2, w4, w1, w2
	cmp	w7, w0
	ble	.L7
	sxtw	x1, w0
	add	x0, x1, w0, sxtw 1
	add	x4, x9, x1
	add	x0, x1, x0, lsl 3
	ldr	w1, [x11, x4, lsl 2]
	add	x0, x21, x0, lsl 2
	ldr	w0, [x10, x0, lsl 2]
	madd	w2, w0, w1, w2
.L7:
	str	w2, [x5]
.L10:
	add	w6, w6, 1
	add	x5, x5, 4
	add	x8, x8, 4
	cmp	w6, w14
	bne	.L11
	add	w16, w16, 1
	add	x17, x17, 400
	add	x13, x13, 400
	cmp	w16, w19
	bne	.L4
	ldp	x21, x22, [sp, 32]
	.cfi_restore 22
	.cfi_restore 21
.L1:
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L12:
	.cfi_def_cfa_offset 48
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	.cfi_offset 21, -16
	.cfi_offset 22, -8
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	w0, 0
	b	.L5
	.cfi_endproc
.LFE0:
	.size	_Z15matrix_multiplyv, .-_Z15matrix_multiplyv
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	adrp	x20, .LANCHOR0
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	add	x22, x20, :lo12:.LANCHOR0
	str	x23, [sp, 48]
	.cfi_offset 23, -16
	bl	getint
	str	w0, [x20, #:lo12:.LANCHOR0]
	bl	getint
	ldr	w2, [x20, #:lo12:.LANCHOR0]
	str	w0, [x22, 8]
	cmp	w2, 0
	ble	.L20
	mov	w1, w0
	adrp	x21, a
	mov	w23, 0
	add	x21, x21, :lo12:a
	cmp	w1, 0
	ble	.L20
	.p2align 3,,7
.L33:
	mov	x19, 0
	.p2align 3,,7
.L21:
	bl	getint
	str	w0, [x21, x19, lsl 2]
	ldr	w1, [x22, 8]
	add	x19, x19, 1
	cmp	w1, w19
	bgt	.L21
	ldr	w0, [x22]
	add	w23, w23, 1
	cmp	w0, w23
	ble	.L20
	add	x21, x21, 400
	cmp	w1, 0
	bgt	.L33
.L20:
	add	x22, x20, :lo12:.LANCHOR0
	bl	getint
	adrp	x21, b
	mov	w23, 0
	add	x21, x21, :lo12:b
	str	w0, [x22, 12]
	bl	getint
	ldr	w2, [x22, 12]
	mov	w1, w0
	str	w0, [x22, 4]
	cmp	w2, 0
	ble	.L24
	cmp	w1, 0
	ble	.L24
	.p2align 3,,7
.L34:
	mov	x19, 0
	.p2align 3,,7
.L25:
	bl	getint
	str	w0, [x21, x19, lsl 2]
	ldr	w1, [x22, 4]
	add	x19, x19, 1
	cmp	w1, w19
	bgt	.L25
	ldr	w0, [x22, 12]
	add	w23, w23, 1
	cmp	w0, w23
	ble	.L24
	add	x21, x21, 400
	cmp	w1, 0
	bgt	.L34
.L24:
	bl	_Z15matrix_multiplyv
	ldr	w0, [x20, #:lo12:.LANCHOR0]
	cmp	w0, 0
	ble	.L36
	adrp	x21, res
	add	x20, x20, :lo12:.LANCHOR0
	add	x21, x21, :lo12:res
	mov	w22, 0
	.p2align 3,,7
.L28:
	ldr	w0, [x20, 4]
	mov	x19, 0
	cmp	w0, 0
	ble	.L30
	.p2align 3,,7
.L29:
	ldr	w0, [x21, x19, lsl 2]
	add	x19, x19, 1
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	w0, [x20, 4]
	cmp	w0, w19
	bgt	.L29
.L30:
	mov	w0, 10
	bl	putch
	ldr	w0, [x20]
	add	w22, w22, 1
	add	x21, x21, 400
	cmp	w0, w22
	bgt	.L28
.L36:
	mov	w0, 0
	ldp	x19, x20, [sp, 16]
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
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.global	m2
	.global	n2
	.global	m1
	.global	n1
	.global	res
	.global	b
	.global	a
	.bss
	.align	4
	.set	.LANCHOR0,. + 0
	.type	m1, %object
	.size	m1, 4
m1:
	.zero	4
	.type	n2, %object
	.size	n2, 4
n2:
	.zero	4
	.type	n1, %object
	.size	n1, 4
n1:
	.zero	4
	.type	m2, %object
	.size	m2, 4
m2:
	.zero	4
	.type	res, %object
	.size	res, 40000
res:
	.zero	40000
	.type	b, %object
	.size	b, 40000
b:
	.zero	40000
	.type	a, %object
	.size	a, 40000
a:
	.zero	40000
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
