	.arch armv8-a
	.file	"18_prim.cpp"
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
	.global	_Z4findi
	.type	_Z4findi, %function
_Z4findi:
.LFB1:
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
	add	x20, x19, :lo12:.LANCHOR0
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -48
	.cfi_offset 22, -40
	sxtw	x21, w0
	ldr	w1, [x20, x21, lsl 2]
	cmp	w1, w0
	beq	.L21
	sxtw	x22, w1
	ldr	w0, [x20, x22, lsl 2]
	cmp	w1, w0
	beq	.L16
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -24
	.cfi_offset 23, -32
	sxtw	x23, w0
	ldr	w2, [x20, x23, lsl 2]
	cmp	w0, w2
	beq	.L17
	sxtw	x24, w2
	ldr	w1, [x20, x24, lsl 2]
	cmp	w2, w1
	beq	.L18
	stp	x25, x26, [sp, 64]
	.cfi_offset 26, -8
	.cfi_offset 25, -16
	sxtw	x25, w1
	ldr	w2, [x20, x25, lsl 2]
	cmp	w1, w2
	beq	.L19
	sxtw	x26, w2
	ldr	w0, [x20, x26, lsl 2]
	cmp	w2, w0
	beq	.L20
	bl	_Z4findi
	str	w0, [x20, x26, lsl 2]
.L20:
	add	x2, x19, :lo12:.LANCHOR0
	mov	w1, w0
	str	w0, [x2, x25, lsl 2]
.L19:
	ldp	x25, x26, [sp, 64]
	.cfi_restore 26
	.cfi_restore 25
	add	x0, x19, :lo12:.LANCHOR0
	str	w1, [x0, x24, lsl 2]
.L18:
	add	x2, x19, :lo12:.LANCHOR0
	mov	w0, w1
	str	w1, [x2, x23, lsl 2]
.L17:
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
	add	x1, x19, :lo12:.LANCHOR0
	str	w0, [x1, x22, lsl 2]
.L16:
	add	x19, x19, :lo12:.LANCHOR0
	str	w0, [x19, x21, lsl 2]
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 80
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
.L21:
	.cfi_restore_state
	mov	w0, w1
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
	.cfi_endproc
.LFE1:
	.size	_Z4findi, .-_Z4findi
	.align	2
	.p2align 4,,11
	.global	_Z4sameii
	.type	_Z4sameii, %function
_Z4sameii:
.LFB2:
	.cfi_startproc
	sxtw	x7, w0
	adrp	x3, .LANCHOR0
	add	x6, x3, :lo12:.LANCHOR0
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	w5, w1
	mov	x29, sp
	ldr	w4, [x6, x7, lsl 2]
	cmp	w0, w4
	beq	.L26
	sxtw	x8, w4
	ldr	w0, [x6, x8, lsl 2]
	cmp	w4, w0
	beq	.L27
	sxtw	x4, w0
	ldr	w1, [x6, x4, lsl 2]
	cmp	w0, w1
	beq	.L28
	sxtw	x9, w1
	ldr	w2, [x6, x9, lsl 2]
	cmp	w1, w2
	beq	.L29
	sxtw	x10, w2
	ldr	w0, [x6, x10, lsl 2]
	cmp	w2, w0
	beq	.L30
	bl	_Z4findi
	str	w0, [x6, x10, lsl 2]
.L30:
	add	x2, x3, :lo12:.LANCHOR0
	mov	w1, w0
	str	w0, [x2, x9, lsl 2]
.L29:
	add	x0, x3, :lo12:.LANCHOR0
	str	w1, [x0, x4, lsl 2]
.L28:
	add	x0, x3, :lo12:.LANCHOR0
	mov	w4, w1
	str	w1, [x0, x8, lsl 2]
.L27:
	add	x0, x3, :lo12:.LANCHOR0
	str	w4, [x0, x7, lsl 2]
