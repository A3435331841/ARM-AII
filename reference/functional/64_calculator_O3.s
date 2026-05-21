	.arch armv8-a
	.file	"64_calculator.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z7isdigiti
	.type	_Z7isdigiti, %function
_Z7isdigiti:
.LFB0:
	.cfi_startproc
	sub	w0, w0, #48
	cmp	w0, 9
	cset	w0, ls
	ret
	.cfi_endproc
.LFE0:
	.size	_Z7isdigiti, .-_Z7isdigiti
	.align	2
	.p2align 4,,11
	.global	_Z5powerii
	.type	_Z5powerii, %function
_Z5powerii:
.LFB1:
	.cfi_startproc
	mov	w3, w0
	cbz	w1, .L9
	sub	w2, w1, #1
	mov	w4, w1
	cmp	w2, 7
	bls	.L10
	movi	v1.4s, 0x1
	mov	w2, 0
	dup	v0.4s, w0
	lsr	w0, w1, 2
	.p2align 3,,7
.L6:
	mul	v1.4s, v1.4s, v0.4s
	add	w2, w2, 1
	cmp	w2, w0
	bne	.L6
	movi	v0.4s, 0
	and	w2, w1, -4
	sub	w1, w1, w2
	ext	v2.16b, v1.16b, v0.16b, #8
	mul	v1.4s, v2.4s, v1.4s
	ext	v0.16b, v1.16b, v0.16b, #4
	mul	v0.4s, v0.4s, v1.4s
	fmov	w0, s0
	cmp	w4, w2
	beq	.L3
	sub	w2, w1, #1
.L5:
	mul	w0, w0, w3
	cbz	w2, .L3
	mul	w0, w0, w3
	cmp	w1, 2
	beq	.L3
	mul	w0, w0, w3
	cmp	w1, 3
	beq	.L3
	mul	w0, w0, w3
	cmp	w1, 4
	beq	.L3
	mul	w0, w0, w3
	cmp	w1, 5
	beq	.L3
	mul	w0, w0, w3
	cmp	w1, 6
	beq	.L3
	mul	w0, w0, w3
	cmp	w1, 7
	mul	w3, w0, w3
	csel	w0, w3, w0, ne
.L3:
	ret
	.p2align 2,,3
.L9:
	mov	w0, 1
	ret
.L10:
	mov	w0, 1
	b	.L5
	.cfi_endproc
.LFE1:
	.size	_Z5powerii, .-_Z5powerii
	.align	2
	.p2align 4,,11
	.global	_Z6getstrPi
	.type	_Z6getstrPi, %function
_Z6getstrPi:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	mov	x20, x0
	str	x21, [sp, 32]
	.cfi_offset 21, -16
	bl	getch
	cmp	w0, 13
	ccmp	w0, 10, 4, ne
	beq	.L35
	sub	x20, x20, #4
	mov	x19, 1
	.p2align 3,,7
.L34:
	str	w0, [x20, x19, lsl 2]
	mov	w21, w19
	add	x19, x19, 1
	bl	getch
	cmp	w0, 13
	ccmp	w0, 10, 4, ne
	bne	.L34
	mov	w0, w21
	ldp	x19, x20, [sp, 16]
	ldr	x21, [sp, 32]
	ldp	x29, x30, [sp], 48
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L35:
	.cfi_restore_state
	mov	w21, 0
	mov	w0, w21
	ldp	x19, x20, [sp, 16]
	ldr	x21, [sp, 32]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z6getstrPi, .-_Z6getstrPi
	.align	2
	.p2align 4,,11
	.global	_Z7intpushi
	.type	_Z7intpushi, %function
