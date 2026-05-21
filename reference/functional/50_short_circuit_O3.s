	.arch armv8-a
	.file	"50_short_circuit.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z4funci
	.type	_Z4funci, %function
_Z4funci:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	x19, [sp, 16]
	.cfi_offset 19, -16
	adrp	x19, .LANCHOR0
	ldr	w1, [x19, #:lo12:.LANCHOR0]
	add	w0, w0, w1
	str	w0, [x19, #:lo12:.LANCHOR0]
	bl	putint
	ldr	w0, [x19, #:lo12:.LANCHOR0]
	ldr	x19, [sp, 16]
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z4funci, .-_Z4funci
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	x19, [sp, 16]
	.cfi_offset 19, -16
	adrp	x19, .LANCHOR0
	bl	getint
	cmp	w0, 10
	bgt	.L12
.L5:
	bl	getint
	cmp	w0, 11
	bgt	.L13
.L6:
	bl	getint
	cmp	w0, 99
	bgt	.L14
.L7:
	bl	getint
	cmp	w0, 100
	bgt	.L15
.L8:
	ldr	w0, [x19, #:lo12:.LANCHOR0]
	add	w0, w0, 99
	str	w0, [x19, #:lo12:.LANCHOR0]
	bl	putint
	ldr	w0, [x19, #:lo12:.LANCHOR0]
	cbz	w0, .L16
.L9:
	mov	w0, 0
	ldr	x19, [sp, 16]
	ldp	x29, x30, [sp], 32
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret
.L12:
	.cfi_restore_state
	ldr	w1, [x19, #:lo12:.LANCHOR0]
	add	w0, w0, w1
	str	w0, [x19, #:lo12:.LANCHOR0]
	bl	putint
	b	.L5
.L16:
	mov	w0, 100
	str	w0, [x19, #:lo12:.LANCHOR0]
	bl	putint
	b	.L9
.L15:
	ldr	w1, [x19, #:lo12:.LANCHOR0]
	add	w0, w0, w1
	str	w0, [x19, #:lo12:.LANCHOR0]
	bl	putint
	b	.L8
.L14:
	ldr	w1, [x19, #:lo12:.LANCHOR0]
	add	w0, w0, w1
	str	w0, [x19, #:lo12:.LANCHOR0]
	bl	putint
	b	.L7
.L13:
	ldr	w1, [x19, #:lo12:.LANCHOR0]
	add	w0, w0, w1
	str	w0, [x19, #:lo12:.LANCHOR0]
	bl	putint
	b	.L6
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.global	g
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	g, %object
	.size	g, 4
g:
	.zero	4
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
