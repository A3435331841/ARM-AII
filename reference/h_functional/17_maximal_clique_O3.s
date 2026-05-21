	.arch armv8-a
	.file	"17_maximal_clique.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z9is_cliquei
	.type	_Z9is_cliquei, %function
_Z9is_cliquei:
.LFB0:
	.cfi_startproc
	mov	w5, w0
	cmp	w0, 1
	ble	.L7
	adrp	x4, .LANCHOR0
	add	x4, x4, :lo12:.LANCHOR0
	add	x6, x4, 128
	mov	x7, 2
	cmp	w5, w7
	ble	.L7
.L16:
	add	x0, x4, x7, lsl 2
	mov	x1, x7
	ldrsw	x0, [x0, -4]
	lsl	x3, x0, 4
	sub	x3, x3, x0
	lsl	x3, x3, 1
	b	.L3
	.p2align 2,,3
.L15:
	cmp	w5, w1
	ble	.L14
.L3:
	ldrsw	x2, [x4, x1, lsl 2]
	add	x1, x1, 1
	add	x2, x3, x2
	ldr	w0, [x6, x2, lsl 2]
	cbnz	w0, .L15
	ret
	.p2align 2,,3
.L14:
	add	x7, x7, 1
	cmp	w5, w7
	bgt	.L16
.L7:
	mov	w0, 1
	ret
	.cfi_endproc
.LFE0:
	.size	_Z9is_cliquei, .-_Z9is_cliquei
	.align	2
	.p2align 4,,11
	.global	_Z10maxCliquesii
	.type	_Z10maxCliquesii, %function
_Z10maxCliquesii:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -240]!
	.cfi_def_cfa_offset 240
	.cfi_offset 29, -240
	.cfi_offset 30, -232
	mov	w0, 0
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -224
	.cfi_offset 20, -216
	adrp	x19, .LANCHOR0
	add	x19, x19, :lo12:.LANCHOR0
	ldr	w30, [x19, 3728]
	cmp	w30, 0
	ble	.L17
	mov	w13, w1
	add	w1, w1, 1
	add	w10, w13, 7
	str	w1, [sp, 136]
	sxtw	x1, w13
	add	w15, w13, 4
	add	w9, w13, 6
	add	w11, w13, 8
	add	w8, w13, 5
	add	w12, w13, 9
	add	x14, x19, 128
	mov	w2, w10
	stp	x27, x28, [sp, 80]
	.cfi_offset 28, -152
	.cfi_offset 27, -160
	add	w27, w13, 2
	add	w28, w13, 3
	str	x1, [sp, 128]
	mov	w1, 1
	mov	w18, w15
	mov	w10, w9
	mov	x20, x14
	mov	w15, w30
	mov	w14, w27
	mov	w9, w2
	stp	x21, x22, [sp, 32]
	.cfi_offset 22, -200
	.cfi_offset 21, -208
	mov	w21, w11
	mov	w11, w8
	str	w13, [sp, 96]
	mov	w13, w28
	str	w1, [sp, 100]
	mov	w1, w12
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -184
	.cfi_offset 23, -192
	stp	x25, x26, [sp, 64]
	.cfi_offset 26, -168
	.cfi_offset 25, -176
.L63:
	ldr	w3, [sp, 100]
	ldr	x2, [sp, 128]
	str	w3, [x19, x2, lsl 2]
	ldr	w2, [sp, 136]
	cmp	w2, 1
	ble	.L19
	ldr	w2, [sp, 96]
	mov	x6, 1
	sub	w7, w2, #1
	ldr	w2, [sp, 96]
	cmp	w2, w6
	ble	.L19
.L147:
	ldrsw	x8, [x19, x6, lsl 2]
	sub	w5, w7, w6
	add	x3, x6, 3
	add	x2, x6, 2
	add	x5, x5, x3
	lsl	x4, x8, 4
	sub	x4, x4, x8
	lsl	x4, x4, 1
	b	.L21
	.p2align 2,,3
.L146:
	cmp	x5, x2
	beq	.L145
.L21:
	add	x3, x19, x2, lsl 2
	add	x2, x2, 1
	ldrsw	x3, [x3, -4]
	add	x3, x4, x3
	ldr	w3, [x20, x3, lsl 2]
	cbnz	w3, .L146
	ldr	w2, [sp, 100]
	add	w2, w2, 1
	str	w2, [sp, 100]
	cmp	w2, w15
	ble	.L63
.L150:
	ldp	x21, x22, [sp, 32]
	.cfi_restore 22
	.cfi_restore 21
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
	ldp	x25, x26, [sp, 64]
	.cfi_restore 26
	.cfi_restore 25
	ldp	x27, x28, [sp, 80]
	.cfi_restore 28
	.cfi_restore 27
.L17:
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 240
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L145:
	.cfi_def_cfa_offset 240
	.cfi_offset 19, -224
	.cfi_offset 20, -216
	.cfi_offset 21, -208
	.cfi_offset 22, -200
	.cfi_offset 23, -192
	.cfi_offset 24, -184
	.cfi_offset 25, -176
	.cfi_offset 26, -168
	.cfi_offset 27, -160
	.cfi_offset 28, -152
	.cfi_offset 29, -240
	.cfi_offset 30, -232
	ldr	w2, [sp, 96]
	add	x6, x6, 1
	cmp	w2, w6
	bgt	.L147
