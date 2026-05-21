	.arch armv8-a
	.file	"12_DSU.cpp"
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
	.global	_Z4initv
	.type	_Z4initv, %function
_Z4initv:
.LFB1:
	.cfi_startproc
	adrp	x0, .LANCHOR0
	ldr	w2, [x0, #:lo12:.LANCHOR0]
	cmp	w2, 0
	ble	.L14
	adrp	x1, fa
	add	x1, x1, :lo12:fa
	mov	x0, 1
	.p2align 3,,7
.L16:
	str	w0, [x1, x0, lsl 2]
	add	x0, x0, 1
	cmp	w2, w0
	bge	.L16
.L14:
	ret
	.cfi_endproc
.LFE1:
	.size	_Z4initv, .-_Z4initv
	.align	2
	.p2align 4,,11
	.global	_Z4findi
	.type	_Z4findi, %function
_Z4findi:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	adrp	x19, fa
	add	x20, x19, :lo12:fa
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	sxtw	x21, w0
	ldr	w1, [x20, x21, lsl 2]
	cmp	w1, w0
	bne	.L24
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
.L24:
	.cfi_restore_state
	sxtw	x22, w1
	ldr	w2, [x20, x22, lsl 2]
	cmp	w1, w2
	beq	.L20
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -8
	.cfi_offset 23, -16
	sxtw	x23, w2
	ldr	w1, [x20, x23, lsl 2]
	cmp	w2, w1
	bne	.L25
.L21:
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
	add	x0, x19, :lo12:fa
	mov	w2, w1
	str	w1, [x0, x22, lsl 2]
.L20:
	add	x19, x19, :lo12:fa
	mov	w0, w2
	str	w2, [x19, x21, lsl 2]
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
.L25:
	.cfi_def_cfa_offset 64
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	.cfi_offset 23, -16
	.cfi_offset 24, -8
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	sxtw	x24, w1
	ldr	w0, [x20, x24, lsl 2]
	cmp	w1, w0
	beq	.L22
	bl	_Z4findi
	str	w0, [x20, x24, lsl 2]
.L22:
	add	x2, x19, :lo12:fa
	mov	w1, w0
	str	w0, [x2, x23, lsl 2]
	b	.L21
	.cfi_endproc
.LFE2:
	.size	_Z4findi, .-_Z4findi
	.align	2
	.p2align 4,,11
	.global	_Z4sameii
	.type	_Z4sameii, %function
_Z4sameii:
.LFB3:
	.cfi_startproc
	sxtw	x6, w0
	adrp	x3, fa
	add	x5, x3, :lo12:fa
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	ldr	w4, [x5, x6, lsl 2]
	cmp	w0, w4
	bne	.L36
	add	x5, x3, :lo12:fa
	sxtw	x6, w1
	ldr	w0, [x5, x6, lsl 2]
	cmp	w1, w0
	bne	.L37
.L31:
	cmp	w0, w4
	cset	w0, eq
	ldp	x29, x30, [sp], 32
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L36:
	.cfi_restore_state
	sxtw	x7, w4
	ldr	w0, [x5, x7, lsl 2]
	cmp	w4, w0
	beq	.L28
	sxtw	x4, w0
	ldr	w2, [x5, x4, lsl 2]
	cmp	w0, w2
	bne	.L38
.L29:
	add	x4, x3, :lo12:fa
	mov	w0, w2
	str	w2, [x4, x7, lsl 2]
.L28:
	add	x2, x3, :lo12:fa
	add	x5, x3, :lo12:fa
	mov	w4, w0
	str	w0, [x2, x6, lsl 2]
	sxtw	x6, w1
	ldr	w0, [x5, x6, lsl 2]
	cmp	w1, w0
	beq	.L31
.L37:
	sxtw	x7, w0
	ldr	w1, [x5, x7, lsl 2]
	cmp	w0, w1
	beq	.L32
	sxtw	x8, w1
	ldr	w2, [x5, x8, lsl 2]
	cmp	w1, w2
	bne	.L39
.L33:
	add	x0, x3, :lo12:fa
	mov	w1, w2
	str	w2, [x0, x7, lsl 2]
.L32:
	add	x3, x3, :lo12:fa
	mov	w0, w1
	cmp	w0, w4
	cset	w0, eq
	str	w1, [x3, x6, lsl 2]
	ldp	x29, x30, [sp], 32
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L39:
	.cfi_restore_state
	sxtw	x9, w2
	ldr	w0, [x5, x9, lsl 2]
	cmp	w2, w0
	beq	.L34
	bl	_Z4findi
	str	w0, [x5, x9, lsl 2]
.L34:
	add	x1, x3, :lo12:fa
	mov	w2, w0
	str	w0, [x1, x8, lsl 2]
	b	.L33
	.p2align 2,,3
.L38:
	sxtw	x8, w2
	ldr	w0, [x5, x8, lsl 2]
	cmp	w2, w0
	beq	.L30
	str	w1, [sp, 28]
	bl	_Z4findi
	ldr	w1, [sp, 28]
	str	w0, [x5, x8, lsl 2]
.L30:
	add	x5, x3, :lo12:fa
	mov	w2, w0
	str	w0, [x5, x4, lsl 2]
	b	.L29
	.cfi_endproc
.LFE3:
	.size	_Z4sameii, .-_Z4sameii
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB4:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	adrp	x20, .LANCHOR0
	bl	_Z10quick_readv
	add	x19, x20, :lo12:.LANCHOR0
	str	w0, [x20, #:lo12:.LANCHOR0]
	bl	_Z10quick_readv
	ldr	w3, [x20, #:lo12:.LANCHOR0]
	str	w0, [x19, 4]
	cmp	w3, 0
	ble	.L41
	adrp	x2, fa
	add	x2, x2, :lo12:fa
	mov	x1, 1
	.p2align 3,,7
.L42:
	str	w1, [x2, x1, lsl 2]
	add	x1, x1, 1
	cmp	w3, w1
	bge	.L42
.L41:
	cbz	w0, .L43
	adrp	x2, fa
	add	x20, x20, :lo12:.LANCHOR0
	add	x19, x2, :lo12:fa
	str	x21, [sp, 32]
	.cfi_offset 21, -16
	.p2align 3,,7
.L66:
	bl	getch
	and	w1, w0, -5
	cmp	w1, 81
	bne	.L66
	cmp	w0, 81
	beq	.L79
	bl	_Z10quick_readv
	sxtw	x3, w0
	ldr	w21, [x19, x3, lsl 2]
	cmp	w0, w21
	beq	.L56
	sxtw	x4, w21
	ldr	w0, [x19, x4, lsl 2]
	cmp	w21, w0
	beq	.L57
	sxtw	x5, w0
	ldr	w1, [x19, x5, lsl 2]
	cmp	w0, w1
	beq	.L58
	sxtw	x6, w1
	ldr	w2, [x19, x6, lsl 2]
	cmp	w1, w2
	bne	.L80
.L59:
	mov	w0, w2
	str	w2, [x19, x5, lsl 2]
.L58:
	str	w0, [x19, x4, lsl 2]
.L57:
	mov	w21, w0
	str	w0, [x19, x3, lsl 2]
.L56:
	bl	_Z10quick_readv
	sxtw	x3, w0
	ldr	w1, [x19, x3, lsl 2]
	cmp	w0, w1
	beq	.L61
	sxtw	x4, w1
	ldr	w0, [x19, x4, lsl 2]
	cmp	w1, w0
	beq	.L62
	sxtw	x5, w0
	ldr	w1, [x19, x5, lsl 2]
	cmp	w0, w1
	beq	.L63
	sxtw	x6, w1
	ldr	w2, [x19, x6, lsl 2]
	cmp	w1, w2
	bne	.L81
.L64:
	mov	w0, w2
	str	w2, [x19, x5, lsl 2]
.L63:
	str	w0, [x19, x4, lsl 2]
.L62:
	mov	w1, w0
	str	w0, [x19, x3, lsl 2]
.L61:
	str	w1, [x19, w21, sxtw 2]
.L55:
	ldr	w0, [x20, 4]
	sub	w0, w0, #1
	str	w0, [x20, 4]
	cbnz	w0, .L66
	ldr	x21, [sp, 32]
	.cfi_restore 21
.L43:
	mov	w0, 0
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L79:
	.cfi_def_cfa_offset 48
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	.cfi_offset 21, -16
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	bl	_Z10quick_readv
	mov	w21, w0
	bl	_Z10quick_readv
	mov	w3, w0
	sxtw	x5, w21
	ldr	w4, [x19, x5, lsl 2]
	cmp	w21, w4
	beq	.L47
	sxtw	x6, w4
	ldr	w0, [x19, x6, lsl 2]
	cmp	w4, w0
	beq	.L48
	sxtw	x4, w0
	ldr	w1, [x19, x4, lsl 2]
	cmp	w0, w1
	bne	.L82
.L49:
	mov	w0, w1
	str	w1, [x19, x6, lsl 2]
.L48:
	mov	w4, w0
	str	w0, [x19, x5, lsl 2]
.L47:
	sxtw	x5, w3
	ldr	w0, [x19, x5, lsl 2]
	cmp	w3, w0
	beq	.L51
	sxtw	x3, w0
	ldr	w1, [x19, x3, lsl 2]
	cmp	w0, w1
	beq	.L52
	sxtw	x6, w1
	ldr	w2, [x19, x6, lsl 2]
	cmp	w1, w2
	bne	.L83
.L53:
	mov	w1, w2
	str	w2, [x19, x3, lsl 2]
.L52:
	mov	w0, w1
	str	w1, [x19, x5, lsl 2]
.L51:
	cmp	w0, w4
	cset	w0, eq
	bl	putint
	mov	w0, 10
	bl	putch
	b	.L55
.L83:
	sxtw	x7, w2
	ldr	w0, [x19, x7, lsl 2]
	cmp	w2, w0
	bne	.L84
.L54:
	mov	w2, w0
	str	w0, [x19, x6, lsl 2]
	b	.L53
.L82:
	sxtw	x7, w1
	ldr	w0, [x19, x7, lsl 2]
	cmp	w1, w0
	bne	.L85
.L50:
	mov	w1, w0
	str	w0, [x19, x4, lsl 2]
	b	.L49
.L81:
	sxtw	x7, w2
	ldr	w0, [x19, x7, lsl 2]
	cmp	w2, w0
	bne	.L86
.L65:
	mov	w2, w0
	str	w0, [x19, x6, lsl 2]
	b	.L64
.L80:
	sxtw	x7, w2
	ldr	w0, [x19, x7, lsl 2]
	cmp	w2, w0
	bne	.L87
.L60:
	mov	w2, w0
	str	w0, [x19, x6, lsl 2]
	b	.L59
.L85:
	bl	_Z4findi
	str	w0, [x19, x7, lsl 2]
	b	.L50
.L84:
	bl	_Z4findi
	str	w0, [x19, x7, lsl 2]
	b	.L54
.L87:
	bl	_Z4findi
	str	w0, [x19, x7, lsl 2]
	b	.L60
.L86:
	bl	_Z4findi
	str	w0, [x19, x7, lsl 2]
	b	.L65
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.global	fa
	.global	m
	.global	n
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	n, %object
	.size	n, 4
n:
	.zero	4
	.type	m, %object
	.size	m, 4
m:
	.zero	4
	.type	fa, %object
	.size	fa, 400020
fa:
	.zero	400020
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
