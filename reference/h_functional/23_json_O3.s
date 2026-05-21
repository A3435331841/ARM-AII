	.arch armv8-a
	.file	"23_json.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z9is_numberi
	.type	_Z9is_numberi, %function
_Z9is_numberi:
.LFB0:
	.cfi_startproc
	sub	w0, w0, #48
	cmp	w0, 9
	cset	w0, ls
	ret
	.cfi_endproc
.LFE0:
	.size	_Z9is_numberi, .-_Z9is_numberi
	.align	2
	.p2align 4,,11
	.global	_Z10skip_spacePii
	.type	_Z10skip_spacePii, %function
_Z10skip_spacePii:
.LFB1:
	.cfi_startproc
	adrp	x4, .LANCHOR0
	ldr	w2, [x4, #:lo12:.LANCHOR0]
	cmp	w1, w2
	ble	.L3
	add	x3, x0, w2, sxtw 2
	add	x4, x4, :lo12:.LANCHOR0
	add	w0, w2, 1
	.p2align 3,,7
.L5:
	ldr	w2, [x3]
	cmp	w2, 32
	beq	.L11
	cmp	w2, 9
	beq	.L11
	cmp	w2, 10
	beq	.L11
	cmp	w2, 13
	bne	.L3
.L11:
	mov	w2, w0
	str	w0, [x4]
	add	x3, x3, 4
	add	w0, w0, 1
	cmp	w1, w2
	bgt	.L5
.L3:
	ret
	.cfi_endproc
.LFE1:
	.size	_Z10skip_spacePii, .-_Z10skip_spacePii
	.align	2
	.p2align 4,,11
	.global	_Z11detect_itemiPii
	.type	_Z11detect_itemiPii, %function
_Z11detect_itemiPii:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -16
	.cfi_offset 22, -8
	adrp	x21, .LANCHOR0
	ldr	w3, [x21, #:lo12:.LANCHOR0]
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	mov	w19, w2
	mov	x20, x1
	add	x2, x21, :lo12:.LANCHOR0
	cmp	w19, w3
	ble	.L15
	.p2align 3,,7
.L13:
	add	x6, x20, w3, sxtw 2
	add	w3, w3, 1
	.p2align 3,,7
.L17:
	ldr	w4, [x6]
	sub	w5, w3, #1
	cmp	w4, 32
	beq	.L184
	cmp	w4, 9
	beq	.L184
	cmp	w4, 10
	beq	.L184
	cmp	w4, 13
	bne	.L18
.L184:
	mov	w5, w3
	str	w3, [x2]
	add	x6, x6, 4
	add	w3, w3, 1
	cmp	w19, w5
	bgt	.L17
.L18:
	cbnz	w0, .L23
	ldr	w3, [x20, w5, sxtw 2]
	cmp	w3, 123
	beq	.L24
	cmp	w3, 91
	beq	.L25
	cmp	w3, 34
	beq	.L26
	sub	w1, w3, #48
	cmp	w1, 9
	bls	.L27
	cmp	w3, 110
	beq	.L28
	bgt	.L29
	cmp	w3, 102
	beq	.L30
	ble	.L217
.L157:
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
.L24:
	.cfi_restore_state
	ldr	w3, [x2]
	cmp	w19, w3
	ble	.L15
	mov	w0, 4
	b	.L13
	.p2align 2,,3
.L25:
	ldr	w3, [x2]
	cmp	w19, w3
	ble	.L15
	mov	w0, 3
	b	.L13
.L217:
	sub	w3, w3, #43
	tst	w3, -3
	bne	.L157
	ldr	w3, [x2]
	cmp	w19, w3
	ble	.L15
	mov	w0, 1
	b	.L13
.L220:
	ldr	w1, [x20, w5, sxtw 2]
	cmp	w1, 43
	beq	.L36
	cmp	w1, 45
	bne	.L218
.L36:
	add	w5, w5, 1
	str	w5, [x21, #:lo12:.LANCHOR0]
.L35:
	cmp	w19, w5
	ble	.L15
	ldr	w1, [x20, w5, sxtw 2]
	sub	w1, w1, #48
	cmp	w1, 9
	bls	.L219
.L15:
	mov	w0, 0
.L231:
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
.L29:
	.cfi_restore_state
	cmp	w3, 116
	bne	.L157
	ldr	w3, [x2]
	cmp	w19, w3
	ble	.L15
	mov	w0, 5
	b	.L13
.L26:
	ldr	w3, [x2]
	cmp	w19, w3
	ble	.L15
	mov	w0, 2
	b	.L13
.L27:
	ldr	w3, [x2]
	cmp	w3, w19
	bge	.L15
	mov	w0, 1
	b	.L13
.L28:
	ldr	w3, [x2]
	cmp	w19, w3
	ble	.L15
	mov	w0, 7
	b	.L13
.L23:
	cmp	w0, 1
	beq	.L220
	cmp	w0, 2
	beq	.L221
	cmp	w0, 3
	beq	.L222
	cmp	w0, 4
	beq	.L223
	cmp	w0, 5
	beq	.L224
	cmp	w0, 6
	beq	.L225
	cmp	w0, 7
	bne	.L15
	add	w0, w5, 3
	cmp	w0, w19
	bge	.L15
	ldr	w1, [x20, w5, sxtw 2]
	sbfiz	x0, x5, 2, 32
	cmp	w1, 110
	bne	.L15
	add	x20, x20, x0
	ldr	w0, [x20, 4]
	cmp	w0, 117
	bne	.L15
	ldr	w0, [x20, 8]
	cmp	w0, 108
	bne	.L15
	ldr	w0, [x20, 12]
	cmp	w0, 108
	bne	.L15
.L212:
	add	w5, w5, 4
	mov	w0, 1
	str	w5, [x21, #:lo12:.LANCHOR0]
	b	.L157
	.p2align 2,,3
.L30:
	ldr	w3, [x2]
	cmp	w19, w3
	ble	.L15
	mov	w0, 6
	b	.L13
.L221:
	add	w5, w5, 1
	str	w5, [x21, #:lo12:.LANCHOR0]
	cmp	w5, w19
	bge	.L15
	add	x1, x21, :lo12:.LANCHOR0
	b	.L52
.L226:
	cmp	w0, 92
	cinc	w5, w5, eq
	add	w5, w5, 1
	str	w5, [x1]
	cmp	w19, w5
	ble	.L15
.L52:
	ldr	w0, [x20, w5, sxtw 2]
	cmp	w0, 34
	bne	.L226
	add	w5, w5, 1
	mov	w0, 1
	str	w5, [x21, #:lo12:.LANCHOR0]
	b	.L157
.L218:
	ldr	w5, [x21, #:lo12:.LANCHOR0]
	b	.L35
.L225:
	add	w0, w5, 4
	cmp	w0, w19
	bge	.L15
	ldr	w1, [x20, w5, sxtw 2]
	sbfiz	x0, x5, 2, 32
	cmp	w1, 102
	bne	.L15
	add	x0, x20, x0
	ldr	w1, [x0, 4]
	cmp	w1, 97
	bne	.L15
	ldr	w1, [x0, 8]
	cmp	w1, 108
	bne	.L15
	ldr	w1, [x0, 12]
	cmp	w1, 115
	bne	.L15
	ldr	w0, [x0, 16]
	cmp	w0, 101
	bne	.L15
	add	w5, w5, 5
	mov	w0, 1
	str	w5, [x21, #:lo12:.LANCHOR0]
	b	.L157
	.p2align 2,,3
.L219:
	add	w5, w5, 1
	add	x4, x21, :lo12:.LANCHOR0
	sxtw	x1, w5
.L37:
	str	w1, [x4]
	mov	w2, w1
	mov	w3, w1
	cmp	w19, w1
	ble	.L157
	ldr	w5, [x20, x1, lsl 2]
	add	x1, x1, 1
	sub	w6, w5, #48
	cmp	w6, 9
	bls	.L37
	cmp	w5, 46
	beq	.L227
.L40:
	cmp	w19, w3
	ble	.L157
	ldr	w1, [x20, w3, sxtw 2]
	sbfiz	x2, x3, 2, 32
	cmp	w1, 101
	bne	.L157
	add	w1, w3, 1
	str	w1, [x21, #:lo12:.LANCHOR0]
	cmp	w1, w19
	bge	.L157
	add	x2, x20, x2
	ldr	w4, [x2, 4]
	cmp	w4, 43
	beq	.L228
.L45:
	cmp	w4, 45
	beq	.L229
.L46:
	sxtw	x1, w1
	add	x21, x21, :lo12:.LANCHOR0
.L47:
	ldr	w2, [x20, x1, lsl 2]
	sub	w2, w2, #48
	cmp	w2, 9
	bhi	.L157
	add	w2, w1, 1
	add	x1, x1, 1
	str	w2, [x21]
	cmp	w19, w1
	bgt	.L47
	b	.L157
	.p2align 2,,3
.L222:
	add	w0, w5, 1
	str	w0, [x21, #:lo12:.LANCHOR0]
	cmp	w0, w19
	bge	.L54
	add	x0, x20, w0, sxtw 2
	add	w5, w5, 2
	add	x3, x21, :lo12:.LANCHOR0
.L55:
	ldr	w1, [x0]
	sub	w2, w5, #1
	cmp	w1, 32
	beq	.L186
	cmp	w1, 9
	beq	.L186
	cmp	w1, 10
	beq	.L186
	cmp	w1, 13
	bne	.L60
.L186:
	mov	w1, w5
	str	w5, [x3]
	add	x0, x0, 4
	add	w5, w5, 1
	cmp	w19, w1
	bgt	.L55
.L54:
	mov	w2, w19
	mov	x1, x20
	mov	w0, 0
	bl	_Z11detect_itemiPii
	cbz	w0, .L15
	ldr	w0, [x21, #:lo12:.LANCHOR0]
	cmp	w19, w0
	ble	.L61
	add	x3, x20, w0, sxtw 2
	add	w1, w0, 1
	add	x4, x21, :lo12:.LANCHOR0
.L63:
	ldr	w2, [x3]
	cmp	w2, 32
	beq	.L188
	cmp	w2, 9
	beq	.L188
	cmp	w2, 10
	beq	.L188
	cmp	w2, 13
	bne	.L61
.L188:
	mov	w0, w1
	str	w1, [x4]
	add	x3, x3, 4
	add	w1, w1, 1
	cmp	w19, w0
	bgt	.L63
.L61:
	ldr	w1, [x20, w0, sxtw 2]
	add	x22, x21, :lo12:.LANCHOR0
	cmp	w1, 44
	bne	.L65
.L64:
	add	w1, w0, 1
	str	w1, [x22]
	cmp	w1, w19
	bge	.L70
	add	x1, x20, w1, sxtw 2
	add	w0, w0, 2
.L71:
	ldr	w2, [x1]
	cmp	w2, 32
	beq	.L190
	cmp	w2, 9
	beq	.L190
	cmp	w2, 10
	beq	.L190
	cmp	w2, 13
	bne	.L70
.L190:
	mov	w2, w0
	str	w0, [x22]
	add	x1, x1, 4
	add	w0, w0, 1
	cmp	w19, w2
	bgt	.L71
.L70:
	mov	w2, w19
	mov	x1, x20
	mov	w0, 0
	bl	_Z11detect_itemiPii
	cbz	w0, .L15
	ldr	w0, [x22]
	cmp	w19, w0
	ble	.L76
	add	x3, x20, w0, sxtw 2
	add	w1, w0, 1
.L77:
	ldr	w2, [x3]
	cmp	w2, 32
	beq	.L192
	cmp	w2, 9
	beq	.L192
	cmp	w2, 10
	beq	.L192
	cmp	w2, 13
	bne	.L76
.L192:
	mov	w0, w1
	str	w1, [x22]
	add	x3, x3, 4
	add	w1, w1, 1
	cmp	w19, w0
	bgt	.L77
.L76:
	ldr	w1, [x20, w0, sxtw 2]
	cmp	w1, 44
	beq	.L64
.L65:
	cmp	w19, w0
	ble	.L15
	add	w0, w0, 1
	add	x3, x21, :lo12:.LANCHOR0
	b	.L83
	.p2align 2,,3
.L230:
	ldr	w1, [x20, w1, sxtw 2]
.L83:
	sub	w2, w0, #1
	cmp	w1, 32
	beq	.L194
	cmp	w1, 9
	beq	.L194
	cmp	w1, 10
	beq	.L194
	cmp	w1, 13
	bne	.L88
.L194:
	mov	w1, w0
	str	w0, [x3]
	add	w0, w0, 1
	cmp	w19, w1
	bgt	.L230
	mov	w0, 0
	b	.L231
.L60:
	cmp	w19, w2
	ble	.L54
	ldr	w0, [x20, w2, sxtw 2]
	cmp	w0, 93
	bne	.L54
.L211:
	str	w5, [x21, #:lo12:.LANCHOR0]
	mov	w0, 1
	b	.L157
.L224:
	add	w0, w5, 3
	cmp	w0, w19
	bge	.L15
	ldr	w1, [x20, w5, sxtw 2]
	sbfiz	x0, x5, 2, 32
	cmp	w1, 116
	bne	.L15
	add	x0, x20, x0
	ldr	w1, [x0, 4]
	cmp	w1, 114
	bne	.L15
	ldr	w1, [x0, 8]
	cmp	w1, 117
	bne	.L15
	ldr	w0, [x0, 12]
	cmp	w0, 101
	beq	.L212
	mov	w0, 0
	b	.L231
	.p2align 2,,3
.L223:
	add	w0, w5, 1
	str	w0, [x21, #:lo12:.LANCHOR0]
	cmp	w0, w19
	bge	.L90
	add	x0, x20, w0, sxtw 2
	add	w5, w5, 2
	add	x3, x21, :lo12:.LANCHOR0
.L91:
	ldr	w1, [x0]
	sub	w2, w5, #1
	cmp	w1, 32
	beq	.L196
	cmp	w1, 9
	beq	.L196
	cmp	w1, 10
	beq	.L196
	cmp	w1, 13
	bne	.L96
.L196:
	mov	w1, w5
	str	w5, [x3]
	add	x0, x0, 4
	add	w5, w5, 1
	cmp	w19, w1
	bgt	.L91
.L90:
	mov	w2, w19
	mov	x1, x20
	mov	w0, 2
	bl	_Z11detect_itemiPii
	cbz	w0, .L15
	ldr	w0, [x21, #:lo12:.LANCHOR0]
	cmp	w19, w0
	ble	.L15
	add	x3, x20, w0, sxtw 2
	add	x4, x21, :lo12:.LANCHOR0
	add	w0, w0, 1
.L98:
	ldr	w2, [x3]
	sub	w1, w0, #1
	cmp	w2, 32
	beq	.L198
	cmp	w2, 9
	beq	.L198
	cmp	w2, 10
	beq	.L198
	cmp	w2, 13
	bne	.L103
.L198:
	mov	w1, w0
	str	w0, [x4]
	add	x3, x3, 4
	add	w0, w0, 1
	cmp	w19, w1
	bgt	.L98
	mov	w0, 0
	b	.L231
.L96:
	cmp	w19, w2
	ble	.L90
	ldr	w0, [x20, w2, sxtw 2]
	cmp	w0, 125
	bne	.L90
	b	.L211
.L103:
	cmp	w19, w1
	ble	.L15
	ldr	w2, [x20, w1, sxtw 2]
	sbfiz	x1, x1, 2, 32
	cmp	w2, 58
	bne	.L15
	str	w0, [x21, #:lo12:.LANCHOR0]
	cmp	w0, w19
	bge	.L104
	add	x1, x1, 4
	add	w0, w0, 1
	add	x1, x20, x1
	add	x3, x21, :lo12:.LANCHOR0
.L105:
	ldr	w2, [x1]
	cmp	w2, 32
	beq	.L200
	cmp	w2, 9
	beq	.L200
	cmp	w2, 10
	beq	.L200
	cmp	w2, 13
	bne	.L104
.L200:
	mov	w2, w0
	str	w0, [x3]
	add	x1, x1, 4
	add	w0, w0, 1
	cmp	w19, w2
	bgt	.L105
.L104:
	mov	w2, w19
	mov	x1, x20
	mov	w0, 0
	bl	_Z11detect_itemiPii
	cbz	w0, .L15
	ldr	w1, [x21, #:lo12:.LANCHOR0]
	add	x3, x21, :lo12:.LANCHOR0
	add	w0, w1, 1
	add	x2, x20, w1, sxtw 2
	cmp	w19, w1
	ble	.L113
.L114:
	ldr	w1, [x2]
	cmp	w1, 32
	beq	.L202
	cmp	w1, 9
	beq	.L202
	cmp	w1, 10
	beq	.L202
	cmp	w1, 13
	bne	.L113
.L202:
	mov	w1, w0
	str	w0, [x3]
	add	x2, x2, 4
	add	w0, w0, 1
	cmp	w19, w1
	bgt	.L114
.L113:
	ldr	w0, [x21, #:lo12:.LANCHOR0]
	add	x22, x21, :lo12:.LANCHOR0
	ldr	w1, [x20, w0, sxtw 2]
	cmp	w1, 44
	bne	.L112
.L111:
	add	w1, w0, 1
	str	w1, [x22]
	cmp	w1, w19
	bge	.L120
	add	x1, x20, w1, sxtw 2
	add	w0, w0, 2
.L121:
	ldr	w2, [x1]
	cmp	w2, 32
	beq	.L204
	cmp	w2, 9
	beq	.L204
	cmp	w2, 10
	beq	.L204
	cmp	w2, 13
	bne	.L120
.L204:
	mov	w2, w0
	str	w0, [x22]
	add	x1, x1, 4
	add	w0, w0, 1
	cmp	w19, w2
	bgt	.L121
.L120:
	mov	w2, w19
	mov	x1, x20
	mov	w0, 2
	bl	_Z11detect_itemiPii
	cbz	w0, .L15
	ldr	w0, [x22]
	cmp	w19, w0
	ble	.L15
	add	x3, x20, w0, sxtw 2
	add	w0, w0, 1
.L127:
	ldr	w2, [x3]
	sub	w1, w0, #1
	cmp	w2, 32
	beq	.L206
	cmp	w2, 9
	beq	.L206
	cmp	w2, 10
	beq	.L206
	cmp	w2, 13
	bne	.L132
.L206:
	mov	w1, w0
	str	w0, [x22]
	add	x3, x3, 4
	add	w0, w0, 1
	cmp	w19, w1
	bgt	.L127
	mov	w0, 0
	b	.L231
.L132:
	cmp	w19, w1
	ble	.L15
	ldr	w2, [x20, w1, sxtw 2]
	sbfiz	x1, x1, 2, 32
	cmp	w2, 58
	bne	.L15
	str	w0, [x22]
	cmp	w0, w19
	bge	.L133
	add	x1, x1, 4
	add	w0, w0, 1
	add	x1, x20, x1
.L134:
	ldr	w2, [x1]
	cmp	w2, 32
	beq	.L208
	cmp	w2, 9
	beq	.L208
	cmp	w2, 10
	beq	.L208
	cmp	w2, 13
	bne	.L133
.L208:
	mov	w2, w0
	str	w0, [x22]
	add	x1, x1, 4
	add	w0, w0, 1
	cmp	w19, w2
	bgt	.L134
.L133:
	mov	w2, w19
	mov	x1, x20
	mov	w0, 0
	bl	_Z11detect_itemiPii
	cbz	w0, .L15
	ldr	w0, [x22]
	cmp	w19, w0
	ble	.L139
	add	x3, x20, w0, sxtw 2
	add	w1, w0, 1
.L140:
	ldr	w2, [x3]
	cmp	w2, 32
	beq	.L210
	cmp	w2, 9
	beq	.L210
	cmp	w2, 10
	beq	.L210
	cmp	w2, 13
	bne	.L139
.L210:
	mov	w0, w1
	str	w1, [x22]
	add	x3, x3, 4
	add	w1, w1, 1
	cmp	w19, w0
	bgt	.L140
.L139:
	ldr	w1, [x20, w0, sxtw 2]
	cmp	w1, 44
	beq	.L111
.L112:
	mov	x0, x20
	mov	w1, w19
	bl	_Z10skip_spacePii
	ldr	w0, [x21, #:lo12:.LANCHOR0]
	cmp	w0, w19
	bge	.L15
	ldr	w1, [x20, w0, sxtw 2]
	cmp	w1, 125
	bne	.L15
	add	w1, w0, 1
	mov	w0, 1
	str	w1, [x21, #:lo12:.LANCHOR0]
	b	.L157
	.p2align 2,,3
.L88:
	cmp	w19, w2
	ble	.L15
	ldr	w1, [x20, w2, sxtw 2]
	cmp	w1, 93
	bne	.L15
	str	w0, [x21, #:lo12:.LANCHOR0]
	mov	w0, 1
	b	.L157
.L229:
	add	w1, w1, 1
	str	w1, [x21, #:lo12:.LANCHOR0]
	cmp	w1, w19
	blt	.L46
	b	.L157
.L228:
	add	w1, w3, 2
	str	w1, [x21, #:lo12:.LANCHOR0]
	cmp	w1, w19
	bge	.L157
	ldr	w4, [x2, 8]
	b	.L45
.L227:
	add	w1, w2, 1
	str	w1, [x4]
	cmp	w1, w19
	bge	.L157
	sxtw	x1, w1
	add	x4, x21, :lo12:.LANCHOR0
.L42:
	ldr	w2, [x20, x1, lsl 2]
	mov	w3, w1
	sub	w2, w2, #48
	cmp	w2, 9
	bhi	.L40
	add	w2, w1, 1
	add	x1, x1, 1
	str	w2, [x4]
	cmp	w19, w1
	bgt	.L42
	b	.L157
	.cfi_endproc
.LFE2:
	.size	_Z11detect_itemiPii, .-_Z11detect_itemiPii
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	bl	getch
	cmp	w0, 35
	beq	.L237
	stp	x19, x20, [sp, 16]
	.cfi_offset 20, -8
	.cfi_offset 19, -16
	adrp	x20, buffer-4
	add	x20, x20, :lo12:buffer-4
	mov	x19, 1
	.p2align 3,,7
.L234:
	str	w0, [x20, x19, lsl 2]
	bl	getch
	mov	w7, w19
	add	x19, x19, 1
	cmp	w0, 35
	bne	.L234
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
.L233:
	adrp	x8, buffer
	add	x8, x8, :lo12:buffer
	mov	w1, w7
	mov	x0, x8
	bl	_Z10skip_spacePii
	mov	w2, w7
	mov	x1, x8
	mov	w0, 0
	bl	_Z11detect_itemiPii
	mov	w1, w7
	mov	w5, w0
	mov	x0, x8
	bl	_Z10skip_spacePii
	cbz	w5, .L235
	mov	w0, 111
	bl	putch
	mov	w0, 107
	bl	putch
	mov	w0, 10
	bl	putch
	mov	w0, 0
.L232:
	ldp	x29, x30, [sp], 32
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
.L235:
	.cfi_restore_state
	mov	w0, 110
	bl	putch
	mov	w0, 111
	bl	putch
	mov	w0, 116
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w0, 111
	bl	putch
	mov	w0, 107
	bl	putch
	mov	w0, 10
	bl	putch
	mov	w0, 1
	b	.L232
.L237:
	mov	w7, 0
	b	.L233
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.global	buffer
	.global	pos
	.bss
	.align	4
	.set	.LANCHOR0,. + 0
	.type	pos, %object
	.size	pos, 4
pos:
	.zero	4
	.zero	12
	.type	buffer, %object
	.size	buffer, 200000000
buffer:
	.zero	200000000
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
