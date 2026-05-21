	.arch armv8-a
	.file	"transpose2.cpp"
	.text
	.global	matrix
	.bss
	.align	3
	.type	matrix, %object
	.size	matrix, 80000000
matrix:
	.zero	80000000
	.global	a
	.align	3
	.type	a, %object
	.size	a, 400000
a:
	.zero	400000
	.text
	.align	2
	.global	_Z9transposeiPii
	.type	_Z9transposeiPii, %function
_Z9transposeiPii:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	w0, [sp, 12]
	str	x1, [sp]
	str	w2, [sp, 8]
	ldr	w1, [sp, 12]
	ldr	w0, [sp, 8]
	sdiv	w0, w1, w0
	str	w0, [sp, 24]
	str	wzr, [sp, 16]
	str	wzr, [sp, 20]
	b	.L2
.L6:
	str	wzr, [sp, 20]
	b	.L3
.L5:
	ldr	w1, [sp, 16]
	ldr	w0, [sp, 20]
	cmp	w1, w0
	bge	.L4
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	str	w0, [sp, 20]
	b	.L3
.L4:
	ldr	w1, [sp, 16]
	ldr	w0, [sp, 8]
	mul	w1, w1, w0
	ldr	w0, [sp, 20]
	add	w0, w1, w0
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w0, [x0]
	str	w0, [sp, 28]
	ldr	w1, [sp, 16]
	ldr	w0, [sp, 8]
	mul	w1, w1, w0
	ldr	w0, [sp, 20]
	add	w0, w1, w0
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x1, x1, x0
	ldr	w2, [sp, 20]
	ldr	w0, [sp, 24]
	mul	w2, w2, w0
	ldr	w0, [sp, 16]
	add	w0, w2, w0
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x2, [sp]
	add	x0, x2, x0
	ldr	w1, [x1]
	str	w1, [x0]
	ldr	w1, [sp, 16]
	ldr	w0, [sp, 8]
	mul	w1, w1, w0
	ldr	w0, [sp, 20]
	add	w0, w1, w0
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w1, [sp, 28]
	str	w1, [x0]
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	str	w0, [sp, 20]
.L3:
	ldr	w1, [sp, 20]
	ldr	w0, [sp, 8]
	cmp	w1, w0
	blt	.L5
	ldr	w0, [sp, 16]
	add	w0, w0, 1
	str	w0, [sp, 16]
.L2:
	ldr	w1, [sp, 16]
	ldr	w0, [sp, 24]
	cmp	w1, w0
	blt	.L6
	mov	w0, -1
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z9transposeiPii, .-_Z9transposeiPii
	.align	2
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
	bl	getint
	str	w0, [sp, 24]
	adrp	x0, a
	add	x0, x0, :lo12:a
	bl	getarray
	str	w0, [sp, 28]
	bl	starttime
	str	wzr, [sp, 16]
	b	.L9
.L11:
	adrp	x0, matrix
	add	x0, x0, :lo12:matrix
	ldrsw	x1, [sp, 16]
	ldr	w2, [sp, 16]
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 16]
	and	w0, w0, 3
	cmp	w0, 0
	bne	.L10
	adrp	x0, matrix
	add	x0, x0, :lo12:matrix
	ldrsw	x1, [sp, 16]
	mov	w2, 4
	str	w2, [x0, x1, lsl 2]
.L10:
	ldr	w0, [sp, 16]
	add	w0, w0, 1
	str	w0, [sp, 16]
.L9:
	ldr	w1, [sp, 16]
	ldr	w0, [sp, 24]
	cmp	w1, w0
	blt	.L11
	str	wzr, [sp, 16]
	b	.L12
.L13:
	adrp	x0, a
	add	x0, x0, :lo12:a
	ldrsw	x1, [sp, 16]
	ldr	w0, [x0, x1, lsl 2]
	mov	w2, w0
	adrp	x0, matrix
	add	x1, x0, :lo12:matrix
	ldr	w0, [sp, 24]
	bl	_Z9transposeiPii
	ldr	w0, [sp, 16]
	add	w0, w0, 1
	str	w0, [sp, 16]
.L12:
	ldr	w1, [sp, 16]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	blt	.L13
	str	wzr, [sp, 20]
	str	wzr, [sp, 16]
	b	.L14
.L15:
	ldr	w0, [sp, 16]
	mul	w1, w0, w0
	adrp	x0, matrix
	add	x0, x0, :lo12:matrix
	ldrsw	x2, [sp, 16]
	ldr	w0, [x0, x2, lsl 2]
	mul	w0, w1, w0
	ldr	w1, [sp, 20]
	add	w0, w1, w0
	str	w0, [sp, 20]
	ldr	w0, [sp, 16]
	add	w0, w0, 1
	str	w0, [sp, 16]
.L14:
	ldr	w1, [sp, 16]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	blt	.L15
	ldr	w0, [sp, 20]
	cmp	w0, 0
	bge	.L16
	ldr	w0, [sp, 20]
	neg	w0, w0
	str	w0, [sp, 20]
.L16:
	bl	stoptime
	ldr	w0, [sp, 20]
	bl	putint
	mov	w0, 10
	bl	putch
	mov	w0, 0
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
