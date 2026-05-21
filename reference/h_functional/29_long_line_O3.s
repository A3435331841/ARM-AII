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
	and	w1, w0, 1
	ubfx	x4, x0, 14, 1
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	ubfx	x13, x0, 1, 1
	ubfx	x7, x0, 2, 1
	stp	x21, x22, [sp, 32]
	ubfx	x2, x0, 3, 1
	ubfx	x9, x0, 4, 1
	stp	x23, x24, [sp, 48]
	ubfx	x18, x0, 5, 1
	ubfx	x6, x0, 6, 1
	stp	x25, x26, [sp, 64]
	ubfx	x5, x0, 7, 1
	.cfi_offset 19, -288
	.cfi_offset 20, -280
	.cfi_offset 21, -272
	.cfi_offset 22, -264
	.cfi_offset 23, -256
	.cfi_offset 24, -248
	.cfi_offset 25, -240
	.cfi_offset 26, -232
	ubfx	x25, x0, 8, 1
	stp	x27, x28, [sp, 80]
	.cfi_offset 27, -224
	.cfi_offset 28, -216
	ubfx	x3, x0, 10, 1
	ubfx	x27, x0, 9, 1
	str	x4, [sp, 96]
	ubfx	x20, x0, 11, 1
	str	w1, [sp, 144]
	ubfx	x21, x0, 12, 1
	ubfx	x1, x0, 13, 1
	ubfx	x4, x0, 15, 1
	tbnz	x0, 0, .L2
	cbnz	w13, .L410
	mov	w8, 1
	sub	w10, w8, w7
	cbnz	w7, .L411
	sub	w0, w8, w2
	cbnz	w2, .L412
	sub	w12, w8, w9
	cbnz	w9, .L413
	sub	w0, w8, w18
	str	w0, [sp, 108]
	cbnz	w18, .L414
	sub	w0, w8, w6
	str	w0, [sp, 104]
	stp	w8, w8, [sp, 144]
	mov	w22, w8
	str	w8, [sp, 184]
	mov	w11, w8
	str	wzr, [sp, 264]
	mov	w2, w8
	str	wzr, [sp, 268]
	mov	w10, w8
	str	wzr, [sp, 272]
	mov	w12, w8
	ldr	w28, [sp, 108]
	mov	w0, w8
	cbnz	w6, .L415
	str	wzr, [sp, 300]
	sub	w14, w8, w5
	ldr	w26, [sp, 104]
	cbnz	w5, .L416
	str	wzr, [sp, 296]
	sub	w6, w8, w25
	mov	w24, w14
	cbnz	w25, .L417
	str	wzr, [sp, 292]
	sub	w5, w8, w27
	mov	w23, w6
	cbnz	w27, .L418
.L31:
	str	wzr, [sp, 288]
	mov	w25, 1
	mov	w13, w5
	sub	w25, w25, w3
	cbnz	w3, .L419
.L35:
	str	wzr, [sp, 280]
	mov	w27, 1
	mov	w15, w25
	sub	w27, w27, w20
	cbnz	w20, .L420
.L39:
	str	wzr, [sp, 284]
	mov	w3, 1
	mov	w16, w27
	sub	w3, w3, w21
	cbnz	w21, .L421
.L43:
	str	wzr, [sp, 276]
	mov	w20, 1
	mov	w17, w3
	sub	w20, w20, w1
	cbnz	w1, .L422
.L47:
	ldr	w1, [sp, 96]
	mov	w21, 1
	str	wzr, [sp, 228]
	mov	w30, w20
	sub	w21, w21, w1
	cbnz	w4, .L423
.L223:
	ldr	w19, [sp, 96]
	mov	w4, w21
	mov	w8, 1
.L51:
	mov	w1, 1
	sub	w1, w1, w19
	add	w1, w4, w1, lsl 1
.L178:
	add	w1, w30, w1, lsl 1
	add	w1, w17, w1, lsl 1
	add	w1, w16, w1, lsl 1
	add	w1, w15, w1, lsl 1
	add	w1, w13, w1, lsl 1
	add	w1, w23, w1, lsl 1
	add	w1, w24, w1, lsl 1
	add	w1, w26, w1, lsl 1
	add	w1, w28, w1, lsl 1
	add	w1, w12, w1, lsl 1
	add	w1, w0, w1, lsl 1
	add	w0, w10, w1, lsl 1
	add	w0, w2, w0, lsl 1
	add	w0, w11, w0, lsl 1
	cmp	w0, 2
	ble	.L225
	stp	w9, w14, [sp, 232]
	stp	w7, w6, [sp, 240]
	stp	w5, w3, [sp, 248]
	str	w18, [sp, 256]
	str	w8, [sp, 260]
	bl	_Z3fibi.part.0
	mov	w19, w0
	and	w2, w0, 1
	asr	w28, w0, 15
	asr	w0, w0, 14
	str	w0, [sp, 224]
	ubfx	x0, x19, 14, 1
	str	x0, [sp, 176]
	asr	w0, w19, 13
	str	w0, [sp, 204]
	ubfx	x0, x19, 13, 1
	str	x0, [sp, 168]
	asr	w0, w19, 12
	str	w0, [sp, 220]
	ubfx	x0, x19, 12, 1
	str	x0, [sp, 160]
	ubfx	x0, x19, 11, 1
	str	x0, [sp, 120]
	ubfx	x0, x19, 10, 1
	str	x0, [sp, 136]
	asr	w0, w19, 9
	str	w0, [sp, 216]
	asr	w0, w19, 8
	str	w0, [sp, 188]
	ubfx	x0, x19, 8, 1
	str	x0, [sp, 112]
	asr	w0, w19, 7
	str	w0, [sp, 192]
	asr	w0, w19, 6
	str	w0, [sp, 208]
	ubfx	x0, x19, 6, 1
	str	x0, [sp, 152]
	asr	w0, w19, 5
	ldp	w9, w14, [sp, 232]
	str	w0, [sp, 200]
	ldp	w7, w6, [sp, 240]
	asr	w0, w19, 4
	ldp	w5, w3, [sp, 248]
	asr	w12, w19, 11
	ldr	w18, [sp, 256]
	asr	w11, w19, 10
	ldr	w8, [sp, 260]
	ubfx	x1, x19, 9, 1
	ubfx	x23, x19, 7, 1
	ubfx	x24, x19, 5, 1
	ubfx	x26, x19, 3, 1
	asr	w10, w19, 2
	ubfx	x13, x19, 2, 1
	asr	w4, w19, 1
	ubfx	x15, x19, 1, 1
	str	w0, [sp, 196]
	ubfx	x0, x19, 4, 1
	str	x0, [sp, 128]
	asr	w0, w19, 3
	str	w0, [sp, 212]
