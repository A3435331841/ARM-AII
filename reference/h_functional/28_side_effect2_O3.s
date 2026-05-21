	.arch armv8-a
	.file	"28_side_effect2.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z1fii
	.type	_Z1fii, %function
_Z1fii:
.LFB0:
	.cfi_startproc
	adrp	x2, .LANCHOR0
	cmp	w0, w1
	ccmp	w0, 19, 0, lt
	add	x1, x2, :lo12:.LANCHOR0
	ldr	w3, [x2, #:lo12:.LANCHOR0]
	add	w3, w3, 1
	str	w3, [x2, #:lo12:.LANCHOR0]
	bgt	.L4
	add	x2, x1, 16
	mov	w3, 1
	str	w3, [x2, w0, sxtw 2]
	cbnz	w0, .L3
	ldr	w0, [x1, 16]
	ret
	.p2align 2,,3
.L3:
	sub	w0, w0, #1
	ldr	w0, [x2, w0, sxtw 2]
	ret
	.p2align 2,,3
.L4:
	mov	w0, 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z1fii, .-_Z1fii
	.align	2
	.p2align 4,,11
	.global	_Z1gii
	.type	_Z1gii, %function
_Z1gii:
.LFB1:
	.cfi_startproc
	adrp	x2, .LANCHOR0
	cmp	w0, w1
	ccmp	w0, 19, 0, lt
	add	x1, x2, :lo12:.LANCHOR0
	ldr	w3, [x2, #:lo12:.LANCHOR0]
	add	w3, w3, 2
	str	w3, [x2, #:lo12:.LANCHOR0]
	bgt	.L9
	add	x2, x1, 16
	str	wzr, [x2, w0, sxtw 2]
	cbnz	w0, .L8
	ldr	w0, [x1, 16]
	ret
	.p2align 2,,3
.L8:
	sub	w0, w0, #1
	ldr	w0, [x2, w0, sxtw 2]
	ret
	.p2align 2,,3
.L9:
	mov	w0, 1
	ret
	.cfi_endproc
.LFE1:
	.size	_Z1gii, .-_Z1gii
	.align	2
	.p2align 4,,11
	.global	_Z1hi
	.type	_Z1hi, %function
_Z1hi:
.LFB2:
	.cfi_startproc
	adrp	x1, .LANCHOR0
	add	x3, x1, :lo12:.LANCHOR0
	ldr	w2, [x1, #:lo12:.LANCHOR0]
	add	w2, w2, 3
	str	w2, [x1, #:lo12:.LANCHOR0]
	cmp	w0, 19
	bhi	.L12
	add	x3, x3, 16
	ldr	w0, [x3, w0, sxtw 2]
	ret
	.p2align 2,,3
.L12:
	mov	w0, 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z1hi, .-_Z1hi
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	adrp	x3, .LANCHOR0
	mov	w1, 0
	mov	x29, sp
	ldr	w0, [x3, #:lo12:.LANCHOR0]
	.p2align 3,,7
.L35:
	cbz	w1, .L14
	cmp	w1, 1
	beq	.L117
	cmp	w1, 2
	beq	.L118
	cmp	w1, 3
	beq	.L119
	cmp	w1, 4
	beq	.L120
	cmp	w1, 5
	beq	.L121
	cmp	w1, 6
	beq	.L122
	cmp	w1, 7
	beq	.L123
	cmp	w1, 8
	beq	.L124
	cmp	w1, 9
	beq	.L125
	cmp	w1, 10
	beq	.L126
	cmp	w1, 11
	beq	.L127
	cmp	w1, 12
	beq	.L128
	cmp	w1, 13
	beq	.L129
	cmp	w1, 14
	beq	.L130
	cmp	w1, 15
	beq	.L131
	cmp	w1, 16
	beq	.L132
	cmp	w1, 17
	beq	.L133
	cmp	w1, 18
	beq	.L134
	add	w0, w0, 20
	cmp	w1, 19
	bne	.L85
	mov	w1, 0
	cbz	w1, .L36
	.p2align 3,,7
.L154:
	cmp	w1, 1
	beq	.L135
	cmp	w1, 2
	beq	.L136
	cmp	w1, 3
	beq	.L137
	cmp	w1, 4
	beq	.L138
	cmp	w1, 5
	beq	.L139
	cmp	w1, 6
	beq	.L140
	cmp	w1, 7
	beq	.L141
	cmp	w1, 8
	beq	.L142
	cmp	w1, 9
	beq	.L143
	cmp	w1, 10
	beq	.L144
	cmp	w1, 11
	beq	.L145
	cmp	w1, 12
	beq	.L146
	cmp	w1, 13
	beq	.L147
	cmp	w1, 14
	beq	.L148
	cmp	w1, 15
	beq	.L149
	cmp	w1, 16
	beq	.L150
	cmp	w1, 17
	beq	.L151
	cmp	w1, 18
	beq	.L152
	add	w0, w0, 40
	cmp	w1, 19
	beq	.L153
	add	w1, w1, 1
.L155:
	cbnz	w1, .L154
.L36:
	add	w0, w0, 2
	add	w1, w1, 1
	b	.L155
	.p2align 2,,3
.L14:
	add	w0, w0, 1
.L85:
	add	w1, w1, 1
	b	.L35
	.p2align 2,,3
.L117:
	add	w0, w0, 2
	add	w1, w1, 1
	b	.L35
	.p2align 2,,3
.L118:
	add	w0, w0, 3
	add	w1, w1, 1
	b	.L35
.L119:
	add	w0, w0, 4
	add	w1, w1, 1
	b	.L35
.L120:
	add	w0, w0, 5
	add	w1, w1, 1
	b	.L35
.L121:
	add	w0, w0, 6
	add	w1, w1, 1
	b	.L35
	.p2align 2,,3
.L153:
	movi	v0.4s, 0
	add	x7, x3, :lo12:.LANCHOR0
	add	x4, x7, 16
	mov	w2, 2
	mov	x1, x4
	mov	w5, 1
	str	xzr, [x7, 80]
	stp	q0, q0, [x7, 16]
	stp	q0, q0, [x7, 48]
	str	wzr, [x7, 88]
	b	.L57
	.p2align 2,,3
.L157:
	ldr	w6, [x7, 16]
	cbz	w6, .L156
.L59:
	add	x1, x1, 4
	add	w2, w2, 1
	mov	w0, w4
.L57:
	str	w5, [x1]
	add	w4, w0, 1
	cmp	w2, 2
	beq	.L157
	ldr	w6, [x1, -4]
	cbz	w6, .L65
	cmp	w2, 20
	bne	.L59
.L65:
	add	x1, x3, :lo12:.LANCHOR0
	add	w2, w0, 4
	str	w2, [x3, #:lo12:.LANCHOR0]
	add	x4, x1, 16
	ldr	w2, [x1, 16]
	cbz	w2, .L66
	ldr	w1, [x4, 4]
	add	w0, w0, 7
	str	w0, [x3, #:lo12:.LANCHOR0]
	cbnz	w1, .L67
.L66:
	add	x1, x3, :lo12:.LANCHOR0
	ldr	w0, [x3, #:lo12:.LANCHOR0]
	add	w4, w0, 3
	add	w0, w0, 6
	ldr	w1, [x1, 24]
	cmp	w1, 0
	csel	w0, w0, w4, ne
	str	w0, [x3, #:lo12:.LANCHOR0]
.L67:
	add	x0, x3, :lo12:.LANCHOR0
	ldr	w1, [x3, #:lo12:.LANCHOR0]
	add	x0, x0, 16
	add	w4, w1, 3
	str	w4, [x3, #:lo12:.LANCHOR0]
	ldr	w4, [x0, 16]
	cbz	w4, .L69
	ldr	w5, [x0, 20]
	add	w6, w1, 6
	str	w6, [x3, #:lo12:.LANCHOR0]
	cbz	w5, .L71
	ldr	w5, [x0, 24]
	add	w6, w1, 9
	str	w6, [x3, #:lo12:.LANCHOR0]
	cbnz	w5, .L71
	ldr	w0, [x0, 28]
	add	w1, w1, 12
	str	w1, [x3, #:lo12:.LANCHOR0]
	cbnz	w0, .L69
.L71:
	ldr	w0, [x3, #:lo12:.LANCHOR0]
	add	w0, w0, 3
	str	w0, [x3, #:lo12:.LANCHOR0]
.L69:
	add	x0, x3, :lo12:.LANCHOR0
	ldr	w1, [x3, #:lo12:.LANCHOR0]
	add	x0, x0, 16
	add	w5, w1, 3
	str	w5, [x3, #:lo12:.LANCHOR0]
	ldr	w5, [x0, 36]
	cbz	w5, .L76
	ldr	w0, [x0, 40]
	add	w1, w1, 6
	str	w1, [x3, #:lo12:.LANCHOR0]
	cbz	w0, .L77
.L76:
	add	x0, x3, :lo12:.LANCHOR0
	ldr	w1, [x3, #:lo12:.LANCHOR0]
	add	x0, x0, 16
	add	w5, w1, 3
	str	w5, [x3, #:lo12:.LANCHOR0]
	ldr	w5, [x0, 44]
	cbz	w5, .L77
	ldr	w5, [x0, 48]
	add	w6, w1, 6
	str	w6, [x3, #:lo12:.LANCHOR0]
	cbz	w5, .L77
	ldr	w5, [x0, 52]
	add	w6, w1, 9
	str	w6, [x3, #:lo12:.LANCHOR0]
	cbz	w5, .L77
	ldr	w6, [x0, 56]
	add	w5, w1, 12
	add	w0, w1, 15
	cmp	w6, 0
	csel	w0, w0, w5, ne
	str	w0, [x3, #:lo12:.LANCHOR0]
	.p2align 3,,7
.L77:
	ldr	w0, [x3, #:lo12:.LANCHOR0]
	add	x1, x3, :lo12:.LANCHOR0
	cbnz	w2, .L78
	add	w0, w0, 3
	str	w0, [x3, #:lo12:.LANCHOR0]
.L81:
	add	x0, x3, :lo12:.LANCHOR0
	ldr	w1, [x3, #:lo12:.LANCHOR0]
	add	x0, x0, 16
	add	w2, w1, 3
	str	w2, [x3, #:lo12:.LANCHOR0]
	ldr	w2, [x0, 20]
	cbnz	w2, .L79
	ldr	w2, [x0, 24]
	add	w4, w1, 6
	str	w4, [x3, #:lo12:.LANCHOR0]
	cbz	w2, .L84
	ldr	w0, [x0, 28]
	add	w1, w1, 9
	str	w1, [x3, #:lo12:.LANCHOR0]
	cbz	w0, .L79
.L84:
	add	x0, x3, :lo12:.LANCHOR0
	ldr	w1, [x3, #:lo12:.LANCHOR0]
	add	w1, w1, 3
	str	w1, [x3, #:lo12:.LANCHOR0]
	ldr	w0, [x0, 48]
	cmp	w0, 0
	cset	w1, ne
.L82:
	ldr	w0, [x3, #:lo12:.LANCHOR0]
	add	w0, w1, w0
	bl	putint
	mov	w0, 0
	ldp	x29, x30, [sp], 16
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
.L122:
	.cfi_restore_state
	add	w0, w0, 7
	add	w1, w1, 1
	b	.L35
	.p2align 2,,3
.L135:
	add	w0, w0, 4
	add	w1, w1, 1
	b	.L155
	.p2align 2,,3
.L136:
	add	w0, w0, 6
	add	w1, w1, 1
	b	.L155
.L78:
	add	w2, w0, 6
	str	w2, [x3, #:lo12:.LANCHOR0]
	ldr	w2, [x1, 24]
	add	x1, x1, 16
	cbz	w2, .L81
	ldr	w1, [x1, 12]
	add	w2, w0, 9
	str	w2, [x3, #:lo12:.LANCHOR0]
	cbnz	w1, .L81
	add	w0, w0, 12
	str	w0, [x3, #:lo12:.LANCHOR0]
	cbnz	w4, .L81
.L79:
	mov	w1, 1
	b	.L82
.L137:
	add	w0, w0, 8
	add	w1, w1, 1
	b	.L155
.L156:
	add	w0, w0, 4
	mov	w2, 0
	str	w0, [x7]
	b	.L66
.L138:
	add	w0, w0, 10
	add	w1, w1, 1
	b	.L155
.L139:
	add	w0, w0, 12
	add	w1, w1, 1
	b	.L155
.L140:
	add	w0, w0, 14
	add	w1, w1, 1
	b	.L155
.L123:
	add	w0, w0, 8
	add	w1, w1, 1
	b	.L35
.L141:
	add	w0, w0, 16
	add	w1, w1, 1
	b	.L155
.L142:
	add	w0, w0, 18
	add	w1, w1, 1
	b	.L155
.L124:
	add	w0, w0, 9
	add	w1, w1, 1
	b	.L35
.L129:
	add	w0, w0, 14
	add	w1, w1, 1
	b	.L35
.L128:
	add	w0, w0, 13
	add	w1, w1, 1
	b	.L35
.L127:
	add	w0, w0, 12
	add	w1, w1, 1
	b	.L35
.L126:
	add	w0, w0, 11
	add	w1, w1, 1
	b	.L35
.L143:
	add	w0, w0, 20
	add	w1, w1, 1
	b	.L155
.L125:
	add	w0, w0, 10
	add	w1, w1, 1
	b	.L35
.L152:
	add	w0, w0, 38
	add	w1, w1, 1
	b	.L155
.L134:
	add	w0, w0, 19
	add	w1, w1, 1
	b	.L35
.L133:
	add	w0, w0, 18
	add	w1, w1, 1
	b	.L35
.L132:
	add	w0, w0, 17
	add	w1, w1, 1
	b	.L35
.L131:
	add	w0, w0, 16
	add	w1, w1, 1
	b	.L35
.L130:
	add	w0, w0, 15
	add	w1, w1, 1
	b	.L35
.L151:
	add	w0, w0, 36
	add	w1, w1, 1
	b	.L155
.L150:
	add	w0, w0, 34
	add	w1, w1, 1
	b	.L155
.L149:
	add	w0, w0, 32
	add	w1, w1, 1
	b	.L155
.L148:
	add	w0, w0, 30
	add	w1, w1, 1
	b	.L155
.L147:
	add	w0, w0, 28
	add	w1, w1, 1
	b	.L155
.L146:
	add	w0, w0, 26
	add	w1, w1, 1
	b	.L155
.L145:
	add	w0, w0, 24
	add	w1, w1, 1
	b	.L155
.L144:
	add	w0, w0, 22
	add	w1, w1, 1
	b	.L155
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.global	array
	.global	sum
	.bss
	.align	4
	.set	.LANCHOR0,. + 0
	.type	sum, %object
	.size	sum, 4
sum:
	.zero	4
	.zero	12
	.type	array, %object
	.size	array, 80
array:
	.zero	80
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
