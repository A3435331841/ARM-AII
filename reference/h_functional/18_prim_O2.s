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
	adrp	x13, .LANCHOR0
	add	x4, x13, :lo12:.LANCHOR0
	ldr	w6, [x4, 4020]
	cmp	w6, 0
	ble	.L47
	adrp	x8, .LANCHOR1
	adrp	x7, .LANCHOR2
	add	x8, x8, :lo12:.LANCHOR1
	add	x7, x7, :lo12:.LANCHOR2
	add	w15, w6, 1
	add	x4, x4, 4032
	add	x8, x8, 3704
	add	x7, x7, 3376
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
	ldr	w12, [x8, x0, lsl 2]
	ldr	w11, [x7, x0, lsl 2]
	ldr	w10, [x9, -4]
	str	w2, [x5, -4]
	ldr	w2, [x3, -4]
	str	w12, [x9, -4]
	str	w11, [x3, -4]
	str	w1, [x4, x0, lsl 2]
	str	w2, [x7, x0, lsl 2]
	str	w10, [x8, x0, lsl 2]
.L48:
	add	x0, x0, 1
	cmp	w6, w0
	bgt	.L45
.L49:
	add	x14, x14, 1
	cmp	x15, x14
	bne	.L46
.L47:
	add	x2, x13, :lo12:.LANCHOR0
	mov	x0, 1
	ldr	w1, [x2, 4024]
	cmp	w1, 0
	ble	.L44
	.p2align 3,,7
.L43:
	str	w0, [x2, x0, lsl 2]
	add	x0, x0, 1
	cmp	w1, w0
	bge	.L43
.L44:
	adrp	x11, .LANCHOR1
	add	x9, x11, :lo12:.LANCHOR1
	adrp	x8, .LANCHOR2
	add	x9, x9, 3704
	add	x14, x8, :lo12:.LANCHOR2
	mov	x3, 0
	mov	w10, 0
	cmp	w6, w3
	ble	.L95
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	x19, [sp, 16]
	.cfi_offset 19, -16
	.p2align 3,,7
.L71:
	ldr	w1, [x9, x3, lsl 2]
	add	x5, x13, :lo12:.LANCHOR0
	add	x0, x14, 3376
	sxtw	x7, w1
	ldr	w6, [x0, x3, lsl 2]
	ldr	w4, [x5, x7, lsl 2]
	cmp	w1, w4
	beq	.L51
	sxtw	x12, w4
	ldr	w1, [x5, x12, lsl 2]
	cmp	w4, w1
	beq	.L52
	sxtw	x4, w1
	ldr	w0, [x5, x4, lsl 2]
	cmp	w1, w0
	beq	.L53
	sxtw	x15, w0
	ldr	w2, [x5, x15, lsl 2]
	cmp	w0, w2
	beq	.L54
	sxtw	x18, w2
	ldr	w1, [x5, x18, lsl 2]
	cmp	w2, w1
	beq	.L55
	sxtw	x19, w1
	ldr	w0, [x5, x19, lsl 2]
	cmp	w1, w0
	beq	.L56
	bl	_Z4findi
	mov	w1, w0
	str	w0, [x5, x19, lsl 2]
.L56:
	add	x0, x13, :lo12:.LANCHOR0
	str	w1, [x0, x18, lsl 2]
.L55:
	add	x2, x13, :lo12:.LANCHOR0
	mov	w0, w1
	str	w1, [x2, x15, lsl 2]
.L54:
	add	x1, x13, :lo12:.LANCHOR0
	str	w0, [x1, x4, lsl 2]
.L53:
	add	x1, x13, :lo12:.LANCHOR0
	mov	w4, w0
	str	w0, [x1, x12, lsl 2]
.L52:
	add	x0, x13, :lo12:.LANCHOR0
	str	w4, [x0, x7, lsl 2]
.L51:
	add	x5, x13, :lo12:.LANCHOR0
	sxtw	x7, w6
	ldr	w0, [x5, x7, lsl 2]
	cmp	w6, w0
	beq	.L57
	sxtw	x6, w0
	ldr	w2, [x5, x6, lsl 2]
	cmp	w0, w2
	beq	.L58
	sxtw	x12, w2
	ldr	w1, [x5, x12, lsl 2]
	cmp	w2, w1
	beq	.L59
	sxtw	x15, w1
	ldr	w0, [x5, x15, lsl 2]
	cmp	w1, w0
	beq	.L60
	sxtw	x18, w0
	ldr	w2, [x5, x18, lsl 2]
	cmp	w0, w2
	beq	.L61
	sxtw	x19, w2
	ldr	w0, [x5, x19, lsl 2]
	cmp	w2, w0
	beq	.L62
	bl	_Z4findi
	mov	w2, w0
	str	w0, [x5, x19, lsl 2]
.L62:
	add	x0, x13, :lo12:.LANCHOR0
	str	w2, [x0, x18, lsl 2]
.L61:
	add	x0, x13, :lo12:.LANCHOR0
	mov	w1, w2
	str	w2, [x0, x15, lsl 2]
