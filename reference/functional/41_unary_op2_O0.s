	.arch armv8-a
	.file	"41_unary_op2.cpp"
	.text
	.align	2
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	mov	w0, 56
	str	w0, [sp, 24]
	mov	w0, 4
	str	w0, [sp, 28]
	ldr	w0, [sp, 24]
	add	w0, w0, 4
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 24]
	ldr	w0, [sp, 24]
	cmp	w0, 0
	cset	w0, eq
	and	w0, w0, 255
	neg	w0, w0
	cmp	w0, 0
	beq	.L2
	mov	w0, -1
	str	w0, [sp, 24]
	b	.L3
.L2:
	ldr	w0, [sp, 28]
	str	w0, [sp, 24]
.L3:
	ldr	w0, [sp, 24]
	bl	putint
	mov	w0, 0
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
