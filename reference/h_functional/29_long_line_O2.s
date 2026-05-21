	.arch armv8-a
	.file	"29_long_line.cpp"
	.text
	.align	2
	.p2align 4,,11
	.type	_Z3fibi.part.0, %function
_Z3fibi.part.0:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -304]!
	.cfi_def_cfa_offset 304
	.cfi_offset 29, -304
	.cfi_offset 30, -296
	ubfx	x5, x0, 14, 1
	and	w13, w0, 1
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	ubfx	x8, x0, 1, 1
	ubfx	x3, x0, 2, 1
	stp	x21, x22, [sp, 32]
	ubfx	x7, x0, 3, 1
	ubfx	x10, x0, 4, 1
	stp	x23, x24, [sp, 48]
	ubfx	x18, x0, 5, 1
	ubfx	x6, x0, 6, 1
	stp	x25, x26, [sp, 64]
	ubfx	x4, x0, 7, 1
	.cfi_offset 19, -288
	.cfi_offset 20, -280
	.cfi_offset 21, -272
	.cfi_offset 22, -264
	.cfi_offset 23, -256
	.cfi_offset 24, -248
	.cfi_offset 25, -240
	.cfi_offset 26, -232
	ubfx	x22, x0, 8, 1
	stp	x27, x28, [sp, 80]
	.cfi_offset 27, -224
	.cfi_offset 28, -216
	ubfx	x23, x0, 9, 1
	ubfx	x27, x0, 10, 1
	str	x5, [sp, 104]
	ubfx	x24, x0, 11, 1
	ubfx	x2, x0, 12, 1
	ubfx	x1, x0, 13, 1
	ubfx	x5, x0, 15, 1
	tbnz	x0, 0, .L2
	cbnz	w8, .L410
	mov	w8, 1
	sub	w9, w8, w3
	cbnz	w3, .L411
	sub	w0, w8, w7
	cbnz	w7, .L412
	sub	w12, w8, w10
	cbnz	w10, .L413
	sub	w0, w8, w18
	str	w0, [sp, 116]
	cbnz	w18, .L414
	sub	w0, w8, w6
	str	w0, [sp, 112]
	stp	w8, w8, [sp, 152]
	mov	w21, w8
	str	w8, [sp, 232]
	mov	w11, w8
	str	wzr, [sp, 264]
	mov	w3, w8
	str	wzr, [sp, 268]
	mov	w9, w8
	str	wzr, [sp, 272]
	mov	w12, w8
	ldr	w30, [sp, 116]
	mov	w0, w8
	cbnz	w6, .L415
	str	wzr, [sp, 300]
	sub	w14, w8, w4
	ldr	w28, [sp, 112]
	cbnz	w4, .L416
	str	wzr, [sp, 296]
	sub	w6, w8, w22
	mov	w26, w14
	cbnz	w22, .L417
	str	wzr, [sp, 292]
	sub	w4, w8, w23
	mov	w25, w6
	cbnz	w23, .L418
.L31:
	str	wzr, [sp, 288]
	mov	w22, 1
	mov	w15, w4
	sub	w22, w22, w27
	cbnz	w27, .L419
.L35:
	str	wzr, [sp, 280]
	mov	w23, 1
	mov	w16, w22
	sub	w23, w23, w24
	cbnz	w24, .L420
.L39:
	str	wzr, [sp, 284]
	mov	w27, 1
	mov	w17, w23
	sub	w27, w27, w2
	cbnz	w2, .L421
.L43:
	str	wzr, [sp, 276]
	mov	w24, 1
	mov	w19, w27
	sub	w24, w24, w1
	cbnz	w1, .L422
.L47:
	ldr	w8, [sp, 104]
	mov	w2, 1
	str	wzr, [sp, 228]
	mov	w1, w24
	sub	w2, w2, w8
	cbnz	w5, .L423
.L223:
	ldr	w20, [sp, 104]
	mov	w5, w2
	mov	w8, 1
.L51:
	mov	w13, 1
	sub	w13, w13, w20
	mov	w20, w2
	add	w2, w5, w13, lsl 1
.L178:
	add	w1, w1, w2, lsl 1
	add	w1, w19, w1, lsl 1
	add	w1, w17, w1, lsl 1
	add	w1, w16, w1, lsl 1
	add	w1, w15, w1, lsl 1
	add	w1, w25, w1, lsl 1
	add	w1, w26, w1, lsl 1
	add	w1, w28, w1, lsl 1
	add	w1, w30, w1, lsl 1
	add	w1, w12, w1, lsl 1
	add	w1, w0, w1, lsl 1
	add	w0, w9, w1, lsl 1
	add	w0, w3, w0, lsl 1
	add	w0, w11, w0, lsl 1
	cmp	w0, 2
	ble	.L225
	stp	w10, w14, [sp, 236]
	stp	w7, w6, [sp, 244]
	stp	w4, w18, [sp, 252]
	str	w8, [sp, 260]
	bl	_Z3fibi.part.0
	mov	w19, w0
	and	w2, w0, 1
	asr	w28, w0, 15
	asr	w0, w0, 14
	str	w0, [sp, 184]
	ubfx	x0, x19, 14, 1
	str	x0, [sp, 176]
	asr	w0, w19, 13
	str	w0, [sp, 224]
	asr	w0, w19, 12
	str	w0, [sp, 188]
	ubfx	x0, x19, 12, 1
	str	x0, [sp, 160]
	asr	w0, w19, 11
	str	w0, [sp, 208]
	ubfx	x0, x19, 11, 1
	str	x0, [sp, 136]
	ubfx	x0, x19, 10, 1
	str	x0, [sp, 128]
	asr	w0, w19, 9
	str	w0, [sp, 220]
	asr	w0, w19, 8
	str	w0, [sp, 192]
	ubfx	x0, x19, 8, 1
	str	x0, [sp, 144]
	asr	w0, w19, 7
	str	w0, [sp, 196]
	asr	w0, w19, 6
	str	w0, [sp, 212]
	asr	w0, w19, 5
	str	w0, [sp, 216]
	asr	w0, w19, 4
	ldp	w10, w14, [sp, 236]
	str	w0, [sp, 200]
	ldp	w7, w6, [sp, 244]
	ubfx	x0, x19, 4, 1
	ldp	w4, w18, [sp, 252]
	ubfx	x13, x19, 13, 1
	ldr	w8, [sp, 260]
	asr	w12, w19, 10
	ubfx	x5, x19, 9, 1
	ubfx	x1, x19, 7, 1
	ubfx	x3, x19, 6, 1
	ubfx	x9, x19, 5, 1
	ubfx	x26, x19, 3, 1
	asr	w11, w19, 2
	asr	w25, w19, 1
	ubfx	x15, x19, 1, 1
	str	x0, [sp, 120]
	asr	w0, w19, 3
	str	w0, [sp, 204]
	ubfx	x0, x19, 2, 1
	str	x0, [sp, 168]