.L53:
	cbnz	w7, .L226
	ldr	w0, [sp, 264]
	cbnz	w0, .L54
.L176:
	cbnz	w9, .L56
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
	ldr	w0, [sp, 96]
	cbnz	w0, .L78
.L79:
	add	w21, w21, w8, lsl 1
.L80:
	add	w0, w20, w21, lsl 1
	str	w11, [sp, 96]
	stp	w4, w10, [sp, 228]
	add	w0, w3, w0, lsl 1
	ldr	w3, [sp, 104]
	str	w12, [sp, 236]
	add	w0, w27, w0, lsl 1
	add	w0, w25, w0, lsl 1
	add	w0, w5, w0, lsl 1
	add	w0, w6, w0, lsl 1
	add	w0, w14, w0, lsl 1
	add	w0, w3, w0, lsl 1
	ldr	w3, [sp, 108]
	add	w0, w3, w0, lsl 1
	ldr	w3, [sp, 184]
	add	w0, w3, w0, lsl 1
	ldr	w3, [sp, 148]
	add	w0, w3, w0, lsl 1
	ldr	w3, [sp, 144]
	add	w0, w22, w0, lsl 1
	add	w0, w3, w0, lsl 1
	add	w0, w18, w0, lsl 1
	cmp	w0, 2
	ble	.L81
	stp	w1, w13, [sp, 104]
	bl	_Z3fibi.part.0
	ldr	w11, [sp, 96]
	asr	w8, w0, 10
	ldr	w1, [sp, 136]
	asr	w2, w0, 2
	ldp	w4, w10, [sp, 228]
	orr	w11, w11, w8
	ldr	w13, [sp, 108]
	and	w8, w8, w1
	and	w1, w11, 1
	str	w1, [sp, 136]
	ldr	w1, [sp, 200]
	orr	w20, w10, w2
	ldr	w12, [sp, 236]
	and	w13, w13, w2
	asr	w2, w0, 5
	asr	w6, w0, 11
	orr	w25, w1, w2
	ldr	w1, [sp, 120]
	orr	w3, w12, w6
	asr	w11, w0, 6
	and	w6, w1, w6
	and	w1, w3, 1
	str	w1, [sp, 120]
	asr	w3, w0, 7
	ldr	w1, [sp, 208]
	and	w10, w24, w2
	asr	w9, w0, 9
	asr	w16, w0, 3
	orr	w17, w11, w1
	ldr	w1, [sp, 192]
	asr	w5, w0, 12
	asr	w12, w0, 1
	orr	w24, w1, w3
	ldr	w1, [sp, 152]
	orr	w15, w12, w4
	and	w12, w12, w4
	and	w11, w11, w1
	ldr	w1, [sp, 216]
	asr	w4, w0, 13
	and	w7, w23, w3
	orr	w2, w9, w1
	ldr	w1, [sp, 212]
	asr	w3, w0, 14
	and	w23, w2, 1
	orr	w18, w16, w1
	ldr	w1, [sp, 104]
	ldr	w2, [sp, 176]
	and	w16, w26, w16
	and	w9, w1, w9
	ldr	w1, [sp, 220]
	ldr	w26, [sp, 188]
	asr	w14, w0, 4
	orr	w30, w5, w1
	ldr	w1, [sp, 204]
	and	w27, w19, w0
	and	w20, w20, 1
	orr	w22, w1, w4
	ldr	w1, [sp, 160]
	and	w15, w15, 1
	and	w12, w12, 1
	and	w5, w5, w1
	ldr	w1, [sp, 224]
	and	w25, w25, 1
	and	w17, w17, 1
	orr	w21, w1, w3
	ldr	w1, [sp, 168]
	and	w3, w2, w3
	asr	w2, w0, 8
	and	w4, w1, w4
	ldr	w1, [sp, 196]
	orr	w26, w2, w26
	str	w26, [sp, 96]
	orr	w1, w1, w14
	ldr	w26, [sp, 128]
	and	w1, w1, 1
	str	w1, [sp, 128]
	ldr	w1, [sp, 112]
	and	w14, w26, w14
	asr	w26, w0, 15
	str	w26, [sp, 104]
	and	w2, w2, w1
	and	w1, w26, w28
	ldr	w26, [sp, 96]
	and	w24, w24, 1
	and	w18, w18, 1
	and	w30, w30, 1
	and	w26, w26, 1
	str	w26, [sp, 112]
	ldr	w26, [sp, 104]
	and	w22, w22, 1
	and	w21, w21, 1
	orr	w28, w28, w26
	tbz	x27, 0, .L83
	cbnz	w12, .L424