_Z7intpushi:
.LFB3:
	.cfi_startproc
	adrp	x3, .LANCHOR0
	adrp	x2, ints
	add	x2, x2, :lo12:ints
	ldr	w1, [x3, #:lo12:.LANCHOR0]
	add	w1, w1, 1
	str	w1, [x3, #:lo12:.LANCHOR0]
	str	w0, [x2, w1, sxtw 2]
	ret
	.cfi_endproc
.LFE3:
	.size	_Z7intpushi, .-_Z7intpushi
	.align	2
	.p2align 4,,11
	.global	_Z7chapushi
	.type	_Z7chapushi, %function
_Z7chapushi:
.LFB4:
	.cfi_startproc
	adrp	x2, .LANCHOR0
	add	x2, x2, :lo12:.LANCHOR0
	adrp	x3, chas
	add	x3, x3, :lo12:chas
	ldr	w1, [x2, 4]
	add	w1, w1, 1
	str	w1, [x2, 4]
	str	w0, [x3, w1, sxtw 2]
	ret
	.cfi_endproc
.LFE4:
	.size	_Z7chapushi, .-_Z7chapushi
	.align	2
	.p2align 4,,11
	.global	_Z6intpopv
	.type	_Z6intpopv, %function
_Z6intpopv:
.LFB5:
	.cfi_startproc
	adrp	x2, .LANCHOR0
	adrp	x0, ints
	add	x0, x0, :lo12:ints
	ldr	w1, [x2, #:lo12:.LANCHOR0]
	sub	w3, w1, #1
	str	w3, [x2, #:lo12:.LANCHOR0]
	ldr	w0, [x0, w1, sxtw 2]
	ret
	.cfi_endproc
.LFE5:
	.size	_Z6intpopv, .-_Z6intpopv
	.align	2
	.p2align 4,,11
	.global	_Z6chapopv
	.type	_Z6chapopv, %function
_Z6chapopv:
.LFB6:
	.cfi_startproc
	adrp	x0, .LANCHOR0
	add	x0, x0, :lo12:.LANCHOR0
	adrp	x1, chas
	add	x1, x1, :lo12:chas
	ldr	w2, [x0, 4]
	sub	w3, w2, #1
	str	w3, [x0, 4]
	ldr	w0, [x1, w2, sxtw 2]
	ret
	.cfi_endproc
.LFE6:
	.size	_Z6chapopv, .-_Z6chapopv
	.align	2
	.p2align 4,,11
	.global	_Z6intaddi
	.type	_Z6intaddi, %function
_Z6intaddi:
.LFB7:
	.cfi_startproc
	adrp	x1, .LANCHOR0
	adrp	x2, ints
	add	x2, x2, :lo12:ints
	ldrsw	x3, [x1, #:lo12:.LANCHOR0]
	ldr	w1, [x2, x3, lsl 2]
	add	w1, w1, w1, lsl 2
	add	w1, w0, w1, lsl 1
	str	w1, [x2, x3, lsl 2]
	ret
	.cfi_endproc
.LFE7:
	.size	_Z6intaddi, .-_Z6intaddi
	.align	2
	.p2align 4,,11
	.global	_Z4findv
	.type	_Z4findv, %function
_Z4findv:
.LFB8:
	.cfi_startproc
	adrp	x1, .LANCHOR0
	add	x1, x1, :lo12:.LANCHOR0
	adrp	x6, .LANCHOR1
	adrp	x0, chas
	adrp	x2, get2
	add	x0, x0, :lo12:chas
	ldr	w3, [x6, #:lo12:.LANCHOR1]
	add	x2, x2, :lo12:get2
	ldr	w5, [x1, 4]
	mov	w8, 32
	add	w7, w3, 1
	add	w9, w3, 2
	subs	w4, w5, #1
	str	w9, [x6, #:lo12:.LANCHOR1]
	str	w8, [x2, w3, sxtw 2]
	ldr	w3, [x0, w5, sxtw 2]
	cset	w0, ne
	str	w3, [x2, w7, sxtw 2]
	stp	w4, w3, [x1, 4]
	ret
	.cfi_endproc
.LFE8:
	.size	_Z4findv, .-_Z4findv
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB9:
	.cfi_startproc
	stp	x29, x30, [sp, -80]!
	.cfi_def_cfa_offset 80
	.cfi_offset 29, -80
	.cfi_offset 30, -72
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -64
	.cfi_offset 20, -56
	adrp	x20, .LANCHOR0
	stp	x23, x24, [sp, 48]
	.cfi_offset 23, -32
	.cfi_offset 24, -24
	add	x23, x20, :lo12:.LANCHOR0
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -48
	.cfi_offset 22, -40
	adrp	x22, get
	add	x22, x22, :lo12:get
	mov	x0, x22
	str	wzr, [x20, #:lo12:.LANCHOR0]
	str	wzr, [x23, 4]
	bl	_Z6getstrPi
	ldr	w4, [x23, 12]
	adrp	x9, .LANCHOR1
	adrp	x10, get2
	cmp	w0, w4
	ble	.L46
	adrp	x9, .LANCHOR1
	adrp	x10, get2
	adrp	x7, chas
	adrp	x14, get2-8
	ldr	w1, [x9, #:lo12:.LANCHOR1]
	adrp	x13, get2-4
	adrp	x12, chas+4
	mov	x15, 1025
	mov	x16, 1313
	sxtw	x4, w4
	add	x11, x10, :lo12:get2
	add	x7, x7, :lo12:chas
	add	x14, x14, :lo12:get2-8
	add	x13, x13, :lo12:get2-4
	add	x12, x12, :lo12:chas+4
	ldr	w3, [x23, 4]
	mov	w8, 0
	mov	w6, 32
	movk	x15, 0x200, lsl 48
	mov	w24, 37
	mov	w30, 42
	movk	x16, 0x200, lsl 48
	mov	w18, 45
	mov	w17, 43
	mov	w23, 47
	stp	x25, x26, [sp, 64]
	.cfi_offset 26, -8
	.cfi_offset 25, -16
	mov	w25, 0
	.p2align 3,,7
.L80:
	ldr	w2, [x22, x4, lsl 2]
	sub	w5, w2, #48
	cmp	w5, 9
	bls	.L47
	cmp	w2, 40
	beq	.L188
	cmp	w2, 94
	beq	.L188
	cmp	w2, 41
	bne	.L51
	ldr	w8, [x7, w3, sxtw 2]
	sub	w2, w3, #1
	cmp	w8, 40
	beq	.L112
	add	w2, w1, 2
	sub	w5, w3, #2
	sxtw	x2, w2
	sxtw	x5, w5
	.p2align 3,,7
.L55:
	str	w8, [x13, x2, lsl 2]
	mov	w1, w2
	ldr	w8, [x12, x5, lsl 2]
	mov	w3, w5
	str	w6, [x14, x2, lsl 2]
	sub	x5, x5, #1
	add	x2, x2, 2
	cmp	w8, 40
	bne	.L55
.L54:
	mov	w8, 1
	mov	w25, w8
	mov	w19, 40
	.p2align 3,,7
.L71:
	str	w6, [x11, w1, sxtw 2]
	add	w1, w1, 1
.L50:
	add	x4, x4, 1
	cmp	w0, w4
	bgt	.L80
	add	x2, x20, :lo12:.LANCHOR0
	str	w1, [x9, #:lo12:.LANCHOR1]
	str	w0, [x2, 12]
	cbz	w8, .L81
	str	w19, [x2, 8]
.L81:
	cbz	w25, .L187
	add	x0, x20, :lo12:.LANCHOR0
	ldp	x25, x26, [sp, 64]
	.cfi_restore 26
	.cfi_restore 25
	str	w3, [x0, 4]
.L46:
	add	x0, x20, :lo12:.LANCHOR0
	ldr	w5, [x9, #:lo12:.LANCHOR1]
	ldr	w3, [x0, 4]
	cmp	w3, 0
	ble	.L118
	sub	w6, w3, #1
	mov	w8, w3
	mov	w4, w6
	cmp	w6, 2
	ble	.L119
	mov	x1, -12
	lsr	w4, w3, 2
	add	x1, x1, w3, sxtw 2
	adrp	x7, chas
	add	x0, x7, :lo12:chas
	sub	w4, w4, #1
	add	x1, x1, x0
	adrp	x11, .LC0
	sub	x0, x1, #16
	add	x2, x10, :lo12:get2
	ldr	q1, [x11, #:lo12:.LC0]
	sub	x4, x0, w4, uxtw 4
	add	x2, x2, w5, sxtw 2
	b	.L85
	.p2align 2,,3
.L194:
	sub	x0, x0, #16
.L85:
	ldr	q0, [x1]
	mov	x1, x0
	movi	v2.4s, 0x20
	mov	v4.16b, v0.16b
	mov	v5.16b, v0.16b
	tbl	v3.16b, {v4.16b - v5.16b}, v1.16b
	st2	{v2.4s - v3.4s}, [x2], 32
	cmp	x4, x0
	bne	.L194
	and	w1, w3, -4
	sub	w3, w3, w1
	add	w0, w5, w1, lsl 1
	sub	w4, w3, #1
	cmp	w8, w1
	beq	.L86
.L84:
	add	x1, x7, :lo12:chas
	add	x2, x10, :lo12:get2
	add	w7, w0, 1
	mov	w8, 32
	add	w11, w0, 2
	ldr	s0, [x1, w3, sxtw 2]
	str	w8, [x2, w0, sxtw 2]
	str	s0, [x2, w7, sxtw 2]
	cbz	w4, .L86
	add	w7, w0, 3
	ldr	s0, [x1, w4, sxtw 2]
	str	w8, [x2, w11, sxtw 2]
	subs	w3, w3, #2
	add	w11, w0, 4
	str	s0, [x2, w7, sxtw 2]
	beq	.L86
	add	w0, w0, 5
	ldr	s0, [x1, w3, sxtw 2]
	str	w8, [x2, w11, sxtw 2]
	str	s0, [x2, w0, sxtw 2]
.L86:
	lsl	w0, w6, 1
	add	x1, x10, :lo12:get2
	add	w4, w0, w5
	add	w3, w5, 1
	add	w3, w3, w0
	add	x2, x20, :lo12:.LANCHOR0
	add	w5, w5, 2
	mov	w6, 32
	str	w6, [x1, w4, sxtw 2]
	add	w0, w5, w0
	str	w0, [x9, #:lo12:.LANCHOR1]
	str	s0, [x1, w3, sxtw 2]
	str	wzr, [x2, 4]
.L83:
	add	x10, x10, :lo12:get2
	add	x1, x20, :lo12:.LANCHOR0
	mov	w2, 64
	mov	w5, 1
	adrp	x14, ints
	str	w2, [x10, w0, sxtw 2]
	str	w5, [x1, 12]
	ldr	w0, [x10, 4]
	cmp	w0, w2
	beq	.L88
	ldr	w7, [x20, #:lo12:.LANCHOR0]
	adrp	x14, ints
	movi	v2.4s, 0
	mov	x12, 44064
	add	x8, x14, :lo12:ints
	mov	w4, 0
	mov	w16, 0
	mov	x15, -4
	mov	x13, 1
	movk	x12, 0x4000, lsl 48
	.p2align 3,,7
.L109:
	add	w3, w5, 1
	sub	w1, w0, #32
	ldr	w2, [x10, w3, sxtw 2]
	cmp	w1, 62
	bhi	.L89
	lsl	x1, x13, x1
	tst	x1, x12
	bne	.L90
	tbnz	x1, 0, .L91
.L89:
	add	w7, w7, 1
	sub	w0, w0, #48
	sxtw	x11, w7
	str	w0, [x8, x11, lsl 2]
	cmp	w2, 32
	beq	.L121
	add	x6, x15, w5, sxtw 2
	mov	x1, 2
	add	x6, x10, x6
	.p2align 3,,7
.L106:
	mov	w21, w1
	add	w3, w5, w1
	add	x1, x1, 1
	sub	w4, w2, #48
	add	w0, w0, w0, lsl 2
	ldr	w2, [x6, x1, lsl 2]
	add	w0, w4, w0, lsl 1
	cmp	w2, 32
	bne	.L106
	str	w0, [x8, x11, lsl 2]
.L105:
	mov	w4, 1
	mov	w16, w4
	mov	w2, 32
.L107:
	mov	w0, w2
	mov	w5, w3
	b	.L109
	.p2align 2,,3
.L188:
	.cfi_offset 25, -16
	.cfi_offset 26, -8
	add	w3, w3, 1
	mov	w25, 1
	str	w2, [x7, w3, sxtw 2]
	b	.L71
	.p2align 2,,3
.L47:
	str	w2, [x11, w1, sxtw 2]
	add	w1, w1, 1
	b	.L50
	.p2align 2,,3
.L51:
	cmp	w2, 43
	beq	.L195
	cmp	w2, 45
	beq	.L196
	cmp	w2, 42
	beq	.L197
	cmp	w2, 47
	beq	.L198
	cmp	w2, 37
	bne	.L71
	sxtw	x2, w3
	add	x5, x11, w1, sxtw 2
.L76:
	mov	w26, w19
	ldr	w19, [x7, x2, lsl 2]
	mov	w3, w2
	sub	w25, w19, #37
	cmp	w19, 42
	beq	.L78
	cmp	w25, 57
	bhi	.L79
	lsr	x25, x15, x25
	tbnz	x25, 0, .L78
.L79:
	add	w3, w3, 1
	mov	w19, w26
	mov	w25, 1
	str	w24, [x7, w3, sxtw 2]
	b	.L71
	.p2align 2,,3
.L78:
	stp	w6, w19, [x5]
	add	w1, w1, 2
	sub	x2, x2, #1
	add	x5, x5, 8
	mov	w8, 1
	cbnz	w2, .L76
	mov	w25, 1
	str	w24, [x7, w3, sxtw 2]
	b	.L71
	.p2align 2,,3
.L90:
	.cfi_restore 25
	.cfi_restore 26
	sub	w11, w7, #1
	ldr	w4, [x8, w7, sxtw 2]
	sxtw	x6, w11
	ldr	w5, [x8, x6, lsl 2]
	add	w1, w5, w4
	cmp	w0, 43
	beq	.L99
	sub	w1, w5, w4
	cmp	w0, 45
	beq	.L99
	cmp	w0, 42
	bne	.L199
	mul	w1, w5, w4
	.p2align 3,,7
.L99:
	mov	w7, w11
	mov	w4, 1
	str	w1, [x8, x6, lsl 2]
.L91:
	cmp	w2, 64
	bne	.L107
	add	x0, x20, :lo12:.LANCHOR0
	str	w3, [x0, 12]
	cbz	w4, .L110
	str	w7, [x20, #:lo12:.LANCHOR0]
.L110:
	cbz	w16, .L88
	str	w21, [x9, #:lo12:.LANCHOR1]
.L88:
	add	x14, x14, :lo12:ints
	ldr	w0, [x14, 4]
	bl	putint
	mov	w0, 0
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x29, x30, [sp], 80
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
.L199:
	.cfi_restore_state
	cmp	w0, 47
	bne	.L200
	sdiv	w1, w5, w4
	b	.L99
	.p2align 2,,3
.L198:
	.cfi_offset 25, -16
	.cfi_offset 26, -8
	sxtw	x2, w3
	add	x5, x11, w1, sxtw 2
.L72:
	mov	w26, w19
	ldr	w19, [x7, x2, lsl 2]
	mov	w3, w2
	sub	w25, w19, #37
	cmp	w19, 42
	beq	.L74
	cmp	w25, 57
	bhi	.L75
	lsr	x25, x15, x25
	tbnz	x25, 0, .L74
.L75:
	add	w3, w3, 1
	mov	w19, w26
	mov	w25, 1
	str	w23, [x7, w3, sxtw 2]
	b	.L71
	.p2align 2,,3
.L74:
	stp	w6, w19, [x5]
	add	w1, w1, 2
	sub	x2, x2, #1
	add	x5, x5, 8
	mov	w8, 1
	cbnz	w2, .L72
	mov	w25, 1
	str	w23, [x7, w3, sxtw 2]
	b	.L71
	.p2align 2,,3
.L195:
	sxtw	x2, w3
	add	x5, x11, w1, sxtw 2
.L56:
	mov	w26, w19
	ldr	w19, [x7, x2, lsl 2]
	mov	w3, w2
	sub	w25, w19, #37
	cmp	w19, 43
	beq	.L58
	cmp	w25, 57
	bhi	.L59
	lsr	x25, x16, x25
	tbnz	x25, 0, .L58
.L59:
	add	w3, w3, 1
	mov	w19, w26
	mov	w25, 1
	str	w17, [x7, w3, sxtw 2]
	b	.L71
	.p2align 2,,3
.L58:
	stp	w6, w19, [x5]
	add	w1, w1, 2
	sub	x2, x2, #1
	add	x5, x5, 8
	mov	w8, 1
	cbnz	w2, .L56
	mov	w25, 1
	str	w17, [x7, w3, sxtw 2]
	b	.L71
	.p2align 2,,3
.L197:
	sxtw	x2, w3
	add	x5, x11, w1, sxtw 2
.L67:
	mov	w26, w19
	ldr	w19, [x7, x2, lsl 2]
	mov	w3, w2
	sub	w25, w19, #37
	cmp	w19, 42
	beq	.L69
	cmp	w25, 57
	bhi	.L70
	lsr	x25, x15, x25
	tbnz	x25, 0, .L69
.L70:
	add	w3, w3, 1
	mov	w19, w26
	mov	w25, 1
	str	w30, [x7, w3, sxtw 2]
	b	.L71
	.p2align 2,,3
.L69:
	stp	w6, w19, [x5]
	add	w1, w1, 2
	sub	x2, x2, #1
	add	x5, x5, 8
	mov	w8, 1
	cbnz	w2, .L67
	mov	w25, 1
	str	w30, [x7, w3, sxtw 2]
	b	.L71
	.p2align 2,,3
.L196:
	sxtw	x2, w3
	add	x5, x11, w1, sxtw 2
.L62:
	mov	w26, w19
	ldr	w19, [x7, x2, lsl 2]
	mov	w3, w2
	sub	w25, w19, #37
	cmp	w19, 43
	beq	.L64
	cmp	w25, 57
	bhi	.L65
	lsr	x25, x16, x25
	tbnz	x25, 0, .L64
.L65:
	add	w3, w3, 1
	mov	w19, w26
	mov	w25, 1
	str	w18, [x7, w3, sxtw 2]
	b	.L71
	.p2align 2,,3
.L64:
	stp	w6, w19, [x5]
	add	w1, w1, 2
	sub	x2, x2, #1
	add	x5, x5, 8
	mov	w8, 1
	cbnz	w2, .L62
	mov	w25, 1
	str	w18, [x7, w3, sxtw 2]
	b	.L71
.L121:
	.cfi_restore 25
	.cfi_restore 26
	mov	w21, 1
	b	.L105
.L187:
	.cfi_offset 25, -16
	.cfi_offset 26, -8
	ldp	x25, x26, [sp, 64]
	.cfi_restore 26
	.cfi_restore 25
	b	.L46
.L118:
	mov	w0, w5
	b	.L83
.L112:
	.cfi_offset 25, -16
	.cfi_offset 26, -8
	mov	w3, w2
	b	.L54
.L119:
	.cfi_restore 25
	.cfi_restore 26
	mov	w0, w5
	adrp	x7, chas
	b	.L84
.L200:
	mov	w1, 0
	cmp	w0, 37
	bne	.L201
	sdiv	w1, w5, w4
	msub	w1, w1, w4, w5
	b	.L99
.L201:
	cmp	w0, 94
	bne	.L99
	mov	w1, 1
	cbz	w4, .L99
	sub	w0, w4, #1
	mov	w7, w4
	cmp	w0, 7
	bls	.L120
	dup	v1.4s, w5
	lsr	w1, w4, 2
	movi	v0.4s, 0x1
	mov	w0, 0
	.p2align 3,,7
.L103:
	mul	v0.4s, v0.4s, v1.4s
	add	w0, w0, 1
	cmp	w1, w0
	bne	.L103
	ext	v1.16b, v0.16b, v2.16b, #8
	and	w0, w4, -4
	sub	w4, w4, w0
	mul	v1.4s, v1.4s, v0.4s
	ext	v0.16b, v1.16b, v2.16b, #4
	mul	v0.4s, v0.4s, v1.4s
	fmov	w1, s0
	cmp	w0, w7
	beq	.L99
	sub	w0, w4, #1
.L102:
	mul	w1, w1, w5
	cbz	w0, .L99
	mul	w1, w1, w5
	cmp	w4, 2
	beq	.L99
	mul	w1, w1, w5
	cmp	w4, 3
	beq	.L99
	mul	w1, w1, w5
	cmp	w4, 4
	beq	.L99
	mul	w1, w1, w5
	cmp	w4, 5
	beq	.L99
	mul	w1, w1, w5
	cmp	w4, 6
	beq	.L99
	mul	w1, w1, w5
	cmp	w4, 7
	beq	.L99
	mul	w1, w1, w5
	b	.L99
.L120:
	mov	w1, 1
	b	.L102
	.cfi_endproc
.LFE9:
	.size	main, .-main
	.global	get2
	.global	get
	.global	c
	.global	ii
	.global	i
	.global	chat
	.global	chas
	.global	intt
	.global	ints
	.section	.rodata.cst16,"aM",@progbits,16
	.align	4
.LC0:
	.byte	12
	.byte	13
	.byte	14
	.byte	15
	.byte	8
	.byte	9
	.byte	10
	.byte	11
	.byte	4
	.byte	5
	.byte	6
	.byte	7
	.byte	0
	.byte	1
	.byte	2
	.byte	3
	.data
	.align	2
	.set	.LANCHOR1,. + 0
	.type	ii, %object
	.size	ii, 4
ii:
	.word	1
	.bss
	.align	4
	.set	.LANCHOR0,. + 0
	.type	intt, %object
	.size	intt, 4
intt:
	.zero	4
	.type	chat, %object
	.size	chat, 4
chat:
	.zero	4
	.type	c, %object
	.size	c, 4
c:
	.zero	4
	.type	i, %object
	.size	i, 4
i:
	.zero	4
	.type	get2, %object
	.size	get2, 40000
get2:
	.zero	40000
	.type	get, %object
	.size	get, 40000
get:
	.zero	40000
	.type	chas, %object
	.size	chas, 40000
chas:
	.zero	40000
	.type	ints, %object
	.size	ints, 40000
ints:
	.zero	40000
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
