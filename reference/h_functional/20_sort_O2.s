	.arch armv8-a
	.file	"20_sort.cpp"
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
	.global	_Z5sortAPi
	.type	_Z5sortAPi, %function
_Z5sortAPi:
.LFB1:
	.cfi_startproc
	adrp	x1, .LANCHOR0
	sub	x5, x0, #4
	add	x6, x1, :lo12:.LANCHOR0
	mov	x4, 1
	ldr	w2, [x1, #:lo12:.LANCHOR0]
	cmp	w2, 0
	ble	.L14
	.p2align 3,,7
.L15:
	cmp	w2, w4
	ble	.L14
	mov	x1, x4
	.p2align 3,,7
.L18:
	ldr	w2, [x5, x4, lsl 2]
	ldr	w3, [x0, x1, lsl 2]
	cmp	w2, w3
	ble	.L17
	str	w3, [x5, x4, lsl 2]
	str	w2, [x0, x1, lsl 2]
.L17:
	ldr	w2, [x6]
	add	x1, x1, 1
	cmp	w2, w1
	bgt	.L18
	add	x4, x4, 1
	sub	w1, w4, #1
	cmp	w2, w1
	bgt	.L15
.L14:
	ret
	.cfi_endproc
.LFE1:
	.size	_Z5sortAPi, .-_Z5sortAPi
	.align	2
	.p2align 4,,11
	.global	_Z5sortBPi
	.type	_Z5sortBPi, %function
_Z5sortBPi:
.LFB2:
	.cfi_startproc
	adrp	x1, .LANCHOR0
	ldr	w6, [x1, #:lo12:.LANCHOR0]
	cmp	w6, 0
	ble	.L23
	adrp	x8, cnt
	add	x5, x8, :lo12:cnt
	mov	x1, 0
	mov	w2, -100
	.p2align 3,,7
.L25:
	ldrsw	x4, [x0, x1, lsl 2]
	ldr	w3, [x5, x4, lsl 2]
	add	w3, w3, 1
	str	w3, [x5, x4, lsl 2]
	ldr	w3, [x0, x1, lsl 2]
	add	x1, x1, 1
	cmp	w2, w3
	csel	w2, w2, w3, ge
	cmp	w6, w1
	bgt	.L25
	tbnz	w2, #31, .L23
	sxtw	x7, w2
	add	x8, x8, :lo12:cnt
	add	x9, x0, 4
	mov	x6, 0
	mov	w5, 0
	.p2align 3,,7
.L29:
	ldr	w1, [x8, x6, lsl 2]
	mov	w3, w6
	cbz	w1, .L27
	sub	w2, w1, #1
	sub	w4, w1, #1
	add	x2, x2, w5, sxtw
	add	x1, x0, w5, sxtw 2
	add	x2, x9, x2, lsl 2
	.p2align 3,,7
.L28:
	str	w3, [x1], 4
	cmp	x2, x1
	bne	.L28
	add	w5, w5, 1
	add	w5, w4, w5
.L27:
	add	x1, x6, 1
	cmp	x6, x7
	beq	.L23
	mov	x6, x1
	b	.L29
	.p2align 2,,3
.L23:
	ret
	.cfi_endproc
.LFE2:
	.size	_Z5sortBPi, .-_Z5sortBPi
	.align	2
	.p2align 4,,11
	.global	_Z5sortCPi
	.type	_Z5sortCPi, %function
_Z5sortCPi:
.LFB3:
	.cfi_startproc
	adrp	x1, .LANCHOR0
	mov	x9, x0
	add	x11, x1, :lo12:.LANCHOR0
	mov	w8, 0
	ldr	w6, [x1, #:lo12:.LANCHOR0]
	cmp	w6, 0
	ble	.L36
	.p2align 3,,7
.L41:
	mov	w7, w8
	add	w8, w8, 1
	ldr	w10, [x9]
	cmp	w8, w6
	bge	.L43
	add	x1, x0, w8, sxtw 2
	mov	w4, w10
	mov	w2, w8
	b	.L40
	.p2align 2,,3
.L48:
	add	w2, w2, 1
	add	x5, x0, w7, sxtw 2
	add	x1, x1, 4
	cmp	w2, w6
	beq	.L38
.L40:
	ldr	w3, [x1]
	mov	x5, x1
	cmp	w3, w4
	bge	.L48
	mov	w7, w2
	add	w2, w2, 1
	mov	w4, w3
	add	x1, x1, 4
	cmp	w2, w6
	bne	.L40
.L38:
	str	w4, [x9], 4
	str	w10, [x5]
	ldr	w6, [x11]
	cmp	w6, w8
	bgt	.L41
.L36:
	ret
	.p2align 2,,3
.L43:
	mov	x5, x9
	mov	w4, w10
	str	w4, [x9], 4
	str	w10, [x5]
	ldr	w6, [x11]
	cmp	w6, w8
	bgt	.L41
	b	.L36
	.cfi_endproc
.LFE3:
	.size	_Z5sortCPi, .-_Z5sortCPi
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB4:
	.cfi_startproc
	stp	x29, x30, [sp, -96]!
	.cfi_def_cfa_offset 96
	.cfi_offset 29, -96
	.cfi_offset 30, -88
	mov	x29, sp
	stp	x23, x24, [sp, 48]
	.cfi_offset 23, -48
	.cfi_offset 24, -40
	adrp	x24, .LANCHOR0
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -80
	.cfi_offset 20, -72
	adrp	x20, b
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -64
	.cfi_offset 22, -56
	bl	_Z10quick_readv
	adrp	x22, a
	str	w0, [x24, #:lo12:.LANCHOR0]
	adrp	x21, c
	cbz	w0, .L50
	adrp	x22, a
	adrp	x20, b
	adrp	x21, c
	add	x23, x21, :lo12:c
	stp	x25, x26, [sp, 64]
	.cfi_offset 26, -24
	.cfi_offset 25, -32
	add	x26, x22, :lo12:a
	add	x25, x20, :lo12:b
	str	x27, [sp, 80]
	.cfi_offset 27, -16
	add	x27, x24, :lo12:.LANCHOR0
	mov	x19, 0
	.p2align 3,,7
.L51:
	bl	_Z10quick_readv
	str	w0, [x26, x19, lsl 2]
	ldr	w1, [x27]
	str	w0, [x25, x19, lsl 2]
	str	w0, [x23, x19, lsl 2]
	add	x19, x19, 1
	cmp	w1, w19
	bne	.L51
	ldp	x25, x26, [sp, 64]
	.cfi_restore 26
	.cfi_restore 25
	ldr	x27, [sp, 80]
	.cfi_restore 27
.L50:
	add	x22, x22, :lo12:a
	mov	x0, x22
	add	x12, x20, :lo12:b
	bl	_Z5sortAPi
	add	x13, x21, :lo12:c
	mov	x0, x12
	bl	_Z5sortBPi
	mov	x0, x13
	bl	_Z5sortCPi
	ldr	w4, [x24, #:lo12:.LANCHOR0]
	cbz	w4, .L52
	mov	x0, 0
	.p2align 3,,7
.L53:
	ldr	w3, [x22, x0, lsl 2]
	ldr	w2, [x12, x0, lsl 2]
	ldr	w1, [x13, x0, lsl 2]
	sub	w2, w2, w3
	str	w2, [x12, x0, lsl 2]
	sub	w1, w1, w2
	sub	w1, w1, w3
	str	w1, [x13, x0, lsl 2]
	add	x0, x0, 1
	cmp	w4, w0
	bne	.L53
	add	x20, x20, :lo12:b
	add	x21, x21, :lo12:c
	mov	x0, 0
	b	.L55
	.p2align 2,,3
.L68:
	ldr	w1, [x21, x0, lsl 2]
	add	x0, x0, 1
	cbnz	w1, .L57
	cmp	w4, w0
	beq	.L52
.L55:
	ldr	w1, [x20, x0, lsl 2]
	cbz	w1, .L68
	mov	w0, 1
.L49:
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x29, x30, [sp], 96
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L52:
	.cfi_restore_state
	mov	w0, -123
	b	.L49
.L57:
	mov	w0, 2
	b	.L49
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.global	c
	.global	b
	.global	a
	.global	x
	.global	cnt
	.global	n
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	n, %object
	.size	n, 4
n:
	.zero	4
	.zero	4
	.type	c, %object
	.size	c, 400020
c:
	.zero	400020
	.zero	4
	.type	b, %object
	.size	b, 400020
b:
	.zero	400020
	.zero	4
	.type	a, %object
	.size	a, 400020
a:
	.zero	400020
	.zero	4
	.type	x, %object
	.size	x, 400020
x:
	.zero	400020
	.zero	4
	.type	cnt, %object
	.size	cnt, 1600080
cnt:
	.zero	1600080
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
