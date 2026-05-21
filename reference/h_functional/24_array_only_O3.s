	.arch armv8-a
	.file	"24_array_only.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z8inc_implPii
	.type	_Z8inc_implPii, %function
_Z8inc_implPii:
.LFB0:
	.cfi_startproc
	ldr	w3, [x0]
	cbz	w1, .L6
	sub	w2, w1, #1
	mov	w5, w1
	cmp	w2, 7
	bls	.L3
	movi	v0.4s, 0x1
	lsr	w4, w1, 2
	mov	w2, 0
	.p2align 3,,7
.L4:
	shl	v0.4s, v0.4s, 1
	add	w2, w2, 1
	cmp	w4, w2
	bne	.L4
	movi	v1.4s, 0
	and	w4, w1, -4
	sub	w1, w1, w4
	ext	v2.16b, v0.16b, v1.16b, #8
	mul	v0.4s, v2.4s, v0.4s
	ext	v1.16b, v0.16b, v1.16b, #4
	mul	v1.4s, v1.4s, v0.4s
	fmov	w2, s1
	mul	w3, w3, w2
	cmp	w5, w4
	beq	.L6
	sub	w2, w1, #1
.L3:
	lsl	w4, w3, 1
	cbz	w2, .L7
	lsl	w2, w3, 2
	cmp	w1, 2
	beq	.L12
	lsl	w2, w3, 3
	cmp	w1, 3
	beq	.L12
	lsl	w2, w3, 4
	cmp	w1, 4
	beq	.L12
	lsl	w2, w3, 5
	cmp	w1, 5
	beq	.L12
	lsl	w2, w3, 6
	cmp	w1, 6
	beq	.L12
	cmp	w1, 7
	lsl	w1, w3, 7
	lsl	w3, w3, 8
	csel	w3, w3, w1, ne
.L6:
	add	w3, w3, 1
	str	w3, [x0]
	ret
	.p2align 2,,3
.L12:
	mov	w3, w2
	add	w3, w3, 1
	str	w3, [x0]
	ret
.L7:
	mov	w3, w4
	b	.L6
	.cfi_endproc
.LFE0:
	.size	_Z8inc_implPii, .-_Z8inc_implPii
	.align	2
	.p2align 4,,11
	.global	_Z3incPi
	.type	_Z3incPi, %function
