	.arch armv8-a
	.file	"54_hidden_var.cpp"
	.text
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	w0, 3
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	adrp	x20, .LANCHOR0
	add	x19, x20, :lo12:.LANCHOR0
	str	x21, [sp, 32]
	.cfi_offset 21, -16
	bl	putint
	mov	w0, 3
	bl	putint
	mov	w0, 1
	bl	putint
	mov	w0, 10
	bl	putch
	mov	w0, 1
	bl	putint
	mov	w0, 10
	bl	putch
	mov	w21, 1
	mov	w0, 2
	str	w21, [x19, 8]
	bl	putint
	mov	w0, w21
	bl	putint
	mov	w0, 8
	bl	putint
	mov	w0, 10
	bl	putch
	ldr	w0, [x19, 16]
	bl	putint
	mov	w0, 10
	bl	putch
	ldr	w0, [x20, #:lo12:.LANCHOR0]
	bl	putint
	ldr	w0, [x19, 4]
	bl	putint
	ldr	w0, [x19, 8]
	bl	putint
	ldr	w0, [x19, 12]
	bl	putint
	mov	w0, 10
	bl	putch
	mov	w0, 0
	ldp	x19, x20, [sp, 16]
	ldr	x21, [sp, 32]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.global	c
	.global	b
	.data
	.align	4
	.set	.LANCHOR0,. + 0
	.type	c, %object
	.size	c, 16
c:
	.word	6
	.word	7
	.word	8
	.word	9
	.type	b, %object
	.size	b, 4
b:
	.word	5
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
