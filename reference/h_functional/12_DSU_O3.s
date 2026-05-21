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
	ldr	w3, [x0, #:lo12:.LANCHOR0]
	cmp	w3, 0
	ble	.L14
	sub	w0, w3, #1
	cmp	w0, 2
	bls	.L19
	lsr	w1, w3, 2
	adrp	x0, .LC0
	movi	v2.4s, 0x4
	adrp	x2, fa+4
	lsl	x1, x1, 4
	add	x2, x2, :lo12:fa+4
	ldr	q0, [x0, #:lo12:.LC0]
	mov	x0, 0
	.p2align 3,,7
.L17:
	mov	v1.16b, v0.16b
	add	v0.4s, v0.4s, v2.4s
	str	q1, [x2, x0]
	add	x0, x0, 16
	cmp	x1, x0
	bne	.L17
	and	w1, w3, -4
	add	w0, w1, 1
	cmp	w3, w1
	beq	.L14
.L16:
	adrp	x1, fa
	add	x1, x1, :lo12:fa
	add	w2, w0, 1
	str	w0, [x1, w0, sxtw 2]
	cmp	w3, w2
	blt	.L14
	add	w0, w0, 2
	str	w2, [x1, w2, sxtw 2]
	cmp	w3, w0
	blt	.L14
	str	w0, [x1, w0, sxtw 2]
.L14:
	ret
.L19:
	mov	w0, 1
	b	.L16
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
	bne	.L27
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
	sxtw	x22, w1
	ldr	w2, [x20, x22, lsl 2]
	cmp	w1, w2
	beq	.L23
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -8
	.cfi_offset 23, -16
	sxtw	x23, w2
	ldr	w1, [x20, x23, lsl 2]
	cmp	w2, w1
	bne	.L28
.L24:
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
	add	x0, x19, :lo12:fa
	mov	w2, w1
	str	w1, [x0, x22, lsl 2]
.L23:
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
.L28:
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
	beq	.L25
	bl	_Z4findi
	str	w0, [x20, x24, lsl 2]
.L25:
	add	x2, x19, :lo12:fa
	mov	w1, w0
	str	w0, [x2, x23, lsl 2]
	b	.L24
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
	sxtw	x5, w0
	adrp	x3, fa
	add	x4, x3, :lo12:fa
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	ldr	w6, [x4, x5, lsl 2]
	cmp	w0, w6
	bne	.L47
	add	x4, x3, :lo12:fa
	sxtw	x5, w1
	ldr	w0, [x4, x5, lsl 2]
	cmp	w1, w0
	bne	.L48
.L38:
	cmp	w0, w6
	cset	w0, eq
	ldp	x29, x30, [sp], 32
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L47:
	.cfi_restore_state
	sxtw	x7, w6
	ldr	w0, [x4, x7, lsl 2]
	cmp	w6, w0
	beq	.L31
	sxtw	x6, w0
	ldr	w2, [x4, x6, lsl 2]
	cmp	w0, w2
	bne	.L49
.L32:
	add	x4, x3, :lo12:fa
	mov	w0, w2
	str	w2, [x4, x7, lsl 2]
.L31:
	add	x2, x3, :lo12:fa
	add	x4, x3, :lo12:fa
	mov	w6, w0
	str	w0, [x2, x5, lsl 2]
	sxtw	x5, w1
	ldr	w0, [x4, x5, lsl 2]
	cmp	w1, w0
	beq	.L38
.L48:
	sxtw	x7, w0
	ldr	w1, [x4, x7, lsl 2]
	cmp	w0, w1
	beq	.L39
	sxtw	x8, w1
	ldr	w0, [x4, x8, lsl 2]
	cmp	w1, w0
	bne	.L50
.L40:
	add	x2, x3, :lo12:fa
	mov	w1, w0
	str	w0, [x2, x7, lsl 2]
.L39:
	add	x3, x3, :lo12:fa
	mov	w0, w1
	cmp	w0, w6
	cset	w0, eq
	str	w1, [x3, x5, lsl 2]
	ldp	x29, x30, [sp], 32
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L50:
	.cfi_restore_state
	sxtw	x9, w0
	ldr	w1, [x4, x9, lsl 2]
	cmp	w0, w1
	beq	.L41
	sxtw	x10, w1
	ldr	w0, [x4, x10, lsl 2]
	cmp	w1, w0
	bne	.L51
.L42:
	add	x2, x3, :lo12:fa
	mov	w1, w0
	str	w0, [x2, x9, lsl 2]
.L41:
	add	x2, x3, :lo12:fa
	mov	w0, w1
	str	w1, [x2, x8, lsl 2]
	b	.L40
	.p2align 2,,3
.L49:
	sxtw	x8, w2
	ldr	w0, [x4, x8, lsl 2]
	cmp	w2, w0
	beq	.L33
	sxtw	x9, w0
	ldr	w2, [x4, x9, lsl 2]
	cmp	w0, w2
	bne	.L52
.L34:
	add	x4, x3, :lo12:fa
	mov	w0, w2
	str	w2, [x4, x8, lsl 2]
.L33:
	add	x4, x3, :lo12:fa
	mov	w2, w0
	str	w0, [x4, x6, lsl 2]
	b	.L32
	.p2align 2,,3
.L52:
	sxtw	x10, w2
	ldr	w0, [x4, x10, lsl 2]
	cmp	w2, w0
	beq	.L35
	sxtw	x11, w0
	ldr	w2, [x4, x11, lsl 2]
	cmp	w0, w2
	beq	.L36
	sxtw	x12, w2
	ldr	w0, [x4, x12, lsl 2]
	cmp	w2, w0
	beq	.L37
	str	w1, [sp, 28]
	bl	_Z4findi
	ldr	w1, [sp, 28]
	str	w0, [x4, x12, lsl 2]
.L37:
	add	x4, x3, :lo12:fa
	mov	w2, w0
	str	w0, [x4, x11, lsl 2]
.L36:
	add	x4, x3, :lo12:fa
	mov	w0, w2
	str	w2, [x4, x10, lsl 2]
.L35:
	add	x4, x3, :lo12:fa
	mov	w2, w0
	str	w0, [x4, x9, lsl 2]
	b	.L34
	.p2align 2,,3
.L51:
	sxtw	x11, w0
	ldr	w1, [x4, x11, lsl 2]
	cmp	w0, w1
	beq	.L43
	sxtw	x12, w1
	ldr	w2, [x4, x12, lsl 2]
	cmp	w1, w2
	beq	.L44
	sxtw	x13, w2
	ldr	w0, [x4, x13, lsl 2]
	cmp	w2, w0
	beq	.L45
	bl	_Z4findi
	str	w0, [x4, x13, lsl 2]
.L45:
	add	x1, x3, :lo12:fa
	mov	w2, w0
	str	w0, [x1, x12, lsl 2]
.L44:
	add	x0, x3, :lo12:fa
	mov	w1, w2
	str	w2, [x0, x11, lsl 2]
.L43:
	add	x2, x3, :lo12:fa
	mov	w0, w1
	str	w1, [x2, x10, lsl 2]
	b	.L42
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
	stp	x29, x30, [sp, -80]!
	.cfi_def_cfa_offset 80
	.cfi_offset 29, -80
	.cfi_offset 30, -72
	mov	x29, sp
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -48
	.cfi_offset 22, -40
	adrp	x22, .LANCHOR0
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -64
	.cfi_offset 20, -56
	bl	_Z10quick_readv
	add	x19, x22, :lo12:.LANCHOR0
	str	w0, [x22, #:lo12:.LANCHOR0]
	bl	_Z10quick_readv
	ldr	w4, [x22, #:lo12:.LANCHOR0]
	str	w0, [x19, 4]
	cmp	w4, 0
	ble	.L54
	sub	w1, w4, #1
	cmp	w1, 2
	bls	.L118
	lsr	w2, w4, 2
	adrp	x1, .LC0
	movi	v2.4s, 0x4
	adrp	x3, fa+4
	lsl	x2, x2, 4
	add	x3, x3, :lo12:fa+4
	ldr	q0, [x1, #:lo12:.LC0]
	mov	x1, 0
	.p2align 3,,7
.L56:
	mov	v1.16b, v0.16b
	add	v0.4s, v0.4s, v2.4s
	str	q1, [x3, x1]
	add	x1, x1, 16
	cmp	x2, x1
	bne	.L56
	and	w2, w4, -4
	add	w1, w2, 1
	cmp	w2, w4
	beq	.L54
.L55:
	adrp	x20, fa
	add	x20, x20, :lo12:fa
	add	w2, w1, 1
	str	w1, [x20, w1, sxtw 2]
	cmp	w4, w2
	blt	.L54
	add	w1, w1, 2
	str	w2, [x20, w2, sxtw 2]
	cmp	w1, w4
	bgt	.L54
	str	w1, [x20, w1, sxtw 2]
.L54:
	cbz	w0, .L58
	adrp	x20, fa
	add	x20, x20, :lo12:fa
	mov	w21, 48
	mov	w19, 1
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -24
	.cfi_offset 23, -32
	str	x25, [sp, 64]
	.cfi_offset 25, -16
	.p2align 3,,7
.L117:
	bl	getch
	and	w1, w0, -5
	cmp	w1, 81
	bne	.L117
	cmp	w0, 81
	beq	.L151
	bl	getch
	sub	w1, w0, #48
	mov	w23, 0
	cmp	w1, 9
	bls	.L89
	.p2align 3,,7
.L91:
	cmp	w0, 45
	csel	w23, w23, w19, ne
	bl	getch
	sub	w1, w0, #48
	cmp	w1, 9
	bhi	.L91
.L89:
	mov	w1, 0
	.p2align 3,,7
.L92:
	add	w1, w1, w1, lsl 2
	add	w24, w0, w1, lsl 1
	bl	getch
	sub	w2, w0, #48
	sub	w1, w24, #48
	cmp	w2, 9
	bls	.L92
	cmp	w23, 0
	sub	w24, w21, w24
	csel	w1, w24, w1, ne
	sxtw	x23, w1
	ldr	w0, [x20, x23, lsl 2]
	cmp	w0, w1
	beq	.L94
	sxtw	x3, w0
	ldr	w1, [x20, x3, lsl 2]
	cmp	w0, w1
	beq	.L95
	sxtw	x4, w1
	ldr	w0, [x20, x4, lsl 2]
	cmp	w1, w0
	beq	.L96
	sxtw	x5, w0
	ldr	w2, [x20, x5, lsl 2]
	cmp	w0, w2
	bne	.L152
.L97:
	mov	w1, w2
	str	w2, [x20, x4, lsl 2]
.L96:
	str	w1, [x20, x3, lsl 2]
.L95:
	str	w1, [x20, x23, lsl 2]
	sxtw	x23, w1
.L94:
	bl	getch
	sub	w1, w0, #48
	mov	w24, 0
	cmp	w1, 9
	bls	.L103
	.p2align 3,,7
.L105:
	cmp	w0, 45
	csel	w24, w24, w19, ne
	bl	getch
	sub	w1, w0, #48
	cmp	w1, 9
	bhi	.L105
.L103:
	mov	w1, 0
	.p2align 3,,7
.L106:
	add	w1, w1, w1, lsl 2
	add	w25, w0, w1, lsl 1
	bl	getch
	sub	w2, w0, #48
	sub	w1, w25, #48
	cmp	w2, 9
	bls	.L106
	sub	w25, w21, w25
	cmp	w24, 0
	csel	w1, w25, w1, ne
	sxtw	x3, w1
	ldr	w0, [x20, x3, lsl 2]
	cmp	w0, w1
	beq	.L108
	sxtw	x4, w0
	ldr	w2, [x20, x4, lsl 2]
	cmp	w0, w2
	beq	.L109
	sxtw	x5, w2
	ldr	w0, [x20, x5, lsl 2]
	cmp	w2, w0
	beq	.L110
	sxtw	x6, w0
	ldr	w1, [x20, x6, lsl 2]
	cmp	w0, w1
	bne	.L153
.L111:
	mov	w2, w1
	str	w1, [x20, x5, lsl 2]
.L110:
	str	w2, [x20, x4, lsl 2]
.L109:
	mov	w1, w2
	str	w2, [x20, x3, lsl 2]
.L108:
	str	w1, [x20, x23, lsl 2]
.L88:
	add	x1, x22, :lo12:.LANCHOR0
	ldr	w0, [x1, 4]
	sub	w0, w0, #1
	str	w0, [x1, 4]
	cbnz	w0, .L117
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
	ldr	x25, [sp, 64]
	.cfi_restore 25
.L58:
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
.L151:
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
	bls	.L62
	.p2align 3,,7
.L64:
	cmp	w0, 45
	csel	w25, w25, w19, ne
	bl	getch
	sub	w1, w0, #48
	cmp	w1, 9
	bhi	.L64
.L62:
	mov	w23, 0
	.p2align 3,,7
.L65:
	add	w24, w23, w23, lsl 2
	add	w24, w0, w24, lsl 1
	bl	getch
	sub	w1, w0, #48
	sub	w23, w24, #48
	cmp	w1, 9
	bls	.L65
	cmp	w25, 0
	sub	w24, w21, w24
	csel	w23, w24, w23, ne
	mov	w25, 0
	bl	getch
	sub	w1, w0, #48
	cmp	w1, 9
	bls	.L67
	.p2align 3,,7
.L69:
	cmp	w0, 45
	csel	w25, w25, w19, ne
	bl	getch
	sub	w1, w0, #48
	cmp	w1, 9
	bhi	.L69
.L67:
	mov	w3, 0
	.p2align 3,,7
.L70:
	add	w24, w3, w3, lsl 2
	add	w24, w0, w24, lsl 1
	bl	getch
	sub	w1, w0, #48
	sub	w3, w24, #48
	cmp	w1, 9
	bls	.L70
	sxtw	x4, w23
	sub	w24, w21, w24
	cmp	w25, 0
	csel	w3, w24, w3, ne
	ldr	w0, [x20, x4, lsl 2]
	cmp	w0, w23
	beq	.L72
	sxtw	x5, w0
	ldr	w1, [x20, x5, lsl 2]
	cmp	w0, w1
	beq	.L73
	sxtw	x6, w1
	ldr	w0, [x20, x6, lsl 2]
	cmp	w1, w0
	bne	.L154
.L74:
	mov	w1, w0
	str	w0, [x20, x5, lsl 2]
.L73:
	mov	w23, w1
	str	w1, [x20, x4, lsl 2]
.L72:
	sxtw	x4, w3
	ldr	w0, [x20, x4, lsl 2]
	cmp	w0, w3
	beq	.L80
	sxtw	x3, w0
	ldr	w1, [x20, x3, lsl 2]
	cmp	w0, w1
	beq	.L81
	sxtw	x5, w1
	ldr	w0, [x20, x5, lsl 2]
	cmp	w1, w0
	bne	.L155
.L82:
	mov	w1, w0
	str	w0, [x20, x3, lsl 2]
.L81:
	mov	w3, w1
	str	w1, [x20, x4, lsl 2]
.L80:
	cmp	w3, w23
	cset	w0, eq
	bl	putint
	mov	w0, 10
	bl	putch
	b	.L88
.L155:
	sxtw	x6, w0
	ldr	w1, [x20, x6, lsl 2]
	cmp	w0, w1
	bne	.L156
.L83:
	mov	w0, w1
	str	w1, [x20, x5, lsl 2]
	b	.L82
.L154:
	sxtw	x7, w0
	ldr	w1, [x20, x7, lsl 2]
	cmp	w0, w1
	bne	.L157
.L75:
	mov	w0, w1
	str	w1, [x20, x6, lsl 2]
	b	.L74
.L152:
	sxtw	x6, w2
	ldr	w0, [x20, x6, lsl 2]
	cmp	w2, w0
	bne	.L158
.L98:
	mov	w2, w0
	str	w0, [x20, x5, lsl 2]
	b	.L97
.L153:
	sxtw	x7, w1
	ldr	w0, [x20, x7, lsl 2]
	cmp	w1, w0
	bne	.L159
.L112:
	mov	w1, w0
	str	w0, [x20, x6, lsl 2]
	b	.L111
.L157:
	sxtw	x8, w1
	ldr	w0, [x20, x8, lsl 2]
	cmp	w1, w0
	beq	.L76
	sxtw	x9, w0
	ldr	w1, [x20, x9, lsl 2]
	cmp	w0, w1
	bne	.L160
.L77:
	mov	w0, w1
	str	w1, [x20, x8, lsl 2]
.L76:
	mov	w1, w0
	str	w0, [x20, x7, lsl 2]
	b	.L75
.L156:
	sxtw	x7, w1
	ldr	w0, [x20, x7, lsl 2]
	cmp	w1, w0
	beq	.L84
	sxtw	x8, w0
	ldr	w1, [x20, x8, lsl 2]
	cmp	w0, w1
	bne	.L161
.L85:
	mov	w0, w1
	str	w1, [x20, x7, lsl 2]
.L84:
	mov	w1, w0
	str	w0, [x20, x6, lsl 2]
	b	.L83
.L159:
	sxtw	x8, w0
	ldr	w1, [x20, x8, lsl 2]
	cmp	w0, w1
	beq	.L113
	sxtw	x9, w1
	ldr	w0, [x20, x9, lsl 2]
	cmp	w1, w0
	bne	.L162
.L114:
	mov	w1, w0
	str	w0, [x20, x8, lsl 2]
.L113:
	mov	w0, w1
	str	w1, [x20, x7, lsl 2]
	b	.L112
.L158:
	sxtw	x7, w0
	ldr	w1, [x20, x7, lsl 2]
	cmp	w0, w1
	beq	.L99
	sxtw	x8, w1
	ldr	w0, [x20, x8, lsl 2]
	cmp	w1, w0
	bne	.L163
.L100:
	mov	w1, w0
	str	w0, [x20, x7, lsl 2]
.L99:
	mov	w0, w1
	str	w1, [x20, x6, lsl 2]
	b	.L98
.L118:
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 25
	mov	w1, 1
	b	.L55
.L163:
	.cfi_offset 23, -32
	.cfi_offset 24, -24
	.cfi_offset 25, -16
	sxtw	x9, w0
	ldr	w1, [x20, x9, lsl 2]
	cmp	w0, w1
	beq	.L101
	sxtw	x10, w1
	ldr	w0, [x20, x10, lsl 2]
	cmp	w1, w0
	beq	.L102
	bl	_Z4findi
	str	w0, [x20, x10, lsl 2]
.L102:
	mov	w1, w0
	str	w0, [x20, x9, lsl 2]
.L101:
	mov	w0, w1
	str	w1, [x20, x8, lsl 2]
	b	.L100
.L162:
	sxtw	x10, w0
	ldr	w1, [x20, x10, lsl 2]
	cmp	w0, w1
	beq	.L115
	sxtw	x11, w1
	ldr	w0, [x20, x11, lsl 2]
	cmp	w1, w0
	beq	.L116
	bl	_Z4findi
	str	w0, [x20, x11, lsl 2]
.L116:
	mov	w1, w0
	str	w0, [x20, x10, lsl 2]
.L115:
	mov	w0, w1
	str	w1, [x20, x9, lsl 2]
	b	.L114
.L161:
	sxtw	x9, w1
	ldr	w2, [x20, x9, lsl 2]
	cmp	w1, w2
	beq	.L86
	sxtw	x10, w2
	ldr	w0, [x20, x10, lsl 2]
	cmp	w2, w0
	beq	.L87
	bl	_Z4findi
	str	w0, [x20, x10, lsl 2]
.L87:
	mov	w2, w0
	str	w0, [x20, x9, lsl 2]
.L86:
	mov	w1, w2
	str	w2, [x20, x8, lsl 2]
	b	.L85
.L160:
	sxtw	x10, w1
	ldr	w2, [x20, x10, lsl 2]
	cmp	w1, w2
	beq	.L78
	sxtw	x11, w2
	ldr	w0, [x20, x11, lsl 2]
	cmp	w2, w0
	beq	.L79
	bl	_Z4findi
	str	w0, [x20, x11, lsl 2]
.L79:
	mov	w2, w0
	str	w0, [x20, x10, lsl 2]
.L78:
	mov	w1, w2
	str	w2, [x20, x9, lsl 2]
	b	.L77
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.global	fa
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
	.type	n, %object
	.size	n, 4
n:
	.zero	4
	.type	m, %object
	.size	m, 4
m:
	.zero	4
	.zero	8
	.type	fa, %object
	.size	fa, 400020
fa:
	.zero	400020
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
