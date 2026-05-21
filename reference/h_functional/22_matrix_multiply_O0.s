	.arch armv8-a
	.file	"22_matrix_multiply.cpp"
	.text
	.section	.rodata
	.align	2
	.type	_ZL8MAX_SIZE, %object
	.size	_ZL8MAX_SIZE, 4
_ZL8MAX_SIZE:
	.word	100
	.global	a
	.bss
	.align	3
	.type	a, %object
	.size	a, 40000
a:
	.zero	40000
	.global	b
	.align	3
	.type	b, %object
	.size	b, 40000
b:
	.zero	40000
	.global	res
	.align	3
	.type	res, %object
	.size	res, 40000
res:
	.zero	40000
	.global	n1
	.align	2
	.type	n1, %object
	.size	n1, 4
n1:
	.zero	4
	.global	m1
	.align	2
	.type	m1, %object
	.size	m1, 4
m1:
	.zero	4
	.global	n2
	.align	2
	.type	n2, %object
	.size	n2, 4
n2:
	.zero	4
	.global	m2
	.align	2
	.type	m2, %object
	.size	m2, 4
m2:
	.zero	4
	.text
	.align	2
	.global	_Z15matrix_multiplyv
	.type	_Z15matrix_multiplyv, %function
_Z15matrix_multiplyv:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	wzr, [sp, 4]
	b	.L2
.L7:
	str	wzr, [sp, 8]
	b	.L3
.L6:
	str	wzr, [sp, 12]
	b	.L4
.L5:
	adrp	x0, res
	add	x2, x0, :lo12:res
	ldrsw	x3, [sp, 8]
	ldrsw	x1, [sp, 4]
	mov	x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x3
	ldr	w2, [x2, x0, lsl 2]
	adrp	x0, a
	add	x3, x0, :lo12:a
	ldrsw	x4, [sp, 12]
	ldrsw	x1, [sp, 4]
	mov	x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x4
	ldr	w3, [x3, x0, lsl 2]
	adrp	x0, b
	add	x4, x0, :lo12:b
	ldrsw	x5, [sp, 8]
	ldrsw	x1, [sp, 12]
	mov	x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x5
	ldr	w0, [x4, x0, lsl 2]
	mul	w0, w3, w0
	add	w3, w2, w0
	adrp	x0, res
	add	x2, x0, :lo12:res
	ldrsw	x4, [sp, 8]
	ldrsw	x1, [sp, 4]
	mov	x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x4
	str	w3, [x2, x0, lsl 2]
	ldr	w0, [sp, 12]
	add	w0, w0, 1
	str	w0, [sp, 12]
.L4:
	adrp	x0, n1
	add	x0, x0, :lo12:n1
	ldr	w0, [x0]
	ldr	w1, [sp, 12]
	cmp	w1, w0
	blt	.L5
	ldr	w0, [sp, 8]
	add	w0, w0, 1
	str	w0, [sp, 8]
.L3:
	adrp	x0, n2
	add	x0, x0, :lo12:n2
	ldr	w0, [x0]
	ldr	w1, [sp, 8]
	cmp	w1, w0
	blt	.L6
	ldr	w0, [sp, 4]
	add	w0, w0, 1
	str	w0, [sp, 4]
.L2:
	adrp	x0, m1
	add	x0, x0, :lo12:m1
	ldr	w0, [x0]
	ldr	w1, [sp, 4]
	cmp	w1, w0
	blt	.L7
	nop
	nop
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z15matrix_multiplyv, .-_Z15matrix_multiplyv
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
	mov	w1, w0
	adrp	x0, m1
	add	x0, x0, :lo12:m1
	str	w1, [x0]
	bl	getint
	mov	w1, w0
	adrp	x0, n1
	add	x0, x0, :lo12:n1
	str	w1, [x0]
	str	wzr, [sp, 24]
	b	.L9
.L12:
	str	wzr, [sp, 28]
	b	.L10
.L11:
	bl	getint
	mov	w4, w0
	adrp	x0, a
	add	x2, x0, :lo12:a
	ldrsw	x3, [sp, 28]
	ldrsw	x1, [sp, 24]
	mov	x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x3
	str	w4, [x2, x0, lsl 2]
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L10:
	adrp	x0, n1
	add	x0, x0, :lo12:n1
	ldr	w0, [x0]
	ldr	w1, [sp, 28]
	cmp	w1, w0
	blt	.L11
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L9:
	adrp	x0, m1
	add	x0, x0, :lo12:m1
	ldr	w0, [x0]
	ldr	w1, [sp, 24]
	cmp	w1, w0
	blt	.L12
	bl	getint
	mov	w1, w0
	adrp	x0, m2
	add	x0, x0, :lo12:m2
	str	w1, [x0]
	bl	getint
	mov	w1, w0
	adrp	x0, n2
	add	x0, x0, :lo12:n2
	str	w1, [x0]
	str	wzr, [sp, 24]
	b	.L13
.L16:
	str	wzr, [sp, 28]
	b	.L14
.L15:
	bl	getint
	mov	w4, w0
	adrp	x0, b
	add	x2, x0, :lo12:b
	ldrsw	x3, [sp, 28]
	ldrsw	x1, [sp, 24]
	mov	x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x3
	str	w4, [x2, x0, lsl 2]
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L14:
	adrp	x0, n2
	add	x0, x0, :lo12:n2
	ldr	w0, [x0]
	ldr	w1, [sp, 28]
	cmp	w1, w0
	blt	.L15
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L13:
	adrp	x0, m2
	add	x0, x0, :lo12:m2
	ldr	w0, [x0]
	ldr	w1, [sp, 24]
	cmp	w1, w0
	blt	.L16
	bl	_Z15matrix_multiplyv
	str	wzr, [sp, 24]
	b	.L17
.L20:
	str	wzr, [sp, 28]
	b	.L18
.L19:
	adrp	x0, res
	add	x2, x0, :lo12:res
	ldrsw	x3, [sp, 28]
	ldrsw	x1, [sp, 24]
	mov	x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x3
	ldr	w0, [x2, x0, lsl 2]
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L18:
	adrp	x0, n2
	add	x0, x0, :lo12:n2
	ldr	w0, [x0]
	ldr	w1, [sp, 28]
	cmp	w1, w0
	blt	.L19
	mov	w0, 10
	bl	putch
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L17:
	adrp	x0, m1
	add	x0, x0, :lo12:m1
	ldr	w0, [x0]
	ldr	w1, [sp, 24]
	cmp	w1, w0
	blt	.L20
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
