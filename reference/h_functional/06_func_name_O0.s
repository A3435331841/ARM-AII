	.arch armv8-a
	.file	"06_func_name.cpp"
	.text
	.align	2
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
	.align	2
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	mov	w0, 20
	str	w0, [sp, 12]
	ldr	w0, [sp, 12]
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
