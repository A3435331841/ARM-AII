	.arch armv8-a
	.file	"fft1.cpp"
	.text
	.align	2
	.p2align 4,,11
	.type	_Z8multiplyii.part.0, %function
_Z8multiplyii.part.0:
.LFB5:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	add	w19, w1, w1, lsr 31
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -16
	.cfi_offset 22, -8
	asr	w19, w19, 1
	mov	w21, w1
	mov	w22, w0
	cbz	w19, .L2
	cmp	w19, 1
	beq	.L23
	add	w20, w19, w19, lsr 31
	asr	w20, w20, 1
	cbz	w20, .L4
	cmp	w20, 1
	beq	.L24
	add	w2, w20, w20, lsr 31
	asr	w2, w2, 1
	cbz	w2, .L6
	cmp	w2, 1
	beq	.L25
	mov	w1, w2
	bl	_Z8multiplyii.part.0
	mov	w2, 51217
	mov	w1, 1
	movk	w2, 0x1135, lsl 16
	movk	w1, 0x3b80, lsl 16
.L21:
	lsl	w0, w0, 1
	smull	x2, w0, w2
	asr	x2, x2, 58
	sub	w2, w2, w0, asr 31
	msub	w2, w2, w1, w0
.L6:
	cmp	w20, 0
	and	w20, w20, 1
	csneg	w20, w20, w20, ge
	cmp	w20, 1
	beq	.L8
	lsl	w2, w2, 1
	mov	w20, 51217
	movk	w20, 0x1135, lsl 16
	mov	w0, 1
	movk	w0, 0x3b80, lsl 16
	smull	x20, w2, w20
	asr	x20, x20, 58
	sub	w20, w20, w2, asr 31
	msub	w20, w20, w0, w2
.L4:
	cmp	w19, 0
	and	w19, w19, 1
	csneg	w19, w19, w19, ge
	cmp	w19, 1
	beq	.L9
	lsl	w20, w20, 1
	mov	w19, 51217
	movk	w19, 0x1135, lsl 16
	mov	w0, 1
	movk	w0, 0x3b80, lsl 16
	smull	x19, w20, w19
	asr	x19, x19, 58
	sub	w19, w19, w20, asr 31
	msub	w19, w19, w0, w20
.L2:
	cmp	w21, 0
	and	w1, w21, 1
	csneg	w1, w1, w1, ge
	cmp	w1, 1
	bne	.L1
	add	w0, w22, w19
	mov	w19, 51217
	movk	w19, 0x1135, lsl 16
	mov	w1, 1
	movk	w1, 0x3b80, lsl 16
	smull	x19, w0, w19
	asr	x19, x19, 58
	sub	w19, w19, w0, asr 31
	msub	w19, w19, w1, w0
.L1:
	mov	w0, w19
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 48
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
.L23:
	.cfi_restore_state
	mov	w19, 51217
	mov	w0, 1
	movk	w19, 0x1135, lsl 16
	movk	w0, 0x3b80, lsl 16
	smull	x2, w22, w19
	asr	x2, x2, 58
	sub	w2, w2, w22, asr 31
	msub	w2, w2, w0, w22
	lsl	w2, w2, 1
	smull	x19, w2, w19
	asr	x19, x19, 58
	sub	w19, w19, w2, asr 31
	msub	w19, w19, w0, w2
	b	.L2
	.p2align 2,,3
.L24:
	mov	w1, 51217
	mov	w2, 1
	movk	w1, 0x1135, lsl 16
	movk	w2, 0x3b80, lsl 16
	smull	x0, w0, w1
	asr	x0, x0, 58
	sub	w0, w0, w22, asr 31
	msub	w0, w0, w2, w22
	lsl	w0, w0, 1
	smull	x20, w0, w1
	asr	x20, x20, 58
	sub	w20, w20, w0, asr 31
	msub	w20, w20, w2, w0
	b	.L4
	.p2align 2,,3
.L9:
	add	w20, w22, w20
	mov	w19, 51217
	movk	w19, 0x1135, lsl 16
	mov	w1, 1
	movk	w1, 0x3b80, lsl 16
	smull	x0, w20, w19
	asr	x0, x0, 58
	sub	w0, w0, w20, asr 31
	msub	w0, w0, w1, w20
	lsl	w0, w0, 1
	smull	x19, w0, w19
	asr	x19, x19, 58
	sub	w19, w19, w0, asr 31
	msub	w19, w19, w1, w0
	b	.L2
	.p2align 2,,3
.L8:
	add	w2, w22, w2
	mov	w1, 51217
	movk	w1, 0x1135, lsl 16
	mov	w3, 1
	movk	w3, 0x3b80, lsl 16
	smull	x0, w2, w1
	asr	x0, x0, 58
	sub	w0, w0, w2, asr 31
	msub	w0, w0, w3, w2
	lsl	w0, w0, 1
	smull	x20, w0, w1
	asr	x20, x20, 58
	sub	w20, w20, w0, asr 31
	msub	w20, w20, w3, w0
	b	.L4
	.p2align 2,,3
.L25:
	mov	w2, 51217
	mov	w1, 1
	movk	w2, 0x1135, lsl 16
	movk	w1, 0x3b80, lsl 16
	smull	x0, w0, w2
	asr	x0, x0, 58
	sub	w0, w0, w22, asr 31
	msub	w0, w0, w1, w22
	b	.L21
	.cfi_endproc
.LFE5:
	.size	_Z8multiplyii.part.0, .-_Z8multiplyii.part.0
	.align	2
	.p2align 4,,11
	.type	_Z3fftPiiii.part.0, %function
_Z3fftPiiii.part.0:
.LFB7:
	.cfi_startproc
	stp	x29, x30, [sp, -96]!
	.cfi_def_cfa_offset 96
	.cfi_offset 29, -96
	.cfi_offset 30, -88
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -80
	.cfi_offset 20, -72
	mov	w19, w3
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -64
	.cfi_offset 22, -56
	mov	w21, w2
	mov	w22, w1
	stp	x23, x24, [sp, 48]
	.cfi_offset 23, -48
	.cfi_offset 24, -40
	mov	x23, x0
	stp	x25, x26, [sp, 64]
	cmp	w2, 0
	.cfi_offset 25, -32
	.cfi_offset 26, -24
	ble	.L36
	adrp	x2, temp
	asr	w0, w21, 1
	add	x7, x2, :lo12:temp
	add	x5, x23, w1, sxtw 2
	mov	x4, 0
	.p2align 3,,7
.L32:
	asr	w3, w4, 1
	tbz	x4, 0, .L160
	add	w3, w0, w3
.L160:
	ldr	w8, [x5, x4, lsl 2]
	add	x4, x4, 1
	str	w8, [x7, w3, sxtw 2]
	cmp	w21, w4
	bgt	.L32
	adrp	x6, temp+4
	add	x1, x6, :lo12:temp+4
	sub	x1, x5, x1
	sub	w0, w21, #1
	cmp	x1, 8
	ccmp	w0, 5, 0, hi
	bls	.L100
	lsr	w4, w21, 2
	add	x2, x2, :lo12:temp
	mov	x3, 0
	lsl	x4, x4, 4
	.p2align 3,,7
.L34:
	ldr	q0, [x2, x3]
	str	q0, [x5, x3]
	add	x3, x3, 16
	cmp	x3, x4
	bne	.L34
	and	w0, w21, -4
	tst	x21, 3
	beq	.L36
	uxtw	x3, w0
	add	w4, w22, w0
	add	w1, w0, 1
	ldr	w2, [x2, x3, lsl 2]
	str	w2, [x23, w4, sxtw 2]
	cmp	w21, w1
	ble	.L36
	add	x6, x6, :lo12:temp+4
	add	w1, w22, w1
	add	w0, w0, 2
	ldr	w2, [x6, x3, lsl 2]
	str	w2, [x23, w1, sxtw 2]
	cmp	w21, w0
	ble	.L36
	adrp	x1, temp+8
	add	x1, x1, :lo12:temp+8
	add	w0, w22, w0
	ldr	w1, [x1, x3, lsl 2]
	str	w1, [x23, w0, sxtw 2]
.L36:
	add	w20, w21, w21, lsr 31
	asr	w20, w20, 1
	cbz	w19, .L164
	cmp	w19, 1
	beq	.L39
	lsr	w26, w19, 31
	mov	w3, 0
	add	w4, w26, w19
	asr	w4, w4, 1
	cbz	w4, .L40
	cmp	w4, 1
	beq	.L165
	mov	w1, w4
	mov	w0, w19
	bl	_Z8multiplyii.part.0
	lsl	w0, w0, 1
	mov	w1, 51217
	mov	w2, 1
	movk	w1, 0x1135, lsl 16
	movk	w2, 0x3b80, lsl 16
	smull	x3, w0, w1
	asr	x3, x3, 58
	sub	w3, w3, w0, asr 31
	msub	w3, w3, w2, w0
.L40:
	cmp	w19, 0
	and	w24, w19, 1
	csneg	w5, w24, w24, ge
	cmp	w5, 1
	bne	.L42
	add	w0, w19, w3
	mov	w3, 51217
	movk	w3, 0x1135, lsl 16
	mov	w1, 1
	movk	w1, 0x3b80, lsl 16
	smull	x3, w0, w3
	asr	x3, x3, 58
	sub	w3, w3, w0, asr 31
	msub	w3, w3, w1, w0
.L42:
	add	w25, w22, 1
	cmp	w20, 1
	beq	.L91
	mov	w2, w20
	mov	w1, w22
	mov	x0, x23
	bl	_Z3fftPiiii.part.0
	add	w25, w22, w20
	cmp	w19, 1
	beq	.L102
	add	w4, w26, w19
	cmp	w19, 0
	csneg	w5, w24, w24, ge
	asr	w4, w4, 1
.L91:
	cbz	w4, .L45
	cmp	w4, 1
	beq	.L166
	mov	w1, w4
	mov	w0, w19
	bl	_Z8multiplyii.part.0
	mov	w1, 51217
	mov	w2, 1
	movk	w1, 0x1135, lsl 16
	movk	w2, 0x3b80, lsl 16
.L161:
	lsl	w0, w0, 1
	smull	x4, w0, w1
	asr	x4, x4, 58
	sub	w4, w4, w0, asr 31
	msub	w4, w4, w2, w0
.L45:
	cmp	w5, 1
	bne	.L44
	add	w0, w19, w4
	mov	w4, 51217
	movk	w4, 0x1135, lsl 16
	mov	w1, 1
	movk	w1, 0x3b80, lsl 16
	smull	x4, w0, w4
	asr	x4, x4, 58
	sub	w4, w4, w0, asr 31
	msub	w4, w4, w1, w0
.L44:
	cmp	w20, 1
	beq	.L49
.L47:
	mov	w3, w4
	mov	w1, w25
	mov	w2, w20
	mov	x0, x23
	bl	_Z3fftPiiii.part.0
	cmp	w21, 1
	ble	.L156
.L49:
	add	w13, w19, w19, lsr 31
	add	x6, x23, w22, sxtw 2
	mov	w10, 1
	and	w15, w19, 1
	asr	w14, w13, 1
	mov	w9, 51217
	add	w13, w14, w13, lsr 31
	and	w21, w14, w10
	mov	w8, 1
	sxtw	x12, w20
	asr	w18, w13, 1
	mov	w11, 0
	add	w13, w18, w13, lsr 31
	and	w23, w18, w10
	movk	w9, 0x1135, lsl 16
	movk	w8, 0x3b80, lsl 16
	asr	w22, w13, 1
	cmp	w22, 0
	and	w24, w22, w10
	csneg	w24, w24, w24, ge
	cmp	w18, 0
	add	w13, w22, w13, lsr 31
	csneg	w23, w23, w23, ge
	cmp	w14, 0
	csneg	w21, w21, w21, ge
	cmp	w19, 0
	asr	w13, w13, 1
	csneg	w15, w15, w15, ge
	.p2align 3,,7
