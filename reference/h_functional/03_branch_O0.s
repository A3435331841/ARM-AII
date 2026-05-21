	.arch armv8-a
	.file	"03_branch.cpp"
	.text
	.align	2
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	mov	w0, 1
	str	w0, [sp, 8]
	mov	w0, 2
	str	w0, [sp, 12]
	mov	w0, 3
	str	w0, [sp, 16]
	mov	w0, 4
	str	w0, [sp, 20]
	mov	w0, 5
	str	w0, [sp, 24]
	mov	w0, 6
	str	w0, [sp, 28]
	mov	w0, 10
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
