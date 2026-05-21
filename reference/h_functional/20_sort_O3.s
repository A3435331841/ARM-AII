	.arch armv8-a
	.file	"20_sort.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z10quick_readv
	.type	_Z10quick_readv, %function
_Z10quick_readv:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -16
	.cfi_offset 20, -8
	bl	getch
	sub	w1, w0, #48
	mov	w19, 0
	cmp	w1, 9
	bls	.L2
	mov	w20, 1
	.p2align 3,,7
.L4:
	cmp	w0, 45
	csel	w19, w19, w20, ne
	bl	getch
	sub	w1, w0, #48
	cmp	w1, 9
	bhi	.L4
.L2:
	mov	w1, 0
	.p2align 3,,7
.L5:
	add	w1, w1, w1, lsl 2
	add	w20, w0, w1, lsl 1
	bl	getch
	sub	w2, w0, #48
	sub	w1, w20, #48
	cmp	w2, 9
	bls	.L5
	cmp	w19, 0
	mov	w0, 48
	sub	w0, w0, w20
	csel	w0, w0, w1, ne
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z10quick_readv, .-_Z10quick_readv
	.align	2
	.p2align 4,,11
	.global	_Z5sortAPi
	.type	_Z5sortAPi, %function
_Z5sortAPi:
.LFB1:
	.cfi_startproc
	adrp	x1, .LANCHOR0
	sub	x6, x0, #4
	add	x7, x1, :lo12:.LANCHOR0
	mov	x4, 1
	ldr	w5, [x1, #:lo12:.LANCHOR0]
	cmp	w5, 0
	ble	.L14
	.p2align 3,,7
.L15:
	cmp	w5, w4
	ble	.L14
	mov	x1, x4
	.p2align 3,,7
.L20:
	ldr	w2, [x6, x4, lsl 2]
	ldr	w3, [x0, x1, lsl 2]
	cmp	w2, w3
	ble	.L17
	str	w3, [x6, x4, lsl 2]
	str	w2, [x0, x1, lsl 2]
	add	x1, x1, 1
	ldr	w5, [x7]
	cmp	w5, w1
	bgt	.L20
	add	x4, x4, 1
	sub	w1, w4, #1
	cmp	w5, w1
	bgt	.L15
.L14:
	ret
	.p2align 2,,3
.L17:
	add	x1, x1, 1
	cmp	w5, w1
	bgt	.L20
	add	x4, x4, 1
	sub	w1, w4, #1
	cmp	w5, w1
	bgt	.L15
	b	.L14
	.cfi_endproc
.LFE1:
	.size	_Z5sortAPi, .-_Z5sortAPi
	.align	2
	.p2align 4,,11
	.global	_Z5sortBPi
	.type	_Z5sortBPi, %function
_Z5sortBPi:
.LFB2:
	.cfi_startproc
	adrp	x1, .LANCHOR0
	ldr	w6, [x1, #:lo12:.LANCHOR0]
	cmp	w6, 0
	ble	.L24
	adrp	x10, cnt
	add	x5, x10, :lo12:cnt
	mov	x1, 0
	mov	w2, -100
	.p2align 3,,7
.L26:
	ldrsw	x4, [x0, x1, lsl 2]
	ldr	w3, [x5, x4, lsl 2]
	add	w3, w3, 1
	str	w3, [x5, x4, lsl 2]
	ldr	w3, [x0, x1, lsl 2]
	add	x1, x1, 1
	cmp	w2, w3
	csel	w2, w2, w3, ge
	cmp	w6, w1
	bgt	.L26
	tbnz	w2, #31, .L24
	sxtw	x7, w2
	add	x10, x10, :lo12:cnt
	mov	x6, 0
	mov	w5, 0
	.p2align 3,,7
.L32:
	ldr	w4, [x10, x6, lsl 2]
	fmov	s1, w6
	cbz	w4, .L28
	sub	w8, w4, #1
	mov	w9, w4
	mov	w2, w8
	cmp	w8, 2
	bls	.L33
	lsr	w3, w4, 2
	add	x2, x0, w5, sxtw 2
	sub	w3, w3, #1
	add	x1, x2, 16
	dup	v0.4s, v1.s[0]
	add	x3, x1, w3, uxtw 4
	b	.L30
	.p2align 2,,3
.L47:
	add	x1, x1, 16
.L30:
	str	q0, [x2]
	mov	x2, x1
	cmp	x1, x3
	bne	.L47
	and	w2, w4, -4
	sub	w4, w4, w2
	add	w1, w5, w2
	cmp	w9, w2
	beq	.L31
	sub	w2, w4, #1
.L29:
	str	s1, [x0, w1, sxtw 2]
	sbfiz	x1, x1, 2, 32
	cbz	w2, .L31
	add	x1, x0, x1
	str	s1, [x1, 4]
	cmp	w4, 2
	beq	.L31
	str	s1, [x1, 8]
.L31:
	add	w5, w5, 1
	add	w5, w8, w5
.L28:
	add	x1, x6, 1
	cmp	x6, x7
	beq	.L24
	mov	x6, x1
	b	.L32
	.p2align 2,,3
.L24:
	ret
.L33:
	mov	w1, w5
	b	.L29
	.cfi_endproc
.LFE2:
	.size	_Z5sortBPi, .-_Z5sortBPi
	.align	2
	.p2align 4,,11
	.global	_Z5sortCPi
	.type	_Z5sortCPi, %function
_Z5sortCPi:
.LFB3:
	.cfi_startproc
	adrp	x1, .LANCHOR0
	mov	x9, x0
	add	x11, x1, :lo12:.LANCHOR0
	mov	w8, 0
	ldr	w6, [x1, #:lo12:.LANCHOR0]
	cmp	w6, 0
	ble	.L48
	.p2align 3,,7
.L53:
	mov	w7, w8
	add	w8, w8, 1
	ldr	w10, [x9]
	cmp	w8, w6
	bge	.L55
	add	x1, x0, w8, sxtw 2
	mov	w4, w10
	mov	w2, w8
	b	.L52
	.p2align 2,,3
.L60:
	add	w2, w2, 1
	add	x5, x0, w7, sxtw 2
	add	x1, x1, 4
	cmp	w2, w6
	beq	.L50
.L52:
	ldr	w3, [x1]
	mov	x5, x1
	cmp	w3, w4
	bge	.L60
	mov	w7, w2
	add	w2, w2, 1
	mov	w4, w3
	add	x1, x1, 4
	cmp	w2, w6
	bne	.L52
.L50:
	str	w4, [x9], 4
	str	w10, [x5]
	ldr	w6, [x11]
	cmp	w6, w8
	bgt	.L53
.L48:
	ret
	.p2align 2,,3
.L55:
	mov	x5, x9
	mov	w4, w10
	str	w4, [x9], 4
	str	w10, [x5]
	ldr	w6, [x11]
	cmp	w6, w8
	bgt	.L53
	b	.L48
	.cfi_endproc
.LFE3:
	.size	_Z5sortCPi, .-_Z5sortCPi
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB4:
	.cfi_startproc
	stp	x29, x30, [sp, -112]!
	.cfi_def_cfa_offset 112
	.cfi_offset 29, -112
	.cfi_offset 30, -104
	mov	x29, sp
	stp	x25, x26, [sp, 64]
	.cfi_offset 25, -48
	.cfi_offset 26, -40
	adrp	x25, .LANCHOR0
	stp	x21, x22, [sp, 32]
	stp	x23, x24, [sp, 48]
	.cfi_offset 21, -80
	.cfi_offset 22, -72
	.cfi_offset 23, -64
	.cfi_offset 24, -56
	bl	_Z10quick_readv
	str	w0, [x25, #:lo12:.LANCHOR0]
	cbz	w0, .L97
	adrp	x0, a
	adrp	x22, b
	adrp	x23, c
	add	x26, x23, :lo12:c
	stp	x27, x28, [sp, 80]
	.cfi_offset 28, -24
	.cfi_offset 27, -32
	add	x28, x0, :lo12:a
	add	x27, x22, :lo12:b
	mov	x21, 0
	stp	x19, x20, [sp, 16]
	.cfi_offset 20, -88
	.cfi_offset 19, -96
	mov	w20, 1
	str	x0, [sp, 104]
	.p2align 3,,7
.L69:
	bl	getch
	sub	w1, w0, #48
	mov	w19, 0
	cmp	w1, 9
	bls	.L63
	.p2align 3,,7
.L65:
	cmp	w0, 45
	csel	w19, w19, w20, ne
	bl	getch
	sub	w1, w0, #48
	cmp	w1, 9
	bhi	.L65
.L63:
	mov	w1, 0
	.p2align 3,,7
.L66:
	add	w1, w1, w1, lsl 2
	add	w24, w0, w1, lsl 1
	bl	getch
	sub	w3, w0, #48
	sub	w1, w24, #48
	cmp	w3, 9
	bls	.L66
	cbz	w19, .L67
	ldr	w1, [x25, #:lo12:.LANCHOR0]
	mov	w0, 48
	sub	w0, w0, w24
	str	w0, [x28, x21, lsl 2]
	str	w0, [x27, x21, lsl 2]
	str	w0, [x26, x21, lsl 2]
	add	x21, x21, 1
	cmp	w1, w21
	bne	.L69
.L96:
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
	ldp	x27, x28, [sp, 80]
	.cfi_restore 28
	.cfi_restore 27
.L62:
	add	x12, x22, :lo12:b
	ldr	x0, [sp, 104]
	add	x13, x23, :lo12:c
	add	x14, x0, :lo12:a
	mov	x0, x14
	bl	_Z5sortAPi
	mov	x0, x12
	bl	_Z5sortBPi
	mov	x0, x13
	bl	_Z5sortCPi
	ldr	w3, [x25, #:lo12:.LANCHOR0]
	cbz	w3, .L70
	sub	w0, w3, #1
	cmp	w0, 2
	bls	.L79
	lsr	w1, w3, 2
	mov	x0, 0
	lsl	x1, x1, 4
	.p2align 3,,7
.L72:
	ldr	q2, [x14, x0]
	ldr	q1, [x12, x0]
	ldr	q0, [x13, x0]
	sub	v1.4s, v1.4s, v2.4s
	sub	v0.4s, v0.4s, v1.4s
	str	q1, [x12, x0]
	sub	v0.4s, v0.4s, v2.4s
	str	q0, [x13, x0]
	add	x0, x0, 16
	cmp	x0, x1
	bne	.L72
	and	w1, w3, -4
	mov	w0, w1
	cmp	w3, w1
	beq	.L73
.L71:
	sub	w4, w3, w1
	cmp	w4, 1
	beq	.L74
	ldr	x2, [sp, 104]
	lsl	x1, x1, 2
	add	x7, x22, :lo12:b
	add	x6, x23, :lo12:c
	add	x2, x2, :lo12:a
	and	w5, w4, -2
	add	w0, w0, w5
	ldr	d1, [x7, x1]
	ldr	d2, [x2, x1]
	ldr	d0, [x6, x1]
	sub	v1.2s, v1.2s, v2.2s
	sub	v0.2s, v0.2s, v1.2s
	str	d1, [x7, x1]
	sub	v0.2s, v0.2s, v2.2s
	str	d0, [x6, x1]
	cmp	w4, w5
	beq	.L73
.L74:
	ldr	x1, [sp, 104]
	sxtw	x0, w0
	add	x6, x22, :lo12:b
	add	x4, x23, :lo12:c
	add	x24, x1, :lo12:a
	ldr	w2, [x6, x0, lsl 2]
	ldr	w5, [x24, x0, lsl 2]
	ldr	w1, [x4, x0, lsl 2]
	sub	w2, w2, w5
	str	w2, [x6, x0, lsl 2]
	sub	w1, w1, w2
	sub	w1, w1, w5
	str	w1, [x4, x0, lsl 2]
.L73:
	add	x22, x22, :lo12:b
	add	x23, x23, :lo12:c
	mov	x0, 0
	b	.L77
	.p2align 2,,3
.L98:
	ldr	w1, [x23, x0, lsl 2]
	add	x0, x0, 1
	cbnz	w1, .L81
	cmp	w3, w0
	beq	.L70
.L77:
	ldr	w1, [x22, x0, lsl 2]
	cbz	w1, .L98
	mov	w0, 1
.L61:
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x25, x26, [sp, 64]
	ldp	x29, x30, [sp], 112
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 25
	.cfi_restore 26
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 21
	.cfi_restore 22
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L67:
	.cfi_def_cfa_offset 112
	.cfi_offset 19, -96
	.cfi_offset 20, -88
	.cfi_offset 21, -80
	.cfi_offset 22, -72
	.cfi_offset 23, -64
	.cfi_offset 24, -56
	.cfi_offset 25, -48
	.cfi_offset 26, -40
	.cfi_offset 27, -32
	.cfi_offset 28, -24
	.cfi_offset 29, -112
	.cfi_offset 30, -104
	ldr	w0, [x25, #:lo12:.LANCHOR0]
	str	w1, [x28, x21, lsl 2]
	str	w1, [x27, x21, lsl 2]
	str	w1, [x26, x21, lsl 2]
	add	x21, x21, 1
	cmp	w0, w21
	bne	.L69
	b	.L96
.L70:
	.cfi_restore 19
	.cfi_restore 20
	.cfi_restore 27
	.cfi_restore 28
	mov	w0, -123
	b	.L61
.L81:
	mov	w0, 2
	b	.L61
.L97:
	adrp	x0, a
	adrp	x22, b
	adrp	x23, c
	str	x0, [sp, 104]
	b	.L62
.L79:
	mov	x1, 0
	mov	w0, 0
	b	.L71
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.global	c
	.global	b
	.global	a
	.global	x
	.global	cnt
	.global	n
	.bss
	.align	4
	.set	.LANCHOR0,. + 0
	.type	n, %object
	.size	n, 4
n:
	.zero	4
	.zero	12
	.type	c, %object
	.size	c, 400020
c:
	.zero	400020
	.zero	12
	.type	b, %object
	.size	b, 400020
b:
	.zero	400020
	.zero	12
	.type	a, %object
	.size	a, 400020
a:
	.zero	400020
	.zero	12
	.type	x, %object
	.size	x, 400020
x:
	.zero	400020
	.zero	12
	.type	cnt, %object
	.size	cnt, 1600080
cnt:
	.zero	1600080
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