.L53:
	cbnz	w7, .L226
	ldr	w0, [sp, 264]
	cbnz	w0, .L54
.L176:
	cbnz	w10, .L56
.L174:
	ldr	w0, [sp, 268]
	cbnz	w0, .L58
.L172:
	ldr	w0, [sp, 272]
	cbnz	w0, .L60
.L170:
	ldr	w0, [sp, 300]
	cbnz	w0, .L62
.L168:
	ldr	w0, [sp, 296]
	cbnz	w0, .L64
.L166:
	ldr	w0, [sp, 292]
	cbnz	w0, .L66
.L164:
	ldr	w0, [sp, 288]
	cbnz	w0, .L68
.L162:
	ldr	w0, [sp, 280]
	cbnz	w0, .L70
.L160:
	ldr	w0, [sp, 284]
	cbnz	w0, .L72
.L158:
	ldr	w0, [sp, 276]
	cbnz	w0, .L74
.L156:
	ldr	w0, [sp, 228]
	cbnz	w0, .L76
.L154:
	ldr	w0, [sp, 104]
	cbnz	w0, .L78
.L79:
	add	w20, w20, w8, lsl 1
.L80:
	add	w0, w24, w20, lsl 1
	str	w11, [sp, 104]
	str	w12, [sp, 228]
	add	w0, w27, w0, lsl 1
	add	w0, w23, w0, lsl 1
	add	w0, w22, w0, lsl 1
	add	w0, w4, w0, lsl 1
	ldr	w4, [sp, 112]
	add	w0, w6, w0, lsl 1
	add	w0, w14, w0, lsl 1
	add	w0, w4, w0, lsl 1
	ldr	w4, [sp, 116]
	add	w0, w4, w0, lsl 1
	ldr	w4, [sp, 156]
	add	w0, w4, w0, lsl 1
	ldr	w4, [sp, 152]
	add	w0, w4, w0, lsl 1
	ldr	w4, [sp, 232]
	add	w0, w21, w0, lsl 1
	add	w0, w4, w0, lsl 1
	add	w0, w18, w0, lsl 1
	cmp	w0, 2
	ble	.L81
	stp	w9, w1, [sp, 112]
	stp	w5, w3, [sp, 152]
	str	w13, [sp, 232]
	bl	_Z3fibi.part.0
	ldr	w1, [sp, 208]
	asr	w7, w0, 11
	ldr	w11, [sp, 104]
	asr	w14, w0, 2
	ldp	w12, w13, [sp, 228]
	orr	w6, w7, w1
	ldr	w1, [sp, 168]
	orr	w17, w14, w11
	asr	w8, w0, 10
	asr	w4, w0, 5
	and	w14, w14, w1
	ldr	w1, [sp, 128]
	orr	w12, w8, w12
	asr	w11, w0, 7
	and	w8, w8, w1
	and	w1, w12, 1
	str	w1, [sp, 128]
	asr	w12, w0, 6
	ldr	w1, [sp, 216]
	asr	w2, w0, 1
	ldp	w5, w3, [sp, 152]
	orr	w23, w4, w1
	ldr	w1, [sp, 136]
	orr	w15, w2, w25
	and	w2, w2, w25
	asr	w16, w0, 3
	and	w7, w7, w1
	and	w1, w6, 1
	str	w1, [sp, 136]
	asr	w6, w0, 12
	ldr	w1, [sp, 212]
	and	w27, w19, w0
	ldr	w9, [sp, 112]
	and	w15, w15, 1
	orr	w21, w12, w1
	ldr	w1, [sp, 196]
	and	w12, w12, w3
	asr	w3, w0, 9
	orr	w24, w1, w11
	ldr	w1, [sp, 220]
	and	w9, w9, w4
	asr	w4, w0, 13
	orr	w25, w3, w1
	ldr	w1, [sp, 116]
	ldr	w10, [sp, 176]
	and	w5, w5, w3
	and	w11, w11, w1
	ldr	w1, [sp, 204]
	asr	w3, w0, 14
	and	w2, w2, 1
	orr	w18, w1, w16
	and	w16, w16, w26
	ldp	w1, w26, [sp, 188]
	and	w17, w17, 1
	and	w23, w23, 1
	and	w21, w21, 1
	orr	w22, w1, w6
	ldr	w1, [sp, 224]
	and	w24, w24, 1
	and	w25, w25, 1
	orr	w20, w4, w1
	ldr	w1, [sp, 160]
	and	w4, w4, w13
	asr	w13, w0, 4
	and	w6, w6, w1
	ldr	w1, [sp, 184]
	and	w18, w18, 1
	and	w22, w22, 1
	orr	w30, w3, w1
	ldr	w1, [sp, 200]
	and	w3, w3, w10
	asr	w10, w0, 8
	orr	w26, w10, w26
	orr	w1, w13, w1
	and	w1, w1, 1
	str	w26, [sp, 104]
	ldr	w26, [sp, 120]
	and	w20, w20, 1
	str	w1, [sp, 120]
	and	w30, w30, 1
	ldr	w1, [sp, 144]
	and	w13, w13, w26
	asr	w26, w0, 15
	str	w26, [sp, 112]
	and	w10, w10, w1
	and	w1, w26, w28
	ldr	w26, [sp, 104]
	and	w26, w26, 1
	str	w26, [sp, 144]
	ldr	w26, [sp, 112]
	orr	w28, w28, w26
	tbz	x27, 0, .L83
	cbnz	w2, .L424
