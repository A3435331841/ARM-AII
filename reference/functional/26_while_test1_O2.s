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
	.p2align 3,,7
.L2:
	mov	w1, w0
	add	w0, w0, 6
	cmp	w0, 99
	ble	.L2
	sub	w0, w1, #94
	subs	w2, w2, #1
	bne	.L2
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
	.p2align 3,,7
.L8:
	mov	w1, w0
	add	w0, w0, 6
	cmp	w0, 99
	ble	.L8
	sub	w0, w1, #94
	subs	w2, w2, #1
	bne	.L8
	ret
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
