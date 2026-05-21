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
	mov	w3, 5
	mov	w2, 10
	mov	w1, 6
	.p2align 3,,7
.L4:
	add	w1, w1, 1
	mov	w0, w2
	cmp	w2, 19
	bgt	.L2
	.p2align 3,,7
.L3:
	add	w0, w0, 3
	cmp	w0, 19
	ble	.L3
.L2:
	sub	w2, w0, #1
	cmp	w1, 10
	bne	.L4
	subs	w3, w3, #1
	mov	w1, 8
	bne	.L4
	add	w0, w0, 34
	ret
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