.L19:
	ldr	w2, [sp, 96]
	mov	w17, 0
	cmp	w2, w0
	csel	w0, w2, w0, ge
	str	w0, [sp, 228]
	cmp	w15, 0
	ble	.L71
	ldrsw	x0, [sp, 136]
	mov	w24, w11
	mov	w8, 1
	mov	w11, w15
	mov	w12, w18
	mov	w15, w14
	mov	w23, w10
	mov	w22, w9
	mov	w14, w8
	mov	w17, 0
	str	x0, [sp, 120]
.L62:
	ldr	x0, [sp, 120]
	str	w14, [x19, x0, lsl 2]
	cmp	w15, 1
	ble	.L23
	ldr	w5, [sp, 96]
	mov	x4, 2
	add	x5, x5, x4
	cmp	x5, x4
	beq	.L23
.L151:
	add	x2, x19, x4, lsl 2
	mov	x0, x4
	ldrsw	x2, [x2, -4]
	lsl	x3, x2, 4
	sub	x3, x3, x2
	lsl	x3, x3, 1
	b	.L25
	.p2align 2,,3
.L149:
	cmp	w15, w0
	ble	.L148
.L25:
	ldrsw	x2, [x19, x0, lsl 2]
	add	x0, x0, 1
	add	x2, x3, x2
	ldr	w2, [x20, x2, lsl 2]
	cbnz	w2, .L149
	add	w14, w14, 1
	cmp	w14, w11
	ble	.L62
.L154:
	mov	w14, w15
	mov	w18, w12
	mov	w15, w11
	mov	w10, w23
	mov	w9, w22
	mov	w11, w24
.L71:
	ldr	w0, [sp, 228]
	ldr	w2, [sp, 100]
	cmp	w0, w17
	add	w2, w2, 1
	str	w2, [sp, 100]
	csel	w0, w0, w17, ge
	cmp	w2, w15
	ble	.L63
	b	.L150
	.p2align 2,,3
.L148:
	add	x4, x4, 1
	cmp	x5, x4
	bne	.L151
.L23:
	ldr	w0, [sp, 136]
	mov	w5, 0
	cmp	w0, w17
	csel	w0, w0, w17, ge
	str	w0, [sp, 152]
	cmp	w11, 0
	ble	.L70
	mov	w10, 1
	mov	w26, w13
	mov	w18, w10
	mov	w25, w12
	sxtw	x0, w15
	mov	w5, 0
	str	x0, [sp, 112]
	str	w15, [sp, 140]
	str	w14, [sp, 232]
.L61:
	ldr	x0, [sp, 112]
	str	w18, [x19, x0, lsl 2]
	cmp	w26, 1
	ble	.L27
	mov	x4, 2
	cmp	w26, w4
	ble	.L27
.L155:
	add	x2, x19, x4, lsl 2
	mov	x0, x4
	ldrsw	x2, [x2, -4]
	lsl	x3, x2, 4
	sub	x3, x3, x2
	lsl	x3, x3, 1
	b	.L29
	.p2align 2,,3
.L153:
	cmp	w26, w0
	ble	.L152
.L29:
	ldrsw	x2, [x19, x0, lsl 2]
	add	x0, x0, 1
	add	x2, x3, x2
	ldr	w2, [x20, x2, lsl 2]
	cbnz	w2, .L153
	add	w18, w18, 1
	cmp	w18, w11
	ble	.L61
.L158:
	ldr	w15, [sp, 140]
	mov	w13, w26
	ldr	w14, [sp, 232]
	mov	w12, w25
.L70:
	ldr	w0, [sp, 152]
	add	w14, w14, 1
	cmp	w0, w5
	csel	w17, w0, w5, ge
	cmp	w14, w11
	ble	.L62
	b	.L154
	.p2align 2,,3
.L152:
	add	x4, x4, 1
	cmp	w26, w4
	bgt	.L155
.L27:
	ldr	w0, [sp, 140]
	mov	w7, 0
	cmp	w0, w5
	csel	w0, w0, w5, ge
	str	w0, [sp, 148]
	cmp	w11, 0
	ble	.L69
	str	w18, [sp, 236]
	mov	w18, w26
	sxtw	x0, w26
	mov	w7, 0
	mov	w15, 1
	str	x0, [sp, 104]
.L60:
	ldr	x0, [sp, 104]
	str	w15, [x19, x0, lsl 2]
	cmp	w25, 1
	ble	.L31
	mov	x4, 2
	cmp	w25, w4
	ble	.L31
.L159:
	add	x2, x19, x4, lsl 2
	mov	x0, x4
	ldrsw	x2, [x2, -4]
	lsl	x3, x2, 4
	sub	x3, x3, x2
	lsl	x3, x3, 1
	b	.L33
	.p2align 2,,3
.L157:
	cmp	w25, w0
	ble	.L156
.L33:
	ldrsw	x2, [x19, x0, lsl 2]
	add	x0, x0, 1
	add	x2, x3, x2
	ldr	w2, [x20, x2, lsl 2]
	cbnz	w2, .L157
	add	w15, w15, 1
	cmp	w15, w11
	ble	.L60
.L162:
	mov	w26, w18
	ldr	w18, [sp, 236]
.L69:
	ldr	w0, [sp, 148]
	add	w18, w18, 1
	cmp	w7, w0
	csel	w5, w7, w0, ge
	cmp	w18, w11
	ble	.L61
	b	.L158
	.p2align 2,,3
.L156:
	add	x4, x4, 1
	cmp	w25, w4
	bgt	.L159