.L48:
	ldr	w5, [x6, x12, lsl 2]
	ldr	w4, [x6]
	cbz	w5, .L50
	cmp	w5, 1
	beq	.L51
	add	w25, w5, w5, lsr 31
	asr	w25, w25, 1
	cbz	w25, .L52
	cmp	w25, 1
	beq	.L167
	add	w7, w25, w25, lsr 31
	asr	w7, w7, 1
	cbz	w7, .L55
	cmp	w7, 1
	beq	.L168
	add	w26, w7, w7, lsr 31
	asr	w26, w26, 1
	cbz	w26, .L57
	cmp	w26, 1
	beq	.L169
	add	w1, w26, w26, lsr 31
	asr	w1, w1, 1
	cbz	w1, .L59
	cmp	w1, 1
	beq	.L170
	mov	w0, w10
	bl	_Z8multiplyii.part.0
	lsl	w0, w0, 1
	smull	x1, w0, w9
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w8, w0
.L59:
	cmp	w26, 0
	and	w26, w26, 1
	csneg	w26, w26, w26, ge
	cmp	w26, 1
	beq	.L61
	lsl	w1, w1, 1
	smull	x26, w1, w9
	asr	x26, x26, 58
	sub	w26, w26, w1, asr 31
	msub	w26, w26, w8, w1
.L57:
	cmp	w7, 0
	and	w7, w7, 1
	csneg	w7, w7, w7, ge
	cmp	w7, 1
	beq	.L62
	lsl	w26, w26, 1
	smull	x7, w26, w9
	asr	x7, x7, 58
	sub	w7, w7, w26, asr 31
	msub	w7, w7, w8, w26
.L55:
	cmp	w25, 0
	and	w0, w25, 1
	csneg	w0, w0, w0, ge
	cmp	w0, 1
	beq	.L63
	lsl	w7, w7, 1
	smull	x0, w7, w9
	asr	x0, x0, 58
	sub	w0, w0, w7, asr 31
	msub	w0, w0, w8, w7
.L54:
	cmp	w5, 0
	and	w7, w5, 1
	csneg	w7, w7, w7, ge
	cmp	w7, 1
	beq	.L171
.L97:
	add	w0, w4, w0
	smull	x5, w0, w9
	asr	x5, x5, 58
	sub	w5, w5, w0, asr 31
	msub	w5, w5, w8, w0
	cbz	w25, .L92
	cmp	w25, 1
	beq	.L172
.L64:
	add	w26, w25, w25, lsr 31
	asr	w26, w26, 1
	cbz	w26, .L66
	cmp	w26, 1
	beq	.L173
	add	w0, w26, w26, lsr 31
	str	x27, [sp, 80]
	.cfi_offset 27, -16
	asr	w27, w0, 1
	cbz	w27, .L68
	cmp	w27, 1
	beq	.L174
	add	w1, w27, w27, lsr 31
	asr	w1, w1, 1
	cbz	w1, .L70
	cmp	w1, 1
	beq	.L175
	mov	w0, w10
	bl	_Z8multiplyii.part.0
	lsl	w0, w0, 1
	smull	x1, w0, w9
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w8, w0
.L70:
	cmp	w27, 0
	and	w0, w27, 1
	csneg	w0, w0, w0, ge
	cmp	w0, 1
	beq	.L72
.L162:
	lsl	w1, w1, 1
	smull	x0, w1, w9
	asr	x0, x0, 58
	sub	w27, w0, w1, asr 31
	msub	w27, w27, w8, w1
.L68:
	cmp	w26, 0
	and	w26, w26, 1
	csneg	w26, w26, w26, ge
	lsl	w0, w27, 1
	cmp	w26, 1
	bne	.L163
	add	w0, w10, w27
	smull	x1, w0, w9
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w0, w1, w8, w0
	lsl	w0, w0, 1
.L163:
	smull	x26, w0, w9
	ldr	x27, [sp, 80]
	.cfi_restore 27
	asr	x26, x26, 58
	sub	w26, w26, w0, asr 31
	msub	w26, w26, w8, w0
.L66:
	cmp	w25, 0
	and	w25, w25, 1
	csneg	w25, w25, w25, ge
	cmp	w25, 1
	beq	.L74
	lsl	w26, w26, 1
	smull	x25, w26, w9
	asr	x25, x25, 58
	sub	w25, w25, w26, asr 31
	msub	w25, w25, w8, w26
.L65:
	cmp	w7, 1
	beq	.L75
.L92:
	sub	w4, w4, w25
	str	w5, [x6]
	add	w4, w4, w8
	smull	x0, w4, w9
	asr	x0, x0, 58
	sub	w0, w0, w4, asr 31
	msub	w0, w0, w8, w4
	str	w0, [x6, x12, lsl 2]
	cbnz	w19, .L176
.L103:
	mov	w10, 0
.L77:
	add	w11, w11, 1
	add	x6, x6, 4
	cmp	w20, w11
	bgt	.L48
.L156:
	mov	w0, 0
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x25, x26, [sp, 64]
	ldp	x29, x30, [sp], 96
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 25
	.cfi_restore 26
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L39:
	.cfi_restore_state
	cmp	w20, 1
	beq	.L49
	mov	w3, w19
	mov	w2, w20
	mov	w1, w22
	mov	x0, x23
	add	w25, w22, w20
	bl	_Z3fftPiiii.part.0
.L102:
	mov	w4, 1
	b	.L44
	.p2align 2,,3
.L50:
	smull	x5, w4, w9
	asr	x5, x5, 58
	sub	w5, w5, w4, asr 31
	msub	w5, w5, w8, w4
.L76:
	add	w4, w4, w8
	str	w5, [x6]
	smull	x0, w4, w9
	asr	x0, x0, 58
	sub	w0, w0, w4, asr 31
	msub	w0, w0, w8, w4
	str	w0, [x6, x12, lsl 2]
	cbz	w19, .L103
.L176:
	cmp	w19, 1
	beq	.L77
	mov	w0, 0
	cbz	w14, .L78
	cmp	w14, 1
	beq	.L177
	mov	w0, 0
	cbz	w18, .L80
	cmp	w18, 1
	beq	.L178
	mov	w0, 0
	cbz	w22, .L82
	cmp	w22, 1
	beq	.L179
	mov	w0, 0
	cbz	w13, .L84
	cmp	w13, 1
	beq	.L180
	mov	w1, w13
	mov	w0, w10
	bl	_Z8multiplyii.part.0
	lsl	w1, w0, 1
	smull	x0, w1, w9
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w8, w1
.L84:
	cmp	w24, 1
	beq	.L86
	lsl	w1, w0, 1
	smull	x0, w1, w9
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w8, w1
.L82:
	cmp	w23, 1
	beq	.L87
	lsl	w1, w0, 1
	smull	x0, w1, w9
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w8, w1
.L80:
	cmp	w21, 1
	beq	.L88
	lsl	w1, w0, 1
	smull	x0, w1, w9
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w8, w1
.L78:
	cmp	w15, 1
	beq	.L181
	add	w11, w11, 1
	mov	w10, w0
	add	x6, x6, 4
	cmp	w20, w11
	bgt	.L48
	b	.L156
	.p2align 2,,3
.L51:
	add	w0, w4, w10
	sub	w4, w4, w10
	smull	x5, w0, w9
	asr	x5, x5, 58
	sub	w5, w5, w0, asr 31
	msub	w5, w5, w8, w0
	b	.L76
	.p2align 2,,3
.L52:
	cmp	w5, 0
	and	w5, w5, 1
	csneg	w7, w5, w5, ge
	mov	w0, 0
	cmp	w7, 1
	bne	.L97
	smull	x0, w10, w9
	asr	x0, x0, 58
	sub	w0, w0, w10, asr 31
	msub	w0, w0, w8, w10
	add	w0, w0, w4
	smull	x5, w0, w9
	asr	x5, x5, 58
	sub	w5, w5, w0, asr 31
	msub	w5, w5, w8, w0
.L75:
	add	w25, w25, w10
	smull	x0, w25, w9
	asr	x0, x0, 58
	sub	w0, w0, w25, asr 31
	msub	w0, w0, w8, w25
	sub	w4, w4, w0
	b	.L76
	.p2align 2,,3
.L181:
	add	w0, w10, w0
	add	w11, w11, 1
	add	x6, x6, 4
	smull	x10, w0, w9
	asr	x10, x10, 58
	sub	w10, w10, w0, asr 31
	msub	w10, w10, w8, w0
	cmp	w20, w11
	bgt	.L48
	b	.L156
	.p2align 2,,3
.L167:
	lsl	w1, w10, 1
	cmp	w5, 0
	and	w7, w5, 1
	csneg	w7, w7, w7, ge
	smull	x0, w1, w9
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w8, w1
	cmp	w7, 1
	bne	.L97
.L171:
	add	w0, w10, w0
	smull	x1, w0, w9
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w0, w1, w8, w0
	add	w0, w0, w4
	smull	x5, w0, w9
	asr	x5, x5, 58
	sub	w5, w5, w0, asr 31
	msub	w5, w5, w8, w0
	cmp	w25, 1
	bne	.L64
.L172:
	lsl	w0, w10, 1
	smull	x25, w0, w9
	asr	x25, x25, 58
	sub	w25, w25, w0, asr 31
	msub	w25, w25, w8, w0
	b	.L65
	.p2align 2,,3
.L177:
	lsl	w1, w10, 1
	smull	x0, w1, w9
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w8, w1
	b	.L78
	.p2align 2,,3
.L74:
	add	w26, w10, w26
	smull	x0, w26, w9
	asr	x0, x0, 58
	sub	w0, w0, w26, asr 31
	msub	w0, w0, w8, w26
	lsl	w0, w0, 1
	smull	x25, w0, w9
	asr	x25, x25, 58
	sub	w25, w25, w0, asr 31
	msub	w25, w25, w8, w0
	b	.L65
	.p2align 2,,3
.L63:
	add	w7, w10, w7
	smull	x1, w7, w9
	asr	x1, x1, 58
	sub	w1, w1, w7, asr 31
	msub	w1, w1, w8, w7
	lsl	w1, w1, 1
	smull	x0, w1, w9
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w8, w1
	b	.L54
	.p2align 2,,3
.L88:
	add	w0, w10, w0
	smull	x1, w0, w9
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w8, w0
	lsl	w1, w1, 1
	smull	x0, w1, w9
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w8, w1
	b	.L78
	.p2align 2,,3
.L168:
	lsl	w0, w10, 1
	smull	x7, w0, w9
	asr	x7, x7, 58
	sub	w7, w7, w0, asr 31
	msub	w7, w7, w8, w0
	b	.L55
	.p2align 2,,3
.L178:
	lsl	w1, w10, 1
	smull	x0, w1, w9
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w8, w1
	b	.L80
	.p2align 2,,3
.L173:
	lsl	w0, w10, 1
	smull	x26, w0, w9
	asr	x26, x26, 58
	sub	w26, w26, w0, asr 31
	msub	w26, w26, w8, w0
	b	.L66
	.p2align 2,,3
.L164:
	cmp	w20, 1
	beq	.L49
	mov	w2, w20
	mov	w1, w22
	mov	x0, x23
	mov	w3, 0
	bl	_Z3fftPiiii.part.0
	add	w25, w22, w20
	mov	w4, 0
	b	.L47
	.p2align 2,,3
