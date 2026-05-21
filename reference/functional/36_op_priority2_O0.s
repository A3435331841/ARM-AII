	.arch armv8-a
	.file	"36_op_priority2.cpp"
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
	str	w0, [sp]
	mov	w0, 4
	str	w0, [sp, 4]
	mov	w0, 2
	str	w0, [sp, 8]
	mov	w0, 2
	str	w0, [sp, 12]
	ldr	w1, [sp, 8]
	ldr	w0, [sp]
	add	w1, w1, w0
	ldr	w2, [sp, 4]
	ldr	w0, [sp, 12]
	sub	w0, w2, w0
	mul	w0, w1, w0
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
