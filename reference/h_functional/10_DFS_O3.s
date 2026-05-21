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
	.global	_Z5clearv
	.type	_Z5clearv, %function
_Z5clearv:
.LFB3:
	.cfi_startproc
	adrp	x0, .LANCHOR0
	add	x0, x0, :lo12:.LANCHOR0
	ldr	w2, [x0, 4036]
	cmp	w2, 0
	ble	.L16
	sbfiz	x2, x2, 2, 32
	add	x0, x0, 4052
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
	stp	x29, x30, [sp, -144]!
	.cfi_def_cfa_offset 144
	.cfi_offset 29, -144
	.cfi_offset 30, -136
	sxtw	x3, w0
	mov	w5, 1
	mov	x29, sp
	stp	x27, x28, [sp, 80]
	.cfi_offset 27, -64
	.cfi_offset 28, -56
	adrp	x27, .LANCHOR0
	add	x2, x27, :lo12:.LANCHOR0
	add	x4, x2, 4048
	str	w5, [x4, x3, lsl 2]
	cmp	w0, w1
	beq	.L19
	add	x2, x2, 16
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -88
	.cfi_offset 23, -96
	adrp	x4, to
	stp	x25, x26, [sp, 64]
	.cfi_offset 26, -72
	.cfi_offset 25, -80
	adrp	x24, next
	ldr	w8, [x2, x3, lsl 2]
	add	x26, x24, :lo12:next
	cmn	w8, #1
	beq	.L40
	stp	x19, x20, [sp, 16]
	.cfi_offset 20, -120
	.cfi_offset 19, -128
	stp	x21, x22, [sp, 32]
	.cfi_offset 22, -104
	.cfi_offset 21, -112
	b	.L20
	.p2align 2,,3
.L22:
	add	x0, x24, :lo12:next
	ldr	w8, [x0, x8, lsl 2]
	cmn	w8, #1
	beq	.L86
.L20:
	add	x0, x4, :lo12:to
	sxtw	x8, w8
	add	x2, x27, :lo12:.LANCHOR0
	add	x5, x2, 4048
	ldr	w3, [x0, x8, lsl 2]
	sxtw	x0, w3
	ldr	w6, [x5, x0, lsl 2]
	cbnz	w6, .L22
	mov	w6, 1
	str	w6, [x5, x0, lsl 2]
	cmp	w1, w3
	beq	.L85
	add	x2, x2, 16
	ldr	w7, [x2, x0, lsl 2]
	cmn	w7, #1
	bne	.L39
	b	.L22
	.p2align 2,,3
.L23:
	add	x0, x24, :lo12:next
	ldr	w7, [x0, x7, lsl 2]
	cmn	w7, #1
	beq	.L22
.L39:
	add	x0, x4, :lo12:to
	sxtw	x7, w7
	add	x2, x27, :lo12:.LANCHOR0
	add	x5, x2, 4048
	ldr	w3, [x0, x7, lsl 2]
	sxtw	x0, w3
	ldr	w6, [x5, x0, lsl 2]
	cbnz	w6, .L23
	mov	w6, 1
	str	w6, [x5, x0, lsl 2]
	cmp	w1, w3
	beq	.L85
	add	x2, x2, 16
	ldr	w6, [x2, x0, lsl 2]
	cmn	w6, #1
	bne	.L38
	b	.L23
	.p2align 2,,3
.L24:
	add	x0, x24, :lo12:next
	ldr	w6, [x0, x6, lsl 2]
	cmn	w6, #1
	beq	.L23
.L38:
	add	x0, x4, :lo12:to
	sxtw	x6, w6
	add	x2, x27, :lo12:.LANCHOR0
	add	x5, x2, 4048
	ldr	w3, [x0, x6, lsl 2]
	sxtw	x0, w3
	ldr	w9, [x5, x0, lsl 2]
	cbnz	w9, .L24
	mov	w9, 1
	str	w9, [x5, x0, lsl 2]
	cmp	w1, w3
	beq	.L85
	add	x2, x2, 16
	ldr	w5, [x2, x0, lsl 2]
	cmn	w5, #1
	bne	.L37
	b	.L24
	.p2align 2,,3
.L25:
	add	x0, x24, :lo12:next
	ldr	w5, [x0, x5, lsl 2]
	cmn	w5, #1
	beq	.L24