.L211:
	cbz	w15, .L425
	cbnz	w13, .L282
	mov	w15, 0
	mov	w26, 0
	cbz	w20, .L150
.L85:
	cbnz	w16, .L281
	cbz	w18, .L147
.L87:
	cbnz	w14, .L280
	ldr	w0, [sp, 128]
	cbz	w0, .L144
.L89:
	cbnz	w10, .L279
	cbz	w25, .L141
.L91:
	cbnz	w11, .L278
	cbz	w17, .L138
.L93:
	cbnz	w7, .L426
	cbz	w24, .L135
.L95:
	cbnz	w2, .L427
	ldr	w0, [sp, 112]
	cbz	w0, .L132
.L97:
	cbnz	w9, .L428
	cbz	w23, .L129
.L99:
	cbnz	w8, .L429
	ldr	w0, [sp, 136]
	cbz	w0, .L126
.L101:
	cbnz	w6, .L430
	ldr	w0, [sp, 120]
	cbz	w0, .L123
.L103:
	cbnz	w5, .L431
	cbz	w30, .L120
.L105:
	cbnz	w4, .L432
	cbz	w22, .L117
.L107:
	cbnz	w3, .L433
	cbz	w21, .L114
.L109:
	cbnz	w1, .L269
	cbz	w28, .L269
.L111:
	add	w0, w3, w1, lsl 1
	ldp	x19, x20, [sp, 16]
	add	w0, w4, w0, lsl 1
	ldp	x21, x22, [sp, 32]
	add	w0, w5, w0, lsl 1
	ldp	x23, x24, [sp, 48]
	add	w0, w6, w0, lsl 1
	ldp	x25, x26, [sp, 64]
	add	w0, w8, w0, lsl 1
	ldp	x27, x28, [sp, 80]
	add	w0, w9, w0, lsl 1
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
	add	w0, w2, w0, lsl 1
	add	w0, w7, w0, lsl 1
	add	w0, w11, w0, lsl 1
	add	w0, w10, w0, lsl 1
	add	w0, w14, w0, lsl 1
	add	w0, w16, w0, lsl 1
	add	w0, w15, w0, lsl 1
	add	w0, w13, w0, lsl 1
	ret
.L410:
	.cfi_restore_state
	cbz	w7, .L434
.L4:
	ldr	w13, [sp, 144]
	mov	w22, w7
	mov	w11, w7
	mov	w10, 1
	mov	w7, 0
.L180:
	cbnz	w2, .L213
.L437:
	mov	w0, 1
	str	w0, [sp, 264]
.L8:
	cbnz	w9, .L296
	mov	w8, w2
	mov	w2, w7
	mov	w7, 1
	str	w7, [sp, 148]
	mov	w7, w8
	mov	w0, 0
.L11:
	cbnz	w18, .L295
	mov	w8, 1
	mov	w12, 0
	str	w8, [sp, 184]
	str	wzr, [sp, 268]
	b	.L14
	.p2align 2,,3
.L2:
	cbnz	w13, .L435
	cbnz	w7, .L212
	ldr	w7, [sp, 144]
	mov	w11, 0
	mov	w0, 0
.L5:
	cbnz	w2, .L297
	mov	w2, w13
	mov	w10, 0
	ldr	w13, [sp, 144]
	mov	w22, 1
	str	w7, [sp, 144]
	mov	w7, w0
	str	wzr, [sp, 264]
	b	.L8
	.p2align 2,,3
.L435:
	cbz	w7, .L436
	str	wzr, [sp, 144]
	mov	w22, w7
	mov	w10, w7
	mov	w13, w7
	mov	w11, 0
	cbz	w2, .L437
.L213:
	mov	w8, 0
.L7:
	str	w2, [sp, 264]
	mov	w2, w7
	mov	w7, w8
	mov	w0, 1
	str	wzr, [sp, 148]
.L208:
	cbz	w9, .L438
.L10:
	mov	w12, 1
	str	wzr, [sp, 184]
.L207:
	cbz	w18, .L439
.L13:
	str	w18, [sp, 268]
	mov	w18, w13
	mov	w28, 1
	str	wzr, [sp, 108]
.L206:
	cbz	w6, .L440
.L16:
	mov	w26, 1
	str	wzr, [sp, 104]
	str	w6, [sp, 272]
.L204:
	cbz	w5, .L441
.L20:
	mov	w14, 0
	mov	w24, 1
	str	w5, [sp, 300]
.L202:
	cbz	w25, .L442
.L24:
	mov	w6, 0
	mov	w23, 1
	str	w25, [sp, 296]
.L200:
	cbz	w27, .L443
