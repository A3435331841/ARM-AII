	.arch armv8-a
	.file	"22_if_test3.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z8ififElsev
	.type	_Z8ififElsev, %function
_Z8ififElsev:
.LFB0:
	.cfi_startproc
	mov	w0, 25
	ret
	.cfi_endproc
.LFE0:
	.size	_Z8ififElsev, .-_Z8ififElsev
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB3:
	.cfi_startproc
	mov	w0, 25
	ret
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