.L211:
	cbz	w15, .L425
	cbnz	w14, .L282
	mov	w15, 0
	mov	w26, 0
	cbz	w17, .L150
.L85:
	cbnz	w16, .L281
	cbz	w18, .L147
.L87:
	cbnz	w13, .L280
	ldr	w0, [sp, 120]
	cbz	w0, .L144
.L89:
	cbnz	w9, .L279
	cbz	w23, .L141
.L91:
	cbnz	w12, .L278
	cbz	w21, .L138
.L93:
	cbnz	w11, .L426
	cbz	w24, .L135
.L95:
	cbnz	w10, .L427
	ldr	w0, [sp, 144]
	cbz	w0, .L132
.L97:
	cbnz	w5, .L428
	cbz	w25, .L129
.L99:
	cbnz	w8, .L429
	ldr	w0, [sp, 128]
	cbz	w0, .L126
.L101:
	cbnz	w7, .L430
	ldr	w0, [sp, 136]
	cbz	w0, .L123
.L103:
	cbnz	w6, .L431
	cbz	w22, .L120
.L105:
	cbnz	w4, .L432
	cbz	w20, .L117
.L107:
	cbnz	w3, .L433
	cbz	w30, .L114
.L109:
	cbnz	w1, .L269
	cbz	w28, .L269
.L111:
	add	w0, w3, w1, lsl 1
	ldp	x19, x20, [sp, 16]
	add	w0, w4, w0, lsl 1
	ldp	x21, x22, [sp, 32]
	add	w0, w6, w0, lsl 1
	ldp	x23, x24, [sp, 48]
	add	w0, w7, w0, lsl 1
	ldp	x25, x26, [sp, 64]
	add	w0, w8, w0, lsl 1
	ldp	x27, x28, [sp, 80]
	add	w0, w5, w0, lsl 1
	ldp	x29, x30, [sp], 304
	.cfi_remember_state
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
	add	w0, w10, w0, lsl 1
	add	w0, w11, w0, lsl 1
	add	w0, w12, w0, lsl 1
	add	w0, w9, w0, lsl 1
	add	w0, w13, w0, lsl 1
	add	w0, w16, w0, lsl 1
	add	w0, w15, w0, lsl 1
	add	w0, w14, w0, lsl 1
	ret
.L410:
	.cfi_restore_state
	cbnz	w3, .L4
	mov	w11, w8
	mov	w0, 0
.L5:
	str	w3, [sp, 232]
	cbz	w7, .L434
	mov	w21, w7
	mov	w3, w0
	mov	w9, 0
	mov	w7, 0
	b	.L7
	.p2align 2,,3
.L2:
	cbnz	w8, .L435
	cbnz	w3, .L212
	mov	w3, w13
	mov	w11, 0
	mov	w0, 0
	b	.L5
	.p2align 2,,3
.L435:
	cbz	w3, .L436
	mov	w21, w3
	mov	w9, w3
	mov	w13, w3
	mov	w11, 0
	str	wzr, [sp, 232]
.L180:
	cbnz	w7, .L213
	mov	w0, 1
	str	w0, [sp, 264]
.L8:
	cbnz	w10, .L296
	mov	w8, 1
	mov	w0, 0
	str	w8, [sp, 152]
.L11:
	cbnz	w18, .L295
	mov	w8, 1
	mov	w12, 0
	str	w8, [sp, 156]
	str	wzr, [sp, 268]
	b	.L14
	.p2align 2,,3
.L423:
	ldr	w5, [sp, 104]
	cbnz	w5, .L224
	mov	w20, w2
	mov	w8, 0
	b	.L178
	.p2align 2,,3
.L81:
	mov	w25, w5
	mov	w24, w1
	mov	w21, w3
	mov	w23, w9
	mov	w20, w13
	ldr	w22, [sp, 160]
	ldr	w17, [sp, 168]
	mov	w18, w26
	ldr	w30, [sp, 176]
	mov	w5, 0
	mov	w13, 0
	mov	w8, 0
	mov	w7, 0
	mov	w4, 0
	mov	w12, 0
	mov	w3, 0
	mov	w16, 0
	mov	w11, 0
	mov	w10, 0
	mov	w9, 0
	mov	w14, 0
	mov	w6, 0
	mov	w1, 0
	mov	w0, 1
	cbnz	w2, .L437