.L87:
	add	w0, w10, w0
	smull	x1, w0, w9
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w8, w0
	lsl	w1, w1, 1
	smull	x0, w1, w9
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w8, w1
	b	.L80
	.p2align 2,,3
.L62:
	add	w26, w10, w26
	smull	x0, w26, w9
	asr	x0, x0, 58
	sub	w0, w0, w26, asr 31
	msub	w0, w0, w8, w26
	lsl	w0, w0, 1
	smull	x7, w0, w9
	asr	x7, x7, 58
	sub	w7, w7, w0, asr 31
	msub	w7, w7, w8, w0
	b	.L55
	.p2align 2,,3
.L166:
	mov	w1, 51217
	mov	w2, 1
	movk	w1, 0x1135, lsl 16
	movk	w2, 0x3b80, lsl 16
	smull	x0, w19, w1
	asr	x0, x0, 58
	sub	w0, w0, w19, asr 31
	msub	w0, w0, w2, w19
	b	.L161
	.p2align 2,,3
.L165:
	mov	w0, 51217
	mov	w2, 1
	movk	w0, 0x1135, lsl 16
	movk	w2, 0x3b80, lsl 16
	smull	x1, w19, w0
	asr	x1, x1, 58
	sub	w1, w1, w19, asr 31
	msub	w1, w1, w2, w19
	lsl	w1, w1, 1
	smull	x3, w1, w0
	asr	x3, x3, 58
	sub	w3, w3, w1, asr 31
	msub	w3, w3, w2, w1
	b	.L40
	.p2align 2,,3
.L72:
	.cfi_offset 27, -16
	add	w1, w10, w1
	smull	x0, w1, w9
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w1, w0, w8, w1
	b	.L162
	.p2align 2,,3
.L61:
	.cfi_restore 27
	add	w1, w10, w1
	smull	x0, w1, w9
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w8, w1
	lsl	w0, w0, 1
	smull	x26, w0, w9
	asr	x26, x26, 58
	sub	w26, w26, w0, asr 31
	msub	w26, w26, w8, w0
	b	.L57
	.p2align 2,,3
.L86:
	add	w0, w10, w0
	smull	x1, w0, w9
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w8, w0
	lsl	w1, w1, 1
	smull	x0, w1, w9
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w8, w1
	b	.L82
	.p2align 2,,3
.L100:
	add	x2, x2, :lo12:temp
	mov	x3, 0
	.p2align 3,,7
.L33:
	ldr	w0, [x2, x3, lsl 2]
	str	w0, [x5, x3, lsl 2]
	add	x3, x3, 1
	cmp	w21, w3
	bgt	.L33
	b	.L36
	.p2align 2,,3
.L174:
	.cfi_offset 27, -16
	lsl	w1, w10, 1
	smull	x0, w1, w9
	asr	x0, x0, 58
	sub	w27, w0, w1, asr 31
	msub	w27, w27, w8, w1
	b	.L68
	.p2align 2,,3
.L169:
	.cfi_restore 27
	lsl	w0, w10, 1
	smull	x26, w0, w9
	asr	x26, x26, 58
	sub	w26, w26, w0, asr 31
	msub	w26, w26, w8, w0
	b	.L57
	.p2align 2,,3
.L179:
	lsl	w1, w10, 1
	smull	x0, w1, w9
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w8, w1
	b	.L82
.L170:
	lsl	w0, w10, 1
	smull	x1, w0, w9
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w8, w0
	b	.L59
.L175:
	.cfi_offset 27, -16
	lsl	w0, w10, 1
	smull	x1, w0, w9
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w8, w0
	b	.L70
.L180:
	.cfi_restore 27
	lsl	w1, w10, 1
	smull	x0, w1, w9
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w8, w1
	b	.L84
	.cfi_endproc
.LFE7:
	.size	_Z3fftPiiii.part.0, .-_Z3fftPiiii.part.0
	.align	2
	.p2align 4,,11
	.type	_Z5powerii.part.0, %function
_Z5powerii.part.0:
.LFB6:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	w4, 1
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	add	w20, w1, w1, lsr 31
	mov	w19, w1
	stp	x21, x22, [sp, 32]
	asr	w20, w20, 1
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	mov	w21, w0
	cbnz	w20, .L426
.L183:
	cmp	w19, 0
	and	w19, w19, 1
	csneg	w19, w19, w19, ge
	cmp	w19, 1
	bne	.L182
	cbz	w21, .L276
.L264:
	cmp	w21, 1
	beq	.L182
	lsr	w5, w21, 31
	and	w7, w21, 1
.L260:
	add	w5, w5, w21
	asr	w5, w5, 1
	cbz	w5, .L244
	cmp	w5, 1
	beq	.L427
	add	w1, w5, w5, lsr 31
	asr	w1, w1, 1
	cbz	w1, .L246
	cmp	w1, 1
	beq	.L428
	mov	w0, w4
	bl	_Z8multiplyii.part.0
	mov	w1, 51217
	lsl	w0, w0, 1
	movk	w1, 0x1135, lsl 16
	mov	w2, 1
	movk	w2, 0x3b80, lsl 16
	smull	x1, w0, w1
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w2, w0
.L246:
	cmp	w5, 0
	and	w5, w5, 1
	csneg	w5, w5, w5, ge
	cmp	w5, 1
	beq	.L248
	lsl	w1, w1, 1
	mov	w5, 51217
	movk	w5, 0x1135, lsl 16
	mov	w0, 1
	movk	w0, 0x3b80, lsl 16
	smull	x5, w1, w5
	asr	x5, x5, 58
	sub	w5, w5, w1, asr 31
	msub	w5, w5, w0, w1
.L244:
	cmp	w21, 0
	csneg	w7, w7, w7, ge
	cmp	w7, 1
	beq	.L429
	mov	w4, w5
.L182:
	mov	w0, w4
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
.L426:
	.cfi_restore_state
	add	w1, w20, w20, lsr 31
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -8
	.cfi_offset 23, -16
	asr	w23, w1, 1
	cbnz	w23, .L430
.L184:
	cmp	w20, 0
	and	w20, w20, 1
	csneg	w20, w20, w20, ge
	mov	w4, 1
	cmp	w20, w4
	beq	.L431
.L418:
	ldp	x23, x24, [sp, 48]
	.cfi_remember_state
	.cfi_restore 24
	.cfi_restore 23
	b	.L183
	.p2align 2,,3
.L430:
	.cfi_restore_state
	add	w1, w23, w23, lsr 31
	and	w22, w23, w4
	asr	w24, w1, 1
	cbnz	w24, .L432
.L185:
	cmp	w23, 0
	csneg	w22, w22, w22, ge
	cmp	w22, 1
	bne	.L184
	cbz	w21, .L424
	cmp	w21, 1
	beq	.L253
	lsr	w5, w21, 31
	cmp	w21, 0
	add	w6, w5, w21
	and	w7, w21, 1
	csneg	w8, w7, w7, ge
	asr	w6, w6, 1
	cbnz	w6, .L254
	cmp	w8, 1
	beq	.L253
.L255:
	cmp	w20, 0
	and	w20, w20, 1
	csneg	w20, w20, w20, ge
	cmp	w20, 1
	beq	.L261
	.p2align 3,,7
.L424:
	mov	w4, 0
	ldp	x23, x24, [sp, 48]
	.cfi_remember_state
	.cfi_restore 24
	.cfi_restore 23
	b	.L183
	.p2align 2,,3
.L432:
	.cfi_restore_state
	add	w1, w24, w24, lsr 31
	asr	w1, w1, 1
	cbnz	w1, .L433
.L186:
	cmp	w24, 0
	and	w1, w24, 1
	csneg	w5, w1, w1, ge
	and	w22, w23, 1
	cmp	w5, 1
	bne	.L185
	cbz	w21, .L424
	cmp	w21, 1
	bne	.L257
	cmp	w23, 0
	and	w0, w23, 1
	csneg	w0, w0, w0, ge
	cmp	w0, 1
	bne	.L184
	.p2align 3,,7
.L253:
	cmp	w20, 0
	and	w20, w20, 1
	csneg	w20, w20, w20, ge
	cmp	w20, 1
	beq	.L265
.L425:
	mov	w4, 1
	ldp	x23, x24, [sp, 48]
	.cfi_remember_state
	.cfi_restore 24
	.cfi_restore 23
	b	.L183
	.p2align 2,,3
.L431:
	.cfi_restore_state
	cbz	w21, .L424
.L265:
	mov	w4, 1
	cmp	w21, w4
	beq	.L420
	lsr	w5, w21, 31
	cmp	w21, 0
	add	w8, w5, w21
	and	w7, w21, w4
	csneg	w9, w7, w7, ge
	asr	w8, w8, 1
	cbnz	w8, .L251
	cmp	w9, w4
	bne	.L250
	cmp	w19, 0
	and	w19, w19, 1
	csneg	w4, w19, w19, ge
	cmp	w4, 1
	beq	.L422
	mov	w4, w9
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
	b	.L182
	.p2align 2,,3
.L429:
	add	w5, w4, w5
	mov	w4, 51217
	movk	w4, 0x1135, lsl 16
	mov	w0, 1
	movk	w0, 0x3b80, lsl 16
	smull	x4, w5, w4
	asr	x4, x4, 58
	sub	w4, w4, w5, asr 31
	msub	w4, w4, w0, w5
	b	.L182
	.p2align 2,,3
.L276:
	mov	w4, 0
	mov	w0, w4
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
.L433:
	.cfi_def_cfa_offset 64
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	.cfi_offset 23, -16
	.cfi_offset 24, -8
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	bl	_Z5powerii.part.0
	mov	w5, w0
	cbnz	w0, .L434
	cmp	w24, 0
	and	w1, w24, 1
	csneg	w1, w1, w1, ge
	cmp	w1, 1
	bne	.L435
.L262:
	cbz	w21, .L424
	cmp	w21, 1
	beq	.L269
.L257:
	add	w0, w21, w21, lsr 31
	asr	w6, w0, 1
	cbz	w6, .L436
	lsl	w1, w5, 1
	cmp	w6, 1
	beq	.L423
	add	w1, w6, w6, lsr 31
	asr	w1, w1, 1
	cbz	w1, .L203
	cmp	w1, 1
	beq	.L437
	mov	w0, w5
	bl	_Z8multiplyii.part.0
	mov	w1, 51217
	lsl	w0, w0, 1
	movk	w1, 0x1135, lsl 16
	mov	w2, 1
	movk	w2, 0x3b80, lsl 16
	smull	x1, w0, w1
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w2, w0
.L203:
	cmp	w6, 0
	and	w0, w6, 1
	csneg	w0, w0, w0, ge
	cmp	w0, 1
	beq	.L205
	lsl	w1, w1, 1
.L423:
	mov	w0, 51217
	mov	w2, 1
	movk	w0, 0x1135, lsl 16
	movk	w2, 0x3b80, lsl 16
	smull	x0, w1, w0
	asr	x0, x0, 58
	sub	w6, w0, w1, asr 31
	msub	w6, w6, w2, w1
.L202:
	cmp	w21, 0
	and	w7, w21, 1
	csneg	w7, w7, w7, ge
	cmp	w7, 1
	bne	.L197
.L199:
	add	w5, w6, w5
	mov	w0, 51217
	movk	w0, 0x1135, lsl 16
	mov	w1, 1
	movk	w1, 0x3b80, lsl 16
	smull	x0, w5, w0
	asr	x0, x0, 58
	sub	w6, w0, w5, asr 31
	msub	w6, w6, w1, w5
	.p2align 3,,7
