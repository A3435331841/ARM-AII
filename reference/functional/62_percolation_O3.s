	.arch armv8-a
	.file	"62_percolation.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z4initi
	.type	_Z4initi, %function
_Z4initi:
.LFB0:
	.cfi_startproc
	mov	w2, w0
	adrp	x0, .LANCHOR0
	add	x0, x0, :lo12:.LANCHOR0
	mov	w1, 255
	add	x0, x0, 4
	mul	w2, w2, w2
	sxtw	x2, w2
	add	x2, x2, 1
	lsl	x2, x2, 2
	b	memset
	.cfi_endproc
.LFE0:
	.size	_Z4initi, .-_Z4initi
	.align	2
	.p2align 4,,11
	.global	_Z6findfai
	.type	_Z6findfai, %function
_Z6findfai:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	adrp	x19, .LANCHOR0
	add	x20, x19, :lo12:.LANCHOR0
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	sxtw	x21, w0
	ldr	w1, [x20, x21, lsl 2]
	cmp	w1, w0
	bne	.L9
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
.L9:
	.cfi_restore_state
	sxtw	x22, w1
	ldr	w2, [x20, x22, lsl 2]
	cmp	w1, w2
	beq	.L5
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -8
	.cfi_offset 23, -16
	sxtw	x23, w2
	ldr	w1, [x20, x23, lsl 2]
	cmp	w2, w1
	bne	.L10
.L6:
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
	add	x0, x19, :lo12:.LANCHOR0
	mov	w2, w1
	str	w1, [x0, x22, lsl 2]
.L5:
	add	x19, x19, :lo12:.LANCHOR0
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
.L10:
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
	beq	.L7
	bl	_Z6findfai
	str	w0, [x20, x24, lsl 2]
.L7:
	add	x2, x19, :lo12:.LANCHOR0
	mov	w1, w0
	str	w0, [x2, x23, lsl 2]
	b	.L6
	.cfi_endproc
.LFE1:
	.size	_Z6findfai, .-_Z6findfai
	.align	2
	.p2align 4,,11
	.global	_Z6mmergeii
	.type	_Z6mmergeii, %function
_Z6mmergeii:
.LFB2:
	.cfi_startproc
	sxtw	x6, w0
	adrp	x3, .LANCHOR0
	add	x5, x3, :lo12:.LANCHOR0
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	ldr	w4, [x5, x6, lsl 2]
	cmp	w0, w4
	bne	.L30
	add	x5, x3, :lo12:.LANCHOR0
	sxtw	x6, w1
	ldr	w0, [x5, x6, lsl 2]
	cmp	w1, w0
	bne	.L31
.L20:
	cmp	w0, w4
	beq	.L11
	add	x3, x3, :lo12:.LANCHOR0
	str	w0, [x3, w4, sxtw 2]
.L11:
	ldp	x29, x30, [sp], 32
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L30:
	.cfi_restore_state
	sxtw	x7, w4
	ldr	w0, [x5, x7, lsl 2]
	cmp	w4, w0
	beq	.L13
	sxtw	x4, w0
	ldr	w2, [x5, x4, lsl 2]
	cmp	w0, w2
	bne	.L32
.L14:
	add	x4, x3, :lo12:.LANCHOR0
	mov	w0, w2
	str	w2, [x4, x7, lsl 2]
.L13:
	add	x2, x3, :lo12:.LANCHOR0
	add	x5, x3, :lo12:.LANCHOR0
	mov	w4, w0
	str	w0, [x2, x6, lsl 2]
	sxtw	x6, w1
	ldr	w0, [x5, x6, lsl 2]
	cmp	w1, w0
	beq	.L20
.L31:
	sxtw	x7, w0
	ldr	w1, [x5, x7, lsl 2]
	cmp	w0, w1
	beq	.L21
	sxtw	x8, w1
	ldr	w0, [x5, x8, lsl 2]
	cmp	w1, w0
	bne	.L33
