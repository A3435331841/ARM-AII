	.arch armv8-a
	.file	"26_while_test1.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z11doubleWhilev
	.type	_Z11doubleWhilev, %function
_Z11doubleWhilev:
.LFB0:
	.cfi_startproc
	mov	w2, 4
	mov	w0, 7
.L3:
	add	w1, w0, 96
	add	w0, w0, 102
	cmp	w1, 100
	csel	w1, w0, w1, lt
	subs	w2, w2, #1
	sub	w0, w1, #100
	bne	.L3
	ret
	.cfi_endproc
.LFE0:
	.size	_Z11doubleWhilev, .-_Z11doubleWhilev
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB3:
	.cfi_startproc
	mov	w2, 4
	mov	w0, 7
.L8:
	add	w1, w0, 96
	add	w0, w0, 102
	cmp	w1, 100
	csel	w1, w0, w1, lt
	subs	w2, w2, #1
	sub	w0, w1, #100
	bne	.L8
	ret
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