.L31:
	cmp	w18, w7
	mov	w5, 0
	csel	w0, w18, w7, ge
	str	w0, [sp, 144]
	cmp	w11, 0
	ble	.L68
	sxtw	x13, w25
	mov	w14, w25
	mov	w5, 0
	mov	w4, 1
.L59:
	str	w4, [x19, x13, lsl 2]
	cmp	w24, 1
	ble	.L35
	mov	x7, 2
	cmp	w24, w7
	ble	.L35
.L163:
	add	x2, x19, x7, lsl 2
	mov	x0, x7
	ldrsw	x2, [x2, -4]
	lsl	x3, x2, 4
	sub	x3, x3, x2
	lsl	x3, x3, 1
	b	.L37
	.p2align 2,,3
.L161:
	cmp	w24, w0
	ble	.L160
.L37:
	ldrsw	x2, [x19, x0, lsl 2]
	add	x0, x0, 1
	add	x2, x3, x2
	ldr	w2, [x20, x2, lsl 2]
	cbnz	w2, .L161
	add	w4, w4, 1
	cmp	w4, w11
	ble	.L59
.L166:
	mov	w25, w14
.L68:
	ldr	w0, [sp, 144]
	add	w15, w15, 1
	cmp	w0, w5
	csel	w7, w0, w5, ge
	cmp	w15, w11
	ble	.L60
	b	.L162
	.p2align 2,,3
.L160:
	add	x7, x7, 1
	cmp	w24, w7
	bgt	.L163
.L35:
	cmp	w14, w5
	mov	w3, 0
	csel	w6, w14, w5, ge
	cmp	w11, 0
	ble	.L67
	sxtw	x10, w24
	mov	w12, w24
	mov	w3, 0
	mov	w25, 1
.L58:
	str	w25, [x19, x10, lsl 2]
	cmp	w23, 1
	ble	.L39
	mov	x7, 2
	cmp	w23, w7
	ble	.L39
.L167:
	add	x2, x19, x7, lsl 2
	mov	x0, x7
	ldrsw	x2, [x2, -4]
	lsl	x5, x2, 4
	sub	x5, x5, x2
	lsl	x5, x5, 1
	b	.L41
	.p2align 2,,3
.L165:
	cmp	w23, w0
	ble	.L164
.L41:
	ldrsw	x2, [x19, x0, lsl 2]
	add	x0, x0, 1
	add	x2, x5, x2
	ldr	w2, [x20, x2, lsl 2]
	cbnz	w2, .L165
	add	w25, w25, 1
	cmp	w25, w11
	ble	.L58
.L170:
	mov	w24, w12
.L67:
	cmp	w6, w3
	add	w4, w4, 1
	csel	w5, w6, w3, ge
	cmp	w4, w11
	ble	.L59
	b	.L166
	.p2align 2,,3
.L164:
	add	x7, x7, 1
	cmp	w23, w7
	bgt	.L167
.L39:
	cmp	w12, w3
	mov	w17, 0
	csel	w24, w12, w3, ge
	cmp	w11, 0
	ble	.L66
	sxtw	x7, w23
	mov	w5, w23
	mov	w8, w24
	mov	w9, w25
	mov	w17, 0
	mov	w28, 1
.L57:
	str	w28, [x19, x7, lsl 2]
	cmp	w22, 1
	ble	.L43
	mov	x16, 2
	cmp	w22, w16
	ble	.L43
.L171:
	add	x2, x19, x16, lsl 2
	mov	x0, x16
	ldrsw	x2, [x2, -4]
	lsl	x3, x2, 4
	sub	x3, x3, x2
	lsl	x3, x3, 1
	b	.L45
	.p2align 2,,3
.L169:
	cmp	w22, w0
	ble	.L168
.L45:
	ldrsw	x2, [x19, x0, lsl 2]
	add	x0, x0, 1
	add	x2, x3, x2
	ldr	w2, [x20, x2, lsl 2]
	cbnz	w2, .L169
	add	w28, w28, 1
	cmp	w28, w11
	ble	.L57
.L174:
	mov	w23, w5
	mov	w24, w8
	mov	w25, w9
.L66:
	cmp	w24, w17
	add	w25, w25, 1
	csel	w3, w24, w17, ge
	cmp	w25, w11
	ble	.L58
	b	.L170
	.p2align 2,,3
.L168:
	add	x16, x16, 1
	cmp	w22, w16
	bgt	.L171
.L43:
	cmp	w17, w5
	csel	w3, w17, w5, ge
	mov	w17, 0
	cmp	w11, 0
	ble	.L65
	mov	w0, w28
	sxtw	x24, w22
	mov	w28, w18
	mov	w18, w0
	mov	w17, 0
	mov	w27, 1
.L56:
	str	w27, [x19, x24, lsl 2]
	cmp	w21, 1
	ble	.L47
	mov	x23, 2
	cmp	w21, w23
	ble	.L47
.L175:
	add	x2, x19, x23, lsl 2
	mov	x0, x23
	ldrsw	x2, [x2, -4]
	lsl	x16, x2, 4
	sub	x16, x16, x2
	lsl	x16, x16, 1
	b	.L49
	.p2align 2,,3
.L173:
	cmp	w21, w0
	ble	.L172
.L49:
	ldrsw	x2, [x19, x0, lsl 2]
	add	x0, x0, 1
	add	x2, x16, x2
	ldr	w2, [x20, x2, lsl 2]
	cbnz	w2, .L173
	add	w27, w27, 1
	cmp	w27, w11
	ble	.L56