.L83:
	orr	w0, w19, w0
	and	w26, w0, 1
	tbz	x0, 0, .L152
	cbnz	w2, .L265
	cmp	w15, 0
	csel	w26, w26, w15, eq
.L153:
	mov	w0, w4
	mov	w19, w3
	mov	w4, w7
	mov	w3, w6
	mov	w7, w5
	mov	w6, w8
	mov	w5, w11
	mov	w8, w10
	mov	w11, w9
	mov	w10, w12
	mov	w9, w16
	mov	w12, w13
	mov	w16, w2
	mov	w13, w14
	cbz	w14, .L438
.L84:
	cbnz	w2, .L439
	mov	w14, w26
.L149:
	cbz	w9, .L440
.L86:
	cbnz	w13, .L441
	cbz	w12, .L442
.L88:
	cbnz	w9, .L443
	cbz	w11, .L444
.L90:
	cbnz	w12, .L445
	cbz	w10, .L446
.L92:
	cbnz	w11, .L447
	cbz	w5, .L448
.L94:
	cbnz	w10, .L449
	cbz	w8, .L450
.L96:
	cbnz	w5, .L451
	cbz	w7, .L452
.L98:
	cbnz	w8, .L453
	cbz	w6, .L454
.L100:
	cbnz	w7, .L455
	cbz	w4, .L456
.L102:
	cbnz	w6, .L457
	cbz	w3, .L458
.L104:
	cbnz	w4, .L459
	cbz	w0, .L460
.L106:
	cbnz	w3, .L461
	cbz	w19, .L462
.L108:
	cbnz	w0, .L463
	cbz	w1, .L464
.L112:
	add	w1, w0, w19, lsl 1
	b	.L111
	.p2align 2,,3
.L226:
	mov	w21, 0
.L54:
	ldr	w0, [sp, 152]
	cbz	w0, .L465
	str	wzr, [sp, 152]
.L56:
	ldr	w0, [sp, 156]
	cbz	w0, .L466
	str	wzr, [sp, 156]
.L58:
	ldr	w0, [sp, 116]
	cbz	w0, .L467
	str	wzr, [sp, 116]
.L60:
	ldr	w0, [sp, 112]
	cbz	w0, .L468
	str	wzr, [sp, 112]
.L62:
	cbz	w14, .L469
	mov	w14, 0
.L64:
	cbz	w6, .L470
	mov	w6, 0
.L66:
	cbz	w4, .L471
	mov	w4, 0
.L68:
	cbz	w22, .L472
	mov	w22, 0
.L70:
	cbz	w23, .L473
	mov	w23, 0
.L72:
	cbz	w27, .L474
	mov	w27, 0
.L74:
	cbz	w24, .L475
	mov	w24, 0
.L76:
	cbz	w20, .L476
	mov	w20, 0
.L78:
	cbnz	w8, .L80
	mov	w8, 1
	b	.L79
	.p2align 2,,3
.L225:
	mov	w2, 1
	mov	w15, 0
	mov	w19, w2
	mov	w25, 0
	mov	w11, 0
	mov	w26, 0
	mov	w9, 0
	mov	w3, 0
	mov	w1, 0
	mov	w5, 0
	mov	w12, 0
	mov	w13, 0
	mov	w28, 0
	str	wzr, [sp, 120]
	str	wzr, [sp, 128]
	str	wzr, [sp, 136]
	str	wzr, [sp, 144]
	str	wzr, [sp, 160]
	str	wzr, [sp, 168]
	str	wzr, [sp, 176]
	stp	wzr, wzr, [sp, 184]
	stp	wzr, wzr, [sp, 192]
	stp	wzr, wzr, [sp, 200]
	stp	wzr, wzr, [sp, 208]
	stp	wzr, wzr, [sp, 216]
	str	wzr, [sp, 224]
	b	.L53
	.p2align 2,,3
.L265:
	mov	w15, 0
	b	.L153
	.p2align 2,,3
.L437:
	mov	w2, 0
	b	.L211
	.p2align 2,,3
.L436:
	mov	w0, w8
	mov	w13, w8
	mov	w11, 0
	b	.L5
	.p2align 2,,3
.L213:
	mov	w8, 0
.L7:
	str	w7, [sp, 264]
	mov	w7, w8
	mov	w0, 1
	str	wzr, [sp, 152]
.L208:
	cbz	w10, .L477
.L10:
	mov	w12, 1
	str	wzr, [sp, 156]
.L207:
	cbz	w18, .L478
.L13:
	str	w18, [sp, 268]
	mov	w18, w13
	mov	w30, 1
	str	wzr, [sp, 116]
.L206:
	cbz	w6, .L479
.L16:
	mov	w28, 1
	str	wzr, [sp, 112]
	str	w6, [sp, 272]
.L204:
	cbz	w4, .L480
.L20:
	mov	w14, 0
	mov	w26, 1
	str	w4, [sp, 300]
.L202:
	cbz	w22, .L481
.L24:
	mov	w6, 0
	mov	w25, 1
	str	w22, [sp, 296]
.L200:
	cbz	w23, .L482
.L28:
	mov	w4, 0
	mov	w15, 1
	str	w23, [sp, 292]
.L198:
	cbz	w27, .L483
.L32:
	mov	w22, 0
	mov	w16, 1
	str	w27, [sp, 288]
.L196:
	cbz	w24, .L484
.L36:
	mov	w23, 0
	mov	w17, 1
	str	w24, [sp, 280]
.L194:
	cbz	w2, .L485
.L40:
	mov	w27, 0
	mov	w19, 1
	str	w2, [sp, 284]
