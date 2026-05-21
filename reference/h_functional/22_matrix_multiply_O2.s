	.arch armv8-a
	.file	"22_matrix_multiply.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z15matrix_multiplyv
	.type	_Z15matrix_multiplyv, %function
_Z15matrix_multiplyv:
.LFB0:
	.cfi_startproc
	adrp	x0, .LANCHOR0
	add	x1, x0, :lo12:.LANCHOR0
	ldr	w0, [x0, #:lo12:.LANCHOR0]
	cmp	w0, 0
	ble	.L1
	ldp	w14, w5, [x1, 4]
	adrp	x6, a
	add	x6, x6, :lo12:a
	sub	w0, w0, #1
	add	x10, x6, 400
	mov	w3, 400
	sub	w9, w14, #1
	adrp	x13, b
	add	x13, x13, :lo12:b
	adrp	x11, res
	add	x2, x13, 4
	umaddl	x12, w0, w3, x10
	add	x11, x11, :lo12:res
	add	x9, x2, w9, uxtw 2
	.p2align 3,,7
.L3:
	mov	x7, x13
	mov	x8, x11
	cmp	w14, 0
	ble	.L5
	.p2align 3,,7
.L8:
	cmp	w5, 0
	ble	.L7
	ldr	w2, [x8]
	mov	x1, x7
	mov	x0, 0
	.p2align 3,,7
.L4:
	ldr	w4, [x6, x0, lsl 2]
	add	x0, x0, 1
	ldr	w3, [x1]
	add	x1, x1, 400
	madd	w2, w4, w3, w2
	cmp	w5, w0
	bgt	.L4
	str	w2, [x8]
.L7:
	add	x7, x7, 4
	add	x8, x8, 4
	cmp	x7, x9
	bne	.L8
.L5:
	add	x11, x11, 400
	mov	x6, x10
	cmp	x10, x12
	beq	.L1
	add	x10, x10, 400
	b	.L3
.L1:
	ret
	.cfi_endproc
.LFE0:
	.size	_Z15matrix_multiplyv, .-_Z15matrix_multiplyv
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	adrp	x20, .LANCHOR0
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	add	x22, x20, :lo12:.LANCHOR0
	str	x23, [sp, 48]
	.cfi_offset 23, -16
	bl	getint
	str	w0, [x20, #:lo12:.LANCHOR0]
	bl	getint
	ldr	w1, [x20, #:lo12:.LANCHOR0]
	str	w0, [x22, 8]
	cmp	w1, 0
	ble	.L14
	adrp	x21, a
	add	x21, x21, :lo12:a
	mov	w23, 0
	.p2align 3,,7
.L15:
	mov	x19, 0
	cmp	w0, 0
	ble	.L17
	.p2align 3,,7
.L16:
	bl	getint
	str	w0, [x21, x19, lsl 2]
	ldr	w1, [x22, 8]
	add	x19, x19, 1
	cmp	w1, w19
	bgt	.L16
.L17:
	ldr	w0, [x22]
	add	w23, w23, 1
	add	x21, x21, 400
	cmp	w0, w23
	ble	.L14
	ldr	w0, [x22, 8]
	b	.L15
	.p2align 2,,3
.L14:
	add	x21, x20, :lo12:.LANCHOR0
	bl	getint
	str	w0, [x21, 12]
	bl	getint
	ldr	w1, [x21, 12]
	str	w0, [x21, 4]
	cmp	w1, 0
	ble	.L18
	adrp	x22, b
	add	x22, x22, :lo12:b
	mov	w23, 0
	.p2align 3,,7
.L19:
	mov	x19, 0
	cmp	w0, 0
	ble	.L21
	.p2align 3,,7
.L20:
	bl	getint
	str	w0, [x22, x19, lsl 2]
	ldr	w1, [x21, 4]
	add	x19, x19, 1
	cmp	w1, w19
	bgt	.L20
.L21:
	ldr	w0, [x21, 12]
	add	w23, w23, 1
	add	x22, x22, 400
	cmp	w0, w23
	ble	.L18
	ldr	w0, [x21, 4]
	b	.L19
	.p2align 2,,3
.L18:
	bl	_Z15matrix_multiplyv
	ldr	w0, [x20, #:lo12:.LANCHOR0]
	cmp	w0, 0
	ble	.L22
	adrp	x21, res
	add	x20, x20, :lo12:.LANCHOR0
	add	x21, x21, :lo12:res
	mov	w22, 0
	.p2align 3,,7
.L23:
	ldr	w0, [x20, 4]
	mov	x19, 0
	cmp	w0, 0
	ble	.L25
	.p2align 3,,7
.L24:
	ldr	w0, [x21, x19, lsl 2]
	add	x19, x19, 1
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	w0, [x20, 4]
	cmp	w0, w19
	bgt	.L24
.L25:
	mov	w0, 10
	bl	putch
	ldr	w0, [x20]
	add	w22, w22, 1
	add	x21, x21, 400
	cmp	w0, w22
	bgt	.L23
.L22:
	mov	w0, 0
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldr	x23, [sp, 48]
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 23
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.global	m2
	.global	n2
	.global	m1
	.global	n1
	.global	res
	.global	b
	.global	a
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	m1, %object
	.size	m1, 4
m1:
	.zero	4
	.type	n2, %object
	.size	n2, 4
n2:
	.zero	4
	.type	n1, %object
	.size	n1, 4
n1:
	.zero	4
	.type	m2, %object
	.size	m2, 4
m2:
	.zero	4
	.type	res, %object
	.size	res, 40000
res:
	.zero	40000
	.type	b, %object
	.size	b, 40000
b:
	.zero	40000
	.type	a, %object
	.size	a, 40000
a:
	.zero	40000
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