.L197:
	cmp	w23, 0
	and	w22, w23, 1
	csneg	w7, w22, w22, ge
	cbz	w6, .L200
	cmp	w6, 1
	beq	.L185
	add	w4, w6, w6, lsr 31
	asr	w4, w4, 1
	cbz	w4, .L206
	cmp	w4, 1
	beq	.L438
	add	w5, w4, w4, lsr 31
	asr	w5, w5, 1
	cbz	w5, .L208
	cmp	w5, 1
	beq	.L439
	add	w1, w5, w5, lsr 31
	asr	w1, w1, 1
	cbz	w1, .L210
	cmp	w1, 1
	beq	.L440
	mov	w0, w6
	bl	_Z8multiplyii.part.0
	mov	w1, 51217
	lsl	w0, w0, 1
	movk	w1, 0x1135, lsl 16
	mov	w2, 1
	movk	w2, 0x3b80, lsl 16
	smull	x1, w0, w1
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w2, w0
.L210:
	cmp	w5, 0
	and	w5, w5, 1
	csneg	w5, w5, w5, ge
	cmp	w5, 1
	beq	.L212
	lsl	w1, w1, 1
	mov	w5, 51217
	movk	w5, 0x1135, lsl 16
	mov	w0, 1
	movk	w0, 0x3b80, lsl 16
	smull	x5, w1, w5
	asr	x5, x5, 58
	sub	w5, w5, w1, asr 31
	msub	w5, w5, w0, w1
.L208:
	cmp	w4, 0
	and	w4, w4, 1
	csneg	w4, w4, w4, ge
	cmp	w4, 1
	beq	.L213
	lsl	w5, w5, 1
	mov	w4, 51217
	movk	w4, 0x1135, lsl 16
	mov	w0, 1
	movk	w0, 0x3b80, lsl 16
	smull	x4, w5, w4
	asr	x4, x4, 58
	sub	w4, w4, w5, asr 31
	msub	w4, w4, w0, w5
.L206:
	cmp	w6, 0
	and	w0, w6, 1
	csneg	w0, w0, w0, ge
	cmp	w0, 1
	bne	.L214
	add	w0, w6, w4
	mov	w4, 51217
	movk	w4, 0x1135, lsl 16
	mov	w1, 1
	movk	w1, 0x3b80, lsl 16
	smull	x4, w0, w4
	asr	x4, x4, 58
	sub	w4, w4, w0, asr 31
	msub	w4, w4, w1, w0
.L214:
	cmp	w7, 1
	beq	.L259
.L215:
	cbz	w4, .L220
	cmp	w4, 1
	beq	.L184
	add	w6, w4, w4, lsr 31
	asr	w6, w6, 1
	cbz	w6, .L221
	cmp	w6, 1
	beq	.L441
	add	w5, w6, w6, lsr 31
	asr	w5, w5, 1
	cbz	w5, .L223
	cmp	w5, 1
	beq	.L442
	add	w1, w5, w5, lsr 31
	asr	w1, w1, 1
	cbz	w1, .L225
	cmp	w1, 1
	beq	.L443
	mov	w0, w4
	bl	_Z8multiplyii.part.0
	mov	w1, 51217
	lsl	w0, w0, 1
	movk	w1, 0x1135, lsl 16
	mov	w2, 1
	movk	w2, 0x3b80, lsl 16
	smull	x1, w0, w1
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w2, w0
.L225:
	cmp	w5, 0
	and	w5, w5, 1
	csneg	w5, w5, w5, ge
	cmp	w5, 1
	beq	.L227
	lsl	w1, w1, 1
	mov	w5, 51217
	movk	w5, 0x1135, lsl 16
	mov	w0, 1
	movk	w0, 0x3b80, lsl 16
	smull	x5, w1, w5
	asr	x5, x5, 58
	sub	w5, w5, w1, asr 31
	msub	w5, w5, w0, w1
.L223:
	cmp	w6, 0
	and	w6, w6, 1
	csneg	w6, w6, w6, ge
	cmp	w6, 1
	beq	.L228
	lsl	w5, w5, 1
	mov	w6, 51217
	movk	w6, 0x1135, lsl 16
	mov	w0, 1
	movk	w0, 0x3b80, lsl 16
	smull	x6, w5, w6
	asr	x6, x6, 58
	sub	w6, w6, w5, asr 31
	msub	w6, w6, w0, w5
.L221:
	cmp	w4, 0
	and	w0, w4, 1
	csneg	w0, w0, w0, ge
	cmp	w0, 1
	bne	.L229
	add	w4, w4, w6
	mov	w6, 51217
	movk	w6, 0x1135, lsl 16
	mov	w0, 1
	movk	w0, 0x3b80, lsl 16
	smull	x6, w4, w6
	asr	x6, x6, 58
	sub	w6, w6, w4, asr 31
	msub	w6, w6, w0, w4
.L229:
	cmp	w20, 0
	and	w20, w20, 1
	csneg	w20, w20, w20, ge
	cmp	w20, 1
	beq	.L444
.L230:
	cbz	w6, .L424
	cmp	w6, 1
	beq	.L425
	add	w4, w6, w6, lsr 31
	asr	w4, w4, 1
	cbz	w4, .L235
	cmp	w4, 1
	beq	.L445
	add	w5, w4, w4, lsr 31
	asr	w5, w5, 1
	cbz	w5, .L237
	cmp	w5, 1
	beq	.L446
	add	w1, w5, w5, lsr 31
	asr	w1, w1, 1
	cbz	w1, .L239
	cmp	w1, 1
	beq	.L447
	mov	w0, w6
	bl	_Z8multiplyii.part.0
	mov	w1, 51217
	lsl	w0, w0, 1
	movk	w1, 0x1135, lsl 16
	mov	w2, 1
	movk	w2, 0x3b80, lsl 16
	smull	x1, w0, w1
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w2, w0
.L239:
	cmp	w5, 0
	and	w5, w5, 1
	csneg	w5, w5, w5, ge
	cmp	w5, 1
	beq	.L241
	lsl	w1, w1, 1
	mov	w5, 51217
	movk	w5, 0x1135, lsl 16
	mov	w0, 1
	movk	w0, 0x3b80, lsl 16
	smull	x5, w1, w5
	asr	x5, x5, 58
	sub	w5, w5, w1, asr 31
	msub	w5, w5, w0, w1
.L237:
	cmp	w4, 0
	and	w4, w4, 1
	csneg	w4, w4, w4, ge
	cmp	w4, 1
	beq	.L242
	lsl	w5, w5, 1
	mov	w4, 51217
	movk	w4, 0x1135, lsl 16
	mov	w0, 1
	movk	w0, 0x3b80, lsl 16
	smull	x4, w5, w4
	asr	x4, x4, 58
	sub	w4, w4, w5, asr 31
	msub	w4, w4, w0, w5
.L235:
	cmp	w6, 0
	and	w1, w6, 1
	csneg	w1, w1, w1, ge
	cmp	w1, 1
	bne	.L418
	add	w6, w6, w4
	mov	w4, 51217
	movk	w4, 0x1135, lsl 16
	mov	w0, 1
	movk	w0, 0x3b80, lsl 16
	smull	x4, w6, w4
	ldp	x23, x24, [sp, 48]
	.cfi_remember_state
	.cfi_restore 24
	.cfi_restore 23
	asr	x4, x4, 58
	sub	w4, w4, w6, asr 31
	msub	w4, w4, w0, w6
	b	.L183
	.p2align 2,,3
.L434:
	.cfi_restore_state
	cmp	w0, 1
	beq	.L186
	add	w0, w0, w0, lsr 31
	asr	w6, w0, 1
	cbz	w6, .L188
	cmp	w6, 1
	beq	.L448
	add	w4, w6, w6, lsr 31
	asr	w4, w4, 1
	cbz	w4, .L190
	cmp	w4, 1
	beq	.L449
	add	w1, w4, w4, lsr 31
	asr	w1, w1, 1
	cbz	w1, .L192
	cmp	w1, 1
	beq	.L450
	mov	w0, w5
	bl	_Z8multiplyii.part.0
	mov	w1, 51217
	lsl	w0, w0, 1
	movk	w1, 0x1135, lsl 16
	mov	w2, 1
	movk	w2, 0x3b80, lsl 16
	smull	x1, w0, w1
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w2, w0
.L192:
	cmp	w4, 0
	and	w4, w4, 1
	csneg	w4, w4, w4, ge
	cmp	w4, 1
	beq	.L194
	lsl	w1, w1, 1
	mov	w4, 51217
	movk	w4, 0x1135, lsl 16
	mov	w0, 1
	movk	w0, 0x3b80, lsl 16
	smull	x4, w1, w4
	asr	x4, x4, 58
	sub	w4, w4, w1, asr 31
	msub	w4, w4, w0, w1
.L190:
	cmp	w6, 0
	and	w0, w6, 1
	csneg	w0, w0, w0, ge
	cmp	w0, 1
	beq	.L195
	lsl	w4, w4, 1
	mov	w0, 51217
	movk	w0, 0x1135, lsl 16
	mov	w1, 1
	movk	w1, 0x3b80, lsl 16
	smull	x0, w4, w0
	asr	x0, x0, 58
	sub	w6, w0, w4, asr 31
	msub	w6, w6, w1, w4
.L188:
	cmp	w5, 0
	and	w1, w5, 1
	csneg	w1, w1, w1, ge
	cmp	w1, 1
	beq	.L451
.L196:
	cmp	w24, 0
	and	w1, w24, 1
	csneg	w1, w1, w1, ge
	cmp	w1, 1
	bne	.L197
	mov	w5, w6
	b	.L262
	.p2align 2,,3
.L435:
	cmp	w23, 0
	csneg	w7, w22, w22, ge
.L200:
	mov	w4, 0
	cmp	w7, 1
	bne	.L220
	.p2align 3,,7
.L259:
	cbz	w21, .L424
	cmp	w21, 1
	beq	.L215
	lsr	w5, w21, 31
	cmp	w21, 0
	add	w6, w5, w21
	and	w7, w21, 1
	csneg	w8, w7, w7, ge
	asr	w6, w6, 1
	cbz	w6, .L216
	mov	w22, w4
.L254:
	mov	w1, w22
	cmp	w6, 1
	beq	.L217
	add	w1, w6, w6, lsr 31
	asr	w1, w1, 1
	cbz	w1, .L218
	cmp	w1, 1
	beq	.L452
	mov	w0, w22
	bl	_Z8multiplyii.part.0
	mov	w1, 51217
	lsl	w0, w0, 1
	movk	w1, 0x1135, lsl 16
	mov	w2, 1
	movk	w2, 0x3b80, lsl 16
	smull	x1, w0, w1
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w2, w0
.L218:
	cmp	w6, 0
	and	w6, w6, 1
	csneg	w6, w6, w6, ge
	cmp	w6, 1
	bne	.L217
	add	w0, w22, w1
	mov	w1, 51217
	movk	w1, 0x1135, lsl 16
	mov	w2, 1
	movk	w2, 0x3b80, lsl 16
	smull	x1, w0, w1
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w2, w0
.L217:
	lsl	w1, w1, 1
	mov	w0, 51217
	movk	w0, 0x1135, lsl 16
	mov	w2, 1
	movk	w2, 0x3b80, lsl 16
	smull	x4, w1, w0
	asr	x4, x4, 58
	sub	w4, w4, w1, asr 31
	msub	w4, w4, w2, w1
	cmp	w8, 1
	bne	.L215
	add	w22, w22, w4
	smull	x0, w22, w0
	asr	x0, x0, 58
	sub	w4, w0, w22, asr 31
	msub	w4, w4, w2, w22
	b	.L215
	.p2align 2,,3
