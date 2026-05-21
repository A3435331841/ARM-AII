	.arch armv8-a
	.file	"fft1.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z8multiplyii
	.type	_Z8multiplyii, %function
_Z8multiplyii:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	mov	w19, 0
	cbz	w1, .L1
	stp	x21, x22, [sp, 32]
	.cfi_offset 22, -8
	.cfi_offset 21, -16
	mov	w22, w1
	mov	w21, w0
	cmp	w1, 1
	beq	.L21
	add	w19, w1, w1, lsr 31
	asr	w19, w19, 1
	cbz	w19, .L4
	cmp	w19, 1
	beq	.L22
	add	w20, w19, w19, lsr 31
	asr	w20, w20, 1
	cbz	w20, .L6
	cmp	w20, 1
	beq	.L23
	add	w1, w20, w20, lsr 31
	asr	w1, w1, 1
	bl	_Z8multiplyii
	mov	w2, 51217
	lsl	w0, w0, 1
	movk	w2, 0x1135, lsl 16
	mov	w3, 1
	cmp	w20, 0
	movk	w3, 0x3b80, lsl 16
	smull	x1, w0, w2
	and	w20, w20, 1
	csneg	w20, w20, w20, ge
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w3, w0
	cmp	w20, 1
	beq	.L8
	lsl	w1, w1, 1
	smull	x2, w1, w2
	asr	x2, x2, 58
	sub	w20, w2, w1, asr 31
	msub	w20, w20, w3, w1
.L6:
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
.L4:
	cmp	w22, 0
	and	w1, w22, 1
	csneg	w1, w1, w1, ge
	cmp	w1, 1
	beq	.L24
.L18:
	ldp	x21, x22, [sp, 32]
	.cfi_restore 22
	.cfi_restore 21
.L1:
	mov	w0, w19
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L21:
	.cfi_def_cfa_offset 48
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	.cfi_offset 21, -16
	.cfi_offset 22, -8
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	w19, 51217
	mov	w0, 1
	movk	w19, 0x1135, lsl 16
	movk	w0, 0x3b80, lsl 16
	smull	x19, w21, w19
	asr	x19, x19, 58
	sub	w19, w19, w21, asr 31
	msub	w19, w19, w0, w21
	ldp	x21, x22, [sp, 32]
	.cfi_remember_state
	.cfi_restore 22
	.cfi_restore 21
	mov	w0, w19
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L22:
	.cfi_restore_state
	mov	w1, 51217
	mov	w2, 1
	movk	w1, 0x1135, lsl 16
	movk	w2, 0x3b80, lsl 16
	smull	x0, w0, w1
	asr	x0, x0, 58
	sub	w0, w0, w21, asr 31
	msub	w0, w0, w2, w21
.L19:
	lsl	w0, w0, 1
	cmp	w22, 0
	smull	x19, w0, w1
	and	w1, w22, 1
	csneg	w1, w1, w1, ge
	asr	x19, x19, 58
	sub	w19, w19, w0, asr 31
	msub	w19, w19, w2, w0
	cmp	w1, 1
	bne	.L18
.L24:
	add	w0, w21, w19
	mov	w19, 51217
	movk	w19, 0x1135, lsl 16
	mov	w1, 1
	movk	w1, 0x3b80, lsl 16
	smull	x19, w0, w19
	ldp	x21, x22, [sp, 32]
	.cfi_remember_state
	.cfi_restore 22
	.cfi_restore 21
	asr	x19, x19, 58
	sub	w19, w19, w0, asr 31
	msub	w19, w19, w1, w0
	mov	w0, w19
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L9:
	.cfi_restore_state
	add	w20, w21, w20
	mov	w1, 51217
	movk	w1, 0x1135, lsl 16
	mov	w2, 1
	movk	w2, 0x3b80, lsl 16
	smull	x0, w20, w1
	asr	x0, x0, 58
	sub	w0, w0, w20, asr 31
	msub	w0, w0, w2, w20
	b	.L19
	.p2align 2,,3
.L23:
	mov	w2, 51217
	mov	w1, 1
	movk	w2, 0x1135, lsl 16
	movk	w1, 0x3b80, lsl 16
	smull	x0, w0, w2
	asr	x0, x0, 58
	sub	w0, w0, w21, asr 31
	msub	w0, w0, w1, w21
	lsl	w0, w0, 1
	smull	x20, w0, w2
	asr	x20, x20, 58
	sub	w20, w20, w0, asr 31
	msub	w20, w20, w1, w0
	b	.L6
	.p2align 2,,3
.L8:
	add	w1, w21, w1
	smull	x0, w1, w2
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w1, w0, w3, w1
	lsl	w1, w1, 1
	smull	x0, w1, w2
	asr	x0, x0, 58
	sub	w20, w0, w1, asr 31
	msub	w20, w20, w3, w1
	b	.L6
	.cfi_endproc
.LFE0:
	.size	_Z8multiplyii, .-_Z8multiplyii
	.align	2
	.p2align 4,,11
	.type	_Z5powerii.part.0, %function
_Z5powerii.part.0:
.LFB6:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	w6, 1
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -16
	.cfi_offset 20, -8
	mov	w19, w1
	add	w1, w1, w1, lsr 31
	mov	w20, w0
	asr	w1, w1, 1
	cbnz	w1, .L62
.L26:
	cmp	w19, 0
	and	w19, w19, 1
	csneg	w19, w19, w19, ge
	cmp	w19, 1
	beq	.L63