.L37:
	add	x0, x4, :lo12:to
	sxtw	x5, w5
	add	x2, x27, :lo12:.LANCHOR0
	add	x9, x2, 4048
	ldr	w3, [x0, x5, lsl 2]
	sxtw	x0, w3
	ldr	w10, [x9, x0, lsl 2]
	cbnz	w10, .L25
	mov	w10, 1
	str	w10, [x9, x0, lsl 2]
	cmp	w1, w3
	beq	.L85
	add	x2, x2, 16
	ldr	w28, [x2, x0, lsl 2]
	cmn	w28, #1
	bne	.L36
	b	.L25
	.p2align 2,,3
.L26:
	add	x0, x24, :lo12:next
	ldr	w28, [x0, x28, lsl 2]
	cmn	w28, #1
	beq	.L25
.L36:
	add	x0, x4, :lo12:to
	sxtw	x28, w28
	add	x2, x27, :lo12:.LANCHOR0
	add	x9, x2, 4048
	ldr	w3, [x0, x28, lsl 2]
	sxtw	x0, w3
	ldr	w10, [x9, x0, lsl 2]
	cbnz	w10, .L26
	mov	w10, 1
	str	w10, [x9, x0, lsl 2]
	cmp	w1, w3
	beq	.L85
	add	x2, x2, 16
	ldr	w0, [x2, x0, lsl 2]
	cmn	w0, #1
	bne	.L35
	b	.L26
	.p2align 2,,3
.L27:
	add	x0, x24, :lo12:next
	ldr	w0, [x0, x25, lsl 2]
	cmn	w0, #1
	beq	.L26
.L35:
	sxtw	x25, w0
	add	x22, x4, :lo12:to
	add	x0, x27, :lo12:.LANCHOR0
	add	x9, x0, 4048
	ldr	w3, [x22, x25, lsl 2]
	sxtw	x2, w3
	ldr	w10, [x9, x2, lsl 2]
	cbnz	w10, .L27
	mov	w10, 1
	str	w10, [x9, x2, lsl 2]
	cmp	w1, w3
	beq	.L85
	add	x0, x0, 16
	ldr	w0, [x0, x2, lsl 2]
	cmn	w0, #1
	bne	.L34
	b	.L27
	.p2align 2,,3
.L28:
	add	x0, x24, :lo12:next
	ldr	w0, [x0, x23, lsl 2]
	cmn	w0, #1
	beq	.L27
.L34:
	sxtw	x23, w0
	add	x9, x27, :lo12:.LANCHOR0
	add	x21, x9, 4048
	ldr	w2, [x22, x23, lsl 2]
	sxtw	x0, w2
	ldr	w3, [x21, x0, lsl 2]
	cbnz	w3, .L28
	mov	w3, 1
	str	w3, [x21, x0, lsl 2]
	cmp	w1, w2
	beq	.L85
	add	x2, x9, 16
	ldr	w0, [x2, x0, lsl 2]
	cmn	w0, #1
	bne	.L33
	b	.L28
	.p2align 2,,3
.L29:
	add	x0, x24, :lo12:next
	ldr	w0, [x0, x20, lsl 2]
	cmn	w0, #1
	beq	.L28
.L33:
	sxtw	x20, w0
	ldr	w2, [x22, x20, lsl 2]
	sxtw	x0, w2
	ldr	w3, [x21, x0, lsl 2]
	cbnz	w3, .L29
	mov	w3, 1
	str	w3, [x21, x0, lsl 2]
	cmp	w1, w2
	beq	.L85
	add	x2, x9, 16
	ldr	w0, [x2, x0, lsl 2]
	cmn	w0, #1
	bne	.L31
	b	.L29
	.p2align 2,,3
.L32:
	ldr	w0, [x26, x19, lsl 2]
	cmn	w0, #1
	beq	.L29
.L31:
	sxtw	x19, w0
	ldr	w0, [x22, x19, lsl 2]
	ldr	w2, [x21, w0, sxtw 2]
	cbnz	w2, .L32
	str	w1, [sp, 100]
	stp	x9, x8, [sp, 104]
	stp	x7, x6, [sp, 120]
	str	x5, [sp, 136]
	bl	_Z4sameii
	ldr	w1, [sp, 100]
	adrp	x4, to
	ldp	x9, x8, [sp, 104]
	ldp	x7, x6, [sp, 120]
	ldr	x5, [sp, 136]
	cbz	w0, .L32
	.p2align 3,,7
.L85:
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
	ldp	x21, x22, [sp, 32]
	.cfi_restore 22
	.cfi_restore 21
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
	ldp	x25, x26, [sp, 64]
	.cfi_restore 26
	.cfi_restore 25
.L19:
	mov	w0, 1
	ldp	x27, x28, [sp, 80]
	ldp	x29, x30, [sp], 144
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 27
	.cfi_restore 28
	.cfi_def_cfa_offset 0
	ret
