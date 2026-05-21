	.arch armv8-a
	.file	"06_func_name.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z1fv
	.type	_Z1fv, %function
_Z1fv:
.LFB0:
	.cfi_startproc
	mov	w0, 10
	ret
	.cfi_endproc
.LFE0:
	.size	_Z1fv, .-_Z1fv
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	mov	w0, 20
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
