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
	mov	w2, w0
	mov	w0, 1
	cbz	w1, .L3
	.p2align 3,,7
.L5:
	mul	w0, w0, w2
	subs	w1, w1, #1
	bne	.L5
.L3:
	ret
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
	beq	.L11
	sub	x20, x20, #4
	mov	x19, 1
	.p2align 3,,7
.L10:
	str	w0, [x20, x19, lsl 2]
	mov	w21, w19
	add	x19, x19, 1
	bl	getch
	cmp	w0, 13
	ccmp	w0, 10, 4, ne
	bne	.L10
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
.L11:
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
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -48
	.cfi_offset 22, -40
	adrp	x21, .LANCHOR0
	adrp	x22, get
	stp	x23, x24, [sp, 48]
	.cfi_offset 23, -32
	.cfi_offset 24, -24
	add	x23, x21, :lo12:.LANCHOR0
	add	x22, x22, :lo12:get
	stp	x19, x20, [sp, 16]
	mov	x0, x22
	str	wzr, [x21, #:lo12:.LANCHOR0]
	str	wzr, [x23, 4]
	.cfi_offset 19, -64
	.cfi_offset 20, -56
	bl	_Z6getstrPi
	ldr	w7, [x23, 12]
	adrp	x11, .LANCHOR1
	adrp	x8, get2
	cmp	w0, w7
	ble	.L22
	adrp	x11, .LANCHOR1
	adrp	x8, get2
	adrp	x3, chas
	adrp	x15, get2-8
	ldr	w1, [x11, #:lo12:.LANCHOR1]
	adrp	x14, get2-4
	adrp	x13, chas+4
	mov	x9, 1025
	mov	x12, 1313
	sxtw	x7, w7
	add	x10, x8, :lo12:get2
	add	x3, x3, :lo12:chas
	add	x15, x15, :lo12:get2-8
	add	x14, x14, :lo12:get2-4
	add	x13, x13, :lo12:chas+4
	ldr	w2, [x23, 4]
	mov	w6, 0
	mov	w4, 32
	movk	x9, 0x200, lsl 48
	mov	w30, 47
	mov	w18, 42
	movk	x12, 0x200, lsl 48
	mov	w17, 45
	mov	w16, 43
	mov	w23, 37
	stp	x25, x26, [sp, 64]
	.cfi_offset 26, -8
	.cfi_offset 25, -16
	mov	w25, 0
	.p2align 3,,7
.L56:
	ldr	w5, [x22, x7, lsl 2]
	sub	w24, w5, #48
	cmp	w24, 9
	bls	.L23
	cmp	w5, 40
	beq	.L131
	cmp	w5, 94
	beq	.L131
	cmp	w5, 41
	bne	.L27
	ldr	w19, [x3, w2, sxtw 2]
	sub	w5, w2, #1
	cmp	w19, 40
	beq	.L83
	add	w5, w1, 2
	sub	w6, w2, #2
	sxtw	x5, w5
	sxtw	x6, w6
	.p2align 3,,7
.L31:
	str	w19, [x14, x5, lsl 2]
	mov	w1, w5
	ldr	w19, [x13, x6, lsl 2]
	mov	w2, w6
	str	w4, [x15, x5, lsl 2]
	sub	x6, x6, #1
	add	x5, x5, 2
	cmp	w19, 40
	bne	.L31
.L30:
	mov	w6, 1
	mov	w25, w6
	mov	w19, 40
	.p2align 3,,7
.L47:
	str	w4, [x10, w1, sxtw 2]
	add	w1, w1, 1
.L26:
	add	x7, x7, 1
	cmp	w0, w7
	bgt	.L56
	add	x3, x21, :lo12:.LANCHOR0
	str	w1, [x11, #:lo12:.LANCHOR1]
	str	w0, [x3, 12]
	cbz	w6, .L57
	str	w19, [x3, 8]
.L57:
	cbz	w25, .L130
	add	x0, x21, :lo12:.LANCHOR0
	ldp	x25, x26, [sp, 64]
	.cfi_restore 26
	.cfi_restore 25
	str	w2, [x0, 4]
.L22:
	add	x0, x21, :lo12:.LANCHOR0
	ldr	w6, [x11, #:lo12:.LANCHOR1]
	ldr	w5, [x0, 4]
	cmp	w5, 0
	ble	.L59
	add	x0, x8, :lo12:get2
	adrp	x3, chas
	add	x0, x0, w6, sxtw 2
	add	x3, x3, :lo12:chas
	sxtw	x1, w5
	mov	w4, 32
	.p2align 3,,7
.L60:
	ldr	w2, [x3, x1, lsl 2]
	sub	x1, x1, #1
	stp	w4, w2, [x0]
	add	x0, x0, 8
	cmp	w1, 0
	bgt	.L60
	sub	w5, w5, #1
	add	x0, x8, :lo12:get2
	add	w1, w6, 1
	add	x3, x21, :lo12:.LANCHOR0
	lsl	w5, w5, 1
	add	w9, w6, 2
	add	w7, w6, w5
	add	w1, w1, w5
	add	w6, w9, w5
	str	w6, [x11, #:lo12:.LANCHOR1]
	str	wzr, [x3, 4]
	str	w4, [x0, w7, sxtw 2]
	str	w2, [x0, w1, sxtw 2]
.L59:
	add	x8, x8, :lo12:get2
	add	x0, x21, :lo12:.LANCHOR0
	mov	w1, 64
	mov	w5, 1
	adrp	x14, ints
	str	w1, [x8, w6, sxtw 2]
	str	w5, [x0, 12]
	ldr	w0, [x8, 4]
	cmp	w0, w1
	beq	.L62
	ldr	w7, [x21, #:lo12:.LANCHOR0]
	adrp	x14, ints
	mov	x12, 44064
	add	x9, x14, :lo12:ints
	mov	w6, 0
	mov	w16, 0
	mov	x15, -4
	mov	x13, 1
	movk	x12, 0x4000, lsl 48
	.p2align 3,,7
.L80:
	add	w3, w5, 1
	sub	w1, w0, #32
	ldr	w2, [x8, w3, sxtw 2]
	cmp	w1, 62
	bhi	.L63
	lsl	x1, x13, x1
	tst	x1, x12
	bne	.L64
	tbnz	x1, 0, .L65
.L63:
	add	w7, w7, 1
	sub	w0, w0, #48
	sxtw	x10, w7
	str	w0, [x9, x10, lsl 2]
	cmp	w2, 32
	beq	.L91
	add	x6, x15, w5, sxtw 2
	mov	x1, 2
	add	x6, x8, x6
	.p2align 3,,7
.L77:
	mov	w20, w1
	add	w3, w5, w1
	add	x1, x1, 1
	sub	w4, w2, #48
	add	w0, w0, w0, lsl 2
	ldr	w2, [x6, x1, lsl 2]
	add	w0, w4, w0, lsl 1
	cmp	w2, 32
	bne	.L77
	str	w0, [x9, x10, lsl 2]
.L76:
	mov	w6, 1
	mov	w16, w6
	mov	w2, 32
.L78:
	mov	w0, w2
	mov	w5, w3
	b	.L80
	.p2align 2,,3
.L131:
	.cfi_offset 25, -16
	.cfi_offset 26, -8
	add	w2, w2, 1
	mov	w25, 1
	str	w5, [x3, w2, sxtw 2]
	b	.L47
	.p2align 2,,3
.L23:
	str	w5, [x10, w1, sxtw 2]
	add	w1, w1, 1
	b	.L26
	.p2align 2,,3
.L27:
	cmp	w5, 43
	beq	.L137
	cmp	w5, 45
	beq	.L138
	cmp	w5, 42
	beq	.L139
	cmp	w5, 47
	beq	.L140
	cmp	w5, 37
	bne	.L47
	sxtw	x5, w2
	add	x24, x10, w1, sxtw 2
	.p2align 3,,7
.L52:
	mov	w26, w19
	ldr	w19, [x3, x5, lsl 2]
	mov	w2, w5
	sub	w25, w19, #37
	cmp	w19, 42
	beq	.L54
	cmp	w25, 57
	bhi	.L55
	lsr	x25, x9, x25
	tbnz	x25, 0, .L54
.L55:
	add	w2, w2, 1
	mov	w19, w26
	mov	w25, 1
	str	w23, [x3, w2, sxtw 2]
	b	.L47
	.p2align 2,,3
.L54:
	stp	w4, w19, [x24]
	add	w1, w1, 2
	sub	x5, x5, #1
	add	x24, x24, 8
	mov	w6, 1
	cbnz	w5, .L52
	mov	w25, 1
	str	w23, [x3, w2, sxtw 2]
	b	.L47
	.p2align 2,,3
.L64:
	.cfi_restore 25
	.cfi_restore 26
	sub	w6, w7, #1
	ldr	w1, [x9, w7, sxtw 2]
	sxtw	x10, w6
	ldr	w5, [x9, x10, lsl 2]
	add	w4, w5, w1
	cmp	w0, 43
	beq	.L73
	sub	w4, w5, w1
	cmp	w0, 45
	beq	.L73
	cmp	w0, 42
	bne	.L141
	mul	w4, w5, w1
	.p2align 3,,7
.L73:
	mov	w7, w6
	mov	w6, 1
	str	w4, [x9, x10, lsl 2]
.L65:
	cmp	w2, 64
	bne	.L78
	add	x0, x21, :lo12:.LANCHOR0
	str	w3, [x0, 12]
	cbz	w6, .L81
	str	w7, [x21, #:lo12:.LANCHOR0]
.L81:
	cbz	w16, .L62
	str	w20, [x11, #:lo12:.LANCHOR1]
.L62:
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
.L141:
	.cfi_restore_state
	cmp	w0, 47
	bne	.L142
	sdiv	w4, w5, w1
	b	.L73
	.p2align 2,,3
.L140:
	.cfi_offset 25, -16
	.cfi_offset 26, -8
	sxtw	x5, w2
	add	x24, x10, w1, sxtw 2
	.p2align 3,,7
.L48:
	mov	w26, w19
	ldr	w19, [x3, x5, lsl 2]
	mov	w2, w5
	sub	w25, w19, #37
	cmp	w19, 42
	beq	.L50
	cmp	w25, 57
	bhi	.L51
	lsr	x25, x9, x25
	tbnz	x25, 0, .L50
.L51:
	add	w2, w2, 1
	mov	w19, w26
	mov	w25, 1
	str	w30, [x3, w2, sxtw 2]
	b	.L47
	.p2align 2,,3
.L50:
	stp	w4, w19, [x24]
	add	w1, w1, 2
	sub	x5, x5, #1
	add	x24, x24, 8
	mov	w6, 1
	cbnz	w5, .L48
	mov	w25, 1
	str	w30, [x3, w2, sxtw 2]
	b	.L47
	.p2align 2,,3
.L137:
	sxtw	x5, w2
	add	x24, x10, w1, sxtw 2
	.p2align 3,,7
.L32:
	mov	w26, w19
	ldr	w19, [x3, x5, lsl 2]
	mov	w2, w5
	sub	w25, w19, #37
	cmp	w19, 43
	beq	.L34
	cmp	w25, 57
	bhi	.L35
	lsr	x25, x12, x25
	tbnz	x25, 0, .L34
.L35:
	add	w2, w2, 1
	mov	w19, w26
	mov	w25, 1
	str	w16, [x3, w2, sxtw 2]
	b	.L47
	.p2align 2,,3
.L34:
	stp	w4, w19, [x24]
	add	w1, w1, 2
	sub	x5, x5, #1
	add	x24, x24, 8
	mov	w6, 1
	cbnz	w5, .L32
	mov	w25, 1
	str	w16, [x3, w2, sxtw 2]
	b	.L47
	.p2align 2,,3
.L139:
	sxtw	x5, w2
	add	x24, x10, w1, sxtw 2
	.p2align 3,,7
.L43:
	mov	w26, w19
	ldr	w19, [x3, x5, lsl 2]
	mov	w2, w5
	sub	w25, w19, #37
	cmp	w19, 42
	beq	.L45
	cmp	w25, 57
	bhi	.L46
	lsr	x25, x9, x25
	tbnz	x25, 0, .L45
.L46:
	add	w2, w2, 1
	mov	w19, w26
	mov	w25, 1
	str	w18, [x3, w2, sxtw 2]
	b	.L47
	.p2align 2,,3
.L45:
	stp	w4, w19, [x24]
	add	w1, w1, 2
	sub	x5, x5, #1
	add	x24, x24, 8
	mov	w6, 1
	cbnz	w5, .L43
	mov	w25, 1
	str	w18, [x3, w2, sxtw 2]
	b	.L47
	.p2align 2,,3
.L138:
	sxtw	x5, w2
	add	x24, x10, w1, sxtw 2
	.p2align 3,,7
.L38:
	mov	w26, w19
	ldr	w19, [x3, x5, lsl 2]
	mov	w2, w5
	sub	w25, w19, #37
	cmp	w19, 43
	beq	.L40
	cmp	w25, 57
	bhi	.L41
	lsr	x25, x12, x25
	tbnz	x25, 0, .L40
.L41:
	add	w2, w2, 1
	mov	w19, w26
	mov	w25, 1
	str	w17, [x3, w2, sxtw 2]
	b	.L47
	.p2align 2,,3
.L40:
	stp	w4, w19, [x24]
	add	w1, w1, 2
	sub	x5, x5, #1
	add	x24, x24, 8
	mov	w6, 1
	cbnz	w5, .L38
	mov	w25, 1
	str	w17, [x3, w2, sxtw 2]
	b	.L47
.L91:
	.cfi_restore 25
	.cfi_restore 26
	mov	w20, 1
	b	.L76
.L130:
	.cfi_offset 25, -16
	.cfi_offset 26, -8
	ldp	x25, x26, [sp, 64]
	.cfi_remember_state
	.cfi_restore 26
	.cfi_restore 25
	b	.L22
.L83:
	.cfi_restore_state
	mov	w2, w5
	b	.L30
.L142:
	.cfi_restore 25
	.cfi_restore 26
	mov	w4, 0
	cmp	w0, 37
	bne	.L143
	sdiv	w4, w5, w1
	msub	w4, w4, w1, w5
	b	.L73
.L143:
	cmp	w0, 94
	bne	.L73
	mov	w4, 1
	cbz	w1, .L73
	.p2align 3,,7
.L75:
	mul	w4, w4, w5
	subs	w1, w1, #1
	bne	.L75
	b	.L73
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
	.data
	.align	2
	.set	.LANCHOR1,. + 0
	.type	ii, %object
	.size	ii, 4
ii:
	.word	1
	.bss
	.align	3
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