.L22:
	add	x2, x3, :lo12:.LANCHOR0
	mov	w1, w0
	str	w0, [x2, x7, lsl 2]
.L21:
	add	x2, x3, :lo12:.LANCHOR0
	mov	w0, w1
	str	w1, [x2, x6, lsl 2]
	b	.L20
	.p2align 2,,3
.L33:
	sxtw	x9, w0
	ldr	w1, [x5, x9, lsl 2]
	cmp	w0, w1
	beq	.L23
	sxtw	x10, w1
	ldr	w0, [x5, x10, lsl 2]
	cmp	w1, w0
	bne	.L34
.L24:
	add	x2, x3, :lo12:.LANCHOR0
	mov	w1, w0
	str	w0, [x2, x9, lsl 2]
.L23:
	add	x2, x3, :lo12:.LANCHOR0
	mov	w0, w1
	str	w1, [x2, x8, lsl 2]
	b	.L22
	.p2align 2,,3
.L32:
	sxtw	x8, w2
	ldr	w0, [x5, x8, lsl 2]
	cmp	w2, w0
	beq	.L15
	sxtw	x9, w0
	ldr	w2, [x5, x9, lsl 2]
	cmp	w0, w2
	bne	.L35
.L16:
	add	x5, x3, :lo12:.LANCHOR0
	mov	w0, w2
	str	w2, [x5, x8, lsl 2]
.L15:
	add	x5, x3, :lo12:.LANCHOR0
	mov	w2, w0
	str	w0, [x5, x4, lsl 2]
	b	.L14
	.p2align 2,,3
.L35:
	sxtw	x10, w2
	ldr	w0, [x5, x10, lsl 2]
	cmp	w2, w0
	beq	.L17
	sxtw	x11, w0
	ldr	w2, [x5, x11, lsl 2]
	cmp	w0, w2
	beq	.L18
	sxtw	x12, w2
	ldr	w0, [x5, x12, lsl 2]
	cmp	w2, w0
	beq	.L19
	str	w1, [sp, 28]
	bl	_Z6findfai
	ldr	w1, [sp, 28]
	str	w0, [x5, x12, lsl 2]
.L19:
	add	x5, x3, :lo12:.LANCHOR0
	mov	w2, w0
	str	w0, [x5, x11, lsl 2]
.L18:
	add	x5, x3, :lo12:.LANCHOR0
	mov	w0, w2
	str	w2, [x5, x10, lsl 2]
.L17:
	add	x5, x3, :lo12:.LANCHOR0
	mov	w2, w0
	str	w0, [x5, x9, lsl 2]
	b	.L16
	.p2align 2,,3
.L34:
	sxtw	x11, w0
	ldr	w1, [x5, x11, lsl 2]
	cmp	w0, w1
	beq	.L25
	sxtw	x12, w1
	ldr	w2, [x5, x12, lsl 2]
	cmp	w1, w2
	beq	.L26
	sxtw	x13, w2
	ldr	w0, [x5, x13, lsl 2]
	cmp	w2, w0
	beq	.L27
	bl	_Z6findfai
	str	w0, [x5, x13, lsl 2]
.L27:
	add	x1, x3, :lo12:.LANCHOR0
	mov	w2, w0
	str	w0, [x1, x12, lsl 2]
.L26:
	add	x0, x3, :lo12:.LANCHOR0
	mov	w1, w2
	str	w2, [x0, x11, lsl 2]
.L25:
	add	x2, x3, :lo12:.LANCHOR0
	mov	w0, w1
	str	w1, [x2, x10, lsl 2]
	b	.L24
	.cfi_endproc
.LFE2:
	.size	_Z6mmergeii, .-_Z6mmergeii
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	w1, 4
	mvni	v0.4s, 0
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	adrp	x19, .LANCHOR0
	add	x19, x19, :lo12:.LANCHOR0
	add	x0, x19, 4
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	mov	w22, 0
	mov	w21, 0
	str	x23, [sp, 48]
	.cfi_offset 23, -16
	mov	w23, 17
	str	s0, [x19, 68]
	str	w1, [x19, 440]
	stp	q0, q0, [x0]
	stp	q0, q0, [x0, 32]
	.p2align 3,,7
