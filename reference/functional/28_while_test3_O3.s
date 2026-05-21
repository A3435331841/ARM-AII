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
	adrp	x8, .LANCHOR0
	add	x0, x8, :lo12:.LANCHOR0
	mov	w13, 5
	mov	w16, 0
	ldr	w12, [x8, #:lo12:.LANCHOR0]
	mov	w15, 0
	ldp	w6, w11, [x0, 4]
	mov	w7, w12
	ldr	w10, [x0, 12]
	mov	w14, 0
	mov	w2, w11
	mov	w1, 0
	mov	w0, w10
	mov	w5, 10
	mov	w9, 6
	mov	w3, 9
.L13:
	add	w9, w9, 1
	cmp	w5, 19
	bgt	.L19
.L12:
	add	w5, w5, 3
	cmp	w7, 1
	ble	.L3
.L10:
	sub	w7, w7, #1
	cmp	w6, 2
	ble	.L4
	mov	w4, w6
	.p2align 3,,7
.L9:
	cmp	w2, 2
	bgt	.L5
	.p2align 3,,7
.L8:
	sub	w1, w3, w0
	add	w2, w2, 10
	and	w1, w1, -8
	cmp	w0, 9
	bgt	.L6
	add	w0, w0, w1
	add	w0, w0, 7
	cmp	w2, 2
	ble	.L8
.L38:
	mov	w1, 1
.L5:
	sub	w4, w4, #2
	sub	w2, w2, #8
	cmp	w4, 2
	bhi	.L9
	sub	w4, w6, #3
	sub	w6, w6, #2
	mov	w14, 1
	neg	w4, w4, lsr 1
	add	w6, w6, w4, lsl 1
.L4:
	add	w6, w6, 1
	cmp	w7, 1
	bne	.L10
	mov	w7, 2
	mov	w15, 1
.L11:
	cmp	w5, 19
	ble	.L12
	mov	w4, w5
	mov	w16, 1
	sub	w5, w5, #1
	cmp	w9, 10
	bne	.L13
	subs	w13, w13, #1
	mov	w9, 8
	bne	.L13
.L40:
	cbz	w16, .L15
	mov	w12, w7
	str	w7, [x8, #:lo12:.LANCHOR0]
.L15:
	cbz	w15, .L16
	add	x3, x8, :lo12:.LANCHOR0
	str	w6, [x3, 4]
.L16:
	cbz	w14, .L17
	add	x3, x8, :lo12:.LANCHOR0
	mov	w11, w2
	str	w2, [x3, 8]
.L17:
	cbz	w1, .L18
	add	x8, x8, :lo12:.LANCHOR0
	mov	w10, w0
	str	w0, [x8, 12]
.L18:
	add	w0, w5, w12
	add	w4, w4, 34
	sub	w0, w0, w11
	add	w0, w0, w10
	sub	w0, w4, w0
	ret
.L3:
	add	w7, w7, 1
	b	.L11
.L19:
	mov	w4, w5
	sub	w5, w5, #1
	cmp	w9, 10
	bne	.L13
	subs	w13, w13, #1
	mov	w9, 8
	bne	.L13
	b	.L40
.L6:
	sub	w0, w0, #1
	cmp	w2, 2
	ble	.L8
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