.L444:
	cbz	w21, .L424
	cmp	w21, 1
	beq	.L230
	lsr	w5, w21, 31
	cmp	w21, 0
	add	w8, w5, w21
	and	w7, w21, 1
	csneg	w9, w7, w7, ge
	asr	w8, w8, 1
	cbz	w8, .L231
	mov	w4, w6
.L251:
	mov	w1, w4
	cmp	w8, 1
	beq	.L232
	add	w1, w8, w8, lsr 31
	asr	w1, w1, 1
	cbz	w1, .L233
	cmp	w1, 1
	beq	.L453
	mov	w0, w4
	bl	_Z8multiplyii.part.0
	mov	w1, 51217
	lsl	w0, w0, 1
	movk	w1, 0x1135, lsl 16
	mov	w2, 1
	movk	w2, 0x3b80, lsl 16
	smull	x1, w0, w1
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w2, w0
.L233:
	cmp	w8, 0
	and	w8, w8, 1
	csneg	w8, w8, w8, ge
	cmp	w8, 1
	bne	.L232
	add	w0, w4, w1
	mov	w1, 51217
	movk	w1, 0x1135, lsl 16
	mov	w2, 1
	movk	w2, 0x3b80, lsl 16
	smull	x1, w0, w1
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w2, w0
.L232:
	lsl	w1, w1, 1
	mov	w0, 51217
	movk	w0, 0x1135, lsl 16
	mov	w2, 1
	movk	w2, 0x3b80, lsl 16
	smull	x6, w1, w0
	asr	x6, x6, 58
	sub	w6, w6, w1, asr 31
	msub	w6, w6, w2, w1
	cmp	w9, 1
	bne	.L230
	add	w4, w4, w6
	smull	x0, w4, w0
	asr	x0, x0, 58
	sub	w6, w0, w4, asr 31
	msub	w6, w6, w2, w4
	b	.L230
	.p2align 2,,3
.L445:
	lsl	w0, w6, 1
	mov	w4, 51217
	movk	w4, 0x1135, lsl 16
	mov	w1, 1
	movk	w1, 0x3b80, lsl 16
	smull	x4, w0, w4
	asr	x4, x4, 58
	sub	w4, w4, w0, asr 31
	msub	w4, w4, w1, w0
	b	.L235
	.p2align 2,,3
.L220:
	cmp	w20, 0
	and	w20, w20, 1
	csneg	w20, w20, w20, ge
	cmp	w20, 1
	bne	.L424
	cbz	w21, .L424
	mov	w4, 0
	cmp	w21, 1
	beq	.L420
	lsr	w5, w21, 31
	and	w7, w21, 1
.L261:
	add	w8, w5, w21
	cmp	w21, 0
	csneg	w9, w7, w7, ge
	mov	w4, 0
	asr	w8, w8, 1
	cbnz	w8, .L251
.L250:
	cmp	w19, 0
	and	w19, w19, 1
	csneg	w19, w19, w19, ge
	mov	w4, 0
	ldp	x23, x24, [sp, 48]
	.cfi_remember_state
	.cfi_restore 24
	.cfi_restore 23
	cmp	w19, 1
	beq	.L260
	b	.L182
	.p2align 2,,3
.L242:
	.cfi_restore_state
	add	w5, w6, w5
	mov	w1, 51217
	movk	w1, 0x1135, lsl 16
	mov	w2, 1
	movk	w2, 0x3b80, lsl 16
	smull	x0, w5, w1
	asr	x0, x0, 58
	sub	w0, w0, w5, asr 31
	msub	w0, w0, w2, w5
	lsl	w0, w0, 1
	smull	x4, w0, w1
	asr	x4, x4, 58
	sub	w4, w4, w0, asr 31
	msub	w4, w4, w2, w0
	b	.L235
	.p2align 2,,3
.L438:
	lsl	w0, w6, 1
	mov	w4, 51217
	movk	w4, 0x1135, lsl 16
	mov	w1, 1
	movk	w1, 0x3b80, lsl 16
	smull	x4, w0, w4
	asr	x4, x4, 58
	sub	w4, w4, w0, asr 31
	msub	w4, w4, w1, w0
	b	.L206
	.p2align 2,,3
.L420:
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
	b	.L182
	.p2align 2,,3
.L428:
	lsl	w0, w4, 1
	mov	w1, 51217
	movk	w1, 0x1135, lsl 16
	mov	w2, 1
	movk	w2, 0x3b80, lsl 16
	smull	x1, w0, w1
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w2, w0
	b	.L246
	.p2align 2,,3
.L442:
	.cfi_offset 23, -16
	.cfi_offset 24, -8
	lsl	w0, w4, 1
	mov	w5, 51217
	movk	w5, 0x1135, lsl 16
	mov	w1, 1
	movk	w1, 0x3b80, lsl 16
	smull	x5, w0, w5
	asr	x5, x5, 58
	sub	w5, w5, w0, asr 31
	msub	w5, w5, w1, w0
	b	.L223
	.p2align 2,,3
.L447:
	lsl	w0, w6, 1
	mov	w1, 51217
	movk	w1, 0x1135, lsl 16
	mov	w2, 1
	movk	w2, 0x3b80, lsl 16
	smull	x1, w0, w1
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w2, w0
	b	.L239
	.p2align 2,,3
.L451:
	add	w5, w5, w6
	mov	w0, 51217
	movk	w0, 0x1135, lsl 16
	mov	w1, 1
	movk	w1, 0x3b80, lsl 16
	smull	x0, w5, w0
	asr	x0, x0, 58
	sub	w6, w0, w5, asr 31
	msub	w6, w6, w1, w5
	b	.L196
	.p2align 2,,3
.L427:
	.cfi_restore 23
	.cfi_restore 24
	lsl	w0, w4, 1
	mov	w5, 51217
	movk	w5, 0x1135, lsl 16
	mov	w1, 1
	movk	w1, 0x3b80, lsl 16
	smull	x5, w0, w5
	asr	x5, x5, 58
	sub	w5, w5, w0, asr 31
	msub	w5, w5, w1, w0
	b	.L244
	.p2align 2,,3
.L441:
	.cfi_offset 23, -16
	.cfi_offset 24, -8
	lsl	w0, w4, 1
	mov	w6, 51217
	movk	w6, 0x1135, lsl 16
	mov	w1, 1
	movk	w1, 0x3b80, lsl 16
	smull	x6, w0, w6
	asr	x6, x6, 58
	sub	w6, w6, w0, asr 31
	msub	w6, w6, w1, w0
	b	.L221
	.p2align 2,,3
.L446:
	lsl	w0, w6, 1
	mov	w5, 51217
	movk	w5, 0x1135, lsl 16
	mov	w1, 1
	movk	w1, 0x3b80, lsl 16
	smull	x5, w0, w5
	asr	x5, x5, 58
	sub	w5, w5, w0, asr 31
	msub	w5, w5, w1, w0
	b	.L237
	.p2align 2,,3
.L248:
	.cfi_restore 23
	.cfi_restore 24
	add	w0, w4, w1
	mov	w1, 51217
	movk	w1, 0x1135, lsl 16
	mov	w3, 1
	movk	w3, 0x3b80, lsl 16
	smull	x2, w0, w1
	asr	x2, x2, 58
	sub	w2, w2, w0, asr 31
	msub	w0, w2, w3, w0
	lsl	w0, w0, 1
	smull	x5, w0, w1
	asr	x5, x5, 58
	sub	w5, w5, w0, asr 31
	msub	w5, w5, w3, w0
	b	.L244
	.p2align 2,,3
.L228:
	.cfi_offset 23, -16
	.cfi_offset 24, -8
	add	w5, w4, w5
	mov	w1, 51217
	movk	w1, 0x1135, lsl 16
	mov	w2, 1
	movk	w2, 0x3b80, lsl 16
	smull	x0, w5, w1
	asr	x0, x0, 58
	sub	w0, w0, w5, asr 31
	msub	w0, w0, w2, w5
	lsl	w0, w0, 1
	smull	x6, w0, w1
	asr	x6, x6, 58
	sub	w6, w6, w0, asr 31
	msub	w6, w6, w2, w0
	b	.L221
	.p2align 2,,3
.L241:
	add	w1, w6, w1
	mov	w2, 51217
	movk	w2, 0x1135, lsl 16
	mov	w3, 1
	movk	w3, 0x3b80, lsl 16
	smull	x0, w1, w2
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w3, w1
	lsl	w0, w0, 1
	smull	x5, w0, w2
	asr	x5, x5, 58
	sub	w5, w5, w0, asr 31
	msub	w5, w5, w3, w0
	b	.L237
	.p2align 2,,3
.L213:
	add	w5, w6, w5
	mov	w1, 51217
	movk	w1, 0x1135, lsl 16
	mov	w2, 1
	movk	w2, 0x3b80, lsl 16
	smull	x0, w5, w1
	asr	x0, x0, 58
	sub	w0, w0, w5, asr 31
	msub	w0, w0, w2, w5
	lsl	w0, w0, 1
	smull	x4, w0, w1
	asr	x4, x4, 58
	sub	w4, w4, w0, asr 31
	msub	w4, w4, w2, w0
	b	.L206
	.p2align 2,,3
.L227:
	add	w1, w4, w1
	mov	w2, 51217
	movk	w2, 0x1135, lsl 16
	mov	w3, 1
	movk	w3, 0x3b80, lsl 16
	smull	x0, w1, w2
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w3, w1
	lsl	w0, w0, 1
	smull	x5, w0, w2
	asr	x5, x5, 58
	sub	w5, w5, w0, asr 31
	msub	w5, w5, w3, w0
	b	.L223
	.p2align 2,,3
.L448:
	lsl	w1, w5, 1
	mov	w0, 51217
	movk	w0, 0x1135, lsl 16
	mov	w2, 1
	movk	w2, 0x3b80, lsl 16
	smull	x0, w1, w0
	asr	x0, x0, 58
	sub	w6, w0, w1, asr 31
	msub	w6, w6, w2, w1
	b	.L188
	.p2align 2,,3
.L231:
	cmp	w9, 1
	bne	.L250
	b	.L230
	.p2align 2,,3
.L453:
	lsl	w0, w4, 1
	mov	w1, 51217
	movk	w1, 0x1135, lsl 16
	mov	w2, 1
	movk	w2, 0x3b80, lsl 16
	smull	x1, w0, w1
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w2, w0
	b	.L233
	.p2align 2,,3
.L269:
	mov	w6, w5
	b	.L197
	.p2align 2,,3
.L216:
	cmp	w8, 1
	bne	.L255
	b	.L215
	.p2align 2,,3
.L439:
	lsl	w0, w6, 1
	mov	w5, 51217
	movk	w5, 0x1135, lsl 16
	mov	w1, 1
	movk	w1, 0x3b80, lsl 16
	smull	x5, w0, w5
	asr	x5, x5, 58
	sub	w5, w5, w0, asr 31
	msub	w5, w5, w1, w0
	b	.L208
.L443:
	lsl	w0, w4, 1
	mov	w1, 51217
	movk	w1, 0x1135, lsl 16
	mov	w2, 1
	movk	w2, 0x3b80, lsl 16
	smull	x1, w0, w1
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w2, w0
	b	.L225
.L436:
	cmp	w21, 0
	and	w7, w21, 1
	csneg	w7, w7, w7, ge
	cmp	w7, 1
	beq	.L199
	cmp	w23, 0
	and	w0, w23, 1
	csneg	w7, w0, w0, ge
	b	.L200