.L25:
	mov	w0, w6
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
.L62:
	.cfi_restore_state
	bl	_Z5powerii.part.0
	mov	w6, w0
	cbz	w0, .L26
	cmp	w0, 1
	beq	.L26
	add	w4, w0, w0, lsr 31
	asr	w4, w4, 1
	cbz	w4, .L27
	cmp	w4, 1
	beq	.L64
	add	w5, w4, w4, lsr 31
	asr	w5, w5, 1
	cbz	w5, .L29
	cmp	w5, 1
	beq	.L65
	add	w1, w5, w5, lsr 31
	asr	w1, w1, 1
	bl	_Z8multiplyii
	mov	w2, 51217
	lsl	w0, w0, 1
	movk	w2, 0x1135, lsl 16
	mov	w3, 1
	cmp	w5, 0
	movk	w3, 0x3b80, lsl 16
	smull	x1, w0, w2
	and	w5, w5, 1
	csneg	w5, w5, w5, ge
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w3, w0
	cmp	w5, 1
	beq	.L31
	lsl	w1, w1, 1
	smull	x2, w1, w2
	asr	x2, x2, 58
	sub	w5, w2, w1, asr 31
	msub	w5, w5, w3, w1
.L29:
	cmp	w4, 0
	and	w4, w4, 1
	csneg	w4, w4, w4, ge
	cmp	w4, 1
	beq	.L32
	lsl	w5, w5, 1
	mov	w4, 51217
	movk	w4, 0x1135, lsl 16
	mov	w0, 1
	movk	w0, 0x3b80, lsl 16
	smull	x4, w5, w4
	asr	x4, x4, 58
	sub	w4, w4, w5, asr 31
	msub	w4, w4, w0, w5
.L27:
	cmp	w6, 0
	and	w2, w6, 1
	csneg	w2, w2, w2, ge
	cmp	w2, 1
	beq	.L66
.L38:
	cmp	w19, 0
	and	w19, w19, 1
	csneg	w19, w19, w19, ge
	mov	w6, w4
	cmp	w19, 1
	bne	.L25
.L63:
	cbz	w20, .L39
	cmp	w20, 1
	beq	.L25
	add	w4, w20, w20, lsr 31
	asr	w4, w4, 1
	cbz	w4, .L34
	cmp	w4, 1
	beq	.L67
	add	w1, w4, w4, lsr 31
	mov	w0, w6
	asr	w1, w1, 1
	bl	_Z8multiplyii
	mov	w2, 51217
	lsl	w0, w0, 1
	movk	w2, 0x1135, lsl 16
	mov	w3, 1
	cmp	w4, 0
	movk	w3, 0x3b80, lsl 16
	smull	x1, w0, w2
	and	w4, w4, 1
	csneg	w4, w4, w4, ge
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w3, w0
	cmp	w4, 1
	beq	.L36
	lsl	w1, w1, 1
	smull	x2, w1, w2
	asr	x2, x2, 58
	sub	w4, w2, w1, asr 31
	msub	w4, w4, w3, w1
.L34:
	cmp	w20, 0
	and	w1, w20, 1
	csneg	w1, w1, w1, ge
	cmp	w1, 1
	beq	.L68
	mov	w6, w4
	b	.L25
	.p2align 2,,3
.L64:
	mov	w1, 51217
	mov	w2, 1
	movk	w1, 0x1135, lsl 16
	movk	w2, 0x3b80, lsl 16
	smull	x0, w0, w1
	asr	x0, x0, 58
	sub	w0, w0, w6, asr 31
	msub	w0, w0, w2, w6
.L61:
	lsl	w0, w0, 1
	cmp	w6, 0
	smull	x4, w0, w1
	asr	x4, x4, 58
	sub	w4, w4, w0, asr 31
	msub	w4, w4, w2, w0
	and	w2, w6, 1
	csneg	w2, w2, w2, ge
	cmp	w2, 1
	bne	.L38
.L66:
	add	w4, w4, w6
	mov	w6, 51217
	movk	w6, 0x1135, lsl 16
	mov	w0, 1
	movk	w0, 0x3b80, lsl 16
	smull	x6, w4, w6
	asr	x6, x6, 58
	sub	w6, w6, w4, asr 31
	msub	w6, w6, w0, w4
	b	.L26
	.p2align 2,,3
.L39:
	mov	w6, 0
	mov	w0, w6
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
.L32:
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
	b	.L61
	.p2align 2,,3
.L36:
	add	w1, w6, w1
	smull	x0, w1, w2
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w1, w0, w3, w1
	lsl	w1, w1, 1
	smull	x0, w1, w2
	asr	x0, x0, 58
	sub	w4, w0, w1, asr 31
	msub	w4, w4, w3, w1
	b	.L34
	.p2align 2,,3
.L68:
	add	w4, w4, w6
	mov	w6, 51217
	movk	w6, 0x1135, lsl 16
	mov	w0, 1
	movk	w0, 0x3b80, lsl 16
	smull	x6, w4, w6
	asr	x6, x6, 58
	sub	w6, w6, w4, asr 31
	msub	w6, w6, w0, w4
	b	.L25
	.p2align 2,,3
.L65:
	mov	w1, 51217
	mov	w2, 1
	movk	w1, 0x1135, lsl 16
	movk	w2, 0x3b80, lsl 16
	smull	x0, w0, w1
	asr	x0, x0, 58
	sub	w0, w0, w6, asr 31
	msub	w0, w0, w2, w6
	lsl	w0, w0, 1
	smull	x5, w0, w1
	asr	x5, x5, 58
	sub	w5, w5, w0, asr 31
	msub	w5, w5, w2, w0
	b	.L29
	.p2align 2,,3
.L67:
	lsl	w0, w6, 1
	mov	w4, 51217
	movk	w4, 0x1135, lsl 16
	mov	w1, 1
	movk	w1, 0x3b80, lsl 16
	smull	x4, w0, w4
	asr	x4, x4, 58
	sub	w4, w4, w0, asr 31
	msub	w4, w4, w1, w0
	b	.L34
	.p2align 2,,3
