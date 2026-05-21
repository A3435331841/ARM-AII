	.arch armv8-a
	.file	"09_BFS.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z10quick_readv
	.type	_Z10quick_readv, %function
_Z10quick_readv:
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
	bl	getch
	sub	w1, w0, #48
	mov	w19, 0
	cmp	w1, 9
	bls	.L2
	mov	w20, 1
	.p2align 3,,7
.L4:
	cmp	w0, 45
	csel	w19, w19, w20, ne
	bl	getch
	sub	w1, w0, #48
	cmp	w1, 9
	bhi	.L4
.L2:
	mov	w1, 0
	.p2align 3,,7
.L5:
	add	w1, w1, w1, lsl 2
	add	w20, w0, w1, lsl 1
	bl	getch
	sub	w2, w0, #48
	sub	w1, w20, #48
	cmp	w2, 9
	bls	.L5
	cmp	w19, 0
	mov	w0, 48
	sub	w0, w0, w20
	csel	w0, w0, w1, ne
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z10quick_readv, .-_Z10quick_readv
	.align	2
	.p2align 4,,11
	.global	_Z8add_edgeii
	.type	_Z8add_edgeii, %function
_Z8add_edgeii:
.LFB1:
	.cfi_startproc
	adrp	x6, .LANCHOR0
	add	x2, x6, :lo12:.LANCHOR0
	add	x2, x2, 16
	sxtw	x11, w0
	ldr	w3, [x6, #:lo12:.LANCHOR0]
	sxtw	x7, w1
	adrp	x5, to
	adrp	x4, next
	add	w8, w3, 1
	add	x5, x5, :lo12:to
	sxtw	x10, w3
	add	x4, x4, :lo12:next
	ldr	w12, [x2, x11, lsl 2]
	sxtw	x9, w8
	str	w3, [x2, x11, lsl 2]
	add	w3, w3, 2
	str	w1, [x5, x10, lsl 2]
	ldr	w1, [x2, x7, lsl 2]
	str	w12, [x4, x10, lsl 2]
	str	w3, [x6, #:lo12:.LANCHOR0]
	str	w0, [x5, x9, lsl 2]
	str	w1, [x4, x9, lsl 2]
	str	w8, [x2, x7, lsl 2]
	ret
	.cfi_endproc
.LFE1:
	.size	_Z8add_edgeii, .-_Z8add_edgeii
	.align	2
	.p2align 4,,11
	.global	_Z4initv
	.type	_Z4initv, %function
_Z4initv:
.LFB2:
	.cfi_startproc
	adrp	x0, .LANCHOR0
	add	x0, x0, :lo12:.LANCHOR0
	add	x0, x0, 16
	mov	x2, 4020
	mov	w1, 255
	b	memset
	.cfi_endproc
.LFE2:
	.size	_Z4initv, .-_Z4initv
	.align	2
	.p2align 4,,11
	.global	_Z7inqueuei
	.type	_Z7inqueuei, %function
_Z7inqueuei:
.LFB3:
	.cfi_startproc
	adrp	x2, .LANCHOR1
	add	x2, x2, :lo12:.LANCHOR1
	adrp	x1, .LANCHOR0
	add	x1, x1, :lo12:.LANCHOR0
	mov	w5, 1
	add	x1, x1, 4048
	ldr	w3, [x2, 3716]
	add	x4, x2, 3728
	add	w3, w3, w5
	str	w5, [x1, w0, sxtw 2]
	str	w3, [x2, 3716]
	str	w0, [x4, w3, sxtw 2]
	ret
	.cfi_endproc
.LFE3:
	.size	_Z7inqueuei, .-_Z7inqueuei
	.align	2
	.p2align 4,,11
	.global	_Z9pop_queuev
	.type	_Z9pop_queuev, %function
_Z9pop_queuev:
.LFB4:
	.cfi_startproc
	adrp	x2, .LANCHOR2
	add	x2, x2, :lo12:.LANCHOR2
	adrp	x0, .LANCHOR1
	add	x0, x0, :lo12:.LANCHOR1
	add	x0, x0, 3728
	ldr	w1, [x2, 3396]
	add	w1, w1, 1
	str	w1, [x2, 3396]
	ldr	w0, [x0, w1, sxtw 2]
	ret
	.cfi_endproc
.LFE4:
	.size	_Z9pop_queuev, .-_Z9pop_queuev
	.align	2
	.p2align 4,,11
	.global	_Z4sameii
	.type	_Z4sameii, %function
_Z4sameii:
.LFB5:
	.cfi_startproc
	adrp	x15, .LANCHOR0
	adrp	x14, .LANCHOR1
	add	x16, x15, :lo12:.LANCHOR0
	add	x4, x14, :lo12:.LANCHOR1
	mov	w2, w0
	add	x7, x16, 4048
	mov	w3, 1
	add	x10, x4, 3728
	adrp	x9, to
	adrp	x8, next
	mov	w6, w3
	add	x16, x16, 16
	mov	w11, w3
	add	x9, x9, :lo12:to
	add	x8, x8, :lo12:next
	mov	x12, 0
	mov	w13, 0
	mov	w0, 0
	str	w3, [x7, w2, sxtw 2]
	str	w2, [x10, 4]
	str	w3, [x4, 3716]
	.p2align 3,,7
.L24:
	add	x2, x10, x12, lsl 2
	add	w17, w12, 1
	ldr	w2, [x2, 4]
	cmp	w1, w2
	csel	w0, w0, w11, ne
	ldr	w2, [x16, w2, sxtw 2]
	cmn	w2, #1
	beq	.L20
	.p2align 3,,7
.L23:
	sxtw	x2, w2
	ldr	w3, [x9, x2, lsl 2]
	sxtw	x4, w3
	ldr	w5, [x7, x4, lsl 2]
	cbnz	w5, .L21
	add	w6, w6, 1
	ldr	w2, [x8, x2, lsl 2]
	str	w11, [x7, x4, lsl 2]
	mov	w13, 1
	str	w3, [x10, w6, sxtw 2]
	cmn	w2, #1
	bne	.L23
.L20:
	add	x12, x12, 1
	cmp	w6, w12
	bgt	.L24
.L41:
	adrp	x1, .LANCHOR2+3396
	str	w17, [x1, #:lo12:.LANCHOR2+3396]
	cbz	w13, .L25
	add	x1, x14, :lo12:.LANCHOR1
	str	w6, [x1, 3716]
.L25:
	add	w1, w6, 1
	add	x5, x15, :lo12:.LANCHOR0
	add	x4, x14, :lo12:.LANCHOR1
	add	x5, x5, 4048
	sxtw	x1, w1
	add	x4, x4, 3728
	mov	x2, 0
	.p2align 3,,7
.L26:
	ldrsw	x3, [x4, x2, lsl 2]
	add	x2, x2, 1
	str	wzr, [x5, x3, lsl 2]
	cmp	x1, x2
	bne	.L26
	ret
	.p2align 2,,3
.L21:
	ldr	w2, [x8, x2, lsl 2]
	cmn	w2, #1
	bne	.L23
	add	x12, x12, 1
	cmp	w6, w12
	bgt	.L24
	b	.L41
	.cfi_endproc
.LFE5:
	.size	_Z4sameii, .-_Z4sameii
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB6:
	.cfi_startproc
	stp	x29, x30, [sp, -80]!
	.cfi_def_cfa_offset 80
	.cfi_offset 29, -80
	.cfi_offset 30, -72
	mov	x29, sp
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -48
	.cfi_offset 22, -40
	adrp	x22, .LANCHOR2
	add	x21, x22, :lo12:.LANCHOR2
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -64
	.cfi_offset 20, -56
	bl	_Z10quick_readv
	adrp	x19, .LANCHOR0
	str	w0, [x21, 3400]
	bl	_Z10quick_readv
	add	x1, x19, :lo12:.LANCHOR0
	mov	w20, w0
	mov	x2, 4020
	add	x0, x1, 16
	mov	w1, 255
	str	w20, [x21, 3404]
	bl	memset
	cbz	w20, .L43
	adrp	x21, to
	adrp	x20, next
	add	x21, x21, :lo12:to
	add	x20, x20, :lo12:next
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -24
	.cfi_offset 23, -32
	str	x25, [sp, 64]
	.cfi_offset 25, -16
	.p2align 3,,7
.L68:
	bl	getch
	and	w1, w0, -5
	cmp	w1, 81
	bne	.L68
	cmp	w0, 81
	beq	.L98
	bl	getch
	sub	w1, w0, #48
	mov	w25, 0
	cmp	w1, 9
	bls	.L58
	mov	w23, 1
	.p2align 3,,7
.L60:
	cmp	w0, 45
	csel	w25, w25, w23, ne
	bl	getch
	sub	w1, w0, #48
	cmp	w1, 9
	bhi	.L60
.L58:
	mov	w23, 0
	.p2align 3,,7
.L61:
	add	w24, w23, w23, lsl 2
	add	w24, w0, w24, lsl 1
	bl	getch
	sub	w1, w0, #48
	sub	w23, w24, #48
	cmp	w1, 9
	bls	.L61
	cmp	w25, 0
	mov	w0, 48
	sub	w0, w0, w24
	mov	w24, 0
	csel	w23, w0, w23, ne
	bl	getch
	sub	w1, w0, #48
	cmp	w1, 9
	bls	.L63
	mov	w25, 1
	.p2align 3,,7
.L65:
	cmp	w0, 45
	csel	w24, w24, w25, ne
	bl	getch
	sub	w1, w0, #48
	cmp	w1, 9
	bhi	.L65
.L63:
	mov	w1, 0
	.p2align 3,,7
.L66:
	add	w1, w1, w1, lsl 2
	add	w25, w0, w1, lsl 1
	bl	getch
	sub	w2, w0, #48
	sub	w1, w25, #48
	cmp	w2, 9
	bls	.L66
	ldr	w2, [x19, #:lo12:.LANCHOR0]
	cmp	w24, 0
	add	x0, x19, :lo12:.LANCHOR0
	mov	w3, 48
	sub	w3, w3, w25
	add	x0, x0, 16
	csel	w1, w3, w1, ne
	sxtw	x7, w23
	add	w5, w2, 1
	sxtw	x6, w2
	sxtw	x4, w1
	add	w8, w2, 2
	ldr	w9, [x0, x7, lsl 2]
	sxtw	x3, w5
	str	w2, [x0, x7, lsl 2]
	str	w1, [x21, x6, lsl 2]
	ldr	w1, [x0, x4, lsl 2]
	str	w9, [x20, x6, lsl 2]
	str	w8, [x19, #:lo12:.LANCHOR0]
	str	w5, [x0, x4, lsl 2]
	str	w1, [x20, x3, lsl 2]
	str	w23, [x21, x3, lsl 2]
.L57:
	add	x1, x22, :lo12:.LANCHOR2
	ldr	w0, [x1, 3404]
	sub	w0, w0, #1
	str	w0, [x1, 3404]
	cbnz	w0, .L68
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
	ldr	x25, [sp, 64]
	.cfi_restore 25
.L43:
	mov	w0, 0
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 80
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L98:
	.cfi_def_cfa_offset 80
	.cfi_offset 19, -64
	.cfi_offset 20, -56
	.cfi_offset 21, -48
	.cfi_offset 22, -40
	.cfi_offset 23, -32
	.cfi_offset 24, -24
	.cfi_offset 25, -16
	.cfi_offset 29, -80
	.cfi_offset 30, -72
	bl	getch
	sub	w1, w0, #48
	mov	w25, 0
	cmp	w1, 9
	bls	.L47
	mov	w23, 1
	.p2align 3,,7
.L49:
	cmp	w0, 45
	csel	w25, w25, w23, ne
	bl	getch
	sub	w1, w0, #48
	cmp	w1, 9
	bhi	.L49
.L47:
	mov	w23, 0
	.p2align 3,,7
.L50:
	add	w24, w23, w23, lsl 2
	add	w24, w0, w24, lsl 1
	bl	getch
	sub	w1, w0, #48
	sub	w23, w24, #48
	cmp	w1, 9
	bls	.L50
	cmp	w25, 0
	mov	w0, 48
	sub	w0, w0, w24
	mov	w24, 0
	csel	w23, w0, w23, ne
	bl	getch
	sub	w1, w0, #48
	cmp	w1, 9
	bls	.L52
	mov	w25, 1
	.p2align 3,,7
.L54:
	cmp	w0, 45
	csel	w24, w24, w25, ne
	bl	getch
	sub	w1, w0, #48
	cmp	w1, 9
	bhi	.L54
.L52:
	mov	w1, 0
	.p2align 3,,7
.L55:
	add	w1, w1, w1, lsl 2
	add	w25, w0, w1, lsl 1
	bl	getch
	sub	w2, w0, #48
	sub	w1, w25, #48
	cmp	w2, 9
	bls	.L55
	cmp	w24, 0
	mov	w2, 48
	sub	w2, w2, w25
	mov	w0, w23
	csel	w1, w2, w1, ne
	bl	_Z4sameii
	bl	putint
	mov	w0, 10
	bl	putch
	b	.L57
	.cfi_endproc
.LFE6:
	.size	main, .-main
	.global	inq
	.global	tail
	.global	h
	.global	que
	.global	cnt
	.global	head
	.global	next
	.global	to
	.global	m
	.global	n
	.bss
	.align	4
	.set	.LANCHOR0,. + 0
	.set	.LANCHOR1,. + 4352
	.set	.LANCHOR2,. + 8704
	.type	cnt, %object
	.size	cnt, 4
cnt:
	.zero	4
	.zero	12
	.type	head, %object
	.size	head, 4020
head:
	.zero	4020
	.zero	12
	.type	inq, %object
	.size	inq, 4020
inq:
	.zero	4020
	.type	tail, %object
	.size	tail, 4
tail:
	.zero	4
	.zero	8
	.type	que, %object
	.size	que, 4020
que:
	.zero	4020
	.type	h, %object
	.size	h, 4
h:
	.zero	4
	.type	n, %object
	.size	n, 4
n:
	.zero	4
	.type	m, %object
	.size	m, 4
m:
	.zero	4
	.type	next, %object
	.size	next, 20020
next:
	.zero	20020
	.zero	12
	.type	to, %object
	.size	to, 20020
to:
	.zero	20020
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
