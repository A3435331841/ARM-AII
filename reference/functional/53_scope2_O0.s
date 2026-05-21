	.arch armv8-a
	.file	"53_scope2.cpp"
	.text
	.global	k
	.bss
	.align	2
	.type	k, %object
	.size	k, 4
k:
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
	adrp	x0, k
	add	x0, x0, :lo12:k
	mov	w1, 3389
	str	w1, [x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w1, [x0]
	mov	w0, 9999
	cmp	w1, w0
	bgt	.L2
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, k
	add	x0, x0, :lo12:k
	str	w1, [x0]
	mov	w0, 112
	str	w0, [sp, 16]
	b	.L3
.L4:
	ldr	w0, [sp, 16]
	sub	w0, w0, #88
	str	w0, [sp, 16]
	ldr	w0, [sp, 16]
	cmp	w0, 999
	bgt	.L3
	mov	w0, 9
	str	w0, [sp, 20]
	mov	w0, 11
	str	w0, [sp, 24]
	mov	w0, 10
	str	w0, [sp, 20]
	ldr	w1, [sp, 16]
	ldr	w0, [sp, 20]
	sub	w0, w1, w0
	str	w0, [sp, 16]
	mov	w0, 11
	str	w0, [sp, 28]
	ldr	w1, [sp, 16]
	ldr	w0, [sp, 28]
	add	w0, w1, w0
	ldr	w1, [sp, 24]
	add	w0, w1, w0
	str	w0, [sp, 16]
.L3:
	ldr	w0, [sp, 16]
	cmp	w0, 10
	bgt	.L4
	ldr	w0, [sp, 16]
	bl	putint
.L2:
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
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