_Z3incPi:
.LFB1:
	.cfi_startproc
	adrp	x1, .LANCHOR0
	ldr	w2, [x0]
	ldr	w3, [x1, #:lo12:.LANCHOR0]
	cbz	w3, .L22
	sub	w1, w3, #1
	mov	w5, w3
	cmp	w1, 7
	bls	.L19
	movi	v0.4s, 0x1
	lsr	w4, w3, 2
	mov	w1, 0
	.p2align 3,,7
.L20:
	shl	v0.4s, v0.4s, 1
	add	w1, w1, 1
	cmp	w4, w1
	bne	.L20
	movi	v1.4s, 0
	and	w4, w3, -4
	sub	w3, w3, w4
	ext	v2.16b, v0.16b, v1.16b, #8
	mul	v0.4s, v2.4s, v0.4s
	ext	v1.16b, v0.16b, v1.16b, #4
	mul	v1.4s, v1.4s, v0.4s
	fmov	w1, s1
	mul	w2, w2, w1
	cmp	w5, w4
	beq	.L22
	sub	w1, w3, #1
.L19:
	lsl	w4, w2, 1
	cbz	w1, .L23
	lsl	w1, w2, 2
	cmp	w3, 2
	beq	.L28
	lsl	w1, w2, 3
	cmp	w3, 3
	beq	.L28
	lsl	w1, w2, 4
	cmp	w3, 4
	beq	.L28
	lsl	w1, w2, 5
	cmp	w3, 5
	beq	.L28
	lsl	w1, w2, 6
	cmp	w3, 6
	beq	.L28
	lsl	w1, w2, 7
	cmp	w3, 7
	lsl	w2, w2, 8
	csel	w2, w2, w1, ne
.L22:
	add	w2, w2, 1
	str	w2, [x0]
	ret
	.p2align 2,,3
.L28:
	mov	w2, w1
	add	w2, w2, 1
	str	w2, [x0]
	ret
.L23:
	mov	w2, w4
	b	.L22
	.cfi_endproc
.LFE1:
	.size	_Z3incPi, .-_Z3incPi
	.align	2
	.p2align 4,,11
	.global	_Z8add_implPiS_i
	.type	_Z8add_implPiS_i, %function
_Z8add_implPiS_i:
.LFB2:
	.cfi_startproc
	ldr	w4, [x0]
	cbz	w2, .L37
	sub	w3, w2, #1
	mov	w6, w2
	cmp	w3, 7
	bls	.L34
	movi	v0.4s, 0x1
	lsr	w5, w2, 2
	mov	w3, 0
	.p2align 3,,7
.L35:
	shl	v0.4s, v0.4s, 1
	add	w3, w3, 1
	cmp	w3, w5
	bne	.L35
	movi	v1.4s, 0
	and	w5, w2, -4
	sub	w2, w2, w5
	ext	v2.16b, v0.16b, v1.16b, #8
	mul	v0.4s, v2.4s, v0.4s
	ext	v1.16b, v0.16b, v1.16b, #4
	mul	v1.4s, v1.4s, v0.4s
	fmov	w3, s1
	mul	w4, w4, w3
	cmp	w6, w5
	beq	.L36
	sub	w3, w2, #1
.L34:
	lsl	w5, w4, 1
	cbz	w3, .L38
	lsl	w3, w4, 2
	cmp	w2, 2
	beq	.L43
	lsl	w3, w4, 3
	cmp	w2, 3
	beq	.L43
	lsl	w3, w4, 4
	cmp	w2, 4
	beq	.L43
	lsl	w3, w4, 5
	cmp	w2, 5
	beq	.L43
	lsl	w3, w4, 6
	cmp	w2, 6
	beq	.L43
	cmp	w2, 7
	lsl	w2, w4, 7
	lsl	w4, w4, 8
	csel	w4, w4, w2, ne
.L36:
	str	w4, [x0]
.L37:
	ldr	w1, [x1]
	add	w1, w1, w4
	str	w1, [x0]
	ret
	.p2align 2,,3
.L43:
	mov	w4, w3
	str	w4, [x0]
	b	.L37
.L38:
	mov	w4, w5
	str	w4, [x0]
	b	.L37
	.cfi_endproc
.LFE2:
	.size	_Z8add_implPiS_i, .-_Z8add_implPiS_i
	.align	2
	.p2align 4,,11
	.global	_Z3addPiS_
	.type	_Z3addPiS_, %function
_Z3addPiS_:
.LFB3:
	.cfi_startproc
	adrp	x2, .LANCHOR0
	ldr	w4, [x0]
	ldr	w3, [x2, #:lo12:.LANCHOR0]
	cbz	w3, .L52
	sub	w2, w3, #1
	mov	w6, w3
	cmp	w2, 7
	bls	.L49
	movi	v0.4s, 0x1
	lsr	w5, w3, 2
	mov	w2, 0
	.p2align 3,,7
.L50:
	shl	v0.4s, v0.4s, 1
	add	w2, w2, 1
	cmp	w2, w5
	bne	.L50
	movi	v1.4s, 0
	and	w5, w3, -4
	sub	w3, w3, w5
	ext	v2.16b, v0.16b, v1.16b, #8
	mul	v0.4s, v2.4s, v0.4s
	ext	v1.16b, v0.16b, v1.16b, #4
	mul	v1.4s, v1.4s, v0.4s
	fmov	w2, s1
	mul	w4, w4, w2
	cmp	w6, w5
	beq	.L51
	sub	w2, w3, #1
.L49:
	lsl	w5, w4, 1
	cbz	w2, .L53
	lsl	w2, w4, 2
	cmp	w3, 2
	beq	.L58
	lsl	w2, w4, 3
	cmp	w3, 3
	beq	.L58
	lsl	w2, w4, 4
	cmp	w3, 4
	beq	.L58
	lsl	w2, w4, 5
	cmp	w3, 5
	beq	.L58
	lsl	w2, w4, 6
	cmp	w3, 6
	beq	.L58
	lsl	w2, w4, 7
	cmp	w3, 7
	lsl	w4, w4, 8
	csel	w4, w4, w2, ne
.L51:
	str	w4, [x0]
.L52:
	ldr	w1, [x1]
	add	w1, w1, w4
	str	w1, [x0]
	ret
	.p2align 2,,3
.L58:
	mov	w4, w2
	str	w4, [x0]
	b	.L52
.L53:
	mov	w4, w5
	str	w4, [x0]
	b	.L52
	.cfi_endproc
.LFE3:
	.size	_Z3addPiS_, .-_Z3addPiS_
	.align	2
	.p2align 4,,11
	.global	_Z8sub_implPiS_i
	.type	_Z8sub_implPiS_i, %function
_Z8sub_implPiS_i:
.LFB4:
	.cfi_startproc
	ldr	w4, [x0]
	cbz	w2, .L67
	sub	w3, w2, #1
	mov	w6, w2
	cmp	w3, 7
	bls	.L64
	movi	v0.4s, 0x1
	lsr	w5, w2, 2
	mov	w3, 0
	.p2align 3,,7
.L65:
	shl	v0.4s, v0.4s, 1
	add	w3, w3, 1
	cmp	w3, w5
	bne	.L65
	movi	v1.4s, 0
	and	w5, w2, -4
	sub	w2, w2, w5
	ext	v2.16b, v0.16b, v1.16b, #8
	mul	v0.4s, v2.4s, v0.4s
	ext	v1.16b, v0.16b, v1.16b, #4
	mul	v1.4s, v1.4s, v0.4s
	fmov	w3, s1
	mul	w4, w4, w3
	cmp	w6, w5
	beq	.L66
	sub	w3, w2, #1
.L64:
	lsl	w5, w4, 1
	cbz	w3, .L68
	lsl	w3, w4, 2
	cmp	w2, 2
	beq	.L73
	lsl	w3, w4, 3
	cmp	w2, 3
	beq	.L73
	lsl	w3, w4, 4
	cmp	w2, 4
	beq	.L73
	lsl	w3, w4, 5
	cmp	w2, 5
	beq	.L73
	lsl	w3, w4, 6
	cmp	w2, 6
	beq	.L73
	cmp	w2, 7
	lsl	w2, w4, 7
	lsl	w4, w4, 8
	csel	w4, w4, w2, ne
.L66:
	str	w4, [x0]
.L67:
	ldr	w1, [x1]
	sub	w4, w4, w1
	str	w4, [x0]
	ret
	.p2align 2,,3
.L73:
	mov	w4, w3
	str	w4, [x0]
	b	.L67
.L68:
	mov	w4, w5
	str	w4, [x0]
	b	.L67
	.cfi_endproc
.LFE4:
	.size	_Z8sub_implPiS_i, .-_Z8sub_implPiS_i
	.align	2
	.p2align 4,,11
	.global	_Z3subPiS_
	.type	_Z3subPiS_, %function
_Z3subPiS_:
.LFB5:
	.cfi_startproc
	adrp	x2, .LANCHOR0
	ldr	w3, [x0]
	ldr	w4, [x2, #:lo12:.LANCHOR0]
	cbz	w4, .L82
	sub	w2, w4, #1
	mov	w6, w4
	cmp	w2, 7
	bls	.L79
	movi	v0.4s, 0x1
	lsr	w5, w4, 2
	mov	w2, 0
	.p2align 3,,7
.L80:
	shl	v0.4s, v0.4s, 1
	add	w2, w2, 1
	cmp	w2, w5
	bne	.L80
	movi	v1.4s, 0
	and	w5, w4, -4
	sub	w4, w4, w5
	ext	v2.16b, v0.16b, v1.16b, #8
	mul	v0.4s, v2.4s, v0.4s
	ext	v1.16b, v0.16b, v1.16b, #4
	mul	v1.4s, v1.4s, v0.4s
	fmov	w2, s1
	mul	w3, w3, w2
	cmp	w6, w5
	beq	.L81
	sub	w2, w4, #1
.L79:
	lsl	w5, w3, 1
	cbz	w2, .L83
	lsl	w2, w3, 2
	cmp	w4, 2
	beq	.L88
	lsl	w2, w3, 3
	cmp	w4, 3
	beq	.L88
	lsl	w2, w3, 4
	cmp	w4, 4
	beq	.L88
	lsl	w2, w3, 5
	cmp	w4, 5
	beq	.L88
	lsl	w2, w3, 6
	cmp	w4, 6
	beq	.L88
	lsl	w2, w3, 7
	cmp	w4, 7
	lsl	w3, w3, 8
	csel	w3, w3, w2, ne
.L81:
	str	w3, [x0]
.L82:
	ldr	w1, [x1]
	sub	w3, w3, w1
	str	w3, [x0]
	ret
	.p2align 2,,3
.L88:
	mov	w3, w2
	str	w3, [x0]
	b	.L82
.L83:
	mov	w3, w5
	str	w3, [x0]
	b	.L82
	.cfi_endproc
.LFE5:
	.size	_Z3subPiS_, .-_Z3subPiS_
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB6:
	.cfi_startproc
	sub	sp, sp, #80
	.cfi_def_cfa_offset 80
	adrp	x0, :got:__stack_chk_guard
	mov	x1, 4294967295
	stp	x29, x30, [sp, 16]
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	add	x29, sp, 16
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	stp	x19, x20, [sp, 32]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	adrp	x20, .LANCHOR0
	stp	x21, x22, [sp, 48]
	str	x23, [sp, 64]
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	.cfi_offset 23, -16
	ldr	x2, [x0]
	str	x2, [sp, 8]
	mov	x2, 0
	str	x1, [sp]
	bl	getint
	str	w0, [x20, #:lo12:.LANCHOR0]
	bl	getint
	mov	w21, w0
	mov	x0, sp
	bl	getarray
	movi	v1.4s, 0
	.p2align 3,,7
.L93:
	cbz	w21, .L139
	ldr	w19, [sp]
	cmp	w19, 4
	bgt	.L94
	mov	w23, w19
	add	x22, x20, :lo12:.LANCHOR0
	.p2align 3,,7
.L108:
	ldr	w0, [x22, 8]
	bl	putint
	mov	w0, w23
	bl	putint
	mov	w0, w21
	bl	putint
	ldr	w0, [sp]
	bl	putint
	movi	v1.4s, 0
	ldr	w2, [x22]
	cbz	w2, .L95
	sub	w5, w2, #1
	ldr	w7, [sp]
	cmp	w5, 7
	bls	.L96
	movi	v0.4s, 0x1
	lsr	w0, w2, 2
	mov	w1, 0
	.p2align 3,,7
.L97:
	shl	v0.4s, v0.4s, 1
	add	w1, w1, 1
	cmp	w0, w1
	bne	.L97
	ext	v2.16b, v0.16b, v1.16b, #8
	and	w6, w2, -4
	and	w4, w2, 3
	mul	v2.4s, v2.4s, v0.4s
	ext	v0.16b, v2.16b, v1.16b, #4
	mul	v0.4s, v0.4s, v2.4s
	fmov	w3, s0
	mul	w3, w3, w7
	tst	x2, 3
	beq	.L173
	lsl	w1, w3, 1
	cmp	w4, 1
	beq	.L317
	lsl	w3, w3, 2
	subs	w4, w4, #2
	beq	.L173
.L174:
	lsl	w1, w3, 1
	cmp	w4, 1
	beq	.L102
	lsl	w1, w3, 2
	cmp	w4, 2
	beq	.L102
	lsl	w1, w3, 3
	cmp	w4, 3
	beq	.L102
	lsl	w1, w3, 4
	cmp	w4, 4
	beq	.L102
	lsl	w1, w3, 6
	cmp	w4, 5
	lsl	w3, w3, 5
	csel	w1, w3, w1, eq
.L102:
	add	w3, w21, w1
	cmp	w5, 7
	bls	.L143
	lsr	w0, w2, 2
	and	w6, w2, -4
.L160:
	movi	v0.4s, 0x1
	mov	w1, 0
	.p2align 3,,7
.L107:
	shl	v0.4s, v0.4s, 1
	add	w1, w1, 1
	cmp	w0, w1
	bne	.L107
	ext	v2.16b, v0.16b, v1.16b, #8
	sub	w4, w2, w6
	mul	v2.4s, v2.4s, v0.4s
	ext	v0.16b, v2.16b, v1.16b, #4
	mul	v0.4s, v0.4s, v2.4s
	fmov	w1, s0
	mul	w1, w1, w23
	cmp	w6, w2
	beq	.L318
	lsl	w23, w1, 1
	cmp	w4, 1
	beq	.L319
	lsl	w0, w1, 2
	subs	w1, w4, #2
	beq	.L177
.L171:
	lsl	w23, w0, 1
	cmp	w1, 1
	beq	.L105
	lsl	w23, w0, 2
	cmp	w1, 2
	beq	.L105
	lsl	w23, w0, 3
	cmp	w1, 3
	beq	.L105
	lsl	w23, w0, 4
	cmp	w1, 4
	beq	.L105
	lsl	w23, w0, 6
	cmp	w1, 5
	lsl	w0, w0, 5
	csel	w23, w0, w23, eq
.L105:
	add	w23, w21, w23
	cmp	w5, 7
	bls	.L180
	lsr	w0, w2, 2
	and	w6, w2, -4
.L155:
	movi	v0.4s, 0x1
	mov	w1, 0
	.p2align 3,,7
.L112:
	shl	v0.4s, v0.4s, 1
	add	w1, w1, 1
	cmp	w0, w1
	bne	.L112
	ext	v2.16b, v0.16b, v1.16b, #8
	sub	w4, w2, w6
	mul	v2.4s, v2.4s, v0.4s
	ext	v0.16b, v2.16b, v1.16b, #4
	mul	v0.4s, v0.4s, v2.4s
	fmov	w0, s0
	mul	w0, w0, w3
	mov	w1, w0
	cmp	w6, w2
	beq	.L110
.L142:
	lsl	w0, w1, 1
	cmp	w4, 1
	beq	.L110
	lsl	w0, w1, 2
	cmp	w4, 2
	beq	.L110
	lsl	w0, w1, 3
	cmp	w4, 3
	beq	.L110
	lsl	w0, w1, 4
	cmp	w4, 4
	beq	.L110
	lsl	w0, w1, 5
	cmp	w4, 5
	beq	.L110
	lsl	w0, w1, 6
	cmp	w4, 6
	beq	.L110
	lsl	w0, w1, 8
	cmp	w4, 7
	lsl	w1, w1, 7
	csel	w0, w1, w0, eq
.L110:
	sub	w1, w0, w21
.L144:
	str	w1, [sp]
	cmp	w23, 4
	ble	.L108
.L109:
	add	x0, x20, :lo12:.LANCHOR0
	ldr	w4, [x0, 8]
	cbz	w2, .L113
	sub	w5, w2, #1
	mov	w8, w2
	cmp	w5, 7
	bls	.L114
	movi	v0.4s, 0x1
	lsr	w0, w2, 2
	mov	w3, 0
	.p2align 3,,7
.L115:
	shl	v0.4s, v0.4s, 1
	add	w3, w3, 1
	cmp	w0, w3
	bne	.L115
	ext	v2.16b, v0.16b, v1.16b, #8
	and	w6, w2, -4
	and	w7, w2, 3
	mul	v2.4s, v2.4s, v0.4s
	ext	v0.16b, v2.16b, v1.16b, #4
	mul	v0.4s, v0.4s, v2.4s
	fmov	w3, s0
	mul	w3, w3, w4
	tst	x2, 3
	beq	.L169
	lsl	w4, w3, 1
	cmp	w7, 1
	beq	.L320
	lsl	w3, w3, 2
	subs	w4, w7, #2
	beq	.L169
.L168:
	lsl	w0, w3, 1
	cmp	w4, 1
	beq	.L118
	lsl	w0, w3, 2
	cmp	w4, 2
	beq	.L118
	lsl	w0, w3, 3
	cmp	w4, 3
	beq	.L118
	lsl	w0, w3, 4
	cmp	w4, 4
	beq	.L118
	cmp	w4, 5
	lsl	w0, w3, 5
	lsl	w4, w3, 6
	csel	w0, w0, w4, eq
.L118:
	add	w4, w0, 1
	cmp	w5, 7
	bls	.L179
	lsr	w0, w2, 2
	and	w6, w2, -4
.L150:
	movi	v0.4s, 0x1
	mov	w3, 0
	.p2align 3,,7
.L122:
	shl	v0.4s, v0.4s, 1
	add	w3, w3, 1
	cmp	w0, w3
	bne	.L122
	ext	v2.16b, v0.16b, v1.16b, #8
	sub	w2, w2, w6
	mul	v2.4s, v2.4s, v0.4s
	ext	v0.16b, v2.16b, v1.16b, #4
	mul	v0.4s, v0.4s, v2.4s
	fmov	w3, s0
	mul	w3, w3, w4
	cmp	w6, w8
	beq	.L140
	mov	w0, w3
	sub	w5, w2, #1
.L141:
	lsl	w3, w0, 1
	cbz	w5, .L140
	lsl	w3, w0, 2
	cmp	w2, 2
	beq	.L140
	lsl	w3, w0, 3
	cmp	w2, 3
	beq	.L140
	lsl	w3, w0, 4
	cmp	w2, 4
	beq	.L140
	lsl	w3, w0, 5
	cmp	w2, 5
	beq	.L140
	lsl	w3, w0, 6
	cmp	w2, 6
	beq	.L140
	lsl	w3, w0, 8
	cmp	w2, 7
	lsl	w0, w0, 7
	csel	w3, w0, w3, eq
.L140:
	add	x4, x20, :lo12:.LANCHOR0
	ldr	w2, [sp, 4]
	add	w0, w1, w3
	str	w0, [x4, 8]
	cmp	w2, w0
	beq	.L139
	cmp	w19, 4
	ble	.L93
	movi	v1.4s, 0
	ldr	w3, [x4]
	ldr	w12, [sp]
	and	w5, w3, 3
	sub	w6, w3, #1
	sub	w11, w5, #1
	sub	w10, w5, #2
	lsr	w9, w3, 2
	and	w8, w3, -4
	sub	w7, w3, #2
.L136:
	cbz	w3, .L321
	cmp	w6, 7
	bls	.L125
	movi	v0.4s, 0x1
	mov	w1, 0
.L127:
	shl	v0.4s, v0.4s, 1
	add	w1, w1, 1
	cmp	w9, w1
	bne	.L127
	ext	v2.16b, v0.16b, v1.16b, #8
	mul	v2.4s, v2.4s, v0.4s
	ext	v0.16b, v2.16b, v1.16b, #4
	mul	v0.4s, v0.4s, v2.4s
	fmov	w1, s0
	mul	w0, w1, w0
	cmp	w3, w8
	beq	.L163
	lsl	w1, w0, 1
	cbz	w11, .L322
	lsl	w0, w0, 2
	mov	w1, w10
	cbz	w10, .L163
.L164:
	lsl	w4, w0, 1
	cmp	w1, 1
	beq	.L135
	lsl	w4, w0, 2
	cmp	w1, 2
	beq	.L135
	lsl	w4, w0, 3
	cmp	w1, 3
	beq	.L135
	lsl	w4, w0, 4
	cmp	w1, 4
	beq	.L135
	lsl	w4, w0, 5
	cmp	w1, 5
	beq	.L135
	lsl	w4, w0, 6
.L135:
	add	w0, w4, 1
	cmp	w6, 7
	bls	.L165
.L145:
	movi	v0.4s, 0x1
	mov	w1, 0
.L131:
	shl	v0.4s, v0.4s, 1
	add	w1, w1, 1
	cmp	w9, w1
	bne	.L131
	ext	v2.16b, v0.16b, v1.16b, #8
	mul	v2.4s, v2.4s, v0.4s
	ext	v0.16b, v2.16b, v1.16b, #4
	mul	v0.4s, v0.4s, v2.4s
	fmov	w1, s0
	mul	w0, w1, w0
	cmp	w3, w8
	beq	.L124
	mov	w1, w0
	mov	w4, w5
.L129:
	lsl	w0, w1, 1
	cmp	w4, 1
	beq	.L124
	lsl	w0, w1, 2
	cmp	w4, 2
	beq	.L124
	lsl	w0, w1, 3
	cmp	w4, 3
	beq	.L124
	lsl	w0, w1, 4
	cmp	w4, 4
	beq	.L124
	lsl	w0, w1, 5
	cmp	w4, 5
	beq	.L124
	lsl	w0, w1, 6
	cmp	w4, 6
	beq	.L124
	lsl	w0, w1, 7
	cmp	w4, 7
	beq	.L124
	lsl	w0, w1, 8
.L124:
	add	w0, w12, w0
	cmp	w2, w0
	bne	.L136
	add	x20, x20, :lo12:.LANCHOR0
	str	w2, [x20, 8]
.L139:
	mov	w0, 10
	bl	putch
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 8]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L323
	mov	w0, 0
	ldp	x29, x30, [sp, 16]
	ldp	x19, x20, [sp, 32]
	ldp	x21, x22, [sp, 48]
	ldr	x23, [sp, 64]
	add	sp, sp, 80
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
	.cfi_restore 23
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L173:
	.cfi_restore_state
	add	w3, w21, w3
	b	.L160
	.p2align 2,,3
.L318:
	add	w23, w21, w1
	b	.L155
	.p2align 2,,3
.L95:
	ldr	w1, [sp]
	add	w23, w23, w21
	b	.L144
.L96:
	lsl	w1, w7, 1
	cbz	w5, .L324
	lsl	w3, w7, 2
	subs	w4, w2, #2
	bne	.L174
	add	w3, w21, w3
.L143:
	lsl	w0, w23, 1
	cbz	w5, .L170
	lsl	w0, w23, 2
	subs	w1, w2, #2
	bne	.L171
.L170:
	add	w23, w21, w0
	mov	w1, w3
	mov	w4, w2
	b	.L142
.L180:
	mov	w1, w3
	mov	w4, w2
	b	.L142
.L319:
	add	w23, w21, w23
	b	.L155
.L317:
	add	w3, w21, w1
	b	.L160
.L177:
	mov	w23, w0
	b	.L105
.L169:
	add	w4, w3, 1
	b	.L150
.L113:
	add	w3, w4, 1
	b	.L140
.L94:
	ldr	w2, [x20, #:lo12:.LANCHOR0]
	mov	w1, w19
	b	.L109
.L114:
	lsl	w0, w4, 1
	cbz	w5, .L325
	lsl	w3, w4, 2
	subs	w4, w2, #2
	bne	.L168
	add	w0, w3, 1
	b	.L141
.L324:
	add	w3, w21, w1
	b	.L143
.L179:
	mov	w0, w4
	b	.L141
.L320:
	add	w4, w4, 1
	b	.L150
.L325:
	add	w0, w0, 1
	b	.L141
.L323:
	bl	__stack_chk_fail
.L321:
	add	w0, w0, 1
	b	.L124
.L125:
	lsl	w1, w0, 1
	cbz	w6, .L326
	lsl	w0, w0, 2
	mov	w1, w7
	cbnz	w7, .L164
	add	w0, w0, 1
.L165:
	mov	w1, w0
	mov	w4, w3
	b	.L129
.L326:
	add	w1, w1, 1
	mov	w4, w3
	b	.L129
.L163:
	add	w0, w0, 1
	b	.L145
.L322:
	add	w0, w1, 1
	b	.L145
	.cfi_endproc
.LFE6:
	.size	main, .-main
	.global	k
	.global	i
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	k, %object
	.size	k, 4
k:
	.zero	4
	.zero	4
	.type	i, %object
	.size	i, 4
i:
	.zero	4
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