.L31:
	add	w1, w6, w1
	smull	x0, w1, w2
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w1, w0, w3, w1
	lsl	w1, w1, 1
	smull	x0, w1, w2
	asr	x0, x0, 58
	sub	w5, w0, w1, asr 31
	msub	w5, w5, w3, w1
	b	.L29
	.cfi_endproc
.LFE6:
	.size	_Z5powerii.part.0, .-_Z5powerii.part.0
	.align	2
	.p2align 4,,11
	.type	_Z3fftPiiii.part.0, %function
_Z3fftPiiii.part.0:
.LFB7:
	.cfi_startproc
	stp	x29, x30, [sp, -112]!
	.cfi_def_cfa_offset 112
	.cfi_offset 29, -112
	.cfi_offset 30, -104
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -96
	.cfi_offset 20, -88
	mov	w19, w3
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -80
	.cfi_offset 22, -72
	mov	w21, w2
	stp	x23, x24, [sp, 48]
	.cfi_offset 23, -64
	.cfi_offset 24, -56
	mov	x24, x0
	mov	w23, w1
	stp	x25, x26, [sp, 64]
	cmp	w2, 0
	.cfi_offset 25, -48
	.cfi_offset 26, -40
	ble	.L77
	adrp	x2, temp
	asr	w5, w21, 1
	add	x0, x2, :lo12:temp
	add	x6, x24, w1, sxtw 2
	mov	x3, 0
	.p2align 3,,7
.L75:
	asr	w4, w3, 1
	tbz	x3, 0, .L153
	add	w4, w5, w4
.L153:
	ldr	w1, [x6, x3, lsl 2]
	add	x3, x3, 1
	str	w1, [x0, w4, sxtw 2]
	cmp	w21, w3
	bgt	.L75
	add	x2, x2, :lo12:temp
	mov	x3, 0
	.p2align 3,,7
.L76:
	ldr	w4, [x2, x3, lsl 2]
	str	w4, [x6, x3, lsl 2]
	add	x3, x3, 1
	cmp	w21, w3
	bgt	.L76
.L77:
	add	w20, w21, w21, lsr 31
	mov	w22, 0
	asr	w20, w20, 1
	cbz	w19, .L71
	mov	w22, 1
	cmp	w19, w22
	beq	.L71
	add	w22, w19, w19, lsr 31
	asr	w22, w22, 1
	cbz	w22, .L78
	cmp	w22, 1
	beq	.L155
	add	w1, w22, w22, lsr 31
	mov	w0, w19
	asr	w1, w1, 1
	bl	_Z8multiplyii
	mov	w1, 51217
	lsl	w2, w0, 1
	movk	w1, 0x1135, lsl 16
	mov	w3, 1
	cmp	w22, 0
	movk	w3, 0x3b80, lsl 16
	smull	x0, w2, w1
	and	w22, w22, 1
	csneg	w22, w22, w22, ge
	asr	x0, x0, 58
	sub	w0, w0, w2, asr 31
	msub	w0, w0, w3, w2
	cmp	w22, 1
	beq	.L80
	lsl	w0, w0, 1
	smull	x1, w0, w1
	asr	x1, x1, 58
	sub	w22, w1, w0, asr 31
	msub	w22, w22, w3, w0
.L78:
	cmp	w19, 0
	and	w0, w19, 1
	csneg	w0, w0, w0, ge
	cmp	w0, 1
	beq	.L156
.L71:
	add	w25, w23, w20
	cmp	w20, 1
	beq	.L83
	mov	w3, w22
	mov	w2, w20
	mov	w1, w23
	mov	x0, x24
	bl	_Z3fftPiiii.part.0
	mov	w3, w22
	mov	w2, w20
	mov	w1, w25
	mov	x0, x24
	bl	_Z3fftPiiii.part.0
	cmp	w21, 1
	ble	.L151
.L83:
	add	w11, w19, w19, lsr 31
	mov	w9, 1
	add	x5, x24, w23, sxtw 2
	and	w13, w19, 1
	asr	w12, w11, 1
	mov	w7, 51217
	add	w11, w12, w11, lsr 31
	and	w15, w12, w9
	mov	w6, 1
	sxtw	x10, w20
	asr	w14, w11, 1
	mov	w8, 0
	add	w11, w14, w11, lsr 31
	and	w21, w14, w9
	movk	w7, 0x1135, lsl 16
	movk	w6, 0x3b80, lsl 16
	asr	w18, w11, 1
	stp	x27, x28, [sp, 80]
	.cfi_offset 28, -24
	.cfi_offset 27, -32
	add	w11, w18, w11, lsr 31
	and	w23, w18, w9
	asr	w22, w11, 1
	cmp	w22, 0
	and	w24, w22, w9
	csneg	w24, w24, w24, ge
	cmp	w18, 0
	csneg	w23, w23, w23, ge
	cmp	w14, 0
	add	w11, w22, w11, lsr 31
	csneg	w21, w21, w21, ge
	cmp	w12, 0
	csneg	w15, w15, w15, ge
	cmp	w19, 0
	asr	w11, w11, 1
	csneg	w13, w13, w13, ge
	.p2align 3,,7
