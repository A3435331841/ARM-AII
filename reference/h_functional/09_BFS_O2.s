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
	add	x2, x2, 8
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
	add	x0, x0, 8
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
	add	x1, x1, 4032
	ldr	w3, [x2, 3700]
	add	x4, x2, 3704
	add	w3, w3, w5
	str	w5, [x1, w0, sxtw 2]
	str	w3, [x2, 3700]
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
	add	x0, x0, 3704
	ldr	w1, [x2, 3372]
	add	w1, w1, 1
	str	w1, [x2, 3372]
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
	sxtw	x2, w0
	add	x7, x16, 4032
	mov	x12, 1
	add	x10, x4, 3704
	adrp	x9, to
	adrp	x8, next
	mov	x3, x2
	mov	w6, w12
	add	x16, x16, 8
	mov	w11, w12
	add	x9, x9, :lo12:to
	add	x8, x8, :lo12:next
	mov	w5, 1
	mov	w13, 0
	mov	w0, 0
	str	w5, [x7, x2, lsl 2]
	str	w2, [x10, 4]
	str	w5, [x4, 3700]
	.p2align 3,,7
.L24:
	ldr	w2, [x16, x2, lsl 2]
	cmp	w1, w3
	csel	w0, w0, w11, ne
	mov	w17, w12
	cmn	w2, #1
	beq	.L20
	.p2align 3,,7
.L22:
	sxtw	x2, w2
	ldr	w3, [x9, x2, lsl 2]
	sxtw	x4, w3
	ldr	w5, [x7, x4, lsl 2]
	cbnz	w5, .L21
	add	w6, w6, 1
	mov	w13, 1
	str	w11, [x7, x4, lsl 2]
	str	w3, [x10, w6, sxtw 2]
.L21:
	ldr	w2, [x8, x2, lsl 2]
	cmn	w2, #1
	bne	.L22
.L20:
	cmp	w6, w12
	ble	.L23
	add	x2, x10, x12, lsl 2
	add	x12, x12, 1
	ldr	w3, [x2, 4]
	sxtw	x2, w3
	b	.L24
	.p2align 2,,3
.L23:
	adrp	x1, .LANCHOR2+3372
	str	w17, [x1, #:lo12:.LANCHOR2+3372]
	cbz	w13, .L25
	add	x1, x14, :lo12:.LANCHOR1
	str	w6, [x1, 3700]
.L25:
	add	w1, w6, 1
	add	x5, x15, :lo12:.LANCHOR0
	add	x4, x14, :lo12:.LANCHOR1
	add	x5, x5, 4032
	sxtw	x1, w1
	add	x4, x4, 3704
	mov	x2, 0
	.p2align 3,,7
.L26:
	ldrsw	x3, [x4, x2, lsl 2]
	add	x2, x2, 1
	str	wzr, [x5, x3, lsl 2]
	cmp	x2, x1
	bne	.L26
	ret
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
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -16
	.cfi_offset 20, -8
	adrp	x20, .LANCHOR2
	add	x20, x20, :lo12:.LANCHOR2
	bl	_Z10quick_readv
	str	w0, [x20, 3376]
	bl	_Z10quick_readv
	adrp	x1, .LANCHOR0
	add	x1, x1, :lo12:.LANCHOR0
	mov	w19, w0
	mov	x2, 4020
	add	x0, x1, 8
	mov	w1, 255
	str	w19, [x20, 3380]
	bl	memset
	cbz	w19, .L38
	.p2align 3,,7
.L43:
	bl	getch
	and	w1, w0, -5
	cmp	w1, 81
	bne	.L43
	cmp	w0, 81
	beq	.L53
	bl	_Z10quick_readv
	mov	w19, w0
	bl	_Z10quick_readv
	mov	w1, w0
	mov	w0, w19
	bl	_Z8add_edgeii
.L42:
	ldr	w0, [x20, 3380]
	sub	w0, w0, #1
	str	w0, [x20, 3380]
	cbnz	w0, .L43
.L38:
	mov	w0, 0
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 32
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L53:
	.cfi_restore_state
	bl	_Z10quick_readv
	mov	w19, w0
	bl	_Z10quick_readv
	mov	w1, w0
	mov	w0, w19
	bl	_Z4sameii
	bl	putint
	mov	w0, 10
	bl	putch
	b	.L42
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
	.align	3
	.set	.LANCHOR0,. + 0
	.set	.LANCHOR1,. + 4352
	.set	.LANCHOR2,. + 8704
	.type	cnt, %object
	.size	cnt, 4
cnt:
	.zero	4
	.zero	4
	.type	head, %object
	.size	head, 4020
head:
	.zero	4020
	.zero	4
	.type	inq, %object
	.size	inq, 4020
inq:
	.zero	4020
	.type	tail, %object
	.size	tail, 4
tail:
	.zero	4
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
	.zero	4
	.type	to, %object
	.size	to, 20020
to:
	.zero	20020
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