.L28:
	mov	w5, 0
	mov	w13, 1
	str	w27, [sp, 292]
.L198:
	cbz	w3, .L444
.L32:
	mov	w25, 0
	mov	w15, 1
	str	w3, [sp, 288]
.L196:
	cbz	w20, .L445
.L36:
	mov	w27, 0
	mov	w16, 1
	str	w20, [sp, 280]
.L194:
	cbz	w21, .L446
.L40:
	mov	w3, 0
	mov	w17, 1
	str	w21, [sp, 284]
.L192:
	cbz	w1, .L447
.L44:
	mov	w20, 0
	mov	w30, 1
	str	w1, [sp, 276]
.L190:
	ldr	w1, [sp, 96]
	cbnz	w1, .L221
	mov	w1, 1
	mov	w21, w1
	str	w1, [sp, 228]
.L50:
	mov	w8, 1
	sub	w8, w8, w4
	mov	w19, w8
	mov	w4, 0
	b	.L51
	.p2align 2,,3
.L434:
	mov	w11, w13
	mov	w0, 0
	b	.L5
	.p2align 2,,3
.L423:
	ldr	w1, [sp, 96]
	cbnz	w1, .L224
	mov	w1, w21
	mov	w8, 0
	b	.L178
	.p2align 2,,3
.L81:
	mov	w20, w13
	mov	w25, w24
	ldr	w17, [sp, 152]
	mov	w24, w23
	ldr	w30, [sp, 160]
	mov	w23, w1
	ldr	w22, [sp, 168]
	mov	w18, w26
	ldr	w21, [sp, 176]
	mov	w11, 0
	mov	w7, 0
	mov	w5, 0
	mov	w10, 0
	mov	w4, 0
	mov	w3, 0
	mov	w16, 0
	mov	w14, 0
	mov	w9, 0
	mov	w12, 0
	mov	w13, 0
	mov	w8, 0
	mov	w1, 0
	mov	w6, 0
	mov	w0, 1
	cbnz	w2, .L448
.L83:
	orr	w0, w19, w0
	and	w26, w0, 1
	tbz	x0, 0, .L152
	cbnz	w12, .L265
	cmp	w15, 0
	csel	w26, w26, w15, eq
.L153:
	mov	w0, w4
	mov	w19, w3
	mov	w4, w6
	mov	w3, w5
	mov	w6, w9
	mov	w5, w8
	mov	w9, w7
	mov	w8, w2
	mov	w7, w10
	mov	w2, w11
	mov	w10, w16
	mov	w11, w14
	mov	w16, w12
	mov	w14, w13
	cbz	w13, .L449
.L84:
	cbnz	w12, .L450
	mov	w13, w26
.L149:
	cbz	w10, .L451
.L86:
	cbnz	w14, .L452
	cbz	w11, .L453
.L88:
	cbnz	w10, .L454
	cbz	w7, .L455
.L90:
	cbnz	w11, .L456
	cbz	w2, .L457
.L92:
	cbnz	w7, .L458
	cbz	w9, .L459
.L94:
	cbnz	w2, .L460
	cbz	w8, .L461
.L96:
	cbnz	w9, .L462
	cbz	w6, .L463
.L98:
	cbnz	w8, .L464
	cbz	w5, .L465
.L100:
	cbnz	w6, .L466
	cbz	w4, .L467
.L102:
	cbnz	w5, .L468
	cbz	w3, .L469
.L104:
	cbnz	w4, .L470
	cbz	w0, .L471
.L106:
	cbnz	w3, .L472
	cbz	w19, .L473
.L108:
	cbnz	w0, .L474
	cbz	w1, .L475
.L112:
	add	w1, w0, w19, lsl 1
	b	.L111
	.p2align 2,,3
.L226:
	mov	w22, 0
.L54:
	ldr	w0, [sp, 148]
	cbz	w0, .L476
	str	wzr, [sp, 148]
.L56:
	ldr	w0, [sp, 184]
	cbz	w0, .L477
	str	wzr, [sp, 184]
.L58:
	ldr	w0, [sp, 108]
	cbz	w0, .L478
	str	wzr, [sp, 108]
.L60:
	ldr	w0, [sp, 104]
	cbz	w0, .L479
	str	wzr, [sp, 104]
.L62:
	cbz	w14, .L480
	mov	w14, 0
.L64:
	cbz	w6, .L481
	mov	w6, 0
.L66:
	cbz	w5, .L482
	mov	w5, 0
.L68:
	cbz	w25, .L483
	mov	w25, 0
.L70:
	cbz	w27, .L484
	mov	w27, 0
.L72:
	cbz	w3, .L485
	mov	w3, 0
.L74:
	cbz	w20, .L486
	mov	w20, 0
.L76:
	cbz	w21, .L487
	mov	w21, 0
.L78:
	cbnz	w8, .L80
	mov	w8, 1
	b	.L79
	.p2align 2,,3
