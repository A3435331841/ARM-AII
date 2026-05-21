	.arch armv8-a
	.file	"70_dijkstra.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z8Dijkstrav
	.type	_Z8Dijkstrav, %function
_Z8Dijkstrav:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	adrp	x0, .LANCHOR0
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	ldr	w19, [x0, #:lo12:.LANCHOR0]
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -16
	.cfi_offset 22, -8
	add	x21, x0, :lo12:.LANCHOR0
	cmp	w19, 0
	ble	.L2
	sbfiz	x22, x19, 2, 32
	add	x20, x21, 1104
	mov	x2, x22
	add	x1, x21, 148
	add	x0, x21, 20
	bl	memcpy
	mov	x2, x22
	add	x0, x21, 1108
	mov	w1, 0
	bl	memset
	mov	w8, 1
	str	w8, [x20, 4]
	cmp	w19, w8
	ble	.L1
	add	x2, x21, 16
	mov	w10, w8
	add	x9, x21, 80
	mov	w5, 65534
	.p2align 3,,7
.L8:
	mov	x0, 1
	mov	w4, 0
	mov	w3, 65535
	.p2align 3,,7
.L5:
	ldr	w1, [x2, x0, lsl 2]
	cmp	w3, w1
	ble	.L4
	ldr	w6, [x20, x0, lsl 2]
	cmp	w6, 0
	csel	w4, w0, w4, eq
	csel	w3, w3, w1, ne
.L4:
	add	x0, x0, 1
	cmp	w19, w0
	bge	.L5
	sxtw	x4, w4
	mov	x0, 1
	add	x3, x9, x4, lsl 6
	str	w10, [x20, x4, lsl 2]
	.p2align 3,,7
.L7:
	ldr	w1, [x3, x0, lsl 2]
	cmp	w1, w5
	bgt	.L6
	ldr	w7, [x2, x4, lsl 2]
	ldr	w6, [x2, x0, lsl 2]
	add	w1, w1, w7
	cmp	w6, w1
	ble	.L6
	str	w1, [x2, x0, lsl 2]
.L6:
	add	x0, x0, 1
	cmp	w19, w0
	bge	.L7
	add	w8, w8, 1
	cmp	w19, w8
	bne	.L8
.L1:
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 48
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L2:
	.cfi_restore_state
	mov	w0, 1
	str	w0, [x21, 1108]
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z8Dijkstrav, .-_Z8Dijkstrav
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
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	adrp	x21, .LANCHOR0
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	bl	getint
	add	x19, x21, :lo12:.LANCHOR0
	str	w0, [x21, #:lo12:.LANCHOR0]
	bl	getint
	ldr	w5, [x21, #:lo12:.LANCHOR0]
	str	w0, [x19, 1168]
	cmp	w5, 0
	ble	.L15
	adrp	x1, .LC0
	and	w13, w5, -4
	movi	v2.4s, 0xff, msl 8
	add	x3, x19, 148
	ldr	q3, [x1, #:lo12:.LC0]
	adrp	x1, .LC1
	add	w15, w13, 1
	add	x7, x19, 80
	ldr	q4, [x1, #:lo12:.LC1]
	adrp	x1, .LC2
	add	w12, w5, 1
	sub	w14, w5, #1
	lsr	w9, w5, 2
	mov	w8, 65535
	ldr	q5, [x1, #:lo12:.LC2]
	mov	w1, 1
	.p2align 3,,7
.L22:
	cmp	w14, 2
	bls	.L27
	dup	v0.4s, w1
	cmeq	v1.4s, v0.4s, v3.4s
	bic	v1.16b, v2.16b, v1.16b
	str	q1, [x3]
	cmp	w9, 1
	bls	.L17
	cmeq	v1.4s, v0.4s, v4.4s
	bic	v1.16b, v2.16b, v1.16b
	str	q1, [x3, 16]
	cmp	w9, 2
	beq	.L17
	cmeq	v0.4s, v0.4s, v5.4s
	bic	v0.16b, v2.16b, v0.16b
	str	q0, [x3, 32]
.L17:
	mov	w2, w15
	cmp	w5, w13
	beq	.L18
.L16:
	sbfiz	x4, x1, 4, 32
	cmp	w1, w2
	add	x10, x4, w2, sxtw
	csel	w11, w8, wzr, ne
	add	w6, w2, 1
	str	w11, [x7, x10, lsl 2]
	cmp	w6, w5
	bgt	.L18
	add	x10, x4, w6, sxtw
	cmp	w6, w1
	csel	w6, w8, wzr, ne
	add	w2, w2, 2
	str	w6, [x7, x10, lsl 2]
	cmp	w2, w5
	bgt	.L18
	add	x4, x4, w2, sxtw
	cmp	w2, w1
	csel	w2, w8, wzr, ne
	str	w2, [x7, x4, lsl 2]
.L18:
	add	w1, w1, 1
	add	x3, x3, 64
	cmp	w1, w12
	bne	.L22
.L15:
	cmp	w0, 0
	ble	.L23
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -8
	.cfi_offset 23, -16
	add	x24, x21, :lo12:.LANCHOR0
	add	x23, x24, 80
	mov	w22, 1
	.p2align 3,,7
.L24:
	bl	getint
	mov	w20, w0
	bl	getint
	mov	w19, w0
	sbfiz	x20, x20, 4, 32
	bl	getint
	add	x19, x20, w19, sxtw
	ldr	w1, [x24, 1168]
	add	w22, w22, 1
	str	w0, [x23, x19, lsl 2]
	cmp	w1, w22
	bge	.L24
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
.L23:
	bl	_Z8Dijkstrav
	ldr	w0, [x21, #:lo12:.LANCHOR0]
	cmp	w0, 0
	ble	.L25
	add	x21, x21, :lo12:.LANCHOR0
	mov	x19, 1
	add	x20, x21, 16
	.p2align 3,,7
.L26:
	ldr	w0, [x20, x19, lsl 2]
	add	x19, x19, 1
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	w0, [x21]
	cmp	w0, w19
	bge	.L26
.L25:
	mov	w0, 10
	bl	putch
	mov	w0, 0
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 64
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L27:
	.cfi_restore_state
	mov	w2, 1
	b	.L16
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.global	w
	.global	v2
	.global	v1
	.global	m
	.global	n
	.global	dis
	.global	book
	.global	e
	.section	.rodata.cst16,"aM",@progbits,16
	.align	4
.LC0:
	.word	1
	.word	2
	.word	3
	.word	4
	.align	4
.LC1:
	.word	5
	.word	6
	.word	7
	.word	8
	.align	4
.LC2:
	.word	9
	.word	10
	.word	11
	.word	12
	.bss
	.align	4
	.set	.LANCHOR0,. + 0
	.type	n, %object
	.size	n, 4
n:
	.zero	4
	.zero	12
	.type	dis, %object
	.size	dis, 64
dis:
	.zero	64
	.type	e, %object
	.size	e, 1024
e:
	.zero	1024
	.type	book, %object
	.size	book, 64
book:
	.zero	64
	.type	m, %object
	.size	m, 4
m:
	.zero	4
	.type	w, %object
	.size	w, 4
w:
	.zero	4
	.type	v2, %object
	.size	v2, 4
v2:
	.zero	4
	.type	v1, %object
	.size	v1, 4
v1:
	.zero	4
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
