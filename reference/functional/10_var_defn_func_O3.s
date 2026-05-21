	.arch armv8-a
	.file	"10_var_defn_func.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z4defnv
	.type	_Z4defnv, %function
_Z4defnv:
.LFB0:
	.cfi_startproc
	mov	w0, 4
	ret
	.cfi_endproc
.LFE0:
	.size	_Z4defnv, .-_Z4defnv
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB3:
	.cfi_startproc
	mov	w0, 4
	ret
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