.L195:
	add	w4, w5, w4
	mov	w0, 51217
	movk	w0, 0x1135, lsl 16
	mov	w2, 1
	movk	w2, 0x3b80, lsl 16
	smull	x1, w4, w0
	asr	x1, x1, 58
	sub	w1, w1, w4, asr 31
	msub	w1, w1, w2, w4
	lsl	w1, w1, 1
	smull	x0, w1, w0
	asr	x0, x0, 58
	sub	w6, w0, w1, asr 31
	msub	w6, w6, w2, w1
	b	.L188
.L212:
	add	w1, w6, w1
	mov	w2, 51217
	movk	w2, 0x1135, lsl 16
	mov	w3, 1
	movk	w3, 0x3b80, lsl 16
	smull	x0, w1, w2
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w3, w1
	lsl	w0, w0, 1
	smull	x5, w0, w2
	asr	x5, x5, 58
	sub	w5, w5, w0, asr 31
	msub	w5, w5, w3, w0
	b	.L208
.L452:
	lsl	w0, w22, 1
	mov	w1, 51217
	movk	w1, 0x1135, lsl 16
	mov	w2, 1
	movk	w2, 0x3b80, lsl 16
	smull	x1, w0, w1
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w2, w0
	b	.L218
.L449:
	lsl	w0, w5, 1
	mov	w4, 51217
	movk	w4, 0x1135, lsl 16
	mov	w1, 1
	movk	w1, 0x3b80, lsl 16
	smull	x4, w0, w4
	asr	x4, x4, 58
	sub	w4, w4, w0, asr 31
	msub	w4, w4, w1, w0
	b	.L190
.L440:
	lsl	w0, w6, 1
	mov	w1, 51217
	movk	w1, 0x1135, lsl 16
	mov	w2, 1
	movk	w2, 0x3b80, lsl 16
	smull	x1, w0, w1
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w2, w0
	b	.L210
.L205:
	add	w1, w1, w5
	mov	w2, 51217
	movk	w2, 0x1135, lsl 16
	mov	w3, 1
	movk	w3, 0x3b80, lsl 16
	smull	x0, w1, w2
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w1, w0, w3, w1
	lsl	w1, w1, 1
	smull	x0, w1, w2
	asr	x0, x0, 58
	sub	w6, w0, w1, asr 31
	msub	w6, w6, w3, w1
	b	.L202
.L194:
	add	w1, w5, w1
	mov	w2, 51217
	movk	w2, 0x1135, lsl 16
	mov	w3, 1
	movk	w3, 0x3b80, lsl 16
	smull	x0, w1, w2
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w3, w1
	lsl	w0, w0, 1
	smull	x4, w0, w2
	asr	x4, x4, 58
	sub	w4, w4, w0, asr 31
	msub	w4, w4, w3, w0
	b	.L190
.L437:
	lsl	w0, w5, 1
	mov	w1, 51217
	movk	w1, 0x1135, lsl 16
	mov	w2, 1
	movk	w2, 0x3b80, lsl 16
	smull	x1, w0, w1
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w2, w0
	b	.L203
.L422:
	ldp	x23, x24, [sp, 48]
	.cfi_remember_state
	.cfi_restore 24
	.cfi_restore 23
	b	.L264
.L450:
	.cfi_restore_state
	lsl	w0, w5, 1
	mov	w1, 51217
	movk	w1, 0x1135, lsl 16
	mov	w2, 1
	movk	w2, 0x3b80, lsl 16
	smull	x1, w0, w1
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w2, w0
	b	.L192
	.cfi_endproc
.LFE6:
	.size	_Z5powerii.part.0, .-_Z5powerii.part.0
	.align	2
	.p2align 4,,11
	.global	_Z8multiplyii
	.type	_Z8multiplyii, %function
_Z8multiplyii:
.LFB0:
	.cfi_startproc
	cbz	w1, .L462
	mov	w6, w1
	mov	w5, w0
	cmp	w1, 1
	beq	.L473
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	add	w4, w1, w1, lsr 31
	mov	x29, sp
	asr	w4, w4, 1
	cbz	w4, .L457
	cmp	w4, 1
	beq	.L474
	add	w2, w4, w4, lsr 31
	asr	w2, w2, 1
	cbz	w2, .L459
	cmp	w2, 1
	beq	.L475
	mov	w1, w2
	bl	_Z8multiplyii.part.0
	mov	w2, 51217
	mov	w1, 1
	movk	w2, 0x1135, lsl 16
	movk	w1, 0x3b80, lsl 16
.L472:
	lsl	w0, w0, 1
	smull	x2, w0, w2
	asr	x2, x2, 58
	sub	w2, w2, w0, asr 31
	msub	w2, w2, w1, w0
.L459:
	cmp	w4, 0
	and	w4, w4, 1
	csneg	w4, w4, w4, ge
	cmp	w4, 1
	beq	.L461
	lsl	w2, w2, 1
	mov	w4, 51217
	movk	w4, 0x1135, lsl 16
	mov	w0, 1
	movk	w0, 0x3b80, lsl 16
	smull	x4, w2, w4
	asr	x4, x4, 58
	sub	w4, w4, w2, asr 31
	msub	w4, w4, w0, w2
.L457:
	cmp	w6, 0
	and	w1, w6, 1
	csneg	w1, w1, w1, ge
	cmp	w1, 1
	bne	.L454
	add	w0, w5, w4
	mov	w4, 51217
	movk	w4, 0x1135, lsl 16
	mov	w1, 1
	movk	w1, 0x3b80, lsl 16
	smull	x4, w0, w4
	asr	x4, x4, 58
	sub	w4, w4, w0, asr 31
	msub	w4, w4, w1, w0
.L454:
	mov	w0, w4
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L473:
	mov	w4, 51217
	mov	w0, 1
	movk	w4, 0x1135, lsl 16
	movk	w0, 0x3b80, lsl 16
	smull	x4, w5, w4
	asr	x4, x4, 58
	sub	w4, w4, w5, asr 31
	msub	w4, w4, w0, w5
	mov	w0, w4
	ret
	.p2align 2,,3
.L462:
	mov	w4, 0
	mov	w0, w4
	ret
	.p2align 2,,3
.L474:
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	w1, 51217
	mov	w2, 1
	movk	w1, 0x1135, lsl 16
	movk	w2, 0x3b80, lsl 16
	smull	x0, w0, w1
	asr	x0, x0, 58
	sub	w0, w0, w5, asr 31
	msub	w0, w0, w2, w5
	lsl	w0, w0, 1
	smull	x4, w0, w1
	asr	x4, x4, 58
	sub	w4, w4, w0, asr 31
	msub	w4, w4, w2, w0
	b	.L457
	.p2align 2,,3
.L461:
	add	w2, w5, w2
	mov	w1, 51217
	movk	w1, 0x1135, lsl 16
	mov	w3, 1
	movk	w3, 0x3b80, lsl 16
	smull	x0, w2, w1
	asr	x0, x0, 58
	sub	w0, w0, w2, asr 31
	msub	w0, w0, w3, w2
	lsl	w0, w0, 1
	smull	x4, w0, w1
	asr	x4, x4, 58
	sub	w4, w4, w0, asr 31
	msub	w4, w4, w3, w0
	b	.L457
	.p2align 2,,3
.L475:
	mov	w2, 51217
	mov	w1, 1
	movk	w2, 0x1135, lsl 16
	movk	w1, 0x3b80, lsl 16
	smull	x0, w0, w2
	asr	x0, x0, 58
	sub	w0, w0, w5, asr 31
	msub	w0, w0, w1, w5
	b	.L472
	.cfi_endproc
.LFE0:
	.size	_Z8multiplyii, .-_Z8multiplyii
	.align	2
	.p2align 4,,11
	.global	_Z5powerii
	.type	_Z5powerii, %function
_Z5powerii:
.LFB1:
	.cfi_startproc
	cbnz	w1, .L514
	mov	w5, 1
	mov	w0, w5
	ret
	.p2align 2,,3
.L514:
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	w10, w1
	add	w1, w1, w1, lsr 31
	mov	x29, sp
	mov	w11, w0
	asr	w1, w1, 1
	mov	w5, 1
	cbz	w1, .L478
	bl	_Z5powerii.part.0
	mov	w5, w0
	cbnz	w0, .L515
.L478:
	cmp	w10, 0
	and	w10, w10, 1
	csneg	w10, w10, w10, ge
	cmp	w10, 1
	bne	.L476
	cbz	w11, .L489
	cmp	w11, 1
	beq	.L476
	add	w1, w11, w11, lsr 31
	asr	w1, w1, 1
	cbz	w1, .L484
	cmp	w1, 1
	beq	.L516
	mov	w0, w5
	bl	_Z8multiplyii.part.0
	mov	w1, 51217
	lsl	w0, w0, 1
	movk	w1, 0x1135, lsl 16
	mov	w2, 1
	movk	w2, 0x3b80, lsl 16
	smull	x1, w0, w1
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w2, w0
.L484:
	cmp	w11, 0
	and	w2, w11, 1
	csneg	w2, w2, w2, ge
	cmp	w2, 1
	beq	.L517
	mov	w5, w1
.L476:
	mov	w0, w5
	ldp	x29, x30, [sp], 16
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L515:
	.cfi_restore_state
	cmp	w0, 1
	beq	.L478
	add	w4, w0, w0, lsr 31
	asr	w4, w4, 1
	cbz	w4, .L479
	cmp	w4, 1
	beq	.L518
	add	w1, w4, w4, lsr 31
	asr	w1, w1, 1
	cbz	w1, .L481
	cmp	w1, 1
	beq	.L519
	bl	_Z8multiplyii.part.0
	lsl	w0, w0, 1
	mov	w1, 51217
	mov	w2, 1
	movk	w1, 0x1135, lsl 16
	movk	w2, 0x3b80, lsl 16
	smull	x1, w0, w1
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w2, w0
.L481:
	cmp	w4, 0
	and	w4, w4, 1
	csneg	w4, w4, w4, ge
	cmp	w4, 1
	beq	.L483
	lsl	w1, w1, 1
	mov	w4, 51217
	movk	w4, 0x1135, lsl 16
	mov	w0, 1
	movk	w0, 0x3b80, lsl 16
	smull	x4, w1, w4
	asr	x4, x4, 58
	sub	w4, w4, w1, asr 31
	msub	w4, w4, w0, w1
.L479:
	cmp	w5, 0
	and	w0, w5, 1
	csneg	w0, w0, w0, ge
	cmp	w0, 1
	beq	.L520
	mov	w5, w4
	b	.L478
	.p2align 2,,3
.L489:
	mov	w5, 0
	b	.L476
	.p2align 2,,3
.L520:
	add	w4, w4, w5
	mov	w5, 51217
	movk	w5, 0x1135, lsl 16
	mov	w0, 1
	movk	w0, 0x3b80, lsl 16
	smull	x5, w4, w5
	asr	x5, x5, 58
	sub	w5, w5, w4, asr 31
	msub	w5, w5, w0, w4
	b	.L478
	.p2align 2,,3
.L516:
	lsl	w0, w5, 1
	mov	w1, 51217
	movk	w1, 0x1135, lsl 16
	mov	w2, 1
	movk	w2, 0x3b80, lsl 16
	smull	x1, w0, w1
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w2, w0
	b	.L484
	.p2align 2,,3
.L519:
	lsl	w0, w0, 1
	mov	w1, 51217
	movk	w1, 0x1135, lsl 16
	mov	w2, 1
	movk	w2, 0x3b80, lsl 16
	smull	x1, w0, w1
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w2, w0
	b	.L481
	.p2align 2,,3
.L518:
	lsl	w0, w0, 1
	mov	w4, 51217
	movk	w4, 0x1135, lsl 16
	mov	w1, 1
	movk	w1, 0x3b80, lsl 16
	smull	x4, w0, w4
	asr	x4, x4, 58
	sub	w4, w4, w0, asr 31
	msub	w4, w4, w1, w0
	b	.L479
	.p2align 2,,3
