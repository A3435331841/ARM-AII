	.arch armv8-a
	.file	"48_assign_complex_expr.cpp"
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
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	mov	w2, w0
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 32]
	sub	w0, w1, w0
	add	w1, w2, w0
	mov	w2, -3
	ldr	w0, [sp, 36]
	sub	w0, w2, w0
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	sub	w0, w1, w0
	str	w0, [sp, 44]
	ldr	w0, [sp, 44]
	bl	putint
	ldr	w0, [sp, 40]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	add	w1, w0, 67
	ldr	w2, [sp, 32]
	ldr	w0, [sp, 28]
	sub	w0, w2, w0
	add	w1, w1, w0
	ldr	w0, [sp, 36]
	add	w0, w0, 2
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	add	w0, w1, w0
	str	w0, [sp, 44]
	ldr	w0, [sp, 44]
	add	w0, w0, 3
	str	w0, [sp, 44]
	ldr	w0, [sp, 44]
	bl	putint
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
