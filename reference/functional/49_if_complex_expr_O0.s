	.arch armv8-a
	.file	"49_if_complex_expr.cpp"
	.text
	.align	2
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	mov	w0, 5
	str	w0, [sp, 28]
	mov	w0, 5
	str	w0, [sp, 32]
	mov	w0, 1
	str	w0, [sp, 36]
	mov	w0, -2
	str	w0, [sp, 40]
	mov	w0, 2
	str	w0, [sp, 44]
	ldr	w0, [sp, 40]
	cmn	w0, #1
	blt	.L2
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 32]
	cmp	w1, w0
	beq	.L3
	ldr	w0, [sp, 36]
	add	w0, w0, 3
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L3
.L2:
	ldr	w0, [sp, 44]
	bl	putint
.L3:
	ldr	w0, [sp, 40]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	cmn	w0, #67
	blt	.L4
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 32]
	cmp	w1, w0
	beq	.L5
	ldr	w0, [sp, 36]
	add	w0, w0, 2
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L5
.L4:
	mov	w0, 4
	str	w0, [sp, 44]
	ldr	w0, [sp, 44]
	bl	putint
.L5:
	mov	w0, 0
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
