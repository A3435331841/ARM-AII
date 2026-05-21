	.arch armv8-a
	.file	"30_continue.cpp"
	.text
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	mov	w1, 0
	mov	w0, 0
	.p2align 3,,7
.L4:
	cmp	w1, 50
	bne	.L6
	add	w0, w0, 156
	mov	w1, 54
.L6:
	add	w0, w0, w1
	add	w1, w1, 1
	cmp	w1, 100
	bne	.L4
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