.L178:
	mov	w0, w18
	mov	w18, w28
	mov	w28, w0
.L65:
	cmp	w3, w17
	add	w28, w28, 1
	csel	w17, w3, w17, ge
	cmp	w28, w11
	ble	.L57
	b	.L174
	.p2align 2,,3
.L172:
	add	x23, x23, 1
	cmp	w21, w23
	bgt	.L175
.L47:
	cmp	w22, w17
	csel	w26, w22, w17, ge
	mov	w17, 0
	cmp	w11, 0
	ble	.L64
	sxtw	x25, w21
	mov	w17, 0
	mov	w23, 1
.L55:
	str	w23, [x19, x25, lsl 2]
	cmp	w1, 1
	ble	.L51
	mov	x30, 2
	cmp	w1, w30
	ble	.L51
.L179:
	add	x2, x19, x30, lsl 2
	mov	x0, x30
	ldrsw	x2, [x2, -4]
	lsl	x16, x2, 4
	sub	x16, x16, x2
	lsl	x16, x16, 1
	b	.L53
	.p2align 2,,3
.L177:
	cmp	w1, w0
	ble	.L176
.L53:
	ldrsw	x2, [x19, x0, lsl 2]
	add	x0, x0, 1
	add	x2, x16, x2
	ldr	w2, [x20, x2, lsl 2]
	cbnz	w2, .L177
	add	w23, w23, 1
	cmp	w23, w11
	ble	.L55
.L64:
	cmp	w26, w17
	add	w27, w27, 1
	csel	w17, w26, w17, ge
	cmp	w27, w11
	ble	.L56
	b	.L178
	.p2align 2,,3
.L176:
	add	x30, x30, 1
	cmp	w1, w30
	bgt	.L179
.L51:
	cmp	w21, w17
	mov	w0, w23
	csel	w2, w21, w17, ge
	stp	w2, w1, [sp, 156]
	stp	w14, w15, [sp, 164]
	add	w23, w23, 1
	stp	w12, w6, [sp, 172]
	stp	w4, w18, [sp, 180]
	stp	w5, w8, [sp, 188]
	str	w9, [sp, 196]
	stp	x13, x10, [sp, 200]
	str	x7, [sp, 216]
	str	w3, [sp, 224]
	bl	_Z10maxCliquesii
	ldp	w2, w1, [sp, 156]
	ldr	w11, [x19, 3728]
	cmp	w2, w0
	ldr	w9, [sp, 196]
	ldp	w14, w15, [sp, 164]
	csel	w17, w2, w0, ge
	ldp	w12, w6, [sp, 172]
	ldp	w4, w18, [sp, 180]
	ldp	w5, w8, [sp, 188]
	ldr	w3, [sp, 224]
	ldp	x13, x10, [sp, 200]
	ldr	x7, [sp, 216]
	cmp	w23, w11
	ble	.L55
	b	.L64
	.cfi_endproc
.LFE1:
	.size	_Z10maxCliquesii, .-_Z10maxCliquesii
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -96]!
	.cfi_def_cfa_offset 96
	.cfi_offset 29, -96
	.cfi_offset 30, -88
	mov	x13, 4864
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	stp	x21, x22, [sp, 32]
	stp	x23, x24, [sp, 48]
	stp	x25, x26, [sp, 64]
	stp	x27, x28, [sp, 80]
	sub	sp, sp, x13
	.cfi_def_cfa_offset 4960
	.cfi_offset 19, -80
	.cfi_offset 20, -72
	.cfi_offset 21, -64
	.cfi_offset 22, -56
	.cfi_offset 23, -48
	.cfi_offset 24, -40
	.cfi_offset 25, -32
	.cfi_offset 26, -24
	.cfi_offset 27, -16
	.cfi_offset 28, -8
	str	xzr, [sp, 1024]
	adrp	x0, :got:__stack_chk_guard
	adrp	x20, .LANCHOR0
	add	x23, x20, :lo12:.LANCHOR0
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	add	x21, sp, 56
	mov	x19, x21
	mov	w22, 0
	ldr	x1, [x0]
	str	x1, [sp, 4856]
	mov	x1, 0
	bl	getint
	str	w0, [x23, 3728]
	bl	getint
	str	w0, [x23, 3732]
	cmp	w0, 0
	ble	.L185
	.p2align 3,,7
.L184:
	bl	getint
	str	w0, [x19]
	add	w22, w22, 1
	add	x19, x19, 8
	bl	getint
	str	w0, [x19, -4]
	ldr	w1, [x23, 3732]
	cmp	w1, w22
	bgt	.L184
	cmp	w1, 0
	ble	.L185
	sub	w1, w1, #1
	add	x2, x21, 8
	add	x6, x20, :lo12:.LANCHOR0
	mov	w7, 1
	add	x5, x2, w1, uxtw 3
	add	x6, x6, 128
	b	.L186
	.p2align 2,,3
.L476:
	add	x2, x2, 8
.L186:
	ldpsw	x3, x4, [x21]
	mov	x21, x2
	lsl	x1, x3, 4
	lsl	x0, x4, 4
	sub	x1, x1, x3
	sub	x0, x0, x4
	add	x1, x4, x1, lsl 1
	add	x0, x3, x0, lsl 1
	str	w7, [x6, x1, lsl 2]
	str	w7, [x6, x0, lsl 2]
	cmp	x5, x2
	bne	.L476
