	.arch armv8-a
	.file	"27_while_test2.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z9FourWhilev
	.type	_Z9FourWhilev, %function
_Z9FourWhilev:
.LFB0:
	.cfi_startproc
	mov	w2, 5
	mov	w0, 10
	mov	w1, 6
	mov	w4, 22
	.p2align 3,,7
.L7:
	cmp	w0, 19
	bgt	.L2
	add	w3, w0, 3
	cmp	w3, 19
	bgt	.L12
	add	w3, w0, 6
	cmp	w3, 19
	bgt	.L12
	add	w0, w0, 9
	cmp	w0, 19
	csel	w0, w0, w4, ne
.L2:
	add	w3, w1, 2
	cmp	w0, 20
	bne	.L26
.L9:
	cmp	w3, 10
	bne	.L4
	mov	w0, 21
.L5:
	subs	w2, w2, #1
	mov	w1, 8
	bne	.L7
	add	w0, w0, 35
	ret
.L12:
	mov	w0, w3
	add	w3, w1, 2
	cmp	w0, 20
	beq	.L9
.L26:
	sub	w0, w0, #2
	cmp	w3, 10
	beq	.L5
	add	w1, w1, 3
	cmp	w0, 19
	bne	.L6
	mov	w0, 21
	cmp	w1, 9
	bne	.L5
.L8:
	sub	w0, w0, #1
	b	.L5
.L4:
	mov	w0, 20
	cmp	w1, 6
	bne	.L5
	sub	w0, w0, #1
	b	.L5
.L6:
	mov	w0, 22
	cmp	w1, 9
	beq	.L8
	mov	w0, 19
	b	.L5
	.cfi_endproc
.LFE0:
	.size	_Z9FourWhilev, .-_Z9FourWhilev
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	b	_Z9FourWhilev
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
