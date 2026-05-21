	.arch armv8-a
	.file	"39_op_priority5.cpp"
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
	adrp	x0, .LANCHOR0
	adrp	x1, .LANCHOR1
	add	x3, x0, :lo12:.LANCHOR0
	mov	x29, sp
	ldr	w2, [x0, #:lo12:.LANCHOR0]
	ldr	w0, [x1, #:lo12:.LANCHOR1]
	ldr	w5, [x3, 12]
	ldp	w4, w1, [x3, 4]
	str	x19, [sp, 16]
	.cfi_offset 19, -16
	mul	w3, w2, w0
	add	w5, w1, w5
	sdiv	w3, w3, w4
	cmp	w3, w5
	beq	.L7
.L2:
	sdiv	w3, w2, w4
	msub	w0, w0, w4, w2
	sub	w1, w1, w3
	cmp	w0, w1
	cset	w19, eq
.L3:
	mov	w0, w19
	bl	putint
	mov	w0, w19
	ldr	x19, [sp, 16]
	ldp	x29, x30, [sp], 32
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret
.L7:
	.cfi_restore_state
	add	w5, w2, w0
	madd	w5, w5, w2, w4
	cmp	w3, w5
	blt	.L2
	mov	w19, 1
	b	.L3
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.global	e
	.global	d
	.global	c
	.global	b
	.global	a
	.data
	.align	2
	.set	.LANCHOR0,. + 0
	.type	a, %object
	.size	a, 4
a:
	.word	1
	.type	c, %object
	.size	c, 4
c:
	.word	1
	.type	d, %object
	.size	d, 4
d:
	.word	2
	.type	e, %object
	.size	e, 4
e:
	.word	4
	.bss
	.align	2
	.set	.LANCHOR1,. + 0
	.type	b, %object
	.size	b, 4
b:
	.zero	4
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