.L192:
	cbz	w1, .L486
.L44:
	mov	w24, 0
	str	w1, [sp, 276]
	mov	w1, 1
.L190:
	ldr	w2, [sp, 104]
	cbnz	w2, .L221
	mov	w2, 1
	str	w2, [sp, 228]
.L50:
	mov	w8, 1
	sub	w8, w8, w5
	mov	w20, w8
	mov	w5, 0
	b	.L51
	.p2align 2,,3
.L486:
	mov	w2, 1
	mov	w24, w2
	str	w2, [sp, 276]
.L360:
	ldr	w1, [sp, 104]
	str	wzr, [sp, 228]
	cbz	w1, .L487
	mov	w1, 0
.L48:
	cbnz	w5, .L267
	mov	w5, 1
	ldr	w20, [sp, 104]
	mov	w8, w5
	mov	w2, 0
	b	.L51
	.p2align 2,,3
.L221:
	ldr	w2, [sp, 104]
	str	w2, [sp, 228]
	b	.L48
	.p2align 2,,3
.L485:
	mov	w24, 1
	mov	w27, w24
	str	w24, [sp, 284]
.L359:
	cbnz	w1, .L220
	str	wzr, [sp, 276]
	mov	w2, w24
	mov	w19, 0
	cbnz	w24, .L360
	b	.L47
	.p2align 2,,3
.L484:
	mov	w27, 1
	mov	w23, w27
	str	w27, [sp, 280]
.L358:
	cbnz	w2, .L219
	str	wzr, [sp, 284]
	mov	w24, w27
	mov	w17, 0
	cbnz	w27, .L359
	b	.L43
	.p2align 2,,3
.L483:
	mov	w23, 1
	mov	w22, w23
	str	w23, [sp, 288]
.L357:
	cbnz	w24, .L218
	str	wzr, [sp, 280]
	mov	w27, w23
	mov	w16, 0
	cbnz	w23, .L358
	b	.L39
	.p2align 2,,3
.L482:
	mov	w22, 1
	mov	w4, w22
	str	w22, [sp, 292]
.L356:
	cbnz	w27, .L217
	str	wzr, [sp, 288]
	mov	w23, w22
	mov	w15, 0
	cbnz	w22, .L357
	b	.L35
	.p2align 2,,3
.L481:
	mov	w4, 1
	mov	w6, w4
	str	w4, [sp, 296]
.L355:
	cbnz	w23, .L216
	str	wzr, [sp, 292]
	mov	w22, w4
	mov	w25, 0
	cbnz	w4, .L356
	b	.L31
	.p2align 2,,3
.L480:
	mov	w6, 1
	mov	w14, w6
	str	w6, [sp, 300]
.L395:
	cbnz	w22, .L215
	mov	w4, 1
	mov	w26, 0
	str	wzr, [sp, 296]
	b	.L355
	.p2align 2,,3
.L479:
	mov	w14, 1
	str	w14, [sp, 112]
	str	w14, [sp, 272]
.L394:
	cbnz	w4, .L214
	mov	w6, 1
	mov	w28, 0
	str	wzr, [sp, 300]
	b	.L395
	.p2align 2,,3
.L478:
	mov	w8, 1
	str	w8, [sp, 268]
.L14:
	mov	w18, w13
	cbz	w6, .L488
	mov	w30, 0
	str	w6, [sp, 116]
	mov	w6, 0
	b	.L16
	.p2align 2,,3
.L477:
	mov	w10, 1
	b	.L11
.L212:
	mov	w13, w3
	mov	w3, 0
.L4:
	mov	w21, w3
	mov	w11, w3
	mov	w9, 1
	mov	w3, 0
	str	w13, [sp, 232]
	b	.L180
.L414:
	mov	w21, w18
	uxtw	x30, w0
	mov	w11, w18
	mov	w3, w18
	mov	w9, w18
	mov	w0, w18
	mov	w12, w18
	mov	w18, 0
	stp	w21, w21, [sp, 152]
	str	w21, [sp, 232]
	str	wzr, [sp, 264]
	str	wzr, [sp, 268]
	b	.L206
.L267:
	mov	w2, 0
.L52:
	mov	w20, 0
	mov	w8, 0
	b	.L51
.L488:
	mov	w14, 1
	mov	w30, 0
	stp	w14, w14, [sp, 112]
	str	wzr, [sp, 272]
	b	.L394
.L456:
	ldr	w2, [sp, 136]
	cbz	w2, .L102
	cbz	w6, .L489
	mov	w6, w3
	mov	w4, w0
	mov	w3, w19
	b	.L103
.L457:
	mov	w6, w3
	mov	w3, w19
	str	w7, [sp, 136]
	mov	w7, w4
	mov	w4, w0
.L123:
	mov	w0, w4
	mov	w19, w3
	mov	w4, w7
	mov	w3, w6
	ldr	w7, [sp, 136]
	mov	w6, 1
	cbnz	w3, .L104
.L458:
	cbz	w22, .L104
	cbz	w4, .L490
	mov	w4, w0
	mov	w3, w19
	b	.L105
.L459:
	mov	w22, w6
	mov	w4, w0
	mov	w6, w3
	mov	w3, w19
.L120:
	mov	w19, w3
	mov	w0, w4
	mov	w3, w6
	mov	w4, 1
	mov	w6, w22
	cbnz	w0, .L106
	b	.L460
.L490:
	mov	w4, w22
	cbnz	w0, .L106
	b	.L460
.L432:
	mov	w20, 0