.L86:
	.cfi_def_cfa_offset 144
	.cfi_offset 19, -128
	.cfi_offset 20, -120
	.cfi_offset 21, -112
	.cfi_offset 22, -104
	.cfi_offset 23, -96
	.cfi_offset 24, -88
	.cfi_offset 25, -80
	.cfi_offset 26, -72
	.cfi_offset 27, -64
	.cfi_offset 28, -56
	.cfi_offset 29, -144
	.cfi_offset 30, -136
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
	ldp	x21, x22, [sp, 32]
	.cfi_restore 22
	.cfi_restore 21
.L40:
	mov	w0, 0
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
	ldp	x25, x26, [sp, 64]
	.cfi_restore 26
	.cfi_restore 25
	ldp	x27, x28, [sp, 80]
	ldp	x29, x30, [sp], 144
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 27
	.cfi_restore 28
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
	stp	x29, x30, [sp, -80]!
	.cfi_def_cfa_offset 80
	.cfi_offset 29, -80
	.cfi_offset 30, -72
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -64
	.cfi_offset 20, -56
	adrp	x19, .LANCHOR0
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -48
	.cfi_offset 22, -40
	add	x21, x19, :lo12:.LANCHOR0
	bl	_Z10quick_readv
	adrp	x22, .LANCHOR1
	str	w0, [x21, 4036]
	bl	_Z10quick_readv
	add	x3, x22, :lo12:.LANCHOR1
	mov	w20, w0
	mov	x2, 4020
	add	x0, x21, 16
	mov	w1, 255
	str	w20, [x3, 3716]
	bl	memset
	cbz	w20, .L88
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
.L104:
	bl	getch
	and	w1, w0, -5
	cmp	w1, 81
	bne	.L104
	cmp	w0, 81
	beq	.L124
	bl	getch
	sub	w1, w0, #48
	mov	w25, 0
	cmp	w1, 9
	bls	.L94
	mov	w23, 1
	.p2align 3,,7
.L96:
	cmp	w0, 45
	csel	w25, w25, w23, ne
	bl	getch
	sub	w1, w0, #48
	cmp	w1, 9
	bhi	.L96
.L94:
	mov	w23, 0
	.p2align 3,,7
.L97:
	add	w24, w23, w23, lsl 2
	add	w24, w0, w24, lsl 1
	bl	getch
	sub	w1, w0, #48
	sub	w23, w24, #48
	cmp	w1, 9
	bls	.L97
	cmp	w25, 0
	mov	w0, 48
	sub	w0, w0, w24
	mov	w24, 0
	csel	w23, w0, w23, ne
	bl	getch
	sub	w1, w0, #48
	cmp	w1, 9
	bls	.L99
	mov	w25, 1
	.p2align 3,,7
.L101:
	cmp	w0, 45
	csel	w24, w24, w25, ne
	bl	getch
	sub	w1, w0, #48
	cmp	w1, 9
	bhi	.L101
.L99:
	mov	w1, 0
	.p2align 3,,7
.L102:
	add	w1, w1, w1, lsl 2
	add	w25, w0, w1, lsl 1
	bl	getch
	sub	w2, w0, #48
	sub	w1, w25, #48
	cmp	w2, 9
	bls	.L102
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
.L93:
	add	x1, x22, :lo12:.LANCHOR1
	ldr	w0, [x1, 3716]
	sub	w0, w0, #1
	str	w0, [x1, 3716]
	cbnz	w0, .L104
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
	ldr	x25, [sp, 64]
	.cfi_restore 25
.L88:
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
.L124:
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
	bl	_Z10quick_readv
	mov	w23, w0
	bl	_Z10quick_readv
	mov	w24, w0
	add	x1, x19, :lo12:.LANCHOR0
	ldr	w2, [x1, 4036]
	cmp	w2, 0
	ble	.L92
	add	x0, x1, 4052
	sbfiz	x2, x2, 2, 32
	mov	w1, 0
	bl	memset
.L92:
	mov	w1, w24
	mov	w0, w23
	bl	_Z4sameii
	bl	putint
	mov	w0, 10
	bl	putch
	b	.L93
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
	.align	4
	.set	.LANCHOR0,. + 0
	.set	.LANCHOR1,. + 4352
	.type	cnt, %object
	.size	cnt, 4
cnt:
	.zero	4
	.zero	12
	.type	head, %object
	.size	head, 4020
head:
	.zero	4020
	.type	n, %object
	.size	n, 4
n:
	.zero	4
	.zero	8
	.type	vis, %object
	.size	vis, 4020
vis:
	.zero	4020
	.type	m, %object
	.size	m, 4
m:
	.zero	4
	.zero	8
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
