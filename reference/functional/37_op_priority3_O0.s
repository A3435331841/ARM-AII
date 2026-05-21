	.arch armv8-a
	.file	"37_op_priority3.cpp"
	.text
	.align	2
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	mov	w0, 10
	str	w0, [sp, 8]
	mov	w0, 30
	str	w0, [sp, 12]
	ldr	w0, [sp, 8]
	add	w1, w0, 5
	ldr	w0, [sp, 12]
	add	w0, w1, w0
	sub	w0, w0, #5
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