.L26:
	add	x6, x3, :lo12:.LANCHOR0
	sxtw	x7, w5
	ldr	w0, [x6, x7, lsl 2]
	cmp	w5, w0
	beq	.L31
	sxtw	x5, w0
	ldr	w2, [x6, x5, lsl 2]
	cmp	w0, w2
	beq	.L32
	sxtw	x8, w2
	ldr	w1, [x6, x8, lsl 2]
	cmp	w2, w1
	beq	.L33
	sxtw	x9, w1
	ldr	w2, [x6, x9, lsl 2]
	cmp	w1, w2
	beq	.L34
	sxtw	x10, w2
	ldr	w0, [x6, x10, lsl 2]
	cmp	w2, w0
	beq	.L35
	bl	_Z4findi
	str	w0, [x6, x10, lsl 2]
.L35:
	add	x2, x3, :lo12:.LANCHOR0
	mov	w1, w0
	str	w0, [x2, x9, lsl 2]
.L34:
	add	x0, x3, :lo12:.LANCHOR0
	str	w1, [x0, x8, lsl 2]
.L33:
	add	x2, x3, :lo12:.LANCHOR0
	mov	w0, w1
	str	w1, [x2, x5, lsl 2]
.L32:
	add	x3, x3, :lo12:.LANCHOR0
	str	w0, [x3, x7, lsl 2]
.L31:
	cmp	w0, w4
	cset	w0, eq
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z4sameii, .-_Z4sameii
	.align	2
	.p2align 4,,11
	.global	_Z4primv
	.type	_Z4primv, %function
_Z4primv:
.LFB3:
	.cfi_startproc
	adrp	x10, .LANCHOR0
	add	x4, x10, :lo12:.LANCHOR0
	ldr	w6, [x4, 4020]
	cmp	w6, 0
	ble	.L47
	adrp	x8, .LANCHOR1
	adrp	x7, .LANCHOR2
	add	x8, x8, :lo12:.LANCHOR1
	add	x7, x7, :lo12:.LANCHOR2
	add	w15, w6, 1
	add	x4, x4, 4032
	add	x8, x8, 3712
	add	x7, x7, 3392
	mov	x14, 1
	.p2align 3,,7
.L46:
	lsl	x3, x14, 2
	mov	x0, x14
	add	x5, x4, x3
	add	x9, x8, x3
	add	x3, x7, x3
	cmp	w6, w14
	ble	.L49
	.p2align 3,,7
.L45:
	ldr	w2, [x4, x0, lsl 2]
	ldr	w1, [x5, -4]
	cmp	w1, w2
	ble	.L48
	ldr	w13, [x8, x0, lsl 2]
	ldr	w12, [x7, x0, lsl 2]
	ldr	w11, [x9, -4]
	str	w2, [x5, -4]
	ldr	w2, [x3, -4]
	str	w13, [x9, -4]
	str	w12, [x3, -4]
	str	w1, [x4, x0, lsl 2]
	str	w2, [x7, x0, lsl 2]
	str	w11, [x8, x0, lsl 2]
.L48:
	add	x0, x0, 1
	cmp	w6, w0
	bgt	.L45
.L49:
	add	x14, x14, 1
	cmp	x15, x14
	bne	.L46