.L225:
	mov	w2, 1
	mov	w15, 0
	mov	w19, w2
	mov	w4, 0
	mov	w13, 0
	mov	w10, 0
	mov	w26, 0
	mov	w24, 0
	mov	w23, 0
	mov	w1, 0
	mov	w11, 0
	mov	w12, 0
	mov	w28, 0
	str	wzr, [sp, 112]
	str	wzr, [sp, 120]
	str	wzr, [sp, 128]
	str	wzr, [sp, 136]
	str	wzr, [sp, 152]
	str	wzr, [sp, 160]
	str	wzr, [sp, 168]
	str	wzr, [sp, 176]
	stp	wzr, wzr, [sp, 188]
	stp	wzr, wzr, [sp, 196]
	stp	wzr, wzr, [sp, 204]
	stp	wzr, wzr, [sp, 212]
	stp	wzr, wzr, [sp, 220]
	b	.L53
	.p2align 2,,3
.L265:
	mov	w15, 0
	b	.L153
	.p2align 2,,3
.L448:
	mov	w2, 0
	b	.L211
	.p2align 2,,3
.L436:
	mov	w0, w13
	mov	w11, 0
	str	w13, [sp, 144]
	b	.L5
	.p2align 2,,3
.L447:
	mov	w21, 1
	mov	w20, w21
	str	w21, [sp, 276]
.L360:
	ldr	w1, [sp, 96]
	mov	w30, 0
	str	wzr, [sp, 228]
	cbz	w1, .L488
.L48:
	cbnz	w4, .L267
	mov	w4, 1
	ldr	w19, [sp, 96]
	mov	w8, w4
	mov	w21, 0
	b	.L51
	.p2align 2,,3
.L221:
	ldr	w1, [sp, 96]
	str	w1, [sp, 228]
	b	.L48
	.p2align 2,,3
.L446:
	mov	w20, 1
	mov	w3, w20
	str	w20, [sp, 284]
.L359:
	cbnz	w1, .L220
	str	wzr, [sp, 276]
	mov	w21, w20
	mov	w17, 0
	cbnz	w20, .L360
	b	.L47
	.p2align 2,,3
.L445:
	mov	w3, 1
	mov	w27, w3
	str	w3, [sp, 280]
.L358:
	cbnz	w21, .L219
	str	wzr, [sp, 284]
	mov	w20, w3
	mov	w16, 0
	cbnz	w3, .L359
	b	.L43
	.p2align 2,,3
.L444:
	mov	w27, 1
	mov	w25, w27
	str	w27, [sp, 288]
.L357:
	cbnz	w20, .L218
	str	wzr, [sp, 280]
	mov	w3, w27
	mov	w15, 0
	cbnz	w27, .L358
	b	.L39
	.p2align 2,,3
.L443:
	mov	w25, 1
	mov	w5, w25
	str	w25, [sp, 292]
.L356:
	cbnz	w3, .L217
	str	wzr, [sp, 288]
	mov	w27, w25
	mov	w13, 0
	cbnz	w25, .L357
	b	.L35
	.p2align 2,,3
.L442:
	mov	w5, 1
	mov	w6, w5
	str	w5, [sp, 296]
.L355:
	cbnz	w27, .L216
	str	wzr, [sp, 292]
	mov	w25, w5
	mov	w23, 0
	cbnz	w5, .L356
	b	.L31
	.p2align 2,,3
.L441:
	mov	w6, 1
	mov	w14, w6
	str	w6, [sp, 300]
.L395:
	cbnz	w25, .L215
	mov	w5, 1
	mov	w24, 0
	str	wzr, [sp, 296]
	b	.L355
	.p2align 2,,3
.L440:
	mov	w14, 1
	str	w14, [sp, 104]
	str	w14, [sp, 272]
.L394:
	cbnz	w5, .L214
	mov	w6, 1
	mov	w26, 0
	str	wzr, [sp, 300]
	b	.L395
	.p2align 2,,3
.L439:
	mov	w8, 1
	str	w8, [sp, 268]
.L14:
	mov	w18, w13
	cbz	w6, .L489
	mov	w28, 0
	str	w6, [sp, 108]
	mov	w6, 0
	b	.L16
	.p2align 2,,3
.L438:
	mov	w9, 1
	b	.L11
.L476:
	mov	w0, 1
	str	w0, [sp, 148]
	b	.L176
.L217:
	mov	w3, 0
	mov	w13, 0
	b	.L32
.L487:
	mov	w21, 1
	b	.L154
.L454:
	mov	w10, w7
	mov	w7, w9
	mov	w9, w6
	mov	w6, w4
	mov	w4, w0
	str	w14, [sp, 128]
	mov	w14, w11
	mov	w11, w2
	mov	w2, w8
	mov	w8, w5
	mov	w5, w3
	mov	w3, w19
.L144:
	mov	w19, w3
	mov	w0, w4
	mov	w3, w5
	mov	w4, w6
	mov	w5, w8
	mov	w6, w9
	mov	w8, w2
	mov	w9, w7
	mov	w2, w11
	mov	w7, w10
	mov	w11, w14
	mov	w10, 1
	ldr	w14, [sp, 128]
	cbnz	w7, .L90
.L455:
	cbz	w25, .L90
	cbz	w11, .L490
	mov	w11, w2
	mov	w7, w9
	mov	w2, w8
	mov	w9, w6
	mov	w8, w5
	mov	w6, w4
	mov	w5, w3
	mov	w4, w0
	mov	w3, w19
	b	.L91
.L456:
	mov	w25, w10
	mov	w11, w2
	mov	w10, w7
	mov	w2, w8
	mov	w7, w9
	mov	w8, w5
	mov	w9, w6
	mov	w5, w3
	mov	w6, w4
	mov	w3, w19
	mov	w4, w0
