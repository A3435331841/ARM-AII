	.arch armv8-a
	.file	"43_logi_assign.cpp"
	.text
	.global	a
	.bss
	.align	2
	.type	a, %object
	.size	a, 4
a:
	.zero	4
	.global	b
	.align	2
	.type	b, %object
	.size	b, 4
b:
	.zero	4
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
	bl	getint
	mov	w1, w0
	adrp	x0, a
	add	x0, x0, :lo12:a
	str	w1, [x0]
	bl	getint
	mov	w1, w0
	adrp	x0, b
	add	x0, x0, :lo12:b
	str	w1, [x0]
	adrp	x0, a
	add	x0, x0, :lo12:a
	ldr	w1, [x0]
	adrp	x0, b
	add	x0, x0, :lo12:b
	ldr	w0, [x0]
	cmp	w1, w0
	bne	.L2
	adrp	x0, a
	add	x0, x0, :lo12:a
	ldr	w0, [x0]
	cmp	w0, 3
	beq	.L2
	mov	w0, 1
	str	w0, [sp, 28]
	b	.L3
.L2:
	str	wzr, [sp, 28]
.L3:
	ldr	w0, [sp, 28]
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