.L82:
	ldr	w26, [x5, x10, lsl 2]
	ldr	w25, [x5]
	mov	w0, w25
	cbz	w26, .L84
	cmp	w26, 1
	beq	.L157
	add	w4, w26, w26, lsr 31
	asr	w4, w4, 1
	cbz	w4, .L86
	cmp	w4, 1
	beq	.L158
	add	w27, w4, w4, lsr 31
	asr	w27, w27, 1
	cbz	w27, .L88
	cmp	w27, 1
	beq	.L159
	add	w28, w27, w27, lsr 31
	asr	w28, w28, 1
	cbz	w28, .L90
	cmp	w28, 1
	beq	.L160
	add	w2, w28, w28, lsr 31
	asr	w2, w2, 1
	cbz	w2, .L92
	cmp	w2, 1
	beq	.L161
	add	w1, w2, w2, lsr 31
	mov	w0, w9
	str	w2, [sp, 108]
	asr	w1, w1, 1
	bl	_Z8multiplyii
	lsl	w1, w0, 1
	ldr	w2, [sp, 108]
	cmp	w2, 0
	and	w2, w2, 1
	smull	x0, w1, w7
	csneg	w2, w2, w2, ge
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w6, w1
	cmp	w2, 1
	bne	.L154
	add	w0, w0, w9
	smull	x1, w0, w7
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w0, w1, w6, w0
.L154:
	lsl	w0, w0, 1
	smull	x2, w0, w7
	asr	x2, x2, 58
	sub	w2, w2, w0, asr 31
	msub	w2, w2, w6, w0
.L92:
	cmp	w28, 0
	and	w28, w28, 1
	csneg	w28, w28, w28, ge
	cmp	w28, 1
	beq	.L95
	lsl	w2, w2, 1
	smull	x28, w2, w7
	asr	x28, x28, 58
	sub	w28, w28, w2, asr 31
	msub	w28, w28, w6, w2
.L90:
	cmp	w27, 0
	and	w27, w27, 1
	csneg	w27, w27, w27, ge
	cmp	w27, 1
	beq	.L96
.L168:
	lsl	w28, w28, 1
	smull	x27, w28, w7
	asr	x27, x27, 58
	sub	w27, w27, w28, asr 31
	msub	w27, w27, w6, w28
.L88:
	cmp	w4, 0
	and	w4, w4, 1
	csneg	w4, w4, w4, ge
	cmp	w4, 1
	beq	.L97
	lsl	w27, w27, 1
	smull	x4, w27, w7
	asr	x4, x4, 58
	sub	w4, w4, w27, asr 31
	msub	w4, w4, w6, w27
.L86:
	cmp	w26, 0
	and	w26, w26, 1
	csneg	w26, w26, w26, ge
	cmp	w26, 1
	beq	.L98
	sub	w0, w25, w4
	add	w25, w25, w4
.L84:
	add	w0, w0, w6
	smull	x4, w25, w7
	smull	x1, w0, w7
	asr	x4, x4, 58
	sub	w4, w4, w25, asr 31
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w4, w4, w6, w25
	str	w4, [x5]
	msub	w1, w1, w6, w0
	str	w1, [x5, x10, lsl 2]
	cbz	w19, .L116
	cmp	w19, 1
	beq	.L99
	mov	w0, 0
	cbz	w12, .L100
	cmp	w12, 1
	beq	.L162
	mov	w0, 0
	cbz	w14, .L102
	cmp	w14, 1
	beq	.L163
	mov	w0, 0
	cbz	w18, .L104
	cmp	w18, 1
	beq	.L164
	mov	w0, 0
	cbz	w22, .L106
	cmp	w22, 1
	beq	.L165
	mov	w1, w11
	mov	w0, w9
	bl	_Z8multiplyii
	lsl	w1, w0, 1
	smull	x0, w1, w7
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w6, w1
	cmp	w24, 1
	beq	.L108
	lsl	w1, w0, 1
	smull	x0, w1, w7
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w6, w1
.L106:
	cmp	w23, 1
	beq	.L109
	lsl	w1, w0, 1
	smull	x0, w1, w7
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w6, w1
.L104:
	cmp	w21, 1
	beq	.L110
.L169:
	lsl	w1, w0, 1
	smull	x0, w1, w7
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w6, w1
.L102:
	cmp	w15, 1
	beq	.L111
	lsl	w1, w0, 1
	smull	x0, w1, w7
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w6, w1
.L100:
	cmp	w13, 1
	beq	.L166
	mov	w9, w0
.L99:
	add	w8, w8, 1
	add	x5, x5, 4
	cmp	w20, w8
	bgt	.L82
.L167:
	ldp	x27, x28, [sp, 80]
	.cfi_restore 28
	.cfi_restore 27
.L151:
	mov	w0, 0
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x25, x26, [sp, 64]
	ldp	x29, x30, [sp], 112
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
.L116:
	.cfi_def_cfa_offset 112
	.cfi_offset 19, -96
	.cfi_offset 20, -88
	.cfi_offset 21, -80
	.cfi_offset 22, -72
	.cfi_offset 23, -64
	.cfi_offset 24, -56
	.cfi_offset 25, -48
	.cfi_offset 26, -40
	.cfi_offset 27, -32
	.cfi_offset 28, -24
	.cfi_offset 29, -112
	.cfi_offset 30, -104
	add	w8, w8, 1
	add	x5, x5, 4
	mov	w9, 0
	cmp	w20, w8
	bgt	.L82
	b	.L167
	.p2align 2,,3
.L157:
	sub	w0, w25, w9
	add	w25, w25, w9
	b	.L84
	.p2align 2,,3
.L98:
	add	w4, w9, w4
	smull	x1, w4, w7
	asr	x1, x1, 58
	sub	w1, w1, w4, asr 31
	msub	w1, w1, w6, w4
	sub	w0, w25, w1
	add	w25, w25, w1
	b	.L84
	.p2align 2,,3
.L166:
	add	w0, w9, w0
	add	w8, w8, 1
	add	x5, x5, 4
	smull	x9, w0, w7
	asr	x9, x9, 58
	sub	w9, w9, w0, asr 31
	msub	w9, w9, w6, w0
	cmp	w20, w8
	bgt	.L82
	b	.L167
	.p2align 2,,3