.L517:
	add	w1, w5, w1
	mov	w5, 51217
	movk	w5, 0x1135, lsl 16
	mov	w0, 1
	movk	w0, 0x3b80, lsl 16
	smull	x5, w1, w5
	asr	x5, x5, 58
	sub	w5, w5, w1, asr 31
	msub	w5, w5, w0, w1
	b	.L476
	.p2align 2,,3
.L483:
	add	w0, w5, w1
	mov	w1, 51217
	movk	w1, 0x1135, lsl 16
	mov	w3, 1
	movk	w3, 0x3b80, lsl 16
	smull	x2, w0, w1
	asr	x2, x2, 58
	sub	w2, w2, w0, asr 31
	msub	w0, w2, w3, w0
	lsl	w0, w0, 1
	smull	x4, w0, w1
	asr	x4, x4, 58
	sub	w4, w4, w0, asr 31
	msub	w4, w4, w3, w0
	b	.L479
	.cfi_endproc
.LFE1:
	.size	_Z5powerii, .-_Z5powerii
	.align	2
	.p2align 4,,11
	.global	_Z7memmovePiiS_i
	.type	_Z7memmovePiiS_i, %function
_Z7memmovePiiS_i:
.LFB2:
	.cfi_startproc
	cmp	w3, 0
	ble	.L527
	add	x6, x0, w1, sxtw 2
	add	x5, x2, 4
	sub	x5, x6, x5
	sub	w4, w3, #1
	cmp	x5, 8
	ccmp	w4, 5, 0, hi
	bls	.L528
	lsr	w5, w3, 2
	mov	x4, 0
	lsl	x5, x5, 4
	.p2align 3,,7
.L524:
	ldr	q0, [x2, x4]
	str	q0, [x6, x4]
	add	x4, x4, 16
	cmp	x4, x5
	bne	.L524
	and	w4, w3, -4
	tst	x3, 3
	beq	.L526
	uxtw	x5, w4
	add	w7, w1, w4
	add	w6, w4, 1
	lsl	x8, x5, 2
	ldr	w5, [x2, x5, lsl 2]
	str	w5, [x0, w7, sxtw 2]
	cmp	w3, w6
	ble	.L526
	add	x2, x2, x8
	add	w6, w1, w6
	add	w4, w4, 2
	ldr	w5, [x2, 4]
	str	w5, [x0, w6, sxtw 2]
	cmp	w3, w4
	ble	.L526
	add	w1, w1, w4
	ldr	w2, [x2, 8]
	str	w2, [x0, w1, sxtw 2]
.L526:
	mov	w0, w3
.L521:
	ret
	.p2align 2,,3
.L528:
	mov	x0, 0
	.p2align 3,,7
.L523:
	ldr	w1, [x2, x0, lsl 2]
	str	w1, [x6, x0, lsl 2]
	add	x0, x0, 1
	cmp	w3, w0
	bgt	.L523
	mov	w0, w3
	b	.L521
	.p2align 2,,3
.L527:
	mov	w0, 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z7memmovePiiS_i, .-_Z7memmovePiiS_i
	.align	2
	.p2align 4,,11
	.global	_Z3fftPiiii
	.type	_Z3fftPiiii, %function
_Z3fftPiiii:
.LFB3:
	.cfi_startproc
	cmp	w2, 1
	beq	.L532
	b	_Z3fftPiiii.part.0
	.p2align 2,,3
.L532:
	mov	w0, w2
	ret
	.cfi_endproc
