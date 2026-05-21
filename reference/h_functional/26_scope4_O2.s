	.arch armv8-a
	.file	"26_scope4.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z4getAv
	.type	_Z4getAv, %function
_Z4getAv:
.LFB0:
	.cfi_startproc
	adrp	x1, .LANCHOR0
	ldr	w0, [x1, #:lo12:.LANCHOR0]
	add	w0, w0, 1
	str	w0, [x1, #:lo12:.LANCHOR0]
	ret
	.cfi_endproc
.LFE0:
	.size	_Z4getAv, .-_Z4getAv
	.align	2
	.p2align 4,,11
	.global	_Z2f1i
	.type	_Z2f1i, %function
_Z2f1i:
.LFB1:
	.cfi_startproc
	adrp	x2, .LANCHOR0
	add	x3, x2, :lo12:.LANCHOR0
	ldr	w1, [x2, #:lo12:.LANCHOR0]
	ldr	w5, [x3, 4]
	add	w4, w1, 1
	add	w1, w1, 2
	add	w0, w0, w5
	str	w1, [x2, #:lo12:.LANCHOR0]
	add	w1, w1, w4, lsl 1
	add	w1, w1, w0
	add	w1, w1, w4
	str	w1, [x3, 4]
	ret
	.cfi_endproc
.LFE1:
	.size	_Z2f1i, .-_Z2f1i
	.align	2
	.p2align 4,,11
	.global	_Z2f2v
	.type	_Z2f2v, %function
_Z2f2v:
.LFB2:
	.cfi_startproc
	adrp	x2, .LANCHOR0
	add	x0, x2, :lo12:.LANCHOR0
	ldr	w3, [x2, #:lo12:.LANCHOR0]
	ldp	w4, w1, [x0, 4]
	add	w3, w3, 1
	str	w3, [x2, #:lo12:.LANCHOR0]
	add	w1, w4, w1, lsl 1
	str	w1, [x0, 4]
	ret
	.cfi_endproc
.LFE2:
	.size	_Z2f2v, .-_Z2f2v
	.align	2
	.p2align 4,,11
	.global	_Z2f3v
	.type	_Z2f3v, %function
_Z2f3v:
.LFB3:
	.cfi_startproc
	adrp	x2, .LANCHOR0
	add	x4, x2, :lo12:.LANCHOR0
	ldr	w0, [x2, #:lo12:.LANCHOR0]
	ldr	w5, [x4, 4]
	add	w3, w0, 1
	add	w1, w0, 2
	add	w3, w3, w5
	add	w0, w0, 3
	add	w1, w3, w1, lsl 1
	str	w0, [x2, #:lo12:.LANCHOR0]
	str	w1, [x4, 4]
	ret
	.cfi_endproc
.LFE3:
	.size	_Z2f3v, .-_Z2f3v
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB4:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	adrp	x8, .LANCHOR0
	add	x6, x8, :lo12:.LANCHOR0
	mov	x29, sp
	ldr	w1, [x8, #:lo12:.LANCHOR0]
	add	w7, w1, 2
	add	w1, w1, 1
	mov	w0, w7
	str	w7, [x8, #:lo12:.LANCHOR0]
	stp	w1, w1, [x6, 4]
	bl	_Z2f1i
	bl	_Z2f2v
	bl	_Z2f3v
	mov	w0, w7
	bl	_Z2f1i
	bl	_Z2f2v
	bl	_Z2f3v
	ldr	w1, [x8, #:lo12:.LANCHOR0]
	mov	w0, w7
	add	w1, w1, 1
	str	w1, [x8, #:lo12:.LANCHOR0]
	bl	_Z2f1i
	bl	_Z2f2v
	bl	_Z2f3v
	ldr	w0, [x8, #:lo12:.LANCHOR0]
	add	w0, w0, 2
	str	w0, [x8, #:lo12:.LANCHOR0]
	bl	_Z2f1i
	bl	_Z2f2v
	bl	_Z2f3v
	ldr	w0, [x8, #:lo12:.LANCHOR0]
	add	w0, w0, 1
	str	w0, [x8, #:lo12:.LANCHOR0]
	bl	_Z2f1i
	bl	_Z2f2v
	bl	_Z2f3v
	ldr	w0, [x8, #:lo12:.LANCHOR0]
	add	w0, w0, 1
	str	w0, [x8, #:lo12:.LANCHOR0]
	bl	_Z2f1i
	bl	_Z2f2v
	bl	_Z2f3v
	mov	w0, w7
	bl	_Z2f1i
	bl	_Z2f2v
	bl	_Z2f3v
	ldr	w3, [x8, #:lo12:.LANCHOR0]
	mov	w5, 0
	ldp	w0, w9, [x6, 4]
.L9:
	add	w1, w3, 1
	add	w2, w7, w0
	add	w4, w3, 2
	add	w2, w2, w1, lsl 1
	add	w8, w3, 7
	add	w2, w2, w4
	add	w4, w3, 4
	add	w2, w2, w1
	add	w1, w3, 5
	add	w2, w2, w9, lsl 1
	add	w12, w3, 8
	add	w2, w2, w4
	add	w10, w3, 11
	add	w1, w2, w1, lsl 1
	str	w1, [x6, 4]
	add	w11, w3, 10
	add	w1, w1, w7
	cmp	w5, 1
	beq	.L12
	add	w1, w1, w8, lsl 1
	add	w3, w3, 13
	add	w1, w1, w12
	add	w5, w5, 1
	add	w1, w1, w8
	mov	w7, w3
	add	w1, w1, w9, lsl 1
	add	w1, w1, w11
	add	w0, w1, w10, lsl 1
	stp	w3, w0, [x6]
	cmp	w5, 3
	bne	.L9
	bl	putint
	mov	w0, 0
	ldp	x29, x30, [sp], 16
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
.L12:
	.cfi_restore_state
	mov	w0, w8
	str	w8, [x6]
	bl	_Z2f1i
	bl	_Z2f2v
	bl	_Z2f3v
	ldr	w9, [x6, 8]
	ldp	w3, w0, [x6]
	mov	w5, 2
	b	.L9
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.global	count
	.global	sum
	.global	a
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	count, %object
	.size	count, 4
count:
	.zero	4
	.type	sum, %object
	.size	sum, 4
sum:
	.zero	4
	.type	a, %object
	.size	a, 4
a:
	.zero	4
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