.L185:
	add	x20, x20, :lo12:.LANCHOR0
	mov	w25, 0
	add	x19, x20, 128
	mov	w10, 1
	ldr	w16, [x20, 3728]
	cmp	w16, 0
	ble	.L183
.L182:
	mov	w1, w10
	mov	w9, 0
	mov	w28, 1
	str	w10, [x20, 4]
.L214:
	sbfiz	x0, x1, 4, 32
	str	w28, [x20, 8]
	sub	x0, x0, w1, sxtw
	lsl	x0, x0, 1
	add	x0, x0, w28, sxtw
	ldr	w17, [x19, x0, lsl 2]
	cbz	w17, .L187
	mov	w7, 0
	cmp	w16, 0
	ble	.L188
	mov	w15, w28
	mov	w2, 1
.L212:
	str	w2, [x20, 12]
	ldr	w1, [x20, 4]
	cbz	w17, .L189
	sbfiz	x0, x1, 4, 32
	sxtw	x3, w2
	sub	x0, x0, w1, sxtw
	add	x0, x3, x0, lsl 1
	ldr	w0, [x19, x0, lsl 2]
	cbz	w0, .L189
	sxtw	x1, w15
	sbfiz	x0, x15, 4, 32
	sub	x0, x0, x1
	add	x0, x3, x0, lsl 1
	ldr	w0, [x19, x0, lsl 2]
	cbz	w0, .L189
	cmp	w7, 3
	mov	w0, 3
	mov	w8, 0
	csel	w7, w7, w0, ge
	cmp	w16, 0
	ble	.L190
	mov	w27, 1
.L211:
	str	w27, [x20, 16]
	ldr	w4, [x20, 4]
	cbz	w17, .L191
	sbfiz	x0, x4, 4, 32
	ldrsw	x3, [x20, 12]
	sub	x0, x0, w4, sxtw
	lsl	x0, x0, 1
	add	x4, x0, x3
	ldr	w4, [x19, x4, lsl 2]
	cbz	w4, .L191
	sxtw	x4, w27
	add	x0, x0, x4
	ldr	w0, [x19, x0, lsl 2]
	cbz	w0, .L191
	lsl	x0, x1, 4
	ldr	w5, [x20, 8]
	sub	x0, x0, x1
	add	x0, x3, x0, lsl 1
	ldr	w0, [x19, x0, lsl 2]
	cbz	w0, .L191
	sbfiz	x0, x5, 4, 32
	sub	x0, x0, w5, sxtw
	add	x0, x4, x0, lsl 1
	ldr	w0, [x19, x0, lsl 2]
	cbz	w0, .L191
	lsl	x0, x3, 4
	sub	x0, x0, x3
	add	x0, x4, x0, lsl 1
	ldr	w0, [x19, x0, lsl 2]
	cbz	w0, .L191
	cmp	w8, 4
	mov	w0, 4
	mov	w6, 0
	csel	w8, w8, w0, ge
	cmp	w16, 0
	ble	.L192
	mov	w26, 1
.L210:
	str	w26, [x20, 20]
	ldr	w4, [x20, 4]
	cbz	w17, .L193
	sbfiz	x0, x4, 4, 32
	ldrsw	x3, [x20, 12]
	sub	x0, x0, w4, sxtw
	lsl	x0, x0, 1
	add	x4, x0, x3
	ldr	w4, [x19, x4, lsl 2]
	cbz	w4, .L193
	ldrsw	x4, [x20, 16]
	add	x5, x0, x4
	ldr	w5, [x19, x5, lsl 2]
	cbz	w5, .L193
	sxtw	x5, w26
	add	x0, x0, x5
	ldr	w0, [x19, x0, lsl 2]
	cbz	w0, .L193
	lsl	x0, x1, 4
	ldr	w12, [x20, 8]
	sub	x0, x0, x1
	add	x0, x3, x0, lsl 1
	ldr	w0, [x19, x0, lsl 2]
	cbz	w0, .L193
	sbfiz	x0, x12, 4, 32
	sub	x0, x0, w12, sxtw
	lsl	x0, x0, 1
	add	x12, x0, x4
	ldr	w12, [x19, x12, lsl 2]
	cbz	w12, .L193
	add	x0, x0, x5
	ldr	w0, [x19, x0, lsl 2]
	cbz	w0, .L193
	lsl	x0, x3, 4
	sub	x0, x0, x3
	lsl	x0, x0, 1
	add	x3, x0, x4
	ldr	w3, [x19, x3, lsl 2]
	cbz	w3, .L193
	add	x0, x0, x5
	ldr	w0, [x19, x0, lsl 2]
	cbz	w0, .L193
	lsl	x0, x4, 4
	sub	x0, x0, x4
	add	x0, x5, x0, lsl 1
	ldr	w0, [x19, x0, lsl 2]
	cbz	w0, .L193
	cmp	w6, 5
	mov	w0, 5
	mov	w4, 0
	csel	w6, w6, w0, ge
	cmp	w16, 0
	ble	.L194
	mov	w24, 1