.L117:
	mov	w0, w4
	mov	w19, w3
	mov	w4, w20
	mov	w3, 1
	cbnz	w19, .L108
	b	.L462
.L433:
	mov	w30, 0
.L114:
	mov	w19, w3
	mov	w0, 1
	mov	w3, w30
	cbnz	w1, .L112
	b	.L464
.L269:
	mov	w0, 0
.L408:
	mov	w19, 1
	add	w1, w0, w19, lsl 1
	b	.L111
.L425:
	mov	w0, w4
	mov	w19, w3
	mov	w4, w7
	mov	w3, w6
	mov	w7, w5
	mov	w6, w8
	mov	w5, w11
	mov	w8, w10
	mov	w11, w9
	mov	w10, w12
	mov	w9, w16
	mov	w12, w13
	mov	w16, 0
	mov	w13, w14
	mov	w26, 0
	mov	w15, 1
	cbnz	w14, .L84
	b	.L438
.L439:
	mov	w16, w9
	mov	w13, w12
	mov	w9, w11
	mov	w12, w10
	mov	w11, w5
	mov	w10, w8
	mov	w5, w7
	mov	w8, w6
	mov	w7, w4
	mov	w6, w3
	mov	w4, w0
	mov	w3, w19
	mov	w17, w15
.L150:
	mov	w19, w3
	mov	w0, w4
	mov	w3, w6
	mov	w4, w7
	mov	w6, w8
	mov	w7, w5
	mov	w8, w10
	mov	w5, w11
	mov	w10, w12
	mov	w11, w9
	mov	w12, w13
	mov	w9, w16
	mov	w13, w14
	mov	w15, w17
	mov	w14, w26
	mov	w16, 1
	cbnz	w9, .L86
	b	.L440
.L281:
	mov	w18, 0
.L147:
	mov	w0, w4
	mov	w19, w3
	mov	w4, w7
	mov	w3, w6
	mov	w7, w5
	mov	w6, w8
	mov	w5, w11
	mov	w8, w10
	mov	w11, w9
	mov	w10, w12
	mov	w9, w16
	mov	w12, w13
	mov	w16, w18
	mov	w13, 1
	cbnz	w12, .L88
	b	.L442
.L280:
	str	wzr, [sp, 120]
.L144:
	mov	w19, w3
	mov	w0, w4
	mov	w3, w6
	mov	w4, w7
	mov	w6, w8
	mov	w7, w5
	mov	w8, w10
	mov	w5, w11
	mov	w10, w12
	mov	w11, w9
	mov	w12, w13
	mov	w9, 1
	ldr	w13, [sp, 120]
	cbnz	w11, .L90
	b	.L444
.L279:
	mov	w23, 0
.L141:
	mov	w0, w4
	mov	w19, w3
	mov	w4, w7
	mov	w3, w6
	mov	w7, w5
	mov	w6, w8
	mov	w5, w11
	mov	w8, w10
	mov	w11, w9
	mov	w10, w12
	mov	w9, w23
	mov	w12, 1
	cbnz	w10, .L92
	b	.L446
.L278:
	mov	w21, 0
.L138:
	mov	w19, w3
	mov	w0, w4
	mov	w3, w6
	mov	w4, w7
	mov	w6, w8
	mov	w7, w5
	mov	w8, w10
	mov	w5, w11
	mov	w10, w12
	mov	w11, 1
	mov	w12, w21
	cbnz	w5, .L94
	b	.L448
.L426:
	mov	w24, 0
.L135:
	mov	w0, w4
	mov	w19, w3
	mov	w4, w7
	mov	w3, w6
	mov	w7, w5
	mov	w6, w8
	mov	w5, w11
	mov	w8, w10
	mov	w11, w24
	mov	w10, 1
	cbnz	w8, .L96
	b	.L450
.L427:
	str	wzr, [sp, 144]
.L132:
	mov	w19, w3
	mov	w0, w4
	mov	w3, w6
	mov	w4, w7
	mov	w6, w8
	mov	w7, w5
	mov	w8, w10
	mov	w5, 1
	ldr	w10, [sp, 144]
	cbnz	w7, .L98
	b	.L452
.L428:
	mov	w25, 0
.L129:
	mov	w0, w4
	mov	w19, w3
	mov	w4, w7
	mov	w3, w6
	mov	w7, w5
	mov	w6, w8
	mov	w5, w25
	mov	w8, 1
	cbnz	w6, .L100
	b	.L454
.L429:
	str	wzr, [sp, 128]
.L126:
	mov	w19, w3
	mov	w0, w4
	mov	w3, w6
	mov	w4, w7
	mov	w6, w8
	mov	w7, 1
	ldr	w8, [sp, 128]
	cbnz	w4, .L102
	b	.L456
.L430:
	str	wzr, [sp, 136]
	b	.L123
.L420:
	mov	w17, w23
	b	.L194
.L419:
	mov	w16, w22
	b	.L196
.L418:
	mov	w15, w4
	b	.L198
.L422:
	mov	w1, w24
	b	.L190
.L282:
	mov	w26, 0
	mov	w17, 0
	b	.L150
.L470:
	mov	w6, 1
	b	.L166
.L469:
	mov	w14, 1
	b	.L168
.L468:
	mov	w0, 1
	str	w0, [sp, 112]
	b	.L170
.L467:
	mov	w0, 1
	str	w0, [sp, 116]
	b	.L172
.L452:
	cbz	w25, .L98
	cbz	w8, .L491
	mov	w8, w6
	mov	w7, w4
	mov	w6, w3
	mov	w4, w0
	mov	w3, w19
	b	.L99
