	.arch armv8-a
	.file	"28_while_test3.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z10EightWhilev
	.type	_Z10EightWhilev, %function
_Z10EightWhilev:
.LFB0:
	.cfi_startproc
	adrp	x9, .LANCHOR0
	add	x0, x9, :lo12:.LANCHOR0
	mov	w14, 5
	mov	w16, 0
	ldr	w13, [x9, #:lo12:.LANCHOR0]
	mov	w15, 0
	ldp	w7, w12, [x0, 4]
	mov	w8, w13
	ldr	w11, [x0, 12]
	mov	w5, 0
	mov	w2, w12
	mov	w1, 0
	mov	w0, w11
	mov	w6, 10
	mov	w10, 6
	mov	w4, 9
.L12:
	add	w10, w10, 1
	cmp	w6, 19
	bgt	.L18
.L11:
	add	w6, w6, 3
	cmp	w8, 1
	ble	.L3
.L9:
	sub	w8, w8, #1
	cmp	w7, 2
	ble	.L4
	mov	w5, w7
	.p2align 3,,7
.L8:
	cmp	w2, 2
	bgt	.L5
	.p2align 3,,7
.L7:
	sub	w1, w4, w0
	add	w3, w0, 8
	and	w1, w1, -8
	cmp	w0, 10
	add	w1, w1, w3
	add	w2, w2, 10
	csel	w0, w1, w0, lt
	sub	w0, w0, #1
	cmp	w2, 2
	ble	.L7
	mov	w1, 1
.L5:
	sub	w5, w5, #2
	sub	w2, w2, #8
	cmp	w5, 2
	bhi	.L8
	sub	w3, w7, #3
	sub	w7, w7, #2
	mov	w5, 1
	neg	w3, w3, lsr 1
	add	w7, w7, w3, lsl 1
.L4:
	add	w7, w7, 1
	cmp	w8, 1
	bne	.L9
	mov	w8, 2
	mov	w15, 1
.L10:
	cmp	w6, 19
	ble	.L11
	mov	w3, w6
	mov	w16, 1
	sub	w6, w6, #1
	cmp	w10, 10
	bne	.L12
	subs	w14, w14, #1
	mov	w10, 8
	bne	.L12
.L38:
	cbz	w16, .L14
	mov	w13, w8
	str	w8, [x9, #:lo12:.LANCHOR0]
.L14:
	cbz	w15, .L15
	add	x4, x9, :lo12:.LANCHOR0
	str	w7, [x4, 4]
.L15:
	cbz	w5, .L16
	add	x4, x9, :lo12:.LANCHOR0
	mov	w12, w2
	str	w2, [x4, 8]
.L16:
	cbz	w1, .L17
	add	x9, x9, :lo12:.LANCHOR0
	mov	w11, w0
	str	w0, [x9, 12]
.L17:
	add	w0, w6, w13
	add	w3, w3, 34
	sub	w0, w0, w12
	add	w0, w0, w11
	sub	w0, w3, w0
	ret
.L3:
	add	w8, w8, 1
	b	.L10
.L18:
	mov	w3, w6
	sub	w6, w6, #1
	cmp	w10, 10
	bne	.L12
	subs	w14, w14, #1
	mov	w10, 8
	bne	.L12
	b	.L38
	.cfi_endproc
.LFE0:
	.size	_Z10EightWhilev, .-_Z10EightWhilev
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	adrp	x1, .LANCHOR0
	add	x0, x1, :lo12:.LANCHOR0
	mov	w3, 4
	mov	w2, 1
	str	w3, [x1, #:lo12:.LANCHOR0]
	mov	w1, 2
	mov	w3, 6
	stp	w3, w2, [x0, 4]
	str	w1, [x0, 12]
	b	_Z10EightWhilev
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.global	e
	.global	f
	.global	h
	.global	g
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	e, %object
	.size	e, 4
e:
	.zero	4
	.type	f, %object
	.size	f, 4
f:
	.zero	4
	.type	g, %object
	.size	g, 4
g:
	.zero	4
	.type	h, %object
	.size	h, 4
h:
	.zero	4
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
