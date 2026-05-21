	.arch armv8-a
	.file	"38_op_priority4.cpp"
	.text
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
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
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -16
	.cfi_offset 20, -8
	adrp	x20, .LANCHOR0
	add	x19, x20, :lo12:.LANCHOR0
	bl	getint
	str	w0, [x20, #:lo12:.LANCHOR0]
	bl	getint
	str	w0, [x19, 4]
	bl	getint
	str	w0, [x19, 8]
	bl	getint
	str	w0, [x19, 12]
	bl	getint
	ldr	w1, [x20, #:lo12:.LANCHOR0]
	mov	w2, w0
	ldp	w6, w4, [x19, 4]
	str	w2, [x19, 16]
	ldr	w5, [x19, 12]
	mov	w0, 1
	sdiv	w3, w1, w4
	msub	w7, w6, w4, w1
	sub	w3, w5, w3
	cmp	w7, w3
	beq	.L7
.L1:
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 32
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L7:
	.cfi_restore_state
	mul	w3, w1, w6
	add	w5, w5, w2
	sdiv	w2, w3, w4
	cmp	w2, w5
	beq	.L1
	add	w1, w1, w6
	add	w1, w1, w4
	cmp	w1, w5
	cset	w0, eq
	b	.L1
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.global	e
	.global	d
	.global	c
	.global	b
	.global	a
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	a, %object
	.size	a, 4
a:
	.zero	4
	.type	b, %object
	.size	b, 4
b:
	.zero	4
	.type	c, %object
	.size	c, 4
c:
	.zero	4
	.type	d, %object
	.size	d, 4
d:
	.zero	4
	.type	e, %object
	.size	e, 4
e:
	.zero	4
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