.L453:
	mov	w25, w5
	mov	w8, w6
	mov	w5, w7
	mov	w6, w3
	mov	w7, w4
	mov	w3, w19
	mov	w4, w0
	b	.L129
.L491:
	mov	w8, w25
	cbnz	w6, .L100
.L454:
	ldr	w2, [sp, 128]
	cbz	w2, .L100
	cbz	w7, .L492
	mov	w7, w4
	mov	w6, w3
	mov	w4, w0
	mov	w3, w19
	b	.L101
.L455:
	mov	w7, w4
	mov	w4, w0
	str	w8, [sp, 128]
	mov	w8, w6
	mov	w6, w3
	mov	w3, w19
	b	.L126
.L492:
	mov	x7, x2
	cbnz	w4, .L102
	b	.L456
.L295:
	mov	w12, 0
	str	w18, [sp, 156]
	mov	w18, 0
	b	.L13
.L296:
	mov	w0, 0
	str	w10, [sp, 152]
	mov	w10, 0
	b	.L10
.L218:
	mov	w24, 0
	mov	w16, 0
	b	.L36
.L220:
	mov	w1, 0
	mov	w19, 0
	b	.L44
.L487:
	cbnz	w2, .L50
	cbz	w5, .L223
	b	.L423
.L216:
	mov	w23, 0
	mov	w25, 0
	b	.L28
.L217:
	mov	w27, 0
	mov	w15, 0
	b	.L32
.L214:
	mov	w4, 0
	mov	w28, 0
	b	.L20
.L215:
	mov	w22, 0
	mov	w26, 0
	b	.L24
.L219:
	mov	w2, 0
	mov	w17, 0
	b	.L40
.L434:
	mov	w7, w8
	mov	w3, w0
	mov	w9, 0
	mov	w21, 1
	str	wzr, [sp, 264]
	b	.L8
.L424:
	mov	w0, w4
	mov	w19, w3
	mov	w4, w7
	mov	w3, w6
	mov	w7, w5
	mov	w6, w8
	mov	w5, w11
	mov	w8, w10
	mov	w11, w9
	mov	w10, w12
	mov	w9, w16
	mov	w12, w13
	mov	w15, w2
	mov	w13, w14
	mov	w16, w2
	mov	w26, 0
	cbnz	w14, .L84
	b	.L438
.L421:
	mov	w19, w27
	b	.L192
.L416:
	mov	w26, w14
	b	.L202
.L415:
	ldr	w28, [sp, 112]
	b	.L204
.L466:
	mov	w0, 1
	str	w0, [sp, 156]
	b	.L174
.L465:
	mov	w0, 1
	str	w0, [sp, 152]
	b	.L176
.L411:
	mov	w21, w9
	mov	w11, w3
	str	w3, [sp, 232]
	b	.L180
.L413:
	mov	w21, w10
	mov	w11, w10
	mov	w3, w10
	mov	w9, w10
	mov	w0, w10
	mov	w10, 0
	stp	w21, w12, [sp, 152]
	str	w21, [sp, 232]
	str	wzr, [sp, 264]
	b	.L207
.L412:
	mov	w21, w7
	mov	w11, w7
	mov	w9, w7
	mov	w3, w7
	mov	w7, 0
	str	w0, [sp, 152]
	str	w21, [sp, 232]
	str	wzr, [sp, 264]
	b	.L208
.L417:
	mov	w25, w6
	b	.L200
.L448:
	cbz	w24, .L94
	cbz	w10, .L493
	mov	w10, w8
	mov	w5, w7
	mov	w8, w6
	mov	w7, w4
	mov	w6, w3
	mov	w4, w0
	mov	w3, w19
	b	.L95
.L449:
	mov	w24, w11
	mov	w10, w8
	mov	w11, w5
	mov	w8, w6
	mov	w5, w7
	mov	w6, w3
	mov	w7, w4
	mov	w3, w19
	mov	w4, w0
	b	.L135
.L493:
	mov	w10, w24
	cbnz	w8, .L96
.L450:
	ldr	w2, [sp, 144]
	cbz	w2, .L96
	cbz	w5, .L494
	mov	w5, w7
	mov	w8, w6
	mov	w7, w4
	mov	w6, w3
	mov	w4, w0
	mov	w3, w19
	b	.L97
.L451:
	mov	w5, w7
	mov	w7, w4
	mov	w4, w0
	str	w10, [sp, 144]
	mov	w10, w8
	mov	w8, w6
	mov	w6, w3
	mov	w3, w19
	b	.L132
.L494:
	mov	x5, x2
	cbnz	w7, .L98
	b	.L452
.L440:
	cbz	w18, .L86
	cbz	w13, .L495
	mov	w13, w12
	mov	w9, w11
	mov	w12, w10
	mov	w11, w5
	mov	w10, w8
	mov	w5, w7
	mov	w8, w6
	mov	w7, w4
	mov	w6, w3
	mov	w4, w0
	mov	w3, w19
	b	.L87
.L441:
	mov	w18, w16
	mov	w13, w12
	mov	w16, w9
	mov	w12, w10
	mov	w9, w11
	mov	w10, w8
	mov	w11, w5
	mov	w8, w6
	mov	w5, w7
	mov	w6, w3
	mov	w7, w4
	mov	w3, w19
	mov	w4, w0
	b	.L147
.L495:
	mov	w13, w18
	cbnz	w12, .L88
.L442:
	ldr	w2, [sp, 120]
	cbz	w2, .L88
	cbz	w9, .L496
	mov	w12, w10
	mov	w9, w11
	mov	w10, w8
	mov	w11, w5
	mov	w8, w6
	mov	w5, w7
	mov	w6, w3
	mov	w7, w4
	mov	w3, w19
	mov	w4, w0
	b	.L89
