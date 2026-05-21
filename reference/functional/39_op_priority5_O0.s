	.arch armv8-a
	.file	"39_op_priority5.cpp"
	.text
	.global	a
	.data
	.align	2
	.type	a, %object
	.size	a, 4
a:
	.word	1
	.global	b
	.bss
	.align	2
	.type	b, %object
	.size	b, 4
b:
	.zero	4
	.global	c
	.data
	.align	2
	.type	c, %object
	.size	c, 4
c:
	.word	1
	.global	d
	.align	2
	.type	d, %object
	.size	d, 4
d:
	.word	2
	.global	e
	.align	2
	.type	e, %object
	.size	e, 4
e:
	.word	4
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
	str	wzr, [sp, 28]
	adrp	x0, a
	add	x0, x0, :lo12:a
	ldr	w1, [x0]
	adrp	x0, b
	add	x0, x0, :lo12:b
	ldr	w0, [x0]
	mul	w1, w1, w0
	adrp	x0, c
	add	x0, x0, :lo12:c
	ldr	w0, [x0]
	sdiv	w1, w1, w0
	adrp	x0, e
	add	x0, x0, :lo12:e
	ldr	w2, [x0]
	adrp	x0, d
	add	x0, x0, :lo12:d
	ldr	w0, [x0]
	add	w0, w2, w0
	cmp	w1, w0
	bne	.L2
	adrp	x0, a
	add	x0, x0, :lo12:a
	ldr	w1, [x0]
	adrp	x0, b
	add	x0, x0, :lo12:b
	ldr	w0, [x0]
	add	w1, w1, w0
	adrp	x0, a
	add	x0, x0, :lo12:a
	ldr	w0, [x0]
	mul	w1, w1, w0
	adrp	x0, c
	add	x0, x0, :lo12:c
	ldr	w0, [x0]
	add	w1, w1, w0
	adrp	x0, d
	add	x0, x0, :lo12:d
	ldr	w2, [x0]
	adrp	x0, e
	add	x0, x0, :lo12:e
	ldr	w0, [x0]
	add	w0, w2, w0
	cmp	w1, w0
	ble	.L3
.L2:
	adrp	x0, a
	add	x0, x0, :lo12:a
	ldr	w1, [x0]
	adrp	x0, b
	add	x0, x0, :lo12:b
	ldr	w2, [x0]
	adrp	x0, c
	add	x0, x0, :lo12:c
	ldr	w0, [x0]
	mul	w0, w2, w0
	sub	w1, w1, w0
	adrp	x0, d
	add	x0, x0, :lo12:d
	ldr	w2, [x0]
	adrp	x0, a
	add	x0, x0, :lo12:a
	ldr	w3, [x0]
	adrp	x0, c
	add	x0, x0, :lo12:c
	ldr	w0, [x0]
	sdiv	w0, w3, w0
	sub	w0, w2, w0
	cmp	w1, w0
	bne	.L4
.L3:
	mov	w0, 1
	str	w0, [sp, 28]
.L4:
	ldr	w0, [sp, 28]
	bl	putint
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