.L47:
	add	x3, x10, :lo12:.LANCHOR0
	ldr	w4, [x3, 4024]
	cmp	w4, 0
	ble	.L44
	sub	w0, w4, #1
	cmp	w0, 2
	bls	.L79
	adrp	x1, .LC0
	lsr	w2, w4, 2
	movi	v2.4s, 0x4
	mov	x0, 0
	ldr	q0, [x1, #:lo12:.LC0]
	lsl	x2, x2, 4
	.p2align 3,,7
.L52:
	mov	v1.16b, v0.16b
	add	x1, x3, x0
	add	v0.4s, v0.4s, v2.4s
	add	x0, x0, 16
	str	q1, [x1, 4]
	cmp	x2, x0
	bne	.L52
	and	w1, w4, -4
	add	w0, w1, 1
	cmp	w1, w4
	beq	.L44
.L51:
	add	x2, x10, :lo12:.LANCHOR0
	add	w1, w0, 1
	str	w0, [x2, w0, sxtw 2]
	cmp	w4, w1
	blt	.L44
	add	w0, w0, 2
	str	w1, [x2, w1, sxtw 2]
	cmp	w4, w0
	blt	.L44
	str	w0, [x2, w0, sxtw 2]
.L44:
	adrp	x11, .LANCHOR1
	add	x9, x11, :lo12:.LANCHOR1
	adrp	x8, .LANCHOR2
	add	x9, x9, 3712
	add	x13, x8, :lo12:.LANCHOR2
	mov	x3, 0
	mov	w7, 0
	cmp	w6, w3
	ble	.L100
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -16
	.cfi_offset 20, -8
	.p2align 3,,7
.L77:
	ldr	w1, [x9, x3, lsl 2]
	add	x5, x10, :lo12:.LANCHOR0
	add	x0, x13, 3392
	sxtw	x12, w1
	ldr	w6, [x0, x3, lsl 2]
	ldr	w4, [x5, x12, lsl 2]
	cmp	w1, w4
	beq	.L55
	sxtw	x14, w4
	ldr	w1, [x5, x14, lsl 2]
	cmp	w4, w1
	beq	.L56
	sxtw	x4, w1
	ldr	w0, [x5, x4, lsl 2]
	cmp	w1, w0
	beq	.L57
	sxtw	x15, w0
	ldr	w2, [x5, x15, lsl 2]
	cmp	w0, w2
	beq	.L58
	sxtw	x18, w2
	ldr	w1, [x5, x18, lsl 2]
	cmp	w2, w1
	beq	.L59
	sxtw	x19, w1
	ldr	w2, [x5, x19, lsl 2]
	cmp	w1, w2
	beq	.L60
	sxtw	x20, w2
	ldr	w0, [x5, x20, lsl 2]
	cmp	w2, w0
	beq	.L61
	bl	_Z4findi
	str	w0, [x5, x20, lsl 2]
.L61:
	add	x2, x10, :lo12:.LANCHOR0
	mov	w1, w0
	str	w0, [x2, x19, lsl 2]
.L60:
	add	x0, x10, :lo12:.LANCHOR0
	str	w1, [x0, x18, lsl 2]
.L59:
	add	x2, x10, :lo12:.LANCHOR0
	mov	w0, w1
	str	w1, [x2, x15, lsl 2]
.L58:
	add	x1, x10, :lo12:.LANCHOR0
	str	w0, [x1, x4, lsl 2]
.L57:
	add	x1, x10, :lo12:.LANCHOR0
	mov	w4, w0
	str	w0, [x1, x14, lsl 2]
.L56:
	add	x0, x10, :lo12:.LANCHOR0
	str	w4, [x0, x12, lsl 2]
.L55:
	add	x5, x10, :lo12:.LANCHOR0
	sxtw	x12, w6
	ldr	w0, [x5, x12, lsl 2]
	cmp	w6, w0
	beq	.L62
	sxtw	x6, w0
	ldr	w2, [x5, x6, lsl 2]
	cmp	w0, w2
	beq	.L63
	sxtw	x14, w2
	ldr	w1, [x5, x14, lsl 2]
	cmp	w2, w1
	beq	.L64
	sxtw	x15, w1
	ldr	w0, [x5, x15, lsl 2]
	cmp	w1, w0
	beq	.L65
	sxtw	x18, w0
	ldr	w2, [x5, x18, lsl 2]
	cmp	w0, w2
	beq	.L66
	sxtw	x19, w2
	ldr	w1, [x5, x19, lsl 2]
	cmp	w2, w1
	beq	.L67
	sxtw	x20, w1
	ldr	w0, [x5, x20, lsl 2]
	cmp	w1, w0
	beq	.L68
	bl	_Z4findi
	str	w0, [x5, x20, lsl 2]
.L68:
	add	x1, x10, :lo12:.LANCHOR0
	mov	w2, w0
	str	w0, [x1, x19, lsl 2]
.L67:
	add	x0, x10, :lo12:.LANCHOR0
	str	w2, [x0, x18, lsl 2]
.L66:
	add	x0, x10, :lo12:.LANCHOR0
	mov	w1, w2
	str	w2, [x0, x15, lsl 2]
.L65:
	add	x0, x10, :lo12:.LANCHOR0
	str	w1, [x0, x14, lsl 2]
.L64:
	add	x2, x10, :lo12:.LANCHOR0
	mov	w0, w1
	str	w1, [x2, x6, lsl 2]
.L63:
	add	x1, x10, :lo12:.LANCHOR0
	str	w0, [x1, x12, lsl 2]
.L62:
	cmp	w0, w4
	beq	.L101
	add	x0, x11, :lo12:.LANCHOR1
	add	x4, x10, :lo12:.LANCHOR0
	add	x0, x0, 3712
	add	x5, x4, 4032
	add	x1, x8, :lo12:.LANCHOR2
	add	x1, x1, 3392
	ldr	w2, [x0, x3, lsl 2]
	ldr	w0, [x5, x3, lsl 2]
	ldr	w12, [x1, x3, lsl 2]
	sxtw	x6, w2
	add	w7, w7, w0
	ldr	w0, [x4, x6, lsl 2]
	sxtw	x5, w0
	cmp	w2, w0
	beq	.L71
	ldr	w2, [x4, x5, lsl 2]
	cmp	w0, w2
	beq	.L72
	sxtw	x13, w2
	ldr	w1, [x4, x13, lsl 2]
	cmp	w2, w1
	beq	.L73
	sxtw	x14, w1
	ldr	w0, [x4, x14, lsl 2]
	cmp	w1, w0
	beq	.L74
	sxtw	x15, w0
	ldr	w2, [x4, x15, lsl 2]
	cmp	w0, w2
	beq	.L75
	sxtw	x18, w2
	ldr	w0, [x4, x18, lsl 2]
	cmp	w2, w0
	beq	.L76
	bl	_Z4findi
	mov	w2, w0
	str	w0, [x4, x18, lsl 2]
.L76:
	add	x0, x10, :lo12:.LANCHOR0
	str	w2, [x0, x15, lsl 2]
.L75:
	add	x0, x10, :lo12:.LANCHOR0
	mov	w1, w2
	str	w2, [x0, x14, lsl 2]
.L74:
	add	x0, x10, :lo12:.LANCHOR0
	str	w1, [x0, x13, lsl 2]
.L73:
	add	x2, x10, :lo12:.LANCHOR0
	mov	w0, w1
	str	w1, [x2, x5, lsl 2]
	sxtw	x5, w1
.L72:
	add	x1, x10, :lo12:.LANCHOR0
	str	w0, [x1, x6, lsl 2]
.L71:
	add	x0, x10, :lo12:.LANCHOR0
	add	x3, x3, 1
	add	x13, x8, :lo12:.LANCHOR2
	ldr	w6, [x0, 4020]
	str	w12, [x0, x5, lsl 2]
.L70:
	cmp	w6, w3
	bgt	.L77
	mov	w0, w7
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
.L101:
	.cfi_restore_state
	add	x0, x10, :lo12:.LANCHOR0
	ldr	w6, [x0, 4020]
	b	.L70
.L100:
	.cfi_def_cfa_offset 0
	.cfi_restore 19
	.cfi_restore 20
	.cfi_restore 29
	.cfi_restore 30
	mov	w0, w7
	ret
.L79:
	mov	w0, 1
	b	.L51
	.cfi_endproc
.LFE3:
	.size	_Z4primv, .-_Z4primv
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
	bl	_Z10quick_readv
	bl	_Z10quick_readv
	cmp	w0, 0
	ble	.L103
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -40
	.cfi_offset 23, -48
	adrp	x24, .LANCHOR1
	adrp	x23, .LANCHOR2
	add	x24, x24, :lo12:.LANCHOR1
	add	x23, x23, :lo12:.LANCHOR2
	add	x24, x24, 3712
	add	x23, x23, 3392
	stp	x25, x26, [sp, 64]
	.cfi_offset 26, -24
	.cfi_offset 25, -32
	mov	w25, w0
	adrp	x26, .LANCHOR0
	stp	x19, x20, [sp, 16]
	.cfi_offset 20, -72
	.cfi_offset 19, -80
	mov	w19, 1
	stp	x21, x22, [sp, 32]
	.cfi_offset 22, -56
	.cfi_offset 21, -64
	mov	x21, 0
	mov	w22, 48
	str	x27, [sp, 80]
	.cfi_offset 27, -16
	.p2align 3,,7
.L120:
	bl	getch
	sub	w1, w0, #48
	mov	w20, 0
	cmp	w1, 9
	bls	.L104
	.p2align 3,,7
.L106:
	cmp	w0, 45
	csel	w20, w20, w19, ne
	bl	getch
	sub	w1, w0, #48
	cmp	w1, 9
	bhi	.L106
.L104:
	mov	w1, 0
	.p2align 3,,7
.L107:
	add	w1, w1, w1, lsl 2
	add	w27, w0, w1, lsl 1
	bl	getch
	sub	w2, w0, #48
	sub	w1, w27, #48
	cmp	w2, 9
	bls	.L107
	cmp	w20, 0
	sub	w27, w22, w27
	csel	w1, w27, w1, ne
	str	w1, [x24, x21, lsl 2]
	mov	w20, 0
	bl	getch
	sub	w1, w0, #48
	cmp	w1, 9
	bls	.L109
	.p2align 3,,7
.L111:
	cmp	w0, 45
	csel	w20, w20, w19, ne
	bl	getch
	sub	w1, w0, #48
	cmp	w1, 9
	bhi	.L111
.L109:
	mov	w1, 0
	.p2align 3,,7
.L112:
	add	w1, w1, w1, lsl 2
	add	w27, w0, w1, lsl 1
	bl	getch
	sub	w2, w0, #48
	sub	w1, w27, #48
	cmp	w2, 9
	bls	.L112
	cmp	w20, 0
	sub	w27, w22, w27
	csel	w1, w27, w1, ne
	str	w1, [x23, x21, lsl 2]
	mov	w20, 0
	bl	getch
	sub	w1, w0, #48
	cmp	w1, 9
	bls	.L114
	.p2align 3,,7
.L116:
	cmp	w0, 45
	csel	w20, w20, w19, ne
	bl	getch
	sub	w1, w0, #48
	cmp	w1, 9
	bhi	.L116
.L114:
	mov	w1, 0
	.p2align 3,,7
.L117:
	add	w1, w1, w1, lsl 2
	add	w27, w0, w1, lsl 1
	bl	getch
	sub	w2, w0, #48
	sub	w1, w27, #48
	cmp	w2, 9
	bls	.L117
	add	x0, x26, :lo12:.LANCHOR0
	cbz	w20, .L118
	add	x0, x0, 4032
	sub	w27, w22, w27
	str	w27, [x0, x21, lsl 2]
	add	x21, x21, 1
	cmp	w25, w21
	bgt	.L120
.L135:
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
	ldr	x27, [sp, 80]
	.cfi_restore 27
.L103:
	ldp	x29, x30, [sp], 96
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	b	_Z4primv
	.p2align 2,,3
.L118:
	.cfi_def_cfa_offset 96
	.cfi_offset 19, -80
	.cfi_offset 20, -72
	.cfi_offset 21, -64
	.cfi_offset 22, -56
	.cfi_offset 23, -48
	.cfi_offset 24, -40
	.cfi_offset 25, -32
	.cfi_offset 26, -24
	.cfi_offset 27, -16
	.cfi_offset 29, -96
	.cfi_offset 30, -88
	add	x0, x0, 4032
	str	w1, [x0, x21, lsl 2]
	add	x21, x21, 1
	cmp	w25, w21
	bgt	.L120
	b	.L135
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.global	fa
	.global	c
	.global	v
	.global	u
	.global	m
	.global	n
	.section	.rodata.cst16,"aM",@progbits,16
	.align	4
.LC0:
	.word	1
	.word	2
	.word	3
	.word	4
	.bss
	.align	4
	.set	.LANCHOR0,. + 0
	.set	.LANCHOR1,. + 4352
	.set	.LANCHOR2,. + 8704
	.type	fa, %object
	.size	fa, 4020
fa:
	.zero	4020
	.type	m, %object
	.size	m, 4
m:
	.zero	4
	.type	n, %object
	.size	n, 4
n:
	.zero	4
	.zero	4
	.type	c, %object
	.size	c, 4020
c:
	.zero	4020
	.zero	12
	.type	u, %object
	.size	u, 4020
u:
	.zero	4020
	.zero	12
	.type	v, %object
	.size	v, 4020
v:
	.zero	4020
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