.L443:
	mov	w9, w11
	mov	w11, w5
	mov	w5, w7
	mov	w7, w4
	mov	w4, w0
	str	w13, [sp, 120]
	mov	w13, w12
	mov	w12, w10
	mov	w10, w8
	mov	w8, w6
	mov	w6, w3
	mov	w3, w19
	b	.L144
.L496:
	mov	x9, x2
	cbnz	w11, .L90
	b	.L444
.L438:
	cbz	w17, .L84
	cbz	w2, .L497
	mov	w13, w12
	mov	w16, w9
	mov	w12, w10
	mov	w9, w11
	mov	w10, w8
	mov	w11, w5
	mov	w8, w6
	mov	w5, w7
	mov	w6, w3
	mov	w7, w4
	mov	w3, w19
	mov	w4, w0
	mov	w14, w26
	b	.L85
.L497:
	mov	w16, w17
	mov	w14, w26
	b	.L149
.L152:
	cmp	w2, 0
	csel	w15, w15, wzr, eq
	b	.L153
.L224:
	mov	w5, w2
	b	.L52
.L474:
	mov	w27, 1
	b	.L158
.L473:
	mov	w23, 1
	b	.L160
.L472:
	mov	w22, 1
	b	.L162
.L471:
	mov	w4, 1
	b	.L164
.L464:
	cbz	w28, .L112
	mov	w1, w0
	cbnz	w19, .L111
	b	.L408
.L476:
	mov	w20, 1
	b	.L154
.L475:
	mov	w24, 1
	b	.L156
.L444:
	cbz	w23, .L90
	cbz	w12, .L498
	mov	w12, w10
	mov	w11, w5
	mov	w10, w8
	mov	w5, w7
	mov	w8, w6
	mov	w7, w4
	mov	w6, w3
	mov	w4, w0
	mov	w3, w19
	b	.L91
.L445:
	mov	w23, w9
	mov	w12, w10
	mov	w9, w11
	mov	w10, w8
	mov	w11, w5
	mov	w8, w6
	mov	w5, w7
	mov	w6, w3
	mov	w7, w4
	mov	w3, w19
	mov	w4, w0
	b	.L141
.L498:
	mov	w12, w23
	cbnz	w10, .L92
.L446:
	cbz	w21, .L92
	cbz	w11, .L499
	mov	w11, w5
	mov	w10, w8
	mov	w5, w7
	mov	w8, w6
	mov	w7, w4
	mov	w6, w3
	mov	w4, w0
	mov	w3, w19
	b	.L93
.L447:
	mov	w21, w12
	mov	w11, w5
	mov	w12, w10
	mov	w5, w7
	mov	w10, w8
	mov	w7, w4
	mov	w8, w6
	mov	w4, w0
	mov	w6, w3
	mov	w3, w19
	b	.L138
.L499:
	mov	w11, w21
	cbnz	w5, .L94
	b	.L448
.L460:
	cbz	w20, .L106
	cbz	w3, .L500
	mov	w3, w19
	b	.L107
.L461:
	mov	w20, w4
	mov	w3, w19
	mov	w4, w0
	b	.L117
.L500:
	mov	w3, w20
	cbnz	w19, .L108
	b	.L462
.L489:
	mov	x6, x2
	cbnz	w3, .L104
	b	.L458
.L431:
	mov	w22, 0
	b	.L120
.L462:
	cbz	w30, .L108
	cbnz	w0, .L109
	mov	w0, w30
	cbnz	w1, .L112
	b	.L464
.L463:
	mov	w30, w3
	mov	w3, w19
	b	.L114
	.cfi_endproc
.LFE2:
	.size	_Z3fibi.part.0, .-_Z3fibi.part.0
	.align	2
	.p2align 4,,11
	.global	_Z3fibi
	.type	_Z3fibi, %function
_Z3fibi:
.LFB0:
	.cfi_startproc
	cmp	w0, 2
	ble	.L502
	b	_Z3fibi.part.0
	.p2align 2,,3
.L502:
	mov	w0, 1
	ret
	.cfi_endproc
.LFE0:
	.size	_Z3fibi, .-_Z3fibi
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	w0, 102
	mov	x29, sp
	str	x19, [sp, 16]
	.cfi_offset 19, -16
	bl	putch
	mov	w0, 105
	bl	putch
	mov	w0, 98
	bl	putch
	mov	w0, 40
	bl	putch
	mov	w0, 1
	bl	putint
	mov	w0, 41
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w0, 61
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w19, 1
	mov	w1, w19
	.p2align 3,,7
.L504:
	mov	w0, w1
	bl	putint
	mov	w0, 10
	add	w19, w19, 1
	bl	putch
	mov	w0, 102
	cmp	w19, 21
	beq	.L510
.L506:
	bl	putch
	mov	w0, 105
	bl	putch
	mov	w0, 98
	bl	putch
	mov	w0, 40
	bl	putch
	mov	w0, w19
	bl	putint
	mov	w0, 41
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w0, 61
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w0, w19
	mov	w1, 1
	cmp	w19, 2
	beq	.L504
	bl	_Z3fibi.part.0
	mov	w1, w0
	mov	w0, w1
	add	w19, w19, 1
	bl	putint
	mov	w0, 10
	bl	putch
	mov	w0, 102
	cmp	w19, 21
	bne	.L506
.L510:
	mov	w0, 0
	ldr	x19, [sp, 16]
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