.L102:
	bl	getint
	add	w21, w21, 1
	mov	w20, w0
	bl	getint
	mov	w14, w0
	cbnz	w22, .L37
	ldr	w1, [x19, 440]
	sub	w15, w20, #1
	madd	w15, w15, w1, w0
	sxtw	x3, w15
	str	w15, [x19, x3, lsl 2]
	cmp	w20, 1
	beq	.L137
.L38:
	cmp	w20, w1
	beq	.L138
.L57:
	cmp	w14, w1
	bge	.L76
	add	w1, w15, 1
	ldr	w0, [x19, w1, sxtw 2]
	cmn	w0, #1
	beq	.L76
	mov	w0, w15
	bl	_Z6mmergeii
.L76:
	cmp	w14, 1
	ble	.L77
	sub	w1, w15, #1
	ldr	w0, [x19, w1, sxtw 2]
	cmn	w0, #1
	beq	.L77
	mov	w0, w15
	bl	_Z6mmergeii
.L77:
	ldr	w1, [x19, 440]
	cmp	w1, w20
	ble	.L78
	add	w1, w1, w15
	ldr	w0, [x19, w1, sxtw 2]
	cmn	w0, #1
	beq	.L78
	mov	w0, w15
	bl	_Z6mmergeii
.L78:
	cmp	w20, 1
	ble	.L79
	ldr	w1, [x19, 440]
	sub	w1, w15, w1
	ldr	w0, [x19, w1, sxtw 2]
	cmn	w0, #1
	beq	.L79
	mov	w0, w15
	bl	_Z6mmergeii
.L79:
	ldr	w3, [x19]
	cmn	w3, #1
	beq	.L37
	ldr	w0, [x19, 68]
	cmn	w0, #1
	beq	.L37
	cbz	w3, .L82
	sxtw	x4, w3
	ldr	w1, [x19, x4, lsl 2]
	cmp	w3, w1
	beq	.L83
	sxtw	x3, w1
	ldr	w0, [x19, x3, lsl 2]
	cmp	w1, w0
	beq	.L84
	sxtw	x5, w0
	ldr	w1, [x19, x5, lsl 2]
	cmp	w0, w1
	beq	.L85
	sxtw	x6, w1
	ldr	w0, [x19, x6, lsl 2]
	cmp	w1, w0
	beq	.L86
	sxtw	x7, w0
	ldr	w1, [x19, x7, lsl 2]
	cmp	w0, w1
	beq	.L87
	sxtw	x8, w1
	ldr	w2, [x19, x8, lsl 2]
	cmp	w1, w2
	bne	.L139
.L88:
	mov	w0, w2
	str	w2, [x19, x7, lsl 2]
.L87:
	str	w0, [x19, x6, lsl 2]
.L86:
	mov	w1, w0
	str	w0, [x19, x5, lsl 2]
.L85:
	mov	w0, w1
	str	w1, [x19, x3, lsl 2]
.L84:
	str	w0, [x19, x4, lsl 2]
	mov	w1, w0
	ldr	w0, [x19, 68]
.L83:
	str	w1, [x19]
	cmp	w0, 17
	beq	.L92
	mov	w3, w1
.L104:
	sxtw	x4, w0
	ldr	w1, [x19, x4, lsl 2]
	cmp	w1, w0
	beq	.L93
	sxtw	x5, w1
	ldr	w2, [x19, x5, lsl 2]
	cmp	w1, w2
	beq	.L94
	sxtw	x6, w2
	ldr	w0, [x19, x6, lsl 2]
	cmp	w2, w0
	beq	.L95
	sxtw	x7, w0
	ldr	w1, [x19, x7, lsl 2]
	cmp	w0, w1
	beq	.L96
	sxtw	x8, w1
	ldr	w0, [x19, x8, lsl 2]
	cmp	w1, w0
	beq	.L97
	sxtw	x9, w0
	ldr	w2, [x19, x9, lsl 2]
	cmp	w0, w2
	bne	.L140
