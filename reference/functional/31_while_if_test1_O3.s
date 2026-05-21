	.arch armv8-a
	.file	"31_while_if_test1.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z7whileIfv
	.type	_Z7whileIfv, %function
_Z7whileIfv:
.LFB0:
	.cfi_startproc
	mov	w0, 198
	ret
	.cfi_endproc
.LFE0:
	.size	_Z7whileIfv, .-_Z7whileIfv
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB3:
	.cfi_startproc
	mov	w0, 198
	ret
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