.LFE3:
	.size	_Z3fftPiiii, .-_Z3fftPiiii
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
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	adrp	x20, a
	add	x0, x20, :lo12:a
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	adrp	x22, b
	adrp	x21, .LANCHOR0
	str	x23, [sp, 48]
	.cfi_offset 23, -16
	bl	getarray
	mov	w19, w0
	add	x0, x22, :lo12:b
	bl	getarray
	mov	w23, w0
	add	w19, w19, w23
	bl	starttime
	mov	w10, 1
	sub	w19, w19, #1
	str	w10, [x21, #:lo12:.LANCHOR0]
	cmp	w19, w10
	ble	.L534
	.p2align 3,,7
.L535:
	lsl	w10, w10, 1
	cmp	w10, w19
	blt	.L535
	mov	w1, 998244352
	str	w10, [x21, #:lo12:.LANCHOR0]
	mov	w3, 1
	udiv	w1, w1, w10
	cbz	w1, .L605
	mov	w0, 5
	bl	_Z5powerii.part.0
	mov	w3, w0
.L605:
	mov	w2, w10
	add	x0, x20, :lo12:a
	mov	w1, 0
	bl	_Z3fftPiiii.part.0
.L609:
	ldr	w10, [x21, #:lo12:.LANCHOR0]
	mov	w1, 998244352
	mov	w3, 1
	sdiv	w1, w1, w10
	cbz	w1, .L537
	mov	w0, 5
	bl	_Z5powerii.part.0
	mov	w3, w0
.L537:
	cmp	w10, 1
	beq	.L538
	mov	w2, w10
	add	x0, x22, :lo12:b
	mov	w1, 0
	bl	_Z3fftPiiii.part.0
	ldr	w10, [x21, #:lo12:.LANCHOR0]
	cmp	w10, 0
	ble	.L539
.L538:
	mov	w14, 51217
	mov	w13, 1
	add	x22, x22, :lo12:b
	add	x9, x20, :lo12:a
	mov	x5, 0
	movk	w14, 0x1135, lsl 16
	movk	w13, 0x3b80, lsl 16
	mov	w15, 2
	.p2align 3,,7
.L549:
	ldr	w4, [x22, x5, lsl 2]
	lsl	x11, x5, 2
	ldr	w7, [x9, x5, lsl 2]
	cbz	w4, .L540
	cmp	w4, 1
	beq	.L757
	add	w6, w4, w4, lsr 31
	asr	w6, w6, 1
	cbz	w6, .L542
	cmp	w6, 1
	beq	.L760
	add	w8, w6, w6, lsr 31
	asr	w8, w8, 1
	cbz	w8, .L544
	cmp	w8, 1
	beq	.L761
	sdiv	w1, w8, w15
	cbz	w1, .L546
	cmp	w1, 1
	beq	.L762
	mov	w0, w7
	bl	_Z8multiplyii.part.0
	mov	w1, w0
.L546:
	lsl	w1, w1, 1
	cmp	w8, 0
	and	w0, w8, 1
	csneg	w0, w0, w0, ge
	sdiv	w8, w1, w13
	msub	w8, w8, w13, w1
	cmp	w0, 1
	beq	.L763
.L544:
	lsl	w8, w8, 1
	cmp	w6, 0
	and	w6, w6, 1
	csneg	w6, w6, w6, ge
	smull	x0, w8, w14
	asr	x0, x0, 58
	sub	w0, w0, w8, asr 31
	msub	w0, w0, w13, w8
	cmp	w6, 1
	beq	.L548
.L756:
	lsl	w0, w0, 1
	smull	x6, w0, w14
	asr	x6, x6, 58
	sub	w6, w6, w0, asr 31
	msub	w6, w6, w13, w0
.L542:
	cmp	w4, 0
	and	w0, w4, 1
	csneg	w0, w0, w0, ge
	mov	w4, w6
	cmp	w0, 1
	beq	.L764
.L540:
	add	x5, x5, 1
	str	w4, [x9, x11]
	cmp	w10, w5
	bgt	.L549
.L539:
	mov	w1, -998244352
	mov	w0, 998244352
	mov	w3, 1
	sdiv	w1, w1, w10
	adds	w1, w1, w0
	beq	.L550
	mov	w0, 5
	bl	_Z5powerii.part.0
	mov	w3, w0
.L550:
	cmp	w10, 1
	beq	.L551
	mov	w2, w10
	add	x0, x20, :lo12:a
	mov	w1, 0
	bl	_Z3fftPiiii.part.0
	ldr	w12, [x21, #:lo12:.LANCHOR0]
	cmp	w12, 0
	ble	.L593
.L552:
	mov	w11, 1
	mov	w13, 51217
	asr	w18, w12, 1
	and	w15, w12, 1
	asr	w21, w12, 2
	ubfx	x22, x12, 1, 1
	add	x14, x20, :lo12:a
	mov	x10, 0
	movk	w11, 0x3b80, lsl 16
	movk	w13, 0x1135, lsl 16
	.p2align 3,,7
.L592:
	mov	w0, w12
	mov	w1, 62390271
	bl	_Z5powerii.part.0
	mov	w5, w0
	ldr	w6, [x14, x10, lsl 2]
	lsl	x8, x10, 2
	cbz	w0, .L765
	cmp	w0, 1
	beq	.L766
	mov	w1, 2
	sdiv	w1, w0, w1
	cbz	w1, .L558
	cmp	w1, 1
	beq	.L767
	bl	_Z8multiplyii.part.0
	mov	w1, w0
.L558:
	lsl	w1, w1, 1
	and	w0, w5, 1
	cmp	w5, 0
	csneg	w2, w0, w0, ge
	sdiv	w0, w1, w11
	msub	w0, w0, w11, w1
	cmp	w2, 1
	beq	.L768
	mov	w5, w0
.L560:
	cmp	w12, 1
	bne	.L555
	cbz	w5, .L554
	cmp	w5, 1
	beq	.L759
.L613:
	add	w4, w5, w5, lsr 31
	mov	w0, 0
	asr	w4, w4, 1
	cbz	w4, .L561
	cmp	w4, 1
	beq	.L621
	mov	w1, 2
	sdiv	w1, w4, w1
	cbz	w1, .L562
	cmp	w1, 1
	beq	.L622
	mov	w0, w5
	bl	_Z8multiplyii.part.0
	mov	w1, w0
.L562:
	lsl	w1, w1, 1
	cmp	w4, 0
	and	w4, w4, 1
	csneg	w4, w4, w4, ge
	sdiv	w0, w1, w11
	msub	w0, w0, w11, w1
	cmp	w4, 1
	bne	.L561
	add	w0, w0, w5
	sdiv	w1, w0, w11
	msub	w0, w1, w11, w0
	.p2align 3,,7
.L561:
	lsl	w0, w0, 1
	cmp	w5, 0
	and	w1, w5, 1
	csneg	w1, w1, w1, ge
	smull	x4, w0, w13
	asr	x4, x4, 58
	sub	w4, w4, w0, asr 31
	msub	w4, w4, w11, w0
	cmp	w1, 1
	bne	.L563
	add	w4, w4, w5
	sdiv	w0, w4, w11
	msub	w4, w0, w11, w4
.L563:
	cmp	w12, 1
	bne	.L602
	cbz	w4, .L554
	cmp	w4, 1
	beq	.L759
	mov	w5, w4
	b	.L611
	.p2align 2,,3
.L764:
	add	w7, w7, w6
.L757:
	smull	x4, w7, w14
	asr	x4, x4, 58
	sub	w4, w4, w7, asr 31
	msub	w4, w4, w13, w7
	b	.L540
	.p2align 2,,3
.L778:
	cmp	w5, 0
	and	w0, w5, 1
	csneg	w0, w0, w0, ge
	cmp	w0, 1
	beq	.L572
	cmp	w12, 1
	bne	.L573
.L554:
	add	x0, x20, :lo12:a
	str	wzr, [x0, x8]
.L593:
	bl	stoptime
	add	x1, x20, :lo12:a
	mov	w0, w19
	bl	putarray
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
.L760:
	.cfi_restore_state
	smull	x0, w7, w14
	asr	x0, x0, 58
	sub	w0, w0, w7, asr 31
	msub	w0, w0, w13, w7
	b	.L756
.L548:
	add	w0, w7, w0
	sdiv	w1, w0, w13
	msub	w0, w1, w13, w0
	lsl	w0, w0, 1
	sdiv	w6, w0, w13
	msub	w6, w6, w13, w0
	b	.L542
.L763:
	add	w8, w7, w8
	sdiv	w0, w8, w13
	msub	w8, w0, w13, w8
	b	.L544
.L761:
	sdiv	w8, w7, w13
	msub	w8, w8, w13, w7
	b	.L544
.L765:
	cmp	w12, 1
	beq	.L554
.L555:
	mov	w0, w5
	mov	w1, w12
	bl	_Z8multiplyii.part.0
	mov	w4, w0
	cbz	w0, .L602
	mov	w5, w4
	cmp	w4, 1
	bne	.L613
.L602:
	cmp	w18, 1
	beq	.L769
	mov	w1, w18
	mov	w0, w4
	bl	_Z8multiplyii.part.0
.L599:
	lsl	w0, w0, 1
	sdiv	w5, w0, w11
	msub	w5, w5, w11, w0
	cbnz	w15, .L770
	cbz	w5, .L771
.L753:
	cmp	w5, 1
	beq	.L772
.L611:
	add	w4, w5, w5, lsr 31
	mov	w0, 0
	asr	w4, w4, 1
	cbz	w4, .L565
	mov	w0, w5
	cmp	w4, 1
	beq	.L565
	add	w1, w4, w4, lsr 31
	asr	w1, w1, 1
	cbz	w1, .L566
	cmp	w1, 1
	beq	.L625
	bl	_Z8multiplyii.part.0
	mov	w1, w0
.L566:
	lsl	w1, w1, 1
	cmp	w4, 0
	and	w4, w4, 1
	csneg	w4, w4, w4, ge
	smull	x0, w1, w13
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w11, w1
	cmp	w4, 1
	bne	.L565
	add	w0, w5, w0
	sdiv	w1, w0, w11
	msub	w0, w1, w11, w0
	.p2align 3,,7
.L565:
	lsl	w0, w0, 1
	cmp	w5, 0
	and	w1, w5, 1
	csneg	w1, w1, w1, ge
	smull	x4, w0, w13
	asr	x4, x4, 58
	sub	w4, w4, w0, asr 31
	msub	w4, w4, w11, w0
	cmp	w1, 1
	bne	.L567
	add	w4, w5, w4
	sdiv	w0, w4, w11
	msub	w4, w0, w11, w4
.L567:
	cmp	w12, 1
	beq	.L773
.L598:
	cmp	w18, 1
	beq	.L774
	cmp	w21, 1
	beq	.L626
	mov	w1, w21
	mov	w0, w4
	bl	_Z8multiplyii.part.0
.L568:
	lsl	w1, w0, 1
	sdiv	w0, w1, w11
	msub	w0, w0, w11, w1
	cbz	w22, .L569
	add	w0, w0, w4
	sdiv	w1, w0, w11
	msub	w0, w1, w11, w0
.L569:
	lsl	w0, w0, 1
	smull	x5, w0, w13
	asr	x5, x5, 58
	sub	w5, w5, w0, asr 31
	msub	w5, w5, w11, w0
	cbnz	w15, .L775
	cbz	w5, .L776
.L752:
	cmp	w5, 1
	beq	.L777
.L595:
	add	w4, w5, w5, lsr 31
	asr	w4, w4, 1
	cbz	w4, .L778
	cmp	w4, 1
	beq	.L779
	add	w7, w4, w4, lsr 31
	mov	w1, 0
	asr	w7, w7, 1
	cbz	w7, .L576
	mov	w1, w5
	cmp	w7, 1
	beq	.L576
	mov	w1, 2
	sdiv	w1, w7, w1
	cbz	w1, .L577
	cmp	w1, 1
	beq	.L629
	mov	w0, w5
	bl	_Z8multiplyii.part.0
	mov	w1, w0
.L577:
	lsl	w0, w1, 1
	cmp	w7, 0
	and	w7, w7, 1
	csneg	w7, w7, w7, ge
	sdiv	w1, w0, w11
	msub	w1, w1, w11, w0
	cmp	w7, 1
	bne	.L576
	add	w1, w1, w5
	sdiv	w0, w1, w11
	msub	w1, w0, w11, w1
	.p2align 3,,7
.L576:
	lsl	w1, w1, 1
	cmp	w4, 0
	and	w4, w4, 1
	csneg	w4, w4, w4, ge
	smull	x0, w1, w13
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w11, w1
	cmp	w4, 1
	beq	.L578
	lsl	w0, w0, 1
	smull	x4, w0, w13
	asr	x4, x4, 58
	sub	w4, w4, w0, asr 31
	msub	w4, w4, w11, w0
.L575:
	cmp	w5, 0
	and	w0, w5, 1
	csneg	w0, w0, w0, ge
	cmp	w0, 1
	beq	.L572
.L579:
	mov	w5, w4
	cmp	w12, 1
	beq	.L582
.L573:
	mov	w0, w4
	cmp	w18, 1
	beq	.L581
	mov	w0, w4
	cmp	w21, 1
	beq	.L580
	mov	w1, w21
	bl	_Z8multiplyii.part.0
.L580:
	lsl	w1, w0, 1
	smull	x0, w1, w13
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w11, w1
	cbz	w22, .L581
	add	w0, w0, w4
	sdiv	w1, w0, w11
	msub	w0, w1, w11, w0
.L581:
	lsl	w0, w0, 1
	smull	x5, w0, w13
	asr	x5, x5, 58
	sub	w5, w5, w0, asr 31
	msub	w5, w5, w11, w0
	cbnz	w15, .L780
.L582:
	cbz	w5, .L631
.L781:
	cmp	w5, 1
	bne	.L584
.L759:
	smull	x4, w6, w13
	asr	x4, x4, 58
	sub	w4, w4, w6, asr 31
	msub	w4, w4, w11, w6
.L583:
	add	x10, x10, 1
	str	w4, [x14, x8]
	cmp	w12, w10
	bgt	.L592
	b	.L593
.L551:
	ldr	w12, [x21, #:lo12:.LANCHOR0]
	b	.L552
.L780:
	add	w4, w5, w4
	sdiv	w5, w4, w11
	msub	w5, w5, w11, w4
	cbnz	w5, .L781
.L631:
	mov	w4, 0
	b	.L583
.L775:
	add	w4, w5, w4
	sdiv	w5, w4, w11
	msub	w5, w5, w11, w4
	cbnz	w5, .L752
.L776:
	mov	w4, 0
	b	.L573
.L770:
	add	w4, w5, w4
	sdiv	w5, w4, w11
	msub	w5, w5, w11, w4
	cbnz	w5, .L753
.L771:
	mov	w4, 0
	b	.L598
.L769:
	mov	w0, w4
	b	.L599
.L767:
	sdiv	w1, w0, w11
	msub	w1, w1, w11, w0
	b	.L558
	.p2align 2,,3
.L584:
	add	w4, w5, w5, lsr 31
	asr	w4, w4, 1
	cbz	w4, .L585
	cmp	w4, 1
	beq	.L782
	add	w7, w4, w4, lsr 31
	asr	w7, w7, 1
	cbz	w7, .L587
	cmp	w7, 1
	beq	.L783
	mov	w1, 2
	sdiv	w1, w7, w1
	cbz	w1, .L589
	cmp	w1, 1
	beq	.L784
	mov	w0, w6
	bl	_Z8multiplyii.part.0
	mov	w1, w0
.L589:
	lsl	w1, w1, 1
	cmp	w7, 0
	and	w0, w7, 1
	csneg	w0, w0, w0, ge
	sdiv	w7, w1, w11
	msub	w7, w7, w11, w1
	cmp	w0, 1
	bne	.L587
	add	w7, w6, w7
	sdiv	w0, w7, w11
	msub	w7, w0, w11, w7
	.p2align 3,,7
.L587:
	lsl	w7, w7, 1
	cmp	w4, 0
	and	w4, w4, 1
	csneg	w4, w4, w4, ge
	smull	x0, w7, w13
	asr	x0, x0, 58
	sub	w0, w0, w7, asr 31
	msub	w0, w0, w11, w7
	cmp	w4, 1
	beq	.L591
.L758:
	lsl	w0, w0, 1
	smull	x4, w0, w13
	asr	x4, x4, 58
	sub	w4, w4, w0, asr 31
	msub	w4, w4, w11, w0
.L585:
	cmp	w5, 0
	and	w5, w5, 1
	csneg	w5, w5, w5, ge
	cmp	w5, 1
	bne	.L583
	add	w6, w6, w4
	b	.L759
	.p2align 2,,3
.L572:
	add	w5, w4, w5
	smull	x4, w5, w13
	asr	x4, x4, 58
	sub	w4, w4, w5, asr 31
	msub	w4, w4, w11, w5
	b	.L579
	.p2align 2,,3
.L777:
	mov	w4, w5
	b	.L573
	.p2align 2,,3
.L779:
	lsl	w0, w5, 1
	smull	x4, w0, w13
	asr	x4, x4, 58
	sub	w4, w4, w0, asr 31
	msub	w4, w4, w11, w0
	b	.L575
	.p2align 2,,3
.L782:
	smull	x0, w6, w13
	asr	x0, x0, 58
	sub	w0, w0, w6, asr 31
	msub	w0, w0, w11, w6
	b	.L758
.L591:
	add	w0, w6, w0
	sdiv	w1, w0, w11
	msub	w0, w1, w11, w0
	lsl	w0, w0, 1
	sdiv	w4, w0, w11
	msub	w4, w4, w11, w0
	b	.L585
.L578:
	add	w0, w0, w5
	sdiv	w1, w0, w11
	msub	w0, w1, w11, w0
	lsl	w0, w0, 1
	sdiv	w4, w0, w11
	msub	w4, w4, w11, w0
	b	.L575
.L773:
	cbz	w4, .L554
	cmp	w4, 1
	beq	.L759
	mov	w5, w4
	b	.L595
.L783:
	sdiv	w7, w6, w11
	msub	w7, w7, w11, w6
	b	.L587
.L772:
	mov	w4, w5
	b	.L598
.L774:
	mov	w0, w4
	b	.L569
.L621:
	mov	w0, w5
	b	.L561
.L625:
	mov	w1, w5
	b	.L566
.L762:
	sdiv	w1, w7, w13
	msub	w1, w1, w13, w7
	b	.L546
.L784:
	sdiv	w1, w6, w11
	msub	w1, w1, w11, w6
	b	.L589
.L629:
	mov	w1, w5
	b	.L577
.L768:
	add	w0, w5, w0
	sdiv	w5, w0, w11
	msub	w5, w5, w11, w0
	b	.L560
.L626:
	mov	w0, w4
	b	.L568
.L534:
	mov	w1, 998244352
	mov	w0, 5
	bl	_Z5powerii.part.0
	b	.L609
.L622:
	mov	w1, w5
	b	.L562
.L766:
	cmp	w12, 1
	bne	.L555
	b	.L759
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.global	c
	.global	b
	.global	a
	.global	temp
	.global	d
	.bss
	.align	4
	.set	.LANCHOR0,. + 0
	.type	d, %object
	.size	d, 4
d:
	.zero	4
	.zero	12
	.type	c, %object
	.size	c, 8388608
c:
	.zero	8388608
	.type	b, %object
	.size	b, 8388608
b:
	.zero	8388608
	.type	a, %object
	.size	a, 8388608
a:
	.zero	8388608
	.type	temp, %object
	.size	temp, 8388608
temp:
	.zero	8388608
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