.L162:
	lsl	w1, w9, 1
	smull	x0, w1, w7
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w6, w1
	b	.L100
	.p2align 2,,3
.L158:
	lsl	w0, w9, 1
	smull	x4, w0, w7
	asr	x4, x4, 58
	sub	w4, w4, w0, asr 31
	msub	w4, w4, w6, w0
	b	.L86
	.p2align 2,,3
.L97:
	add	w27, w9, w27
	smull	x0, w27, w7
	asr	x0, x0, 58
	sub	w0, w0, w27, asr 31
	msub	w0, w0, w6, w27
	lsl	w0, w0, 1
	smull	x4, w0, w7
	asr	x4, x4, 58
	sub	w4, w4, w0, asr 31
	msub	w4, w4, w6, w0
	b	.L86
	.p2align 2,,3
.L111:
	add	w0, w9, w0
	smull	x1, w0, w7
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w6, w0
	lsl	w1, w1, 1
	smull	x0, w1, w7
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w6, w1
	b	.L100
	.p2align 2,,3
.L96:
	add	w28, w28, w9
	smull	x0, w28, w7
	asr	x0, x0, 58
	sub	w0, w0, w28, asr 31
	msub	w0, w0, w6, w28
	lsl	w0, w0, 1
	smull	x27, w0, w7
	asr	x27, x27, 58
	sub	w27, w27, w0, asr 31
	msub	w27, w27, w6, w0
	b	.L88
	.p2align 2,,3
.L110:
	add	w0, w9, w0
	smull	x1, w0, w7
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w6, w0
	lsl	w1, w1, 1
	smull	x0, w1, w7
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w6, w1
	b	.L102
	.p2align 2,,3
.L163:
	lsl	w1, w9, 1
	smull	x0, w1, w7
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w6, w1
	b	.L102
	.p2align 2,,3
.L159:
	lsl	w0, w9, 1
	smull	x27, w0, w7
	asr	x27, x27, 58
	sub	w27, w27, w0, asr 31
	msub	w27, w27, w6, w0
	b	.L88
	.p2align 2,,3
.L156:
	.cfi_restore 27
	.cfi_restore 28
	add	w0, w19, w22
	mov	w22, 51217
	movk	w22, 0x1135, lsl 16
	mov	w1, 1
	movk	w1, 0x3b80, lsl 16
	smull	x22, w0, w22
	asr	x22, x22, 58
	sub	w22, w22, w0, asr 31
	msub	w22, w22, w1, w0
	b	.L71
	.p2align 2,,3
.L155:
	mov	w2, 51217
	mov	w1, 1
	movk	w2, 0x1135, lsl 16
	movk	w1, 0x3b80, lsl 16
	smull	x0, w19, w2
	asr	x0, x0, 58
	sub	w0, w0, w19, asr 31
	msub	w0, w0, w1, w19
	lsl	w0, w0, 1
	smull	x22, w0, w2
	asr	x22, x22, 58
	sub	w22, w22, w0, asr 31
	msub	w22, w22, w1, w0
	b	.L78
	.p2align 2,,3
.L109:
	.cfi_offset 27, -32
	.cfi_offset 28, -24
	add	w0, w9, w0
	smull	x1, w0, w7
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w6, w0
	lsl	w1, w1, 1
	smull	x0, w1, w7
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w6, w1
	b	.L104
	.p2align 2,,3
.L95:
	add	w2, w2, w9
	smull	x0, w2, w7
	asr	x0, x0, 58
	sub	w0, w0, w2, asr 31
	msub	w0, w0, w6, w2
	lsl	w0, w0, 1
	smull	x28, w0, w7
	asr	x28, x28, 58
	sub	w28, w28, w0, asr 31
	msub	w28, w28, w6, w0
	b	.L90
	.p2align 2,,3
.L160:
	lsl	w0, w9, 1
	cmp	w27, 0
	and	w27, w27, 1
	csneg	w27, w27, w27, ge
	smull	x28, w0, w7
	asr	x28, x28, 58
	sub	w28, w28, w0, asr 31
	msub	w28, w28, w6, w0
	cmp	w27, 1
	bne	.L168
	b	.L96
	.p2align 2,,3
.L164:
	lsl	w1, w9, 1
	smull	x0, w1, w7
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w6, w1
	cmp	w21, 1
	bne	.L169
	b	.L110
.L161:
	lsl	w0, w9, 1
	smull	x2, w0, w7
	asr	x2, x2, 58
	sub	w2, w2, w0, asr 31
	msub	w2, w2, w6, w0
	b	.L92
.L165:
	lsl	w1, w9, 1
	smull	x0, w1, w7
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w6, w1
	b	.L106
.L80:
	.cfi_restore 27
	.cfi_restore 28
	add	w0, w19, w0
	smull	x2, w0, w1
	asr	x2, x2, 58
	sub	w2, w2, w0, asr 31
	msub	w2, w2, w3, w0
	lsl	w2, w2, 1
	smull	x0, w2, w1
	asr	x0, x0, 58
	sub	w22, w0, w2, asr 31
	msub	w22, w22, w3, w2
	b	.L78
.L108:
	.cfi_offset 27, -32
	.cfi_offset 28, -24
	add	w0, w0, w9
	smull	x1, w0, w7
	asr	x1, x1, 58
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w6, w0
	lsl	w1, w1, 1
	smull	x0, w1, w7
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w6, w1
	b	.L106
	.cfi_endproc
.LFE7:
	.size	_Z3fftPiiii.part.0, .-_Z3fftPiiii.part.0
	.align	2
	.p2align 4,,11
	.global	_Z5powerii
	.type	_Z5powerii, %function