.L98:
	mov	w1, w2
	str	w2, [x19, x8, lsl 2]
.L97:
	str	w1, [x19, x7, lsl 2]
.L96:
	mov	w0, w1
	str	w1, [x19, x6, lsl 2]
.L95:
	mov	w2, w0
	str	w0, [x19, x5, lsl 2]
.L94:
	mov	w0, w2
	str	w2, [x19, x4, lsl 2]
.L93:
	mov	w1, w3
	str	w0, [x19, 68]
.L92:
	cmp	w0, w1
	beq	.L141
	.p2align 3,,7
.L37:
	cmp	w21, 10
	bne	.L102
	cbnz	w22, .L120
	mov	w0, -1
	bl	putint
	mov	w0, w21
	bl	putch
.L120:
	mov	w0, 0
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldr	x23, [sp, 48]
	ldp	x29, x30, [sp], 64
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 23
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L82:
	.cfi_restore_state
	cmp	w0, 17
	beq	.L37
	b	.L104
	.p2align 2,,3
.L138:
	str	w23, [x19, 68]
	mov	w2, 17
	ldr	w0, [x19, x3, lsl 2]
	cmp	w15, w0
	beq	.L58
	sxtw	x5, w0
	ldr	w4, [x19, x5, lsl 2]
	cmp	w0, w4
	beq	.L59
	sxtw	x6, w4
	ldr	w0, [x19, x6, lsl 2]
	cmp	w4, w0
	beq	.L60
	sxtw	x4, w0
	ldr	w1, [x19, x4, lsl 2]
	cmp	w0, w1
	beq	.L61
	sxtw	x7, w1
	ldr	w0, [x19, x7, lsl 2]
	cmp	w1, w0
	bne	.L142
.L62:
	str	w1, [x19, x4, lsl 2]
.L61:
	mov	w0, w1
	str	w1, [x19, x6, lsl 2]
.L60:
	mov	w4, w0
	str	w0, [x19, x5, lsl 2]
.L59:
	str	w4, [x19, x3, lsl 2]
	ldr	w1, [x19, 68]
	cmp	w1, 17
	beq	.L143
	sxtw	x3, w1
	ldr	w2, [x19, x3, lsl 2]
	cmp	w1, w2
	beq	.L68
	sxtw	x5, w2
	ldr	w0, [x19, x5, lsl 2]
	cmp	w2, w0
	beq	.L69
	sxtw	x6, w0
	ldr	w1, [x19, x6, lsl 2]
	cmp	w0, w1
	beq	.L70
	sxtw	x7, w1
	ldr	w0, [x19, x7, lsl 2]
	cmp	w1, w0
	bne	.L144
.L71:
	str	w1, [x19, x6, lsl 2]
.L70:
	mov	w0, w1
	str	w1, [x19, x5, lsl 2]
.L69:
	mov	w2, w0
	str	w0, [x19, x3, lsl 2]
.L68:
	ldr	w1, [x19, 440]
	mov	w0, w4
	str	w2, [x19, 68]
.L58:
	cmp	w2, w0
	beq	.L57
	str	w2, [x19, w0, sxtw 2]
	b	.L57
	.p2align 2,,3
.L137:
	str	wzr, [x19]
	mov	w2, 0
	ldr	w0, [x19, x3, lsl 2]
	cmp	w15, w0
	beq	.L39
	sxtw	x5, w0
	ldr	w4, [x19, x5, lsl 2]
	cmp	w0, w4
	beq	.L40
	sxtw	x6, w4
	ldr	w0, [x19, x6, lsl 2]
	cmp	w4, w0
	beq	.L41
	sxtw	x4, w0
	ldr	w1, [x19, x4, lsl 2]
	cmp	w0, w1
	beq	.L42
	sxtw	x7, w1
	ldr	w0, [x19, x7, lsl 2]
	cmp	w1, w0
	bne	.L145