.L209:
	str	w24, [x20, 24]
	ldr	w5, [x20, 4]
	cbz	w17, .L195
	sbfiz	x0, x5, 4, 32
	ldrsw	x3, [x20, 12]
	sub	x0, x0, w5, sxtw
	lsl	x0, x0, 1
	add	x5, x0, x3
	ldr	w5, [x19, x5, lsl 2]
	cbz	w5, .L195
	ldrsw	x5, [x20, 16]
	add	x12, x0, x5
	ldr	w12, [x19, x12, lsl 2]
	cbz	w12, .L195
	ldrsw	x12, [x20, 20]
	add	x13, x0, x12
	ldr	w13, [x19, x13, lsl 2]
	cbz	w13, .L195
	sxtw	x13, w24
	add	x0, x0, x13
	ldr	w0, [x19, x0, lsl 2]
	cbz	w0, .L195
	lsl	x0, x1, 4
	ldr	w14, [x20, 8]
	sub	x0, x0, x1
	add	x0, x3, x0, lsl 1
	ldr	w0, [x19, x0, lsl 2]
	cbz	w0, .L195
	sbfiz	x0, x14, 4, 32
	sub	x0, x0, w14, sxtw
	lsl	x0, x0, 1
	add	x14, x0, x5
	ldr	w14, [x19, x14, lsl 2]
	cbz	w14, .L195
	add	x14, x0, x12
	ldr	w14, [x19, x14, lsl 2]
	cbz	w14, .L195
	add	x0, x0, x13
	ldr	w0, [x19, x0, lsl 2]
	cbz	w0, .L195
	lsl	x0, x3, 4
	sub	x0, x0, x3
	add	x0, x5, x0, lsl 1
	ldr	w0, [x19, x0, lsl 2]
	cbz	w0, .L195
	lsl	x0, x3, 4
	sub	x0, x0, x3
	lsl	x0, x0, 1
	add	x3, x0, x12
	ldr	w3, [x19, x3, lsl 2]
	cbz	w3, .L195
	add	x0, x0, x13
	ldr	w0, [x19, x0, lsl 2]
	cbz	w0, .L195
	lsl	x0, x5, 4
	sub	x0, x0, x5
	lsl	x0, x0, 1
	add	x3, x0, x12
	ldr	w3, [x19, x3, lsl 2]
	cbz	w3, .L195
	add	x0, x0, x13
	ldr	w0, [x19, x0, lsl 2]
	cbz	w0, .L195
	lsl	x0, x12, 4
	sub	x0, x0, x12
	add	x0, x13, x0, lsl 1
	ldr	w0, [x19, x0, lsl 2]
	cbz	w0, .L195
	cmp	w4, 6
	mov	w0, 6
	mov	w3, 0
	csel	w4, w4, w0, ge
	cmp	w16, 0
	ble	.L196
	mov	w23, 1
.L208:
	str	w23, [x20, 28]
	ldr	w12, [x20, 4]
	cbz	w17, .L197
	sbfiz	x0, x12, 4, 32
	ldrsw	x5, [x20, 12]
	sub	x0, x0, w12, sxtw
	lsl	x0, x0, 1
	add	x12, x0, x5
	ldr	w12, [x19, x12, lsl 2]
	cbz	w12, .L197
	ldrsw	x12, [x20, 16]
	add	x13, x0, x12
	ldr	w13, [x19, x13, lsl 2]
	cbz	w13, .L197
	ldrsw	x13, [x20, 20]
	add	x14, x0, x13
	ldr	w14, [x19, x14, lsl 2]
	cbz	w14, .L197
	ldrsw	x14, [x20, 24]
	add	x18, x0, x14
	ldr	w18, [x19, x18, lsl 2]
	cbz	w18, .L197
	sxtw	x18, w23
	add	x0, x0, x18
	ldr	w0, [x19, x0, lsl 2]
	cbz	w0, .L197
	lsl	x21, x1, 4
	ldr	w0, [x20, 8]
	sub	x1, x21, x1
	add	x1, x5, x1, lsl 1
	ldr	w1, [x19, x1, lsl 2]
	cbz	w1, .L197
	sxtw	x1, w0
	sbfiz	x0, x0, 4, 32
	sub	x0, x0, x1
	lsl	x0, x0, 1
	add	x21, x0, x12
	ldr	w21, [x19, x21, lsl 2]
	cbz	w21, .L197
	add	x21, x0, x13
	ldr	w21, [x19, x21, lsl 2]
	cbz	w21, .L197
	add	x0, x0, x14
	ldr	w0, [x19, x0, lsl 2]
	cbz	w0, .L197
	lsl	x0, x1, 4
	sub	x0, x0, x1
	add	x0, x18, x0, lsl 1
	ldr	w0, [x19, x0, lsl 2]
	cbz	w0, .L197
	lsl	x0, x5, 4
	sub	x0, x0, x5
	lsl	x0, x0, 1
	add	x1, x0, x12
	ldr	w1, [x19, x1, lsl 2]
	cbz	w1, .L197
	add	x1, x0, x13
	ldr	w1, [x19, x1, lsl 2]
	cbz	w1, .L197
	add	x1, x0, x14
	ldr	w1, [x19, x1, lsl 2]
	cbz	w1, .L197
	add	x0, x0, x18
	ldr	w0, [x19, x0, lsl 2]
	cbz	w0, .L197
	lsl	x0, x12, 4
	sub	x0, x0, x12
	lsl	x0, x0, 1
	add	x1, x0, x13
	ldr	w1, [x19, x1, lsl 2]
	cbz	w1, .L197
	add	x1, x0, x14
	ldr	w1, [x19, x1, lsl 2]
	cbz	w1, .L197
	add	x0, x0, x18
	ldr	w0, [x19, x0, lsl 2]
	cbz	w0, .L197
	lsl	x0, x13, 4
	sub	x0, x0, x13
	add	x0, x14, x0, lsl 1
	ldr	w0, [x19, x0, lsl 2]
	cbz	w0, .L197
	mov	x0, 30
	madd	x13, x13, x0, x18
	ldr	w0, [x19, x13, lsl 2]
	cbz	w0, .L197
	mov	x0, 30
	madd	x14, x14, x0, x18
	ldr	w0, [x19, x14, lsl 2]
	cbz	w0, .L197
	cmp	w3, 7
	mov	w0, 7
	mov	w5, 0
	csel	w3, w3, w0, ge
	cmp	w16, 0
	ble	.L198
	mov	w22, 1
	mov	w12, 8