.L141:
	mov	w0, w4
	mov	w19, w3
	mov	w4, w6
	mov	w3, w5
	mov	w6, w9
	mov	w5, w8
	mov	w9, w7
	mov	w8, w2
	mov	w7, w10
	mov	w2, w11
	mov	w10, w25
	mov	w11, 1
	cbnz	w2, .L92
	b	.L457
.L458:
	mov	w17, w11
	mov	w7, w9
	mov	w11, w2
	mov	w9, w6
	mov	w2, w8
	mov	w6, w4
	mov	w8, w5
	mov	w4, w0
	mov	w5, w3
	mov	w3, w19
.L138:
	mov	w19, w3
	mov	w0, w4
	mov	w3, w5
	mov	w4, w6
	mov	w5, w8
	mov	w6, w9
	mov	w8, w2
	mov	w9, w7
	mov	w2, w11
	mov	w7, 1
	mov	w11, w17
	cbnz	w9, .L94
.L459:
	cbz	w24, .L94
	cbz	w2, .L491
	mov	w2, w8
	mov	w9, w6
	mov	w8, w5
	mov	w6, w4
	mov	w5, w3
	mov	w4, w0
	mov	w3, w19
	b	.L95
.L457:
	cbz	w17, .L92
	cbz	w7, .L492
	mov	w7, w9
	mov	w2, w8
	mov	w9, w6
	mov	w8, w5
	mov	w6, w4
	mov	w5, w3
	mov	w4, w0
	mov	w3, w19
	b	.L93
.L490:
	mov	w11, w25
	cbnz	w2, .L92
	b	.L457
.L491:
	mov	w2, w24
	cbnz	w8, .L96
	b	.L461
.L492:
	mov	w7, w17
	cbnz	w9, .L94
	b	.L459
.L460:
	mov	w24, w7
	mov	w2, w8
	mov	w7, w9
	mov	w8, w5
	mov	w9, w6
	mov	w5, w3
	mov	w6, w4
	mov	w3, w19
	mov	w4, w0
.L135:
	mov	w0, w4
	mov	w19, w3
	mov	w4, w6
	mov	w3, w5
	mov	w6, w9
	mov	w5, w8
	mov	w9, w7
	mov	w8, w2
	mov	w7, w24
	mov	w2, 1
	cbnz	w8, .L96
.L461:
	ldr	w12, [sp, 112]
	cbz	w12, .L96
	cbz	w9, .L493
	mov	w9, w6
	mov	w8, w5
	mov	w6, w4
	mov	w5, w3
	mov	w4, w0
	mov	w3, w19
	b	.L97
.L431:
	mov	w30, 0
.L120:
	mov	w19, w3
	mov	w0, w4
	mov	w3, w5
	mov	w4, 1
	mov	w5, w30
	cbnz	w0, .L106
	b	.L471
.L493:
	mov	x9, x12
	cbnz	w6, .L98
	b	.L463
.L432:
	mov	w22, 0
.L117:
	mov	w0, w4
	mov	w19, w3
	mov	w4, w22
	mov	w3, 1
	cbnz	w19, .L108
	b	.L473
.L433:
	mov	w21, 0
.L114:
	mov	w19, w3
	mov	w0, 1
	mov	w3, w21
	cbnz	w1, .L112
	b	.L475
.L468:
	mov	w5, w3
	mov	w3, w19
	str	w6, [sp, 120]
	mov	w6, w4
	mov	w4, w0
.L123:
	mov	w0, w4
	mov	w19, w3
	mov	w4, w6
	mov	w3, w5
	ldr	w6, [sp, 120]
	mov	w5, 1
	cbnz	w3, .L104
.L469:
	cbz	w30, .L104
	cbz	w4, .L494
	mov	w4, w0
	mov	w3, w19
	b	.L105
.L470:
	mov	w30, w5
	mov	w4, w0
	mov	w5, w3
	mov	w3, w19
	b	.L120
.L471:
	cbz	w22, .L106
	cbz	w3, .L495
	mov	w3, w19
	b	.L107
.L494:
	mov	w4, w30
	cbnz	w0, .L106
	b	.L471
.L495:
	mov	w3, w22
	cbnz	w19, .L108
	b	.L473
.L472:
	mov	w22, w4
	mov	w3, w19
	mov	w4, w0
	b	.L117
.L473:
	cbz	w21, .L108
	cbnz	w0, .L109
	mov	w0, w21
	cbnz	w1, .L112
	b	.L475
.L474:
	mov	w21, w3
	mov	w3, w19
	b	.L114
.L475:
	cbz	w28, .L112
	mov	w1, w0
	cbnz	w19, .L111
	mov	w19, 1
.L499:
	add	w1, w0, w19, lsl 1
	b	.L111
.L464:
	mov	w23, w9
	mov	w8, w5
	mov	w9, w6
	mov	w5, w3
	mov	w6, w4
	mov	w3, w19
	mov	w4, w0
.L129:
	mov	w0, w4
	mov	w19, w3
	mov	w4, w6
	mov	w3, w5
	mov	w6, w9
	mov	w5, w8
	mov	w9, w23
	mov	w8, 1
	cbnz	w5, .L100
	b	.L465
.L462:
	mov	w9, w6
	mov	w6, w4
	mov	w4, w0
	str	w2, [sp, 112]
	mov	w2, w8
	mov	w8, w5
	mov	w5, w3
	mov	w3, w19
