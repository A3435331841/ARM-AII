	.arch armv8-a
	.file	"10_DFS.cpp"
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
	.global	_Z5clearv
	.type	_Z5clearv, %function
_Z5clearv:
.LFB3:
	.cfi_startproc
	adrp	x0, .LANCHOR0
	add	x0, x0, :lo12:.LANCHOR0
	ldr	w2, [x0, 4028]
	cmp	w2, 0
	ble	.L16
	sbfiz	x2, x2, 2, 32
	add	x0, x0, 4036
	mov	w1, 0
	b	memset
	.p2align 2,,3
.L16:
	ret
	.cfi_endproc
.LFE3:
	.size	_Z5clearv, .-_Z5clearv
	.align	2
	.p2align 4,,11
	.global	_Z4sameii
	.type	_Z4sameii, %function
_Z4sameii:
.LFB4:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	adrp	x2, .LANCHOR0
	add	x2, x2, :lo12:.LANCHOR0
	mov	x29, sp
	sxtw	x3, w0
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	add	x22, x2, 4032
	str	x23, [sp, 48]
	.cfi_offset 23, -16
	mov	w23, w1
	mov	w1, 1
	str	w1, [x22, x3, lsl 2]
	cmp	w0, w23
	beq	.L19
	add	x2, x2, 8
	stp	x19, x20, [sp, 16]
	.cfi_offset 20, -40
	.cfi_offset 19, -48
	adrp	x21, next
	adrp	x20, to
	add	x21, x21, :lo12:next
	ldr	w0, [x2, x3, lsl 2]
	add	x20, x20, :lo12:to
	cmn	w0, #1
	bne	.L20
	b	.L23
	.p2align 2,,3
.L24:
	ldr	w0, [x21, x19, lsl 2]
	cmn	w0, #1
	beq	.L23
.L20:
	sxtw	x19, w0
	ldr	w0, [x20, x19, lsl 2]
	ldr	w2, [x22, w0, sxtw 2]
	cbnz	w2, .L24
	mov	w1, w23
	bl	_Z4sameii
	cbz	w0, .L24
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
.L19:
	mov	w0, 1
	ldp	x21, x22, [sp, 32]
	ldr	x23, [sp, 48]
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 23
	.cfi_restore 21
	.cfi_restore 22
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L23:
	.cfi_def_cfa_offset 64
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	.cfi_offset 23, -16
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	w0, 0
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
	ldp	x21, x22, [sp, 32]
	ldr	x23, [sp, 48]
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 23
	.cfi_restore 21
	.cfi_restore 22
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE4:
	.size	_Z4sameii, .-_Z4sameii
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB5:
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
	add	x21, x21, :lo12:.LANCHOR0
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	adrp	x20, .LANCHOR1
	add	x20, x20, :lo12:.LANCHOR1
	bl	_Z10quick_readv
	str	w0, [x21, 4028]
	bl	_Z10quick_readv
	mov	w19, w0
	mov	x2, 4020
	add	x0, x21, 8
	mov	w1, 255
	str	w19, [x20, 3700]
	bl	memset
	cbz	w19, .L33
	add	x22, x21, 4036
	str	x23, [sp, 48]
	.cfi_offset 23, -16
	.p2align 3,,7
.L39:
	bl	getch
	and	w1, w0, -5
	cmp	w1, 81
	bne	.L39
	cmp	w0, 81
	beq	.L49
	bl	_Z10quick_readv
	mov	w19, w0
	bl	_Z10quick_readv
	mov	w1, w0
	mov	w0, w19
	bl	_Z8add_edgeii
.L38:
	ldr	w0, [x20, 3700]
	sub	w0, w0, #1
	str	w0, [x20, 3700]
	cbnz	w0, .L39
	ldr	x23, [sp, 48]
	.cfi_restore 23
.L33:
	mov	w0, 0
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L49:
	.cfi_def_cfa_offset 64
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	.cfi_offset 23, -16
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	bl	_Z10quick_readv
	mov	w19, w0
	bl	_Z10quick_readv
	mov	w23, w0
	ldr	w2, [x21, 4028]
	cmp	w2, 0
	ble	.L37
	sbfiz	x2, x2, 2, 32
	mov	x0, x22
	mov	w1, 0
	bl	memset
.L37:
	mov	w1, w23
	mov	w0, w19
	bl	_Z4sameii
	bl	putint
	mov	w0, 10
	bl	putch
	b	.L38
	.cfi_endproc
.LFE5:
	.size	main, .-main
	.global	vis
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
	.type	cnt, %object
	.size	cnt, 4
cnt:
	.zero	4
	.zero	4
	.type	head, %object
	.size	head, 4020
head:
	.zero	4020
	.type	n, %object
	.size	n, 4
n:
	.zero	4
	.type	vis, %object
	.size	vis, 4020
vis:
	.zero	4020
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