.L207:
	mov	x1, x20
	str	w22, [x20, 32]
	mov	w14, w17
	mov	w18, w15
	mov	w13, 9
	ldr	w0, [x1, 4]
	cbz	w14, .L199
.L477:
	cmp	w13, 15
	beq	.L200
	sxtw	x14, w0
	sbfiz	x0, x0, 4, 32
	sub	x0, x0, x14
	ldrsw	x21, [x1, 12]
	lsl	x0, x0, 1
	add	x21, x0, x21
	ldr	w21, [x19, x21, lsl 2]
	cbz	w21, .L199
	cmp	w13, 14
	beq	.L201
	ldrsw	x21, [x1, 16]
	add	x21, x0, x21
	ldr	w21, [x19, x21, lsl 2]
	cbz	w21, .L199
	cmp	w13, 13
	beq	.L201
	ldrsw	x21, [x1, 20]
	add	x21, x0, x21
	ldr	w21, [x19, x21, lsl 2]
	cbz	w21, .L199
	cmp	w13, 12
	beq	.L201
	ldrsw	x21, [x1, 24]
	add	x0, x0, x21
	ldr	w0, [x19, x0, lsl 2]
	cbz	w0, .L199
	cmp	w13, 11
	beq	.L201
	lsl	x0, x14, 4
	ldrsw	x21, [x1, 28]
	sub	x0, x0, x14
	lsl	x0, x0, 1
	add	x14, x0, x21
	ldr	w14, [x19, x14, lsl 2]
	cbz	w14, .L199
	cmp	w13, 10
	beq	.L201
	ldrsw	x14, [x1, 32]
	add	x0, x0, x14
	ldr	w0, [x19, x0, lsl 2]
	cbz	w0, .L199
.L201:
	sbfiz	x0, x18, 4, 32
	ldr	w14, [x1, 12]
	sub	x0, x0, w18, sxtw
	add	x1, x1, 4
	mov	w18, w14
	add	w13, w13, 1
	lsl	x0, x0, 1
	add	x14, x0, w14, sxtw
	ldr	w0, [x1, 4]
	ldr	w14, [x19, x14, lsl 2]
	cbnz	w14, .L477
	.p2align 3,,7
.L199:
	add	w22, w22, 1
	cmp	w22, w16
	bgt	.L198
	ldrsw	x1, [x20, 4]
	ldr	w15, [x20, 8]
	lsl	x0, x1, 4
	sub	x0, x0, x1
	lsl	x0, x0, 1
	add	x0, x0, w15, sxtw
	ldr	w17, [x19, x0, lsl 2]
	b	.L207
	.p2align 2,,3
.L198:
	cmp	w3, w5
	csel	w3, w3, w5, ge
.L197:
	add	w23, w23, 1
	cmp	w23, w16
	bgt	.L196
	ldrsw	x1, [x20, 4]
	ldr	w15, [x20, 8]
	lsl	x0, x1, 4
	sub	x0, x0, x1
	sxtw	x1, w15
	add	x0, x1, x0, lsl 1
	ldr	w17, [x19, x0, lsl 2]
	b	.L208
	.p2align 2,,3
.L196:
	cmp	w4, w3
	csel	w4, w4, w3, ge
.L195:
	add	w24, w24, 1
	cmp	w24, w16
	bgt	.L194
	ldrsw	x1, [x20, 4]
	ldr	w15, [x20, 8]
	lsl	x0, x1, 4
	sub	x0, x0, x1
	sxtw	x1, w15
	add	x0, x1, x0, lsl 1
	ldr	w17, [x19, x0, lsl 2]
	b	.L209
	.p2align 2,,3
.L194:
	cmp	w6, w4
	csel	w6, w6, w4, ge
.L193:
	add	w26, w26, 1
	cmp	w26, w16
	bgt	.L192
	ldrsw	x1, [x20, 4]
	ldr	w15, [x20, 8]
	lsl	x0, x1, 4
	sub	x0, x0, x1
	sxtw	x1, w15
	add	x0, x1, x0, lsl 1
	ldr	w17, [x19, x0, lsl 2]
	b	.L210
.L192:
	cmp	w6, w8
	csel	w8, w6, w8, ge
.L191:
	add	w27, w27, 1
	cmp	w27, w16
	bgt	.L190
	ldrsw	x1, [x20, 4]
	ldr	w15, [x20, 8]
	lsl	x0, x1, 4
	sub	x0, x0, x1
	sxtw	x1, w15
	add	x0, x1, x0, lsl 1
	ldr	w17, [x19, x0, lsl 2]
	b	.L211
.L190:
	cmp	w7, w8
	csel	w7, w7, w8, ge
.L189:
	add	w2, w2, 1
	cmp	w2, w16
	bgt	.L188
	ldrsw	x1, [x20, 4]
	ldr	w15, [x20, 8]
	lsl	x0, x1, 4
	sub	x0, x0, x1
	lsl	x0, x0, 1
	add	x0, x0, w15, sxtw
	ldr	w17, [x19, x0, lsl 2]
	b	.L212
