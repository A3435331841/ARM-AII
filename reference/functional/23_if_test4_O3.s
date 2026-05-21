	.arch armv8-a
	.file	"23_if_test4.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z10if_ifElse_v
	.type	_Z10if_ifElse_v, %function
_Z10if_ifElse_v:
.LFB0:
	.cfi_startproc
	mov	w0, 25
	ret
	.cfi_endproc
.LFE0:
	.size	_Z10if_ifElse_v, .-_Z10if_ifElse_v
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