.L132:
	mov	w19, w3
	mov	w0, w4
	mov	w3, w5
	mov	w4, w6
	mov	w5, w8
	mov	w6, w9
	mov	w8, w2
	mov	w9, 1
	ldr	w2, [sp, 112]
	cbnz	w6, .L98
.L463:
	cbz	w23, .L98
	cbz	w8, .L496
	mov	w8, w5
	mov	w6, w4
	mov	w5, w3
	mov	w4, w0
	mov	w3, w19
	b	.L99
.L297:
	mov	w8, w13
	mov	w22, w2
	ldr	w13, [sp, 144]
	mov	w10, 0
	mov	w2, 0
	str	w7, [sp, 144]
	mov	w7, w0
	b	.L7
.L212:
	str	w7, [sp, 144]
	mov	w7, 0
	b	.L4
.L496:
	mov	w8, w23
	cbnz	w5, .L100
	b	.L465
.L466:
	mov	w6, w4
	mov	w4, w0
	str	w8, [sp, 136]
	mov	w8, w5
	mov	w5, w3
	mov	w3, w19
.L126:
	mov	w19, w3
	mov	w0, w4
	mov	w3, w5
	mov	w4, w6
	mov	w5, w8
	mov	w6, 1
	ldr	w8, [sp, 136]
	cbnz	w4, .L102
.L467:
	ldr	w12, [sp, 120]
	cbz	w12, .L102
	cbz	w5, .L497
	mov	w5, w3
	mov	w4, w0
	mov	w3, w19
	b	.L103
.L465:
	ldr	w12, [sp, 136]
	cbz	w12, .L100
	cbz	w6, .L498
	mov	w5, w3
	mov	w6, w4
	mov	w3, w19
	mov	w4, w0
	b	.L101
.L497:
	mov	x5, x12
	cbnz	w3, .L104
	b	.L469
.L498:
	mov	x6, x12
	cbnz	w4, .L102
	b	.L467
.L269:
	mov	w0, 0
	mov	w19, 1
	b	.L499
.L224:
	mov	w4, w21
.L52:
	mov	w19, 0
	mov	w8, 0
	b	.L51
.L486:
	mov	w20, 1
	b	.L156
.L485:
	mov	w3, 1
	b	.L158
.L484:
	mov	w27, 1
	b	.L160
.L483:
	mov	w25, 1
	b	.L162
.L482:
	mov	w5, 1
	b	.L164
.L481:
	mov	w6, 1
	b	.L166
.L480:
	mov	w14, 1
	b	.L168
.L479:
	mov	w0, 1
	str	w0, [sp, 104]
	b	.L170
.L421:
	mov	w17, w3
	b	.L192
.L420:
	mov	w16, w27
	b	.L194
.L419:
	mov	w15, w25
	b	.L196
.L418:
	mov	w13, w5
	b	.L198
.L478:
	mov	w0, 1
	str	w0, [sp, 108]
	b	.L172
.L477:
	mov	w0, 1
	str	w0, [sp, 184]
	b	.L174
.L152:
	cmp	w12, 0
	csel	w15, w15, wzr, eq
	b	.L153
.L449:
	cbz	w20, .L84
	cbz	w12, .L500
	mov	w16, w10
	mov	w14, w11
	mov	w10, w7
	mov	w11, w2
	mov	w7, w9
	mov	w2, w8
	mov	w9, w6
	mov	w8, w5
	mov	w6, w4
	mov	w5, w3
	mov	w4, w0
	mov	w3, w19
	mov	w13, w26
	b	.L85
.L411:
	mov	w22, w10
	mov	w11, w7
	str	w7, [sp, 144]
	b	.L180
.L422:
	mov	w30, w20
	b	.L190
.L500:
	mov	w16, w20
	mov	w13, w26
	b	.L149
.L413:
	mov	w22, w9
	mov	w11, w9
	mov	w10, w9
	mov	w0, w9
	mov	w2, w9
	mov	w9, 0
	stp	w22, w22, [sp, 144]
	str	w12, [sp, 184]
	str	wzr, [sp, 264]
	b	.L207
.L412:
	mov	w22, w2
	mov	w11, w2
	mov	w10, w2
	stp	w2, w0, [sp, 144]
	str	wzr, [sp, 264]
	b	.L208
.L417:
	mov	w23, w6
	b	.L200
.L416:
	mov	w24, w14
	b	.L202
.L415:
	ldr	w26, [sp, 104]
	b	.L204
.L414:
	mov	w22, w18
	uxtw	x28, w0
	mov	w11, w18
	mov	w2, w18
	mov	w10, w18
	mov	w0, w18
	mov	w12, w18
	mov	w18, 0
	stp	w22, w22, [sp, 144]
	str	w22, [sp, 184]
	str	wzr, [sp, 264]
	str	wzr, [sp, 268]
	b	.L206
.L282:
	mov	w26, 0
	mov	w20, 0
.L150:
	mov	w19, w3
	mov	w0, w4
	mov	w3, w5
	mov	w4, w6
	mov	w5, w8
	mov	w6, w9
	mov	w8, w2
	mov	w9, w7
	mov	w2, w11
	mov	w7, w10
	mov	w11, w14
	mov	w10, w16
	mov	w14, w13
	mov	w15, w20
	mov	w13, w26
	mov	w16, 1
	cbnz	w10, .L86
	b	.L451