.L188:
	cmp	w9, 2
	mov	w0, 2
	csel	w0, w9, w0, ge
	cmp	w0, w7
	csel	w9, w0, w7, ge
.L187:
	add	w28, w28, 1
	cmp	w28, w16
	bgt	.L478
	ldr	w1, [x20, 4]
	b	.L214
.L478:
	cmp	w9, 0
	add	w10, w10, 1
	csinc	w9, w9, wzr, gt
	cmp	w25, w9
	csel	w25, w25, w9, ge
	cmp	w10, w16
	ble	.L182
.L183:
	mov	w0, w25
	bl	putint
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 4856]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L479
	mov	x13, 4864
	add	sp, sp, x13
	.cfi_remember_state
	.cfi_def_cfa_offset 96
	mov	w0, 0
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x25, x26, [sp, 64]
	ldp	x27, x28, [sp, 80]
	ldp	x29, x30, [sp], 96
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 27
	.cfi_restore 28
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
.L200:
	.cfi_restore_state
	cmp	w5, 8
	mov	w13, 0
	csel	w5, w5, w12, ge
	mov	w21, 1
	cmp	w16, 0
	ble	.L205
	.p2align 3,,7
.L206:
	add	x1, x20, 4
	str	w21, [x20, 36]
	mov	w14, 10
	ldr	w0, [x1]
	cbz	w17, .L202
.L480:
	cmp	w14, 17
	beq	.L203
	sxtw	x17, w0
	sbfiz	x0, x0, 4, 32
	sub	x0, x0, x17
	ldrsw	x18, [x1, 8]
	lsl	x0, x0, 1
	add	x18, x0, x18
	ldr	w18, [x19, x18, lsl 2]
	cbz	w18, .L202
	cmp	w14, 16
	beq	.L204
	ldrsw	x18, [x1, 12]
	add	x18, x0, x18
	ldr	w18, [x19, x18, lsl 2]
	cbz	w18, .L202
	cmp	w14, 15
	beq	.L204
	ldrsw	x18, [x1, 16]
	add	x18, x0, x18
	ldr	w18, [x19, x18, lsl 2]
	cbz	w18, .L202
	cmp	w14, 14
	beq	.L204
	ldrsw	x18, [x1, 20]
	add	x0, x0, x18
	ldr	w0, [x19, x0, lsl 2]
	cbz	w0, .L202
	cmp	w14, 13
	beq	.L204
	lsl	x0, x17, 4
	ldrsw	x18, [x1, 24]
	sub	x0, x0, x17
	lsl	x0, x0, 1
	add	x17, x0, x18
	ldr	w17, [x19, x17, lsl 2]
	cbz	w17, .L202
	cmp	w14, 12
	beq	.L204
	ldrsw	x17, [x1, 28]
	add	x17, x0, x17
	ldr	w17, [x19, x17, lsl 2]
	cbz	w17, .L202
	cmp	w14, 11
	beq	.L204
	ldrsw	x17, [x1, 32]
	add	x0, x0, x17
	ldr	w0, [x19, x0, lsl 2]
	cbz	w0, .L202
.L204:
	sbfiz	x0, x15, 4, 32
	ldr	w17, [x1, 8]
	sub	x0, x0, w15, sxtw
	add	x1, x1, 4
	mov	w15, w17
	add	w14, w14, 1
	lsl	x0, x0, 1
	add	x17, x0, w17, sxtw
	ldr	w0, [x1]
	ldr	w17, [x19, x17, lsl 2]
	cbnz	w17, .L480
	.p2align 3,,7
.L202:
	add	w21, w21, 1
	cmp	w21, w16
	bgt	.L205
	ldrsw	x1, [x20, 4]
	ldr	w15, [x20, 8]
	lsl	x0, x1, 4
	sub	x0, x0, x1
	lsl	x0, x0, 1
	add	x0, x0, w15, sxtw
	ldr	w17, [x19, x0, lsl 2]
	b	.L206
	.p2align 2,,3
.L205:
	cmp	w5, w13
	csel	w5, w5, w13, ge
	b	.L199
.L203:
	mov	w1, 10
	mov	w0, w21
	stp	w10, w9, [sp, 8]
	stp	w7, w2, [sp, 16]
	stp	w8, w6, [sp, 24]
	stp	w4, w3, [sp, 32]
	stp	w5, w13, [sp, 40]
	bl	_Z10maxCliquesii
	ldp	w5, w13, [sp, 40]
	mov	w1, 9
	ldr	w16, [x20, 3728]
	mov	w12, 8
	cmp	w13, 9
	csel	w13, w13, w1, ge
	cmp	w13, w0
	ldp	w10, w9, [sp, 8]
	csel	w13, w13, w0, ge
	ldp	w7, w2, [sp, 16]
	ldp	w8, w6, [sp, 24]
	ldp	w4, w3, [sp, 32]
	b	.L202
.L479:
	bl	__stack_chk_fail
	.cfi_endproc
.LFE2:
	.size	main, .-main
	.global	graph
	.global	m
	.global	n
	.global	store
	.bss
	.align	4
	.set	.LANCHOR0,. + 0
	.type	store, %object
	.size	store, 120
store:
	.zero	120
	.zero	8
	.type	graph, %object
	.size	graph, 3600
graph:
	.zero	3600
	.type	n, %object
	.size	n, 4
n:
	.zero	4
	.type	m, %object
	.size	m, 4
m:
	.zero	4
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