.L60:
	add	x0, x13, :lo12:.LANCHOR0
	str	w1, [x0, x12, lsl 2]
.L59:
	add	x2, x13, :lo12:.LANCHOR0
	mov	w0, w1
	str	w1, [x2, x6, lsl 2]
.L58:
	add	x1, x13, :lo12:.LANCHOR0
	str	w0, [x1, x7, lsl 2]
.L57:
	cmp	w0, w4
	beq	.L96
	add	x1, x11, :lo12:.LANCHOR1
	add	x0, x8, :lo12:.LANCHOR2
	add	x1, x1, 3704
	add	x4, x13, :lo12:.LANCHOR0
	add	x0, x0, 3376
	add	x2, x4, 4032
	ldr	w1, [x1, x3, lsl 2]
	ldr	w7, [x0, x3, lsl 2]
	ldr	w12, [x2, x3, lsl 2]
	sxtw	x6, w1
	ldr	w0, [x4, x6, lsl 2]
	sxtw	x5, w0
	cmp	w1, w0
	beq	.L65
	ldr	w2, [x4, x5, lsl 2]
	cmp	w0, w2
	beq	.L66
	sxtw	x14, w2
	ldr	w1, [x4, x14, lsl 2]
	cmp	w2, w1
	beq	.L67
	sxtw	x15, w1
	ldr	w0, [x4, x15, lsl 2]
	cmp	w1, w0
	beq	.L68
	sxtw	x18, w0
	ldr	w2, [x4, x18, lsl 2]
	cmp	w0, w2
	beq	.L69
	sxtw	x19, w2
	ldr	w0, [x4, x19, lsl 2]
	cmp	w2, w0
	beq	.L70
	bl	_Z4findi
	mov	w2, w0
	str	w0, [x4, x19, lsl 2]
.L70:
	add	x0, x13, :lo12:.LANCHOR0
	str	w2, [x0, x18, lsl 2]
.L69:
	add	x0, x13, :lo12:.LANCHOR0
	mov	w1, w2
	str	w2, [x0, x15, lsl 2]
.L68:
	add	x0, x13, :lo12:.LANCHOR0
	str	w1, [x0, x14, lsl 2]
.L67:
	add	x2, x13, :lo12:.LANCHOR0
	mov	w0, w1
	str	w1, [x2, x5, lsl 2]
	sxtw	x5, w1
.L66:
	add	x1, x13, :lo12:.LANCHOR0
	str	w0, [x1, x6, lsl 2]
.L65:
	add	x0, x13, :lo12:.LANCHOR0
	add	w10, w10, w12
	add	x3, x3, 1
	add	x14, x8, :lo12:.LANCHOR2
	ldr	w6, [x0, 4020]
	str	w7, [x0, x5, lsl 2]
.L64:
	cmp	w6, w3
	bgt	.L71
	mov	w0, w10
	ldr	x19, [sp, 16]
	ldp	x29, x30, [sp], 32
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L96:
	.cfi_restore_state
	add	x0, x13, :lo12:.LANCHOR0
	ldr	w6, [x0, 4020]
	b	.L64
.L95:
	.cfi_def_cfa_offset 0
	.cfi_restore 19
	.cfi_restore 29
	.cfi_restore 30
	mov	w0, w10
	ret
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
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp
	bl	_Z10quick_readv
	bl	_Z10quick_readv
	cmp	w0, 0
	ble	.L98
	stp	x19, x20, [sp, 16]
	.cfi_offset 20, -40
	.cfi_offset 19, -48
	adrp	x20, .LANCHOR0
	add	x20, x20, :lo12:.LANCHOR0
	stp	x21, x22, [sp, 32]
	.cfi_offset 22, -24
	.cfi_offset 21, -32
	adrp	x21, .LANCHOR2
	add	x21, x21, :lo12:.LANCHOR2
	str	x23, [sp, 48]
	.cfi_offset 23, -16
	adrp	x23, .LANCHOR1
	add	x23, x23, :lo12:.LANCHOR1
	mov	w22, w0
	add	x21, x21, 3376
	add	x20, x20, 4032
	add	x23, x23, 3704
	mov	x19, 0
	.p2align 3,,7
.L99:
	bl	_Z10quick_readv
	str	w0, [x23, x19, lsl 2]
	bl	_Z10quick_readv
	str	w0, [x21, x19, lsl 2]
	bl	_Z10quick_readv
	str	w0, [x20, x19, lsl 2]
	add	x19, x19, 1
	cmp	w22, w19
	bgt	.L99
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
	ldp	x21, x22, [sp, 32]
	.cfi_restore 22
	.cfi_restore 21
	ldr	x23, [sp, 48]
	.cfi_restore 23
.L98:
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	b	_Z4primv
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.global	fa
	.global	c
	.global	v
	.global	u
	.global	m
	.global	n
	.bss
	.align	3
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
	.zero	4
	.type	u, %object
	.size	u, 4020
u:
	.zero	4020
	.zero	4
	.type	v, %object
	.size	v, 4020
v:
	.zero	4020
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