_Z5powerii:
.LFB1:
	.cfi_startproc
	cbnz	w1, .L172
	mov	w0, 1
	ret
	.p2align 2,,3
.L172:
	b	_Z5powerii.part.0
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
	ble	.L176
	add	x0, x0, w1, sxtw 2
	mov	x1, 0
	.p2align 3,,7
.L175:
	ldr	w4, [x2, x1, lsl 2]
	str	w4, [x0, x1, lsl 2]
	add	x1, x1, 1
	cmp	w3, w1
	bgt	.L175
	mov	w0, w3
	ret
	.p2align 2,,3
.L176:
	mov	w3, 0
	mov	w0, w3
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
	beq	.L179
	b	_Z3fftPiiii.part.0
	.p2align 2,,3
.L179:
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
	stp	x23, x24, [sp, 48]
	.cfi_offset 23, -16
	.cfi_offset 24, -8
	bl	getarray
	mov	w19, w0
	add	x0, x22, :lo12:b
	bl	getarray
	mov	w23, w0
	bl	starttime
	add	w19, w19, w23
	mov	w7, 1
	sub	w19, w19, #1
	str	w7, [x21, #:lo12:.LANCHOR0]
	cmp	w19, w7
	ble	.L181
	.p2align 3,,7
.L182:
	lsl	w7, w7, 1
	cmp	w7, w19
	blt	.L182
	mov	w1, 998244352
	str	w7, [x21, #:lo12:.LANCHOR0]
	mov	w3, 1
	udiv	w1, w1, w7
	cbz	w1, .L233
	mov	w0, 5
	bl	_Z5powerii.part.0
	mov	w3, w0
.L233:
	mov	w2, w7
	add	x0, x20, :lo12:a
	mov	w1, 0
	bl	_Z3fftPiiii.part.0
.L234:
	ldr	w10, [x21, #:lo12:.LANCHOR0]
	mov	w1, 998244352
	mov	w3, 1
	sdiv	w1, w1, w10
	cbz	w1, .L184
	mov	w0, 5
	bl	_Z5powerii.part.0
	mov	w3, w0
.L184:
	cmp	w10, 1
	beq	.L185
	mov	w2, w10
	add	x0, x22, :lo12:b
	mov	w1, 0
	bl	_Z3fftPiiii.part.0
	ldr	w10, [x21, #:lo12:.LANCHOR0]
	cmp	w10, 0
	ble	.L186
.L185:
	mov	w14, 51217
	mov	w12, 1
	add	x13, x22, :lo12:b
	add	x9, x20, :lo12:a
	mov	x5, 0
	movk	w14, 0x1135, lsl 16
	movk	w12, 0x3b80, lsl 16
	mov	w15, 2
	.p2align 3,,7
.L198:
	ldr	w4, [x13, x5, lsl 2]
	lsl	x11, x5, 2
	ldr	w7, [x9, x5, lsl 2]
	cbz	w4, .L187
	cmp	w4, 1
	beq	.L321
	add	w6, w4, w4, lsr 31
	asr	w6, w6, 1
	cbz	w6, .L189
	cmp	w6, 1
	beq	.L325
	add	w8, w6, w6, lsr 31
	asr	w8, w8, 1
	cbz	w8, .L191
	cmp	w8, 1
	beq	.L326
	sdiv	w18, w8, w15
	cbz	w18, .L193
	cmp	w18, 1
	beq	.L327
	sdiv	w22, w18, w15
	cbz	w22, .L195
	cmp	w22, 1
	beq	.L328
	sdiv	w1, w22, w15
	mov	w0, w7
	bl	_Z8multiplyii
	lsl	w0, w0, 1
	cmp	w22, 0
	and	w1, w22, 1
	csneg	w1, w1, w1, ge
	sdiv	w22, w0, w12
	msub	w22, w22, w12, w0
	cmp	w1, 1
	beq	.L329
.L195:
	lsl	w22, w22, 1
	cmp	w18, 0
	and	w0, w18, 1
	csneg	w0, w0, w0, ge
	sdiv	w1, w22, w12
	msub	w18, w1, w12, w22
	cmp	w0, 1
	beq	.L330
.L193:
	lsl	w18, w18, 1
	cmp	w8, 0
	and	w0, w8, 1
	csneg	w0, w0, w0, ge
	sdiv	w8, w18, w12
	msub	w8, w8, w12, w18
	cmp	w0, 1
	beq	.L331
.L191:
	lsl	w8, w8, 1
	cmp	w6, 0
	and	w6, w6, 1
	csneg	w6, w6, w6, ge
	smull	x0, w8, w14
	asr	x0, x0, 58
	sub	w0, w0, w8, asr 31
	msub	w0, w0, w12, w8
	cmp	w6, 1
	beq	.L197
.L320:
	lsl	w0, w0, 1
	smull	x6, w0, w14
	asr	x6, x6, 58
	sub	w6, w6, w0, asr 31
	msub	w6, w6, w12, w0
.L189:
	cmp	w4, 0
	and	w0, w4, 1
	csneg	w0, w0, w0, ge
	mov	w4, w6
	cmp	w0, 1
	beq	.L332
.L187:
	add	x5, x5, 1
	str	w4, [x9, x11]
	cmp	w10, w5
	bgt	.L198
.L186:
	mov	w1, -998244352
	mov	w0, 998244352
	mov	w3, 1
	sdiv	w1, w1, w10
	adds	w1, w1, w0
	beq	.L199
	mov	w0, 5
	bl	_Z5powerii.part.0
	mov	w3, w0
.L199:
	cmp	w10, 1
	beq	.L200
	mov	w2, w10
	add	x0, x20, :lo12:a
	mov	w1, 0
	bl	_Z3fftPiiii.part.0
	ldr	w9, [x21, #:lo12:.LANCHOR0]
	cmp	w9, 0
	ble	.L231
.L201:
	mov	w12, 51217
	mov	w8, 1
	asr	w13, w9, 1
	asr	w15, w9, 2
	asr	w21, w9, 3
	ubfx	x18, x9, 2, 1
	ubfx	x14, x9, 1, 1
	add	x11, x20, :lo12:a
	mov	x7, 0
	movk	w12, 0x1135, lsl 16
	movk	w8, 0x3b80, lsl 16
	.p2align 3,,7
.L230:
	mov	w0, w9
	mov	w1, 499122175
	lsl	x22, x7, 2
	bl	_Z5powerii.part.0
	ldr	w10, [x11, x7, lsl 2]
	mov	w5, w0
	cbz	w0, .L202
	cmp	w0, 1
	beq	.L203
	add	w4, w0, w0, lsr 31
	asr	w4, w4, 1
	cbz	w4, .L333
	cmp	w4, 1
	beq	.L334
	add	w6, w4, w4, lsr 31
	asr	w6, w6, 1
	cbz	w6, .L210
	cmp	w6, 1
	beq	.L335
	mov	w1, 2
	sdiv	w23, w6, w1
	cbz	w23, .L212
	cmp	w23, 1
	beq	.L336
	sdiv	w1, w23, w1
	bl	_Z8multiplyii
	lsl	w2, w0, 1
	cmp	w23, 0
	and	w1, w23, 1
	csneg	w1, w1, w1, ge
	sdiv	w0, w2, w8
	msub	w23, w0, w8, w2
	cmp	w1, 1
	beq	.L337
.L212:
	lsl	w23, w23, 1
	cmp	w6, 0
	and	w0, w6, 1
	csneg	w0, w0, w0, ge
	sdiv	w6, w23, w8
	msub	w6, w6, w8, w23
	cmp	w0, 1
	beq	.L338
.L210:
	lsl	w6, w6, 1
	cmp	w4, 0
	and	w4, w4, 1
	csneg	w4, w4, w4, ge
	smull	x0, w6, w12
	asr	x0, x0, 58
	sub	w0, w0, w6, asr 31
	msub	w0, w0, w8, w6
	cmp	w4, 1
	beq	.L214
.L322:
	lsl	w0, w0, 1
	smull	x4, w0, w12
	asr	x4, x4, 58
	sub	w4, w4, w0, asr 31
	msub	w4, w4, w8, w0
.L209:
	cmp	w5, 0
	and	w0, w5, 1
	csneg	w0, w0, w0, ge
	cmp	w0, 1
	beq	.L205
.L215:
	cmp	w9, 1
	beq	.L218
	mov	w5, w4
	b	.L207
	.p2align 2,,3
.L202:
	cmp	w9, 1
	beq	.L206
.L207:
	mov	w0, w5
	cmp	w13, 1
	beq	.L216
	cmp	w15, 1
	bne	.L339
	mov	w1, w5
.L217:
	lsl	w1, w1, 1
	sdiv	w0, w1, w8
	msub	w0, w0, w8, w1
	cbnz	w14, .L340
.L216:
	lsl	w0, w0, 1
	smull	x4, w0, w12
	asr	x4, x4, 58
	sub	w4, w4, w0, asr 31
	msub	w4, w4, w8, w0
	tbnz	x9, 0, .L341
.L218:
	cbz	w4, .L245
	cmp	w4, 1
	beq	.L324
	add	w5, w4, w4, lsr 31
	asr	w5, w5, 1
	cbz	w5, .L221
	cmp	w5, 1
	beq	.L342
	add	w1, w5, w5, lsr 31
	asr	w23, w1, 1
	cbz	w23, .L223
	cmp	w23, 1
	beq	.L343
	mov	w0, 2
	sdiv	w6, w23, w0
	cbz	w6, .L225
	cmp	w6, 1
	beq	.L344
	sdiv	w24, w6, w0
	cbz	w24, .L227
	cmp	w24, 1
	beq	.L345
	mov	w1, 2
	mov	w0, w10
	sdiv	w1, w24, w1
	bl	_Z8multiplyii
	lsl	w2, w0, 1
	cmp	w24, 0
	and	w1, w24, 1
	csneg	w1, w1, w1, ge
	sdiv	w0, w2, w8
	msub	w0, w0, w8, w2
	cmp	w1, 1
	beq	.L346
	mov	w24, w0
.L227:
	lsl	w0, w24, 1
	cmp	w6, 0
	and	w1, w6, 1
	csneg	w1, w1, w1, ge
	sdiv	w2, w0, w8
	msub	w6, w2, w8, w0
	cmp	w1, 1
	beq	.L347
.L225:
	lsl	w6, w6, 1
	cmp	w23, 0
	and	w0, w23, 1
	csneg	w0, w0, w0, ge
	sdiv	w1, w6, w8
	msub	w1, w1, w8, w6
	cmp	w0, 1
	beq	.L348
	mov	w23, w1
.L223:
	lsl	w1, w23, 1
	cmp	w5, 0
	and	w5, w5, 1
	csneg	w5, w5, w5, ge
	smull	x0, w1, w12
	asr	x0, x0, 58
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w8, w1
	cmp	w5, 1
	beq	.L229
.L323:
	lsl	w0, w0, 1
	smull	x5, w0, w12
	asr	x5, x5, 58
	sub	w5, w5, w0, asr 31
	msub	w5, w5, w8, w0
.L221:
	cmp	w4, 0
	and	w4, w4, 1
	csneg	w4, w4, w4, ge
	cmp	w4, 1
	beq	.L349
.L219:
	add	x7, x7, 1
	str	w5, [x11, x22]
	cmp	w9, w7
	bgt	.L230
	b	.L231
	.p2align 2,,3
.L349:
	add	w10, w10, w5
.L324:
	smull	x5, w10, w12
	asr	x5, x5, 58
	sub	w5, w5, w10, asr 31
	msub	w5, w5, w8, w10
	b	.L219
	.p2align 2,,3
.L332:
	add	w7, w7, w6
.L321:
	smull	x4, w7, w14
	asr	x4, x4, 58
	sub	w4, w4, w7, asr 31
	msub	w4, w4, w12, w7
	b	.L187
	.p2align 2,,3
.L203:
	cmp	w9, 1
	bne	.L207
	b	.L324
	.p2align 2,,3
.L205:
	add	w5, w4, w5
	smull	x4, w5, w12
	asr	x4, x4, 58
	sub	w4, w4, w5, asr 31
	msub	w4, w4, w8, w5
	b	.L215
	.p2align 2,,3
.L333:
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	cmp	w0, 1
	beq	.L205
	cmp	w9, 1
	beq	.L206
	mov	w5, 0
	b	.L207
	.p2align 2,,3
.L206:
	add	x0, x20, :lo12:a
	str	wzr, [x0, x7, lsl 2]
.L231:
	bl	stoptime
	add	x1, x20, :lo12:a
	mov	w0, w19
	bl	putarray
	mov	w0, 0
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x29, x30, [sp], 64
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
	.p2align 2,,3
.L325:
	.cfi_restore_state
	smull	x0, w7, w14
	asr	x0, x0, 58
	sub	w0, w0, w7, asr 31
	msub	w0, w0, w12, w7
	b	.L320
	.p2align 2,,3
.L342:
	smull	x0, w10, w12
	asr	x0, x0, 58
	sub	w0, w0, w10, asr 31
	msub	w0, w0, w8, w10
	b	.L323
	.p2align 2,,3
.L334:
	smull	x0, w0, w12
	asr	x0, x0, 58
	sub	w0, w0, w5, asr 31
	msub	w0, w0, w8, w5
	b	.L322
.L197:
	add	w0, w7, w0
	sdiv	w1, w0, w12
	msub	w0, w1, w12, w0
	lsl	w0, w0, 1
	sdiv	w6, w0, w12
	msub	w6, w6, w12, w0
	b	.L189
.L214:
	add	w0, w5, w0
	sdiv	w1, w0, w8
	msub	w0, w1, w8, w0
	lsl	w0, w0, 1
	sdiv	w4, w0, w8
	msub	w4, w4, w8, w0
	b	.L209
.L229:
	add	w0, w10, w0
	sdiv	w1, w0, w8
	msub	w0, w1, w8, w0
	lsl	w0, w0, 1
	sdiv	w5, w0, w8
	msub	w5, w5, w8, w0
	b	.L221
.L339:
	mov	w1, w21
	bl	_Z8multiplyii
	lsl	w0, w0, 1
	sdiv	w1, w0, w8
	msub	w1, w1, w8, w0
	cbz	w18, .L217
	add	w1, w5, w1
	sdiv	w0, w1, w8
	msub	w1, w0, w8, w1
	b	.L217
.L341:
	add	w5, w5, w4
	sdiv	w4, w5, w8
	msub	w4, w4, w8, w5
	b	.L218
.L338:
	add	w6, w5, w6
	sdiv	w0, w6, w8
	msub	w6, w0, w8, w6
	b	.L210
.L348:
	add	w1, w10, w1
	sdiv	w0, w1, w8
	msub	w23, w0, w8, w1
	b	.L223
.L331:
	add	w8, w7, w8
	sdiv	w0, w8, w12
	msub	w8, w0, w12, w8
	b	.L191
.L343:
	sdiv	w1, w10, w8
	msub	w23, w1, w8, w10
	b	.L223
.L335:
	sdiv	w6, w0, w8
	msub	w6, w6, w8, w0
	b	.L210
.L326:
	sdiv	w8, w7, w12
	msub	w8, w8, w12, w7
	b	.L191
.L200:
	ldr	w9, [x21, #:lo12:.LANCHOR0]
	b	.L201
.L340:
	add	w0, w5, w0
	sdiv	w1, w0, w8
	msub	w0, w1, w8, w0
	b	.L216
.L337:
	add	w23, w5, w23
	sdiv	w0, w23, w8
	msub	w23, w0, w8, w23
	b	.L212
.L347:
	add	w6, w10, w6
	sdiv	w0, w6, w8
	msub	w6, w0, w8, w6
	b	.L225
.L330:
	add	w18, w7, w18
	sdiv	w0, w18, w12
	msub	w18, w0, w12, w18
	b	.L193
.L336:
	sdiv	w23, w0, w8
	msub	w23, w23, w8, w0
	b	.L212
.L327:
	sdiv	w18, w7, w12
	msub	w18, w18, w12, w7
	b	.L193
.L344:
	sdiv	w6, w10, w8
	msub	w6, w6, w8, w10
	b	.L225
.L181:
	mov	w1, 998244352
	mov	w0, 5
	bl	_Z5powerii.part.0
	b	.L234
.L328:
	sdiv	w22, w7, w12
	msub	w22, w22, w12, w7
	b	.L195
.L345:
	sdiv	w0, w10, w8
	msub	w24, w0, w8, w10
	b	.L227
.L329:
	add	w22, w7, w22
	sdiv	w0, w22, w12
	msub	w22, w0, w12, w22
	b	.L195
.L346:
	add	w0, w10, w0
	sdiv	w1, w0, w8
	msub	w24, w1, w8, w0
	b	.L227
.L245:
	mov	w5, 0
	b	.L219
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.global	c
	.global	b
	.global	a
	.global	temp
	.global	d
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	d, %object
	.size	d, 4
d:
	.zero	4
	.zero	4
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