.L43:
	str	w1, [x19, x4, lsl 2]
.L42:
	mov	w0, w1
	str	w1, [x19, x6, lsl 2]
.L41:
	mov	w4, w0
	str	w0, [x19, x5, lsl 2]
.L40:
	str	w4, [x19, x3, lsl 2]
	ldr	w0, [x19]
	cbz	w0, .L146
	sxtw	x5, w0
	ldr	w2, [x19, x5, lsl 2]
	cmp	w0, w2
	beq	.L49
	sxtw	x6, w2
	ldr	w0, [x19, x6, lsl 2]
	cmp	w2, w0
	beq	.L50
	sxtw	x7, w0
	ldr	w1, [x19, x7, lsl 2]
	cmp	w0, w1
	beq	.L51
	sxtw	x8, w1
	ldr	w0, [x19, x8, lsl 2]
	cmp	w1, w0
	bne	.L147
.L52:
	str	w1, [x19, x7, lsl 2]
.L51:
	mov	w0, w1
	str	w1, [x19, x6, lsl 2]
.L50:
	mov	w2, w0
	str	w0, [x19, x5, lsl 2]
.L49:
	ldr	w1, [x19, 440]
	mov	w0, w4
	str	w2, [x19]
.L39:
	cmp	w2, w0
	beq	.L38
	str	w2, [x19, w0, sxtw 2]
	b	.L38
	.p2align 2,,3
.L141:
	mov	w0, w21
	bl	putint
	mov	w22, 1
	mov	w0, 10
	bl	putch
	b	.L37
.L147:
	sxtw	x9, w0
	ldr	w2, [x19, x9, lsl 2]
	cmp	w0, w2
	beq	.L53
	sxtw	x10, w2
	ldr	w0, [x19, x10, lsl 2]
	cmp	w2, w0
	bne	.L148
.L54:
	mov	w2, w0
	str	w0, [x19, x9, lsl 2]
.L53:
	mov	w1, w2
	str	w2, [x19, x8, lsl 2]
	b	.L52
.L145:
	sxtw	x8, w0
	ldr	w2, [x19, x8, lsl 2]
	cmp	w0, w2
	beq	.L44
	sxtw	x9, w2
	ldr	w0, [x19, x9, lsl 2]
	cmp	w2, w0
	bne	.L149
.L45:
	mov	w2, w0
	str	w0, [x19, x8, lsl 2]
.L44:
	mov	w1, w2
	str	w2, [x19, x7, lsl 2]
	b	.L43
.L144:
	sxtw	x8, w0
	ldr	w2, [x19, x8, lsl 2]
	cmp	w0, w2
	beq	.L72
	sxtw	x9, w2
	ldr	w0, [x19, x9, lsl 2]
	cmp	w2, w0
	bne	.L150
.L73:
	mov	w2, w0
	str	w0, [x19, x8, lsl 2]
.L72:
	mov	w1, w2
	str	w2, [x19, x7, lsl 2]
	b	.L71
.L142:
	sxtw	x8, w0
	ldr	w2, [x19, x8, lsl 2]
	cmp	w0, w2
	beq	.L63
	sxtw	x9, w2
	ldr	w0, [x19, x9, lsl 2]
	cmp	w2, w0
	bne	.L151
.L64:
	mov	w2, w0
	str	w0, [x19, x8, lsl 2]
.L63:
	mov	w1, w2
	str	w2, [x19, x7, lsl 2]
	b	.L62
.L140:
	sxtw	x10, w2
	ldr	w0, [x19, x10, lsl 2]
	cmp	w2, w0
	bne	.L152
.L99:
	mov	w2, w0
	str	w0, [x19, x9, lsl 2]
	b	.L98
.L139:
	sxtw	x9, w2
	ldr	w0, [x19, x9, lsl 2]
	cmp	w2, w0
	bne	.L153
.L89:
	mov	w2, w0
	str	w0, [x19, x8, lsl 2]
	b	.L88
