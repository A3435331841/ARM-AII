	.arch armv8-a
	.file	"40_unary_op.cpp"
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
	str	w0, [sp, 12]
	ldr	w0, [sp, 12]
	cmp	w0, 0
	cset	w0, eq
	and	w0, w0, 255
	neg	w0, w0
	cmp	w0, 0
	beq	.L2
	mov	w0, -1
	str	w0, [sp, 12]
	b	.L3
.L2:
	str	wzr, [sp, 12]
.L3:
	ldr	w0, [sp, 12]
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