.L281:
	mov	w18, 0
.L147:
	mov	w0, w4
	mov	w19, w3
	mov	w4, w6
	mov	w3, w5
	mov	w6, w9
	mov	w5, w8
	mov	w9, w7
	mov	w8, w2
	mov	w7, w10
	mov	w2, w11
	mov	w10, w16
	mov	w11, w14
	mov	w16, w18
	mov	w14, 1
	cbnz	w11, .L88
	b	.L453
.L450:
	mov	w16, w10
	mov	w14, w11
	mov	w10, w7
	mov	w11, w2
	mov	w7, w9
	mov	w2, w8
	mov	w9, w6
	mov	w8, w5
	mov	w6, w4
	mov	w5, w3
	mov	w4, w0
	mov	w3, w19
	mov	w20, w15
	b	.L150
.L451:
	cbz	w18, .L86
	cbz	w14, .L501
	mov	w14, w11
	mov	w10, w7
	mov	w11, w2
	mov	w7, w9
	mov	w2, w8
	mov	w9, w6
	mov	w8, w5
	mov	w6, w4
	mov	w5, w3
	mov	w4, w0
	mov	w3, w19
	b	.L87
.L452:
	mov	w18, w16
	mov	w14, w11
	mov	w16, w10
	mov	w11, w2
	mov	w10, w7
	mov	w2, w8
	mov	w7, w9
	mov	w8, w5
	mov	w9, w6
	mov	w5, w3
	mov	w6, w4
	mov	w3, w19
	mov	w4, w0
	b	.L147
.L280:
	str	wzr, [sp, 128]
	b	.L144
.L426:
	mov	w24, 0
	b	.L135
.L427:
	str	wzr, [sp, 112]
	b	.L132
.L428:
	mov	w23, 0
	b	.L129
.L429:
	str	wzr, [sp, 136]
	b	.L126
.L279:
	mov	w25, 0
	b	.L141
.L278:
	mov	w17, 0
	b	.L138
.L453:
	ldr	w12, [sp, 128]
	cbz	w12, .L88
	cbz	w10, .L502
	mov	w11, w2
	mov	w10, w7
	mov	w2, w8
	mov	w7, w9
	mov	w8, w5
	mov	w9, w6
	mov	w5, w3
	mov	w6, w4
	mov	w3, w19
	mov	w4, w0
	b	.L89
.L501:
	mov	w14, w18
	cbnz	w11, .L88
	b	.L453
.L502:
	mov	x10, x12
	cbnz	w7, .L90
	b	.L455
.L267:
	mov	w21, 0
	b	.L52
.L296:
	mov	w0, w2
	mov	w2, w7
	mov	w7, w0
	mov	w0, 0
	str	w9, [sp, 148]
	mov	w9, 0
	b	.L10
.L430:
	str	wzr, [sp, 120]
	b	.L123
.L489:
	mov	w14, 1
	mov	w28, 0
	stp	w14, w14, [sp, 104]
	str	wzr, [sp, 272]
	b	.L394
.L424:
	mov	w0, w4
	mov	w19, w3
	mov	w4, w6
	mov	w3, w5
	mov	w6, w9
	mov	w5, w8
	mov	w9, w7
	mov	w8, w2
	mov	w7, w10
	mov	w2, w11
	mov	w10, w16
	mov	w11, w14
	mov	w16, w12
	mov	w14, w13
	mov	w15, w12
	mov	w26, 0
	cbnz	w13, .L84
	b	.L449
.L425:
	mov	w0, w4
	mov	w19, w3
	mov	w4, w6
	mov	w3, w5
	mov	w6, w9
	mov	w5, w8
	mov	w9, w7
	mov	w8, w2
	mov	w7, w10
	mov	w2, w11
	mov	w10, w16
	mov	w11, w14
	mov	w16, 0
	mov	w14, w13
	mov	w26, 0
	mov	w15, 1
	cbnz	w13, .L84
	b	.L449
.L488:
	cbnz	w21, .L50
	cbz	w4, .L223
	b	.L423
.L216:
	mov	w27, 0
	mov	w23, 0
	b	.L28
.L214:
	mov	w5, 0
	mov	w26, 0
	b	.L20
.L215:
	mov	w25, 0
	mov	w24, 0
	b	.L24
.L295:
	mov	w12, 0
	str	w18, [sp, 184]
	mov	w18, 0
	b	.L13
.L220:
	mov	w1, 0
	mov	w17, 0
	b	.L44
.L218:
	mov	w20, 0
	mov	w15, 0
	b	.L36
.L219:
	mov	w21, 0
	mov	w16, 0
	b	.L40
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
	ble	.L504
	b	_Z3fibi.part.0
	.p2align 2,,3
.L504:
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
.L506:
	mov	w0, w1
	bl	putint
	mov	w0, 10
	add	w19, w19, 1
	bl	putch
	mov	w0, 102
	cmp	w19, 21
	beq	.L512
.L508:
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
	beq	.L506
	bl	_Z3fibi.part.0
	mov	w1, w0
	mov	w0, w1
	add	w19, w19, 1
	bl	putint
	mov	w0, 10
	bl	putch
	mov	w0, 102
	cmp	w19, 21
	bne	.L508
.L512:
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