.L153:
	sxtw	x10, w0
	ldr	w1, [x19, x10, lsl 2]
	cmp	w0, w1
	beq	.L90
	sxtw	x11, w1
	ldr	w0, [x19, x11, lsl 2]
	cmp	w1, w0
	bne	.L154
.L91:
	mov	w1, w0
	str	w0, [x19, x10, lsl 2]
.L90:
	mov	w0, w1
	str	w1, [x19, x9, lsl 2]
	b	.L89
.L152:
	sxtw	x11, w0
	ldr	w1, [x19, x11, lsl 2]
	cmp	w0, w1
	beq	.L100
	sxtw	x12, w1
	ldr	w0, [x19, x12, lsl 2]
	cmp	w1, w0
	bne	.L155
.L101:
	mov	w1, w0
	str	w0, [x19, x11, lsl 2]
.L100:
	mov	w0, w1
	str	w1, [x19, x10, lsl 2]
	b	.L99
.L151:
	sxtw	x10, w0
	ldr	w1, [x19, x10, lsl 2]
	cmp	w0, w1
	beq	.L65
	sxtw	x11, w1
	ldr	w0, [x19, x11, lsl 2]
	cmp	w1, w0
	bne	.L156
.L66:
	mov	w1, w0
	str	w0, [x19, x10, lsl 2]
.L65:
	mov	w0, w1
	str	w1, [x19, x9, lsl 2]
	b	.L64
.L150:
	sxtw	x10, w0
	ldr	w1, [x19, x10, lsl 2]
	cmp	w0, w1
	beq	.L74
	sxtw	x11, w1
	ldr	w0, [x19, x11, lsl 2]
	cmp	w1, w0
	bne	.L157
.L75:
	mov	w1, w0
	str	w0, [x19, x10, lsl 2]
.L74:
	mov	w0, w1
	str	w1, [x19, x9, lsl 2]
	b	.L73
.L149:
	sxtw	x10, w0
	ldr	w1, [x19, x10, lsl 2]
	cmp	w0, w1
	beq	.L46
	sxtw	x11, w1
	ldr	w0, [x19, x11, lsl 2]
	cmp	w1, w0
	bne	.L158
.L47:
	mov	w1, w0
	str	w0, [x19, x10, lsl 2]
.L46:
	mov	w0, w1
	str	w1, [x19, x9, lsl 2]
	b	.L45
.L148:
	sxtw	x11, w0
	ldr	w1, [x19, x11, lsl 2]
	cmp	w0, w1
	beq	.L55
	sxtw	x12, w1
	ldr	w0, [x19, x12, lsl 2]
	cmp	w1, w0
	bne	.L159
.L56:
	mov	w1, w0
	str	w0, [x19, x11, lsl 2]
.L55:
	mov	w0, w1
	str	w1, [x19, x10, lsl 2]
	b	.L54
.L155:
	bl	_Z6findfai
	str	w0, [x19, x12, lsl 2]
	b	.L101
.L154:
	bl	_Z6findfai
	str	w0, [x19, x11, lsl 2]
	b	.L91
.L159:
	bl	_Z6findfai
	str	w0, [x19, x12, lsl 2]
	b	.L56
.L158:
	bl	_Z6findfai
	str	w0, [x19, x11, lsl 2]
	b	.L47
.L157:
	bl	_Z6findfai
	str	w0, [x19, x11, lsl 2]
	b	.L75
.L156:
	bl	_Z6findfai
	str	w0, [x19, x11, lsl 2]
	b	.L66
.L146:
	ldr	w1, [x19, 440]
	mov	w0, w4
	mov	w2, 0
	b	.L39
.L143:
	mov	w2, w1
	mov	w0, w4
	ldr	w1, [x19, 440]
	b	.L58
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.global	n
	.global	array
	.bss
	.align	4
	.set	.LANCHOR0,. + 0
	.type	array, %object
	.size	array, 440
array:
	.zero	440
	.type	n, %object
	.size	n, 4
n:
	.zero	4
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
