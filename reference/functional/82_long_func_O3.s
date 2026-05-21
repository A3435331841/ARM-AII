	.arch armv8-a
	.file	"82_long_func.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z9long_funcv
	.type	_Z9long_funcv, %function
_Z9long_funcv:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #608
	.cfi_def_cfa_offset 608
	mov	w0, 1
	stp	x29, x30, [sp]
	.cfi_offset 29, -608
	.cfi_offset 30, -600
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -592
	.cfi_offset 20, -584
	mov	w19, 2
	stp	x21, x22, [sp, 32]
	stp	x23, x24, [sp, 48]
	stp	x25, x26, [sp, 64]
	stp	x27, x28, [sp, 80]
	.cfi_offset 21, -576
	.cfi_offset 22, -568
	.cfi_offset 23, -560
	.cfi_offset 24, -552
	.cfi_offset 25, -544
	.cfi_offset 26, -536
	.cfi_offset 27, -528
	.cfi_offset 28, -520
	bl	putint
	mov	w0, 10
	bl	putch
	mov	w17, 0
	mov	w0, w17
	mov	w17, w19
	mov	w19, w0
	mov	w18, 1
.L2:
	cmp	w17, 1
	beq	.L2068
	cbz	w18, .L69
.L35:
	mov	w30, w18
.L2033:
	ands	w27, w18, 1
	mov	w16, w18
	mvn	w18, w30
	and	w0, w30, 1
	and	w18, w18, 1
	ubfx	x26, x16, 1, 1
	csel	w18, w18, w0, ne
	ubfx	x14, x30, 1, 1
	tbnz	x16, 1, .L105
	add	w18, w18, w14, lsl 1
.L106:
	ubfx	x25, x16, 2, 1
	ubfx	x13, x30, 2, 1
	tbnz	x16, 2, .L107
	add	w18, w18, w13, lsl 2
	ubfx	x24, x16, 3, 1
	ubfx	x12, x30, 3, 1
	tbnz	x16, 3, .L109
.L2087:
	add	w18, w18, w12, lsl 3
	ubfx	x23, x16, 4, 1
	ubfx	x11, x30, 4, 1
	tbnz	x16, 4, .L111
.L2088:
	add	w18, w18, w11, lsl 4
.L112:
	ubfx	x22, x16, 5, 1
	ubfx	x10, x30, 5, 1
	tbnz	x16, 5, .L113
	add	w18, w18, w10, lsl 5
.L114:
	ubfx	x21, x16, 6, 1
	ubfx	x9, x30, 6, 1
	tbnz	x16, 6, .L115
	add	w18, w18, w9, lsl 6
.L116:
	ubfx	x20, x16, 7, 1
	ubfx	x8, x30, 7, 1
	tbnz	x16, 7, .L117
	add	w18, w18, w8, lsl 7
.L118:
	ubfx	x15, x16, 8, 1
	ubfx	x7, x30, 8, 1
	tbnz	x16, 8, .L119
	add	w18, w18, w7, lsl 8
.L120:
	ubfx	x1, x16, 9, 1
	str	x1, [sp, 96]
	ubfx	x6, x30, 9, 1
	tbnz	x16, 9, .L121
	add	w18, w18, w6, lsl 9
.L122:
	ubfx	x1, x16, 10, 1
	str	x1, [sp, 104]
	ubfx	x5, x30, 10, 1
	tbnz	x16, 10, .L123
	add	w18, w18, w5, lsl 10
.L124:
	ubfx	x1, x16, 11, 1
	str	x1, [sp, 112]
	ubfx	x4, x30, 11, 1
	tbnz	x16, 11, .L125
	add	w18, w18, w4, lsl 11
.L126:
	ubfx	x1, x16, 12, 1
	str	x1, [sp, 120]
	ubfx	x3, x30, 12, 1
	tbnz	x16, 12, .L127
	add	w18, w18, w3, lsl 12
.L128:
	ubfx	x1, x16, 13, 1
	str	x1, [sp, 128]
	ubfx	x2, x30, 13, 1
	tbnz	x16, 13, .L129
	add	w18, w18, w2, lsl 13
.L130:
	ubfx	x1, x16, 14, 1
	str	x1, [sp, 136]
	ubfx	x1, x30, 14, 1
	tbnz	x16, 14, .L131
	add	w18, w18, w1, lsl 14
.L132:
	asr	w30, w30, 15
	asr	w16, w16, 15
	cmp	w30, 0
	add	w28, w18, 32768
	cbnz	w16, .L133
	csel	w18, w28, w18, ne
.L134:
	cmp	w27, 0
	csel	w0, w0, wzr, ne
	cmp	w26, 0
	add	w14, w0, w14, lsl 1
	csel	w0, w14, w0, ne
	cmp	w25, 0
	add	w13, w0, w13, lsl 2
	csel	w0, w13, w0, ne
	cmp	w24, 0
	add	w12, w0, w12, lsl 3
	csel	w0, w12, w0, ne
	cmp	w23, 0
	add	w11, w0, w11, lsl 4
	csel	w0, w11, w0, ne
	cmp	w22, 0
	add	w10, w0, w10, lsl 5
	csel	w0, w10, w0, ne
	cmp	w21, 0
	add	w9, w0, w9, lsl 6
	csel	w0, w9, w0, ne
	cmp	w20, 0
	add	w8, w0, w8, lsl 7
	csel	w0, w8, w0, ne
	cmp	w15, 0
	add	w7, w0, w7, lsl 8
	csel	w0, w7, w0, ne
	ldr	w7, [sp, 96]
	add	w6, w0, w6, lsl 9
	cmp	w7, 0
	csel	w0, w6, w0, ne
	ldr	w6, [sp, 104]
	add	w5, w0, w5, lsl 10
	cmp	w6, 0
	csel	w0, w5, w0, ne
	ldr	w5, [sp, 112]
	add	w4, w0, w4, lsl 11
	cmp	w5, 0
	csel	w0, w4, w0, ne
	ldr	w4, [sp, 120]
	add	w3, w0, w3, lsl 12
	cmp	w4, 0
	csel	w0, w3, w0, ne
	ldr	w3, [sp, 128]
	add	w2, w0, w2, lsl 13
	cmp	w3, 0
	csel	w0, w2, w0, ne
	ldr	w2, [sp, 136]
	add	w1, w0, w1, lsl 14
	cmp	w2, 0
	csel	w0, w1, w0, ne
	cbz	w16, .L84
	cmp	w30, 0
	add	w1, w0, 32768
	csel	w0, w1, w0, ne
.L84:
	ands	w2, w0, 1
	mov	w3, 4
	mov	w2, 6
	csel	w30, w2, w3, ne
	mov	w2, 2
	csel	w2, w2, wzr, ne
	tst	x0, 2
	and	w1, w0, 16384
	csel	w30, w30, w2, ne
	tst	x0, 4
	add	w2, w30, 8
	csel	w30, w2, w30, ne
	tst	x0, 8
	add	w2, w30, 16
	csel	w30, w2, w30, ne
	tst	x0, 16
	add	w2, w30, 32
	csel	w30, w2, w30, ne
	tst	x0, 32
	add	w2, w30, 64
	csel	w30, w2, w30, ne
	tst	x0, 64
	add	w2, w30, 128
	csel	w30, w2, w30, ne
	tst	x0, 128
	add	w2, w30, 256
	csel	w30, w2, w30, ne
	tst	x0, 256
	add	w2, w30, 512
	csel	w30, w2, w30, ne
	tst	x0, 512
	add	w2, w30, 1024
	csel	w30, w2, w30, ne
	tst	x0, 1024
	add	w2, w30, 2048
	csel	w30, w2, w30, ne
	tst	x0, 2048
	add	w2, w30, 4096
	csel	w30, w2, w30, ne
	tst	x0, 4096
	add	w2, w30, 8192
	csel	w30, w2, w30, ne
	tbz	x0, 13, .L98
	add	w30, w30, 16384
	cbz	w1, .L2033
.L99:
	add	w30, w30, 32768
	b	.L2033
.L98:
	cbnz	w1, .L99
	cbnz	w30, .L2033
.L69:
	asr	w17, w17, 1
	cbnz	w17, .L2
	mov	w0, w19
	bl	putint
	mov	w1, 2
	mov	w0, 10
	str	w1, [sp, 584]
	bl	putch
.L136:
	ldr	w0, [sp, 584]
	mov	w28, 1
	mov	w30, 2
	str	w30, [sp, 568]
	str	w0, [sp, 576]
	str	w28, [sp, 600]
.L414:
	ldr	x0, [sp, 576]
	tbnz	x0, 0, .L2069
	ldr	w0, [sp, 568]
	cbz	w0, .L277
.L274:
	ldr	w0, [sp, 568]
	str	w0, [sp, 560]
	mov	w30, w0
	str	wzr, [sp, 568]
.L407:
	ldr	x0, [sp, 560]
	tbnz	x0, 0, .L2070
.L408:
	cbz	w30, .L341
.L309:
	mov	w26, w30
	.p2align 3,,7
.L2038:
	ubfx	x0, x30, 1, 1
	str	x0, [sp, 160]
	mov	w25, w30
	ubfx	x0, x26, 1, 1
	tbnz	x30, 1, .L374
.L2071:
	cmp	w0, 0
	mov	w2, 112
	mov	w1, 114
	csel	w1, w2, w1, eq
	mov	w3, 240
	str	w1, [sp, 112]
	mov	w1, 242
	csel	w1, w3, w1, eq
	mov	w2, 496
	str	w1, [sp, 120]
	mov	w1, 498
	csel	w1, w2, w1, eq
	mov	w3, 368
	str	w1, [sp, 128]
	mov	w1, 370
	csel	w1, w3, w1, eq
	mov	w2, 176
	str	w1, [sp, 136]
	mov	w1, 178
	csel	w1, w2, w1, eq
	mov	w3, 432
	str	w1, [sp, 192]
	mov	w1, 434
	csel	w1, w3, w1, eq
	mov	w2, 304
	str	w1, [sp, 144]
	mov	w1, 306
	csel	w1, w2, w1, eq
	str	w1, [sp, 152]
	mov	w1, 82
	mov	w9, 80
	csel	w9, w9, w1, eq
	mov	w1, 210
	mov	w10, 208
	csel	w10, w10, w1, eq
	mov	w1, 466
	mov	w11, 464
	csel	w11, w11, w1, eq
	mov	w1, 338
	mov	w12, 336
	csel	w12, w12, w1, eq
	mov	w1, 146
	mov	w13, 144
	csel	w13, w13, w1, eq
	mov	w1, 402
	mov	w14, 400
	csel	w14, w14, w1, eq
	mov	w1, 274
	mov	w15, 272
	csel	w15, w15, w1, eq
	mov	w1, 34
	mov	w6, 32
	csel	w6, w6, w1, eq
	mov	w1, 98
	mov	w3, 48
	mov	w7, 96
	csel	w7, w7, w1, eq
	mov	w1, 50
	csel	w1, w3, w1, eq
	mov	w2, 16
	str	w1, [sp, 104]
	mov	w1, 18
	csel	w1, w2, w1, eq
	str	w1, [sp, 96]
	mov	w1, 266
	mov	w3, 264
	mov	w2, 392
	csel	w28, w3, w1, eq
	mov	w1, 394
	csel	w1, w2, w1, eq
	mov	w3, 136
	str	w1, [sp, 312]
	mov	w1, 138
	csel	w1, w3, w1, eq
	mov	w2, 328
	str	w1, [sp, 308]
	mov	w1, 330
	csel	w1, w2, w1, eq
	mov	w3, 456
	str	w1, [sp, 304]
	mov	w1, 458
	csel	w1, w3, w1, eq
	mov	w2, 200
	str	w1, [sp, 300]
	mov	w1, 202
	csel	w1, w2, w1, eq
	mov	w3, 72
	str	w1, [sp, 296]
	mov	w1, 74
	csel	w1, w3, w1, eq
	mov	w2, 296
	str	w1, [sp, 292]
	mov	w1, 298
	csel	w1, w2, w1, eq
	mov	w3, 424
	str	w1, [sp, 288]
	mov	w1, 426
	csel	w1, w3, w1, eq
	mov	w2, 168
	str	w1, [sp, 284]
	mov	w1, 170
	csel	w1, w2, w1, eq
	mov	w3, 360
	str	w1, [sp, 280]
	mov	w1, 362
	csel	w1, w3, w1, eq
	mov	w2, 488
	str	w1, [sp, 276]
	mov	w1, 490
	csel	w1, w2, w1, eq
	mov	w3, 232
	str	w1, [sp, 272]
	mov	w1, 234
	csel	w1, w3, w1, eq
	mov	w2, 104
	str	w1, [sp, 268]
	mov	w1, 106
	csel	w1, w2, w1, eq
	mov	w3, 40
	str	w1, [sp, 264]
	mov	w1, 42
	csel	w1, w3, w1, eq
	mov	w2, 280
	str	w1, [sp, 260]
	mov	w1, 282
	csel	w1, w2, w1, eq
	mov	w3, 408
	str	w1, [sp, 256]
	mov	w1, 410
	csel	w1, w3, w1, eq
	mov	w2, 152
	str	w1, [sp, 252]
	mov	w1, 154
	csel	w1, w2, w1, eq
	mov	w3, 344
	str	w1, [sp, 248]
	mov	w1, 346
	csel	w1, w3, w1, eq
	mov	w2, 472
	str	w1, [sp, 244]
	mov	w1, 474
	csel	w1, w2, w1, eq
	mov	w3, 216
	str	w1, [sp, 240]
	mov	w1, 218
	csel	w1, w3, w1, eq
	mov	w2, 88
	str	w1, [sp, 236]
	mov	w1, 90
	csel	w1, w2, w1, eq
	mov	w3, 312
	str	w1, [sp, 232]
	mov	w1, 314
	csel	w1, w3, w1, eq
	mov	w2, 440
	str	w1, [sp, 228]
	mov	w1, 442
	csel	w1, w2, w1, eq
	mov	w3, 184
	str	w1, [sp, 224]
	mov	w1, 186
	csel	w1, w3, w1, eq
	mov	w2, 376
	str	w1, [sp, 220]
	mov	w1, 378
	csel	w1, w2, w1, eq
	mov	w3, 504
	str	w1, [sp, 216]
	mov	w1, 506
	csel	w1, w3, w1, eq
	mov	w2, 248
	str	w1, [sp, 212]
	mov	w1, 250
	csel	w1, w2, w1, eq
	mov	w3, 120
	str	w1, [sp, 208]
	mov	w1, 122
	csel	w1, w3, w1, eq
	mov	w2, 56
	str	w1, [sp, 204]
	mov	w1, 58
	csel	w1, w2, w1, eq
	mov	w3, 24
	str	w1, [sp, 200]
	mov	w1, 26
	csel	w1, w3, w1, eq
	mov	w2, 8
	str	w1, [sp, 196]
	mov	w1, 10
	csel	w1, w2, w1, eq
	mov	w3, 260
	str	w1, [sp, 184]
	mov	w1, 262
	csel	w1, w3, w1, eq
	mov	w2, 388
	str	w1, [sp, 556]
	mov	w1, 390
	csel	w1, w2, w1, eq
	mov	w3, 132
	str	w1, [sp, 552]
	mov	w1, 134
	csel	w1, w3, w1, eq
	mov	w2, 324
	str	w1, [sp, 548]
	mov	w1, 326
	csel	w1, w2, w1, eq
	mov	w3, 452
	str	w1, [sp, 544]
	mov	w1, 454
	csel	w1, w3, w1, eq
	mov	w2, 196
	str	w1, [sp, 540]
	mov	w1, 198
	csel	w1, w2, w1, eq
	mov	w3, 68
	str	w1, [sp, 536]
	mov	w1, 70
	csel	w1, w3, w1, eq
	mov	w2, 292
	str	w1, [sp, 532]
	mov	w1, 294
	csel	w1, w2, w1, eq
	mov	w3, 420
	str	w1, [sp, 528]
	mov	w1, 422
	csel	w1, w3, w1, eq
	mov	w2, 164
	str	w1, [sp, 524]
	mov	w1, 166
	csel	w1, w2, w1, eq
	mov	w3, 356
	str	w1, [sp, 520]
	mov	w1, 358
	csel	w1, w3, w1, eq
	mov	w2, 484
	str	w1, [sp, 516]
	mov	w1, 486
	csel	w1, w2, w1, eq
	mov	w3, 228
	str	w1, [sp, 512]
	mov	w1, 230
	csel	w1, w3, w1, eq
	mov	w2, 100
	str	w1, [sp, 508]
	mov	w1, 102
	csel	w1, w2, w1, eq
	mov	w3, 36
	str	w1, [sp, 504]
	mov	w1, 38
	csel	w1, w3, w1, eq
	mov	w2, 276
	str	w1, [sp, 500]
	mov	w1, 278
	csel	w1, w2, w1, eq
	mov	w3, 404
	str	w1, [sp, 496]
	mov	w1, 406
	csel	w1, w3, w1, eq
	mov	w2, 148
	str	w1, [sp, 492]
	mov	w1, 150
	csel	w1, w2, w1, eq
	mov	w3, 340
	str	w1, [sp, 488]
	mov	w1, 342
	csel	w1, w3, w1, eq
	mov	w2, 468
	str	w1, [sp, 484]
	mov	w1, 470
	csel	w1, w2, w1, eq
	mov	w3, 212
	str	w1, [sp, 480]
	mov	w1, 214
	csel	w1, w3, w1, eq
	mov	w2, 84
	str	w1, [sp, 476]
	mov	w1, 86
	csel	w1, w2, w1, eq
	mov	w3, 308
	str	w1, [sp, 472]
	mov	w1, 310
	csel	w1, w3, w1, eq
	mov	w2, 436
	str	w1, [sp, 468]
	mov	w1, 438
	csel	w1, w2, w1, eq
	mov	w3, 180
	str	w1, [sp, 464]
	mov	w1, 182
	csel	w1, w3, w1, eq
	mov	w2, 372
	str	w1, [sp, 460]
	mov	w1, 374
	csel	w1, w2, w1, eq
	mov	w3, 500
	str	w1, [sp, 456]
	mov	w1, 502
	csel	w1, w3, w1, eq
	mov	w2, 244
	str	w1, [sp, 452]
	mov	w1, 246
	csel	w1, w2, w1, eq
	mov	w3, 116
	str	w1, [sp, 448]
	mov	w1, 118
	csel	w1, w3, w1, eq
	mov	w2, 52
	str	w1, [sp, 444]
	mov	w1, 54
	csel	w1, w2, w1, eq
	mov	w3, 20
	str	w1, [sp, 440]
	mov	w1, 22
	csel	w1, w3, w1, eq
	mov	w2, 268
	str	w1, [sp, 436]
	mov	w1, 270
	csel	w1, w2, w1, eq
	mov	w3, 396
	str	w1, [sp, 432]
	mov	w1, 398
	csel	w1, w3, w1, eq
	mov	w2, 140
	str	w1, [sp, 428]
	mov	w1, 142
	csel	w1, w2, w1, eq
	mov	w3, 332
	str	w1, [sp, 424]
	mov	w1, 334
	csel	w1, w3, w1, eq
	mov	w2, 460
	str	w1, [sp, 420]
	mov	w1, 462
	csel	w1, w2, w1, eq
	mov	w3, 204
	str	w1, [sp, 416]
	mov	w1, 206
	csel	w1, w3, w1, eq
	mov	w2, 76
	str	w1, [sp, 412]
	mov	w1, 78
	csel	w1, w2, w1, eq
	mov	w3, 300
	str	w1, [sp, 408]
	mov	w1, 302
	csel	w1, w3, w1, eq
	mov	w2, 428
	str	w1, [sp, 404]
	mov	w1, 430
	csel	w1, w2, w1, eq
	mov	w3, 172
	str	w1, [sp, 400]
	mov	w1, 174
	csel	w1, w3, w1, eq
	mov	w2, 364
	str	w1, [sp, 396]
	mov	w1, 366
	csel	w1, w2, w1, eq
	mov	w3, 492
	str	w1, [sp, 392]
	mov	w1, 494
	csel	w1, w3, w1, eq
	mov	w2, 236
	str	w1, [sp, 388]
	mov	w1, 238
	csel	w1, w2, w1, eq
	mov	w3, 108
	str	w1, [sp, 384]
	mov	w1, 110
	csel	w1, w3, w1, eq
	mov	w2, 44
	str	w1, [sp, 380]
	mov	w1, 46
	csel	w1, w2, w1, eq
	mov	w3, 284
	str	w1, [sp, 376]
	mov	w1, 286
	csel	w1, w3, w1, eq
	mov	w2, 412
	str	w1, [sp, 372]
	mov	w1, 414
	csel	w1, w2, w1, eq
	mov	w3, 156
	str	w1, [sp, 368]
	mov	w1, 158
	csel	w1, w3, w1, eq
	mov	w2, 348
	str	w1, [sp, 364]
	mov	w1, 350
	csel	w1, w2, w1, eq
	mov	w3, 476
	str	w1, [sp, 360]
	mov	w1, 478
	csel	w1, w3, w1, eq
	mov	w2, 220
	str	w1, [sp, 356]
	mov	w1, 222
	csel	w1, w2, w1, eq
	mov	w3, 92
	str	w1, [sp, 352]
	mov	w1, 94
	csel	w1, w3, w1, eq
	mov	w2, 316
	str	w1, [sp, 348]
	mov	w1, 318
	csel	w1, w2, w1, eq
	mov	w3, 444
	str	w1, [sp, 344]
	mov	w1, 446
	csel	w1, w3, w1, eq
	mov	w2, 188
	str	w1, [sp, 340]
	mov	w1, 190
	csel	w1, w2, w1, eq
	mov	w3, 380
	str	w1, [sp, 336]
	mov	w1, 382
	csel	w1, w3, w1, eq
	mov	w2, 508
	str	w1, [sp, 332]
	mov	w1, 510
	csel	w1, w2, w1, eq
	mov	w3, 252
	str	w1, [sp, 328]
	mov	w1, 254
	csel	w1, w3, w1, eq
	mov	w2, 124
	str	w1, [sp, 324]
	mov	w1, 126
	csel	w1, w2, w1, eq
	mov	w3, 60
	str	w1, [sp, 320]
	mov	w1, 62
	csel	w1, w3, w1, eq
	mov	w2, 28
	str	w1, [sp, 316]
	mov	w1, 30
	csel	w1, w2, w1, eq
	str	w1, [sp, 176]
	mov	w1, 14
	mov	w5, 12
	csel	w5, w5, w1, eq
	mov	w1, 6
	mov	w4, 4
	csel	w4, w4, w1, eq
	mov	w1, 224
	mov	w8, 226
	csel	w8, w1, w8, eq
	mov	w1, 480
	mov	w2, 482
	csel	w20, w1, w2, eq
	mov	w1, 352
	mov	w2, 354
	csel	w21, w1, w2, eq
	mov	w1, 160
	mov	w2, 162
	csel	w22, w1, w2, eq
	mov	w1, 416
	mov	w2, 418
	csel	w23, w1, w2, eq
	mov	w1, 288
	mov	w2, 290
	csel	w24, w1, w2, eq
	mov	w1, 64
	mov	w2, 66
	csel	w16, w1, w2, eq
	mov	w1, 192
	mov	w2, 194
	csel	w17, w1, w2, eq
	mov	w1, 448
	mov	w2, 450
	csel	w18, w1, w2, eq
	mov	w1, 320
	mov	w2, 322
	csel	w19, w1, w2, eq
	mov	w1, 128
	mov	w27, 258
	mov	w2, 130
	csel	w2, w1, w2, eq
	mov	w1, 384
	mov	w3, 386
	csel	w3, w1, w3, eq
	mov	w1, 256
	csel	w1, w1, w27, eq
	ubfx	x27, x25, 2, 1
	str	x27, [sp, 168]
	mov	w30, 2
	ubfx	x27, x26, 2, 1
	csel	w30, wzr, w30, eq
	tbnz	x25, 2, .L376
.L2072:
	cbz	w27, .L377
.L2039:
	add	x3, sp, 476
	add	x6, sp, 492
	add	x16, sp, 508
	add	x17, sp, 524
	add	x30, sp, 540
	ldr	w2, [sp, 548]
	ldp	w28, w9, [x3, -8]
	str	w28, [sp, 152]
	ldr	w28, [sp, 464]
	str	w28, [sp, 144]
	ldr	w28, [sp, 460]
	str	w28, [sp, 192]
	ldr	w28, [sp, 456]
	str	w28, [sp, 136]
	ldr	w28, [sp, 452]
	ldp	w10, w11, [x3]
	str	w28, [sp, 128]
	ldp	w12, w13, [x6, -8]
	ldp	w14, w15, [x6]
	ldp	w8, w20, [x16]
	ldp	w6, w7, [x16, -8]
	ldp	w21, w22, [x17, -8]
	ldp	w23, w24, [x17]
	ldp	w18, w19, [x30]
	ldp	w16, w17, [x30, -8]
	ldr	w3, [sp, 552]
	ldr	w1, [sp, 556]
	ldr	w28, [sp, 448]
	ldr	w30, [sp, 428]
	str	w30, [sp, 312]
	ldr	w30, [sp, 424]
	str	w30, [sp, 308]
	ldr	w30, [sp, 420]
	str	w30, [sp, 304]
	ldr	w30, [sp, 416]
	str	w30, [sp, 300]
	ldr	w30, [sp, 412]
	str	w30, [sp, 296]
	ldr	w30, [sp, 408]
	str	w30, [sp, 292]
	ldr	w30, [sp, 404]
	str	w30, [sp, 288]
	ldr	w30, [sp, 400]
	str	w28, [sp, 120]
	ldr	w28, [sp, 444]
	str	w30, [sp, 284]
	ldr	w30, [sp, 396]
	str	w28, [sp, 112]
	ldr	w28, [sp, 440]
	str	w30, [sp, 280]
	ldr	w30, [sp, 392]
	str	w28, [sp, 104]
	ldr	w28, [sp, 436]
	str	w30, [sp, 276]
	ldr	w30, [sp, 388]
	str	w28, [sp, 96]
	str	w30, [sp, 272]
	ldr	w30, [sp, 384]
	ldr	w28, [sp, 432]
	str	w30, [sp, 268]
	ldr	w30, [sp, 380]
	str	w30, [sp, 264]
	ldr	w30, [sp, 376]
	str	w30, [sp, 260]
	ldr	w30, [sp, 372]
	str	w30, [sp, 256]
	ldr	w30, [sp, 368]
	str	w30, [sp, 252]
	ldr	w30, [sp, 364]
	str	w30, [sp, 248]
	ldr	w30, [sp, 360]
	str	w30, [sp, 244]
	ldr	w30, [sp, 356]
	str	w30, [sp, 240]
	ldr	w30, [sp, 352]
	str	w30, [sp, 236]
	ldr	w30, [sp, 348]
	str	w30, [sp, 232]
	ldr	w30, [sp, 344]
	str	w30, [sp, 228]
	ldr	w30, [sp, 340]
	str	w30, [sp, 224]
	ldr	w30, [sp, 336]
	str	w30, [sp, 220]
	ldr	w30, [sp, 332]
	str	w30, [sp, 216]
	ldr	w30, [sp, 328]
	str	w30, [sp, 212]
	ldr	w30, [sp, 324]
	str	w30, [sp, 208]
	ldr	w30, [sp, 320]
	str	w30, [sp, 204]
	ldr	w30, [sp, 316]
	str	w30, [sp, 200]
	ldr	w30, [sp, 176]
	str	w30, [sp, 196]
	mov	w30, w4
	str	w5, [sp, 184]
.L377:
	ubfx	x4, x25, 3, 1
	str	x4, [sp, 176]
	ubfx	x5, x26, 3, 1
	tbnz	x25, 3, .L378
.L2073:
	cbz	w5, .L379
.L2040:
	ldp	w4, w9, [sp, 228]
	str	w4, [sp, 152]
	ldr	w4, [sp, 224]
	add	x30, sp, 284
	str	w4, [sp, 144]
	add	x2, sp, 300
	ldr	w4, [sp, 220]
	mov	w1, w28
	add	x28, sp, 268
	str	w4, [sp, 192]
	ldr	w4, [sp, 216]
	str	w4, [sp, 136]
	ldr	w4, [sp, 212]
	str	w4, [sp, 128]
	ldr	w4, [sp, 208]
	ldp	w21, w22, [x30, -8]
	ldp	w23, w24, [x30]
	ldp	w16, w17, [x2, -8]
	ldp	w18, w19, [x2]
	ldp	w10, w11, [sp, 236]
	ldp	w12, w13, [sp, 244]
	ldp	w14, w15, [sp, 252]
	ldp	w6, w7, [x28, -8]
	ldp	w8, w20, [x28]
	ldr	w2, [sp, 308]
	ldr	w3, [sp, 312]
	str	w4, [sp, 120]
	ldr	w4, [sp, 204]
	ldr	w30, [sp, 184]
	str	w4, [sp, 112]
	ldr	w4, [sp, 200]
	str	w4, [sp, 104]
	ldr	w4, [sp, 196]
	str	w4, [sp, 96]
.L379:
	ubfx	x28, x25, 4, 1
	ubfx	x4, x26, 4, 1
	tbnz	x25, 4, .L380
.L2074:
	cbz	w4, .L381
.L2041:
	ldr	w30, [sp, 96]
	mov	w1, w15
	ldr	w6, [sp, 104]
	mov	w3, w14
	ldr	w7, [sp, 112]
	mov	w2, w13
	ldr	w8, [sp, 120]
	mov	w19, w12
	ldr	w20, [sp, 128]
	mov	w18, w11
	ldr	w21, [sp, 136]
	mov	w17, w10
	ldr	w23, [sp, 144]
	mov	w16, w9
	ldr	w24, [sp, 152]
	ldr	w22, [sp, 192]
.L381:
	ubfx	x10, x25, 5, 1
	ubfx	x9, x26, 5, 1
	tbnz	x25, 5, .L382
.L2075:
	cbz	w9, .L383
.L2042:
	mov	w1, w24
	mov	w3, w23
	mov	w2, w22
	mov	w19, w21
	mov	w18, w20
	mov	w17, w8
	mov	w16, w7
	mov	w30, w6
.L383:
	ubfx	x14, x25, 6, 1
	ubfx	x13, x26, 6, 1
	tbnz	x25, 6, .L384
.L2076:
	cmp	w13, 0
	ubfx	x15, x25, 7, 1
	csel	w1, w1, w19, eq
	csel	w3, w3, w18, eq
	csel	w2, w2, w17, eq
	csel	w30, w30, w16, eq
	ubfx	x12, x26, 7, 1
	tbnz	x25, 7, .L386
.L2077:
	cmp	w12, 0
	ubfx	x16, x25, 8, 1
	csel	w1, w1, w3, eq
	csel	w30, w30, w2, eq
	ubfx	x11, x26, 8, 1
	tbnz	x25, 8, .L388
.L2078:
	cmp	w11, 0
	ubfx	x17, x25, 9, 1
	csel	w30, w30, w1, eq
	ubfx	x8, x26, 9, 1
	tbnz	x25, 9, .L390
.L2079:
	add	w30, w30, w8, lsl 9
	ubfx	x18, x25, 10, 1
	ubfx	x7, x26, 10, 1
	tbnz	x25, 10, .L392
.L2080:
	add	w30, w30, w7, lsl 10
	ubfx	x19, x25, 11, 1
	ubfx	x6, x26, 11, 1
	tbnz	x25, 11, .L394
.L2081:
	add	w30, w30, w6, lsl 11
	ubfx	x20, x25, 12, 1
	ubfx	x3, x26, 12, 1
	tbnz	x25, 12, .L396
.L2082:
	add	w30, w30, w3, lsl 12
	ubfx	x21, x25, 13, 1
	ubfx	x2, x26, 13, 1
	tbnz	x25, 13, .L398
.L2083:
	add	w30, w30, w2, lsl 13
	ubfx	x22, x25, 14, 1
	ubfx	x1, x26, 14, 1
	tbnz	x25, 14, .L400
.L2084:
	add	w30, w30, w1, lsl 14
	asr	w26, w26, 15
	asr	w25, w25, 15
	cmp	w26, 0
	add	w23, w30, 32768
	cbnz	w25, .L402
.L2085:
	csel	w30, w23, w30, ne
	ldr	w23, [sp, 160]
	cbnz	w23, .L404
.L2086:
	mov	w0, 0
	mov	w23, 4
.L342:
	ldr	w24, [sp, 168]
	cbz	w24, .L343
	cmp	w27, 0
	csel	w0, w0, w23, eq
.L343:
	ldr	w23, [sp, 176]
	add	w5, w0, w5, lsl 3
	cmp	w23, 0
	csel	w0, w5, w0, ne
	cmp	w28, 0
	add	w4, w0, w4, lsl 4
	csel	w0, w4, w0, ne
	cmp	w10, 0
	add	w9, w0, w9, lsl 5
	csel	w0, w9, w0, ne
	cmp	w14, 0
	add	w13, w0, w13, lsl 6
	csel	w0, w13, w0, ne
	cmp	w15, 0
	add	w12, w0, w12, lsl 7
	csel	w0, w12, w0, ne
	cmp	w16, 0
	add	w11, w0, w11, lsl 8
	csel	w0, w11, w0, ne
	cmp	w17, 0
	add	w8, w0, w8, lsl 9
	csel	w0, w8, w0, ne
	cmp	w18, 0
	add	w7, w0, w7, lsl 10
	csel	w0, w7, w0, ne
	cmp	w19, 0
	add	w6, w0, w6, lsl 11
	csel	w0, w6, w0, ne
	cmp	w20, 0
	add	w3, w0, w3, lsl 12
	csel	w0, w3, w0, ne
	cmp	w21, 0
	add	w2, w0, w2, lsl 13
	csel	w0, w2, w0, ne
	cmp	w22, 0
	add	w1, w0, w1, lsl 14
	csel	w0, w1, w0, ne
	cbz	w25, .L356
	cmp	w26, 0
	add	w1, w0, 32768
	csel	w0, w1, w0, ne
.L356:
	and	w1, w0, 2
	mov	w26, 8
	tbz	x0, 1, .L357
	mov	w26, 12
	mov	w1, 4
.L357:
	tst	x0, 4
	and	w2, w0, 16384
	csel	w26, w26, w1, ne
	tst	x0, 8
	add	w1, w26, 16
	csel	w26, w1, w26, ne
	tst	x0, 16
	add	w1, w26, 32
	csel	w26, w1, w26, ne
	tst	x0, 32
	add	w1, w26, 64
	csel	w26, w1, w26, ne
	tst	x0, 64
	add	w1, w26, 128
	csel	w26, w1, w26, ne
	tst	x0, 128
	add	w1, w26, 256
	csel	w26, w1, w26, ne
	tst	x0, 256
	add	w1, w26, 512
	csel	w26, w1, w26, ne
	tst	x0, 512
	add	w1, w26, 1024
	csel	w26, w1, w26, ne
	tst	x0, 1024
	add	w1, w26, 2048
	csel	w26, w1, w26, ne
	tst	x0, 2048
	add	w1, w26, 4096
	csel	w26, w1, w26, ne
	tst	x0, 4096
	add	w1, w26, 8192
	csel	w26, w1, w26, ne
	tbz	x0, 13, .L369
	add	w26, w26, 16384
	cbz	w2, .L2038
.L370:
	ubfx	x0, x30, 1, 1
	add	w26, w26, 32768
	str	x0, [sp, 160]
	mov	w25, w30
	ubfx	x0, x26, 1, 1
	tbz	x30, 1, .L2071
.L374:
	cmp	w0, 0
	mov	w2, 112
	mov	w1, 114
	csel	w1, w2, w1, ne
	mov	w3, 240
	str	w1, [sp, 112]
	mov	w1, 242
	csel	w1, w3, w1, ne
	mov	w2, 496
	str	w1, [sp, 120]
	mov	w1, 498
	csel	w1, w2, w1, ne
	mov	w3, 368
	str	w1, [sp, 128]
	mov	w1, 370
	csel	w1, w3, w1, ne
	mov	w2, 176
	str	w1, [sp, 136]
	mov	w1, 178
	csel	w1, w2, w1, ne
	mov	w3, 432
	str	w1, [sp, 192]
	mov	w1, 434
	csel	w1, w3, w1, ne
	mov	w2, 304
	str	w1, [sp, 144]
	mov	w1, 306
	csel	w1, w2, w1, ne
	str	w1, [sp, 152]
	mov	w1, 82
	mov	w9, 80
	csel	w9, w9, w1, ne
	mov	w1, 210
	mov	w10, 208
	csel	w10, w10, w1, ne
	mov	w1, 466
	mov	w11, 464
	csel	w11, w11, w1, ne
	mov	w1, 338
	mov	w12, 336
	csel	w12, w12, w1, ne
	mov	w1, 146
	mov	w13, 144
	csel	w13, w13, w1, ne
	mov	w1, 402
	mov	w14, 400
	csel	w14, w14, w1, ne
	mov	w1, 274
	mov	w15, 272
	csel	w15, w15, w1, ne
	mov	w1, 34
	mov	w6, 32
	csel	w6, w6, w1, ne
	mov	w1, 98
	mov	w3, 48
	mov	w7, 96
	csel	w7, w7, w1, ne
	mov	w1, 50
	csel	w1, w3, w1, ne
	mov	w2, 16
	str	w1, [sp, 104]
	mov	w1, 18
	csel	w1, w2, w1, ne
	str	w1, [sp, 96]
	mov	w1, 266
	mov	w3, 264
	mov	w2, 392
	csel	w28, w3, w1, ne
	mov	w1, 394
	csel	w1, w2, w1, ne
	mov	w3, 136
	str	w1, [sp, 312]
	mov	w1, 138
	csel	w1, w3, w1, ne
	mov	w2, 328
	str	w1, [sp, 308]
	mov	w1, 330
	csel	w1, w2, w1, ne
	mov	w3, 456
	str	w1, [sp, 304]
	mov	w1, 458
	csel	w1, w3, w1, ne
	mov	w2, 200
	str	w1, [sp, 300]
	mov	w1, 202
	csel	w1, w2, w1, ne
	mov	w3, 72
	str	w1, [sp, 296]
	mov	w1, 74
	csel	w1, w3, w1, ne
	mov	w2, 296
	str	w1, [sp, 292]
	mov	w1, 298
	csel	w1, w2, w1, ne
	mov	w3, 424
	str	w1, [sp, 288]
	mov	w1, 426
	csel	w1, w3, w1, ne
	mov	w2, 168
	str	w1, [sp, 284]
	mov	w1, 170
	csel	w1, w2, w1, ne
	mov	w3, 360
	str	w1, [sp, 280]
	mov	w1, 362
	csel	w1, w3, w1, ne
	mov	w2, 488
	str	w1, [sp, 276]
	mov	w1, 490
	csel	w1, w2, w1, ne
	mov	w3, 232
	str	w1, [sp, 272]
	mov	w1, 234
	csel	w1, w3, w1, ne
	mov	w2, 104
	str	w1, [sp, 268]
	mov	w1, 106
	csel	w1, w2, w1, ne
	mov	w3, 40
	str	w1, [sp, 264]
	mov	w1, 42
	csel	w1, w3, w1, ne
	mov	w2, 280
	str	w1, [sp, 260]
	mov	w1, 282
	csel	w1, w2, w1, ne
	mov	w3, 408
	str	w1, [sp, 256]
	mov	w1, 410
	csel	w1, w3, w1, ne
	mov	w2, 152
	str	w1, [sp, 252]
	mov	w1, 154
	csel	w1, w2, w1, ne
	mov	w3, 344
	str	w1, [sp, 248]
	mov	w1, 346
	csel	w1, w3, w1, ne
	mov	w2, 472
	str	w1, [sp, 244]
	mov	w1, 474
	csel	w1, w2, w1, ne
	mov	w3, 216
	str	w1, [sp, 240]
	mov	w1, 218
	csel	w1, w3, w1, ne
	mov	w2, 88
	str	w1, [sp, 236]
	mov	w1, 90
	csel	w1, w2, w1, ne
	mov	w3, 312
	str	w1, [sp, 232]
	mov	w1, 314
	csel	w1, w3, w1, ne
	mov	w2, 440
	str	w1, [sp, 228]
	mov	w1, 442
	csel	w1, w2, w1, ne
	mov	w3, 184
	str	w1, [sp, 224]
	mov	w1, 186
	csel	w1, w3, w1, ne
	mov	w2, 376
	str	w1, [sp, 220]
	mov	w1, 378
	csel	w1, w2, w1, ne
	mov	w3, 504
	str	w1, [sp, 216]
	mov	w1, 506
	csel	w1, w3, w1, ne
	mov	w2, 248
	str	w1, [sp, 212]
	mov	w1, 250
	csel	w1, w2, w1, ne
	mov	w3, 120
	str	w1, [sp, 208]
	mov	w1, 122
	csel	w1, w3, w1, ne
	mov	w2, 56
	str	w1, [sp, 204]
	mov	w1, 58
	csel	w1, w2, w1, ne
	mov	w3, 24
	str	w1, [sp, 200]
	mov	w1, 26
	csel	w1, w3, w1, ne
	mov	w2, 8
	str	w1, [sp, 196]
	mov	w1, 10
	csel	w1, w2, w1, ne
	mov	w3, 260
	str	w1, [sp, 184]
	mov	w1, 262
	csel	w1, w3, w1, ne
	mov	w2, 388
	str	w1, [sp, 556]
	mov	w1, 390
	csel	w1, w2, w1, ne
	mov	w3, 132
	str	w1, [sp, 552]
	mov	w1, 134
	csel	w1, w3, w1, ne
	mov	w2, 324
	str	w1, [sp, 548]
	mov	w1, 326
	csel	w1, w2, w1, ne
	mov	w3, 452
	str	w1, [sp, 544]
	mov	w1, 454
	csel	w1, w3, w1, ne
	mov	w2, 196
	str	w1, [sp, 540]
	mov	w1, 198
	csel	w1, w2, w1, ne
	mov	w3, 68
	str	w1, [sp, 536]
	mov	w1, 70
	csel	w1, w3, w1, ne
	mov	w2, 292
	str	w1, [sp, 532]
	mov	w1, 294
	csel	w1, w2, w1, ne
	mov	w3, 420
	str	w1, [sp, 528]
	mov	w1, 422
	csel	w1, w3, w1, ne
	mov	w2, 164
	str	w1, [sp, 524]
	mov	w1, 166
	csel	w1, w2, w1, ne
	mov	w3, 356
	str	w1, [sp, 520]
	mov	w1, 358
	csel	w1, w3, w1, ne
	mov	w2, 484
	str	w1, [sp, 516]
	mov	w1, 486
	csel	w1, w2, w1, ne
	mov	w3, 228
	str	w1, [sp, 512]
	mov	w1, 230
	csel	w1, w3, w1, ne
	mov	w2, 100
	str	w1, [sp, 508]
	mov	w1, 102
	csel	w1, w2, w1, ne
	mov	w3, 36
	str	w1, [sp, 504]
	mov	w1, 38
	csel	w1, w3, w1, ne
	mov	w2, 276
	str	w1, [sp, 500]
	mov	w1, 278
	csel	w1, w2, w1, ne
	mov	w3, 404
	str	w1, [sp, 496]
	mov	w1, 406
	csel	w1, w3, w1, ne
	mov	w2, 148
	str	w1, [sp, 492]
	mov	w1, 150
	csel	w1, w2, w1, ne
	mov	w3, 340
	str	w1, [sp, 488]
	mov	w1, 342
	csel	w1, w3, w1, ne
	mov	w2, 468
	str	w1, [sp, 484]
	mov	w1, 470
	csel	w1, w2, w1, ne
	mov	w3, 212
	str	w1, [sp, 480]
	mov	w1, 214
	csel	w1, w3, w1, ne
	mov	w2, 84
	str	w1, [sp, 476]
	mov	w1, 86
	csel	w1, w2, w1, ne
	mov	w3, 308
	str	w1, [sp, 472]
	mov	w1, 310
	csel	w1, w3, w1, ne
	mov	w2, 436
	str	w1, [sp, 468]
	mov	w1, 438
	csel	w1, w2, w1, ne
	mov	w3, 180
	str	w1, [sp, 464]
	mov	w1, 182
	csel	w1, w3, w1, ne
	mov	w2, 372
	str	w1, [sp, 460]
	mov	w1, 374
	csel	w1, w2, w1, ne
	mov	w3, 500
	str	w1, [sp, 456]
	mov	w1, 502
	csel	w1, w3, w1, ne
	mov	w2, 244
	str	w1, [sp, 452]
	mov	w1, 246
	csel	w1, w2, w1, ne
	mov	w3, 116
	str	w1, [sp, 448]
	mov	w1, 118
	csel	w1, w3, w1, ne
	mov	w2, 52
	str	w1, [sp, 444]
	mov	w1, 54
	csel	w1, w2, w1, ne
	mov	w3, 20
	str	w1, [sp, 440]
	mov	w1, 22
	csel	w1, w3, w1, ne
	mov	w2, 268
	str	w1, [sp, 436]
	mov	w1, 270
	csel	w1, w2, w1, ne
	mov	w3, 396
	str	w1, [sp, 432]
	mov	w1, 398
	csel	w1, w3, w1, ne
	mov	w2, 140
	str	w1, [sp, 428]
	mov	w1, 142
	csel	w1, w2, w1, ne
	mov	w3, 332
	str	w1, [sp, 424]
	mov	w1, 334
	csel	w1, w3, w1, ne
	mov	w2, 460
	str	w1, [sp, 420]
	mov	w1, 462
	csel	w1, w2, w1, ne
	mov	w3, 204
	str	w1, [sp, 416]
	mov	w1, 206
	csel	w1, w3, w1, ne
	mov	w2, 76
	str	w1, [sp, 412]
	mov	w1, 78
	csel	w1, w2, w1, ne
	mov	w3, 300
	str	w1, [sp, 408]
	mov	w1, 302
	csel	w1, w3, w1, ne
	mov	w2, 428
	str	w1, [sp, 404]
	mov	w1, 430
	csel	w1, w2, w1, ne
	mov	w3, 172
	str	w1, [sp, 400]
	mov	w1, 174
	csel	w1, w3, w1, ne
	mov	w2, 364
	str	w1, [sp, 396]
	mov	w1, 366
	csel	w1, w2, w1, ne
	mov	w3, 492
	str	w1, [sp, 392]
	mov	w1, 494
	csel	w1, w3, w1, ne
	mov	w2, 236
	str	w1, [sp, 388]
	mov	w1, 238
	csel	w1, w2, w1, ne
	mov	w3, 108
	str	w1, [sp, 384]
	mov	w1, 110
	csel	w1, w3, w1, ne
	mov	w2, 44
	str	w1, [sp, 380]
	mov	w1, 46
	csel	w1, w2, w1, ne
	mov	w3, 284
	str	w1, [sp, 376]
	mov	w1, 286
	csel	w1, w3, w1, ne
	mov	w2, 412
	str	w1, [sp, 372]
	mov	w1, 414
	csel	w1, w2, w1, ne
	mov	w3, 156
	str	w1, [sp, 368]
	mov	w1, 158
	csel	w1, w3, w1, ne
	mov	w2, 348
	str	w1, [sp, 364]
	mov	w1, 350
	csel	w1, w2, w1, ne
	mov	w3, 476
	str	w1, [sp, 360]
	mov	w1, 478
	csel	w1, w3, w1, ne
	mov	w2, 220
	str	w1, [sp, 356]
	mov	w1, 222
	csel	w1, w2, w1, ne
	mov	w3, 92
	str	w1, [sp, 352]
	mov	w1, 94
	csel	w1, w3, w1, ne
	mov	w2, 316
	str	w1, [sp, 348]
	mov	w1, 318
	csel	w1, w2, w1, ne
	mov	w3, 444
	str	w1, [sp, 344]
	mov	w1, 446
	csel	w1, w3, w1, ne
	mov	w2, 188
	str	w1, [sp, 340]
	mov	w1, 190
	csel	w1, w2, w1, ne
	mov	w3, 380
	str	w1, [sp, 336]
	mov	w1, 382
	csel	w1, w3, w1, ne
	mov	w2, 508
	str	w1, [sp, 332]
	mov	w1, 510
	csel	w1, w2, w1, ne
	mov	w3, 252
	str	w1, [sp, 328]
	mov	w1, 254
	csel	w1, w3, w1, ne
	mov	w2, 124
	str	w1, [sp, 324]
	mov	w1, 126
	csel	w1, w2, w1, ne
	mov	w3, 60
	str	w1, [sp, 320]
	mov	w1, 62
	csel	w1, w3, w1, ne
	mov	w2, 28
	str	w1, [sp, 316]
	mov	w1, 30
	csel	w1, w2, w1, ne
	str	w1, [sp, 176]
	mov	w1, 14
	mov	w5, 12
	csel	w5, w5, w1, ne
	mov	w1, 6
	mov	w4, 4
	csel	w4, w4, w1, ne
	mov	w1, 224
	mov	w8, 226
	csel	w8, w1, w8, ne
	mov	w1, 480
	mov	w2, 482
	csel	w20, w1, w2, ne
	mov	w1, 352
	mov	w2, 354
	csel	w21, w1, w2, ne
	mov	w1, 160
	mov	w2, 162
	csel	w22, w1, w2, ne
	mov	w1, 416
	mov	w2, 418
	csel	w23, w1, w2, ne
	mov	w1, 288
	mov	w2, 290
	csel	w24, w1, w2, ne
	mov	w1, 64
	mov	w2, 66
	csel	w16, w1, w2, ne
	mov	w1, 192
	mov	w2, 194
	csel	w17, w1, w2, ne
	mov	w1, 448
	mov	w2, 450
	csel	w18, w1, w2, ne
	mov	w1, 320
	mov	w2, 322
	csel	w19, w1, w2, ne
	mov	w1, 128
	mov	w27, 258
	mov	w2, 130
	csel	w2, w1, w2, ne
	mov	w1, 384
	mov	w3, 386
	csel	w3, w1, w3, ne
	mov	w1, 256
	csel	w1, w1, w27, ne
	ubfx	x27, x25, 2, 1
	str	x27, [sp, 168]
	mov	w30, 2
	ubfx	x27, x26, 2, 1
	csel	w30, wzr, w30, ne
	tbz	x25, 2, .L2072
.L376:
	cbz	w27, .L2039
	ubfx	x4, x25, 3, 1
	str	x4, [sp, 176]
	ubfx	x5, x26, 3, 1
	tbz	x25, 3, .L2073
.L378:
	cbz	w5, .L2040
	ubfx	x28, x25, 4, 1
	ubfx	x4, x26, 4, 1
	tbz	x25, 4, .L2074
.L380:
	cbz	w4, .L2041
	ubfx	x10, x25, 5, 1
	ubfx	x9, x26, 5, 1
	tbz	x25, 5, .L2075
.L382:
	cbz	w9, .L2042
	ubfx	x14, x25, 6, 1
	ubfx	x13, x26, 6, 1
	tbz	x25, 6, .L2076
.L384:
	cmp	w13, 0
	ubfx	x15, x25, 7, 1
	csel	w1, w1, w19, ne
	csel	w3, w3, w18, ne
	csel	w2, w2, w17, ne
	csel	w30, w30, w16, ne
	ubfx	x12, x26, 7, 1
	tbz	x25, 7, .L2077
.L386:
	cmp	w12, 0
	ubfx	x16, x25, 8, 1
	csel	w1, w1, w3, ne
	csel	w30, w30, w2, ne
	ubfx	x11, x26, 8, 1
	tbz	x25, 8, .L2078
.L388:
	cmp	w11, 0
	ubfx	x17, x25, 9, 1
	csel	w30, w30, w1, ne
	ubfx	x8, x26, 9, 1
	tbz	x25, 9, .L2079
.L390:
	cmp	w8, 0
	add	w1, w30, 512
	csel	w30, w1, w30, eq
	ubfx	x18, x25, 10, 1
	ubfx	x7, x26, 10, 1
	tbz	x25, 10, .L2080
.L392:
	cmp	w7, 0
	add	w1, w30, 1024
	csel	w30, w1, w30, eq
	ubfx	x19, x25, 11, 1
	ubfx	x6, x26, 11, 1
	tbz	x25, 11, .L2081
.L394:
	cmp	w6, 0
	add	w1, w30, 2048
	csel	w30, w1, w30, eq
	ubfx	x20, x25, 12, 1
	ubfx	x3, x26, 12, 1
	tbz	x25, 12, .L2082
.L396:
	cmp	w3, 0
	add	w1, w30, 4096
	csel	w30, w1, w30, eq
	ubfx	x21, x25, 13, 1
	ubfx	x2, x26, 13, 1
	tbz	x25, 13, .L2083
.L398:
	cmp	w2, 0
	add	w1, w30, 8192
	csel	w30, w1, w30, eq
	ubfx	x22, x25, 14, 1
	ubfx	x1, x26, 14, 1
	tbz	x25, 14, .L2084
.L400:
	cmp	w1, 0
	add	w23, w30, 16384
	csel	w30, w23, w30, eq
	asr	w26, w26, 15
	asr	w25, w25, 15
	cmp	w26, 0
	add	w23, w30, 32768
	cbz	w25, .L2085
.L402:
	csel	w30, w23, w30, eq
	ldr	w23, [sp, 160]
	cbz	w23, .L2086
.L404:
	cmp	w0, 0
	mov	w23, 6
	mov	w24, 4
	lsl	w0, w0, 1
	csel	w23, w23, w24, ne
	b	.L342
.L133:
	csel	w18, w28, w18, eq
	b	.L134
.L131:
	cmp	w1, 0
	add	w28, w18, 16384
	csel	w18, w28, w18, eq
	b	.L132
.L129:
	cmp	w2, 0
	add	w1, w18, 8192
	csel	w18, w1, w18, eq
	b	.L130
.L127:
	cmp	w3, 0
	add	w1, w18, 4096
	csel	w18, w1, w18, eq
	b	.L128
.L125:
	cmp	w4, 0
	add	w1, w18, 2048
	csel	w18, w1, w18, eq
	b	.L126
.L123:
	cmp	w5, 0
	add	w1, w18, 1024
	csel	w18, w1, w18, eq
	b	.L124
.L121:
	cmp	w6, 0
	add	w1, w18, 512
	csel	w18, w1, w18, eq
	b	.L122
.L119:
	cmp	w7, 0
	add	w1, w18, 256
	csel	w18, w1, w18, eq
	b	.L120
.L117:
	cmp	w8, 0
	add	w1, w18, 128
	csel	w18, w1, w18, eq
	b	.L118
.L115:
	cmp	w9, 0
	add	w1, w18, 64
	csel	w18, w1, w18, eq
	b	.L116
.L113:
	cmp	w10, 0
	add	w1, w18, 32
	csel	w18, w1, w18, eq
	b	.L114
.L107:
	cmp	w13, 0
	add	w1, w18, 4
	csel	w18, w1, w18, eq
	ubfx	x24, x16, 3, 1
	ubfx	x12, x30, 3, 1
	tbz	x16, 3, .L2087
.L109:
	cmp	w12, 0
	add	w1, w18, 8
	csel	w18, w1, w18, eq
	ubfx	x23, x16, 4, 1
	ubfx	x11, x30, 4, 1
	tbz	x16, 4, .L2088
.L111:
	cmp	w11, 0
	add	w1, w18, 16
	csel	w18, w1, w18, eq
	b	.L112
.L105:
	cmp	w14, 0
	add	w1, w18, 2
	csel	w18, w1, w18, eq
	b	.L106
.L2068:
	mov	w30, w18
	mov	w16, w19
	cbz	w18, .L69
	ands	w27, w19, 1
	mvn	w19, w30
	and	w19, w19, 1
	and	w0, w30, 1
	csel	w19, w19, w0, ne
	ubfx	x26, x16, 1, 1
	ubfx	x14, x30, 1, 1
	tbnz	x16, 1, .L38
.L2089:
	add	w19, w19, w14, lsl 1
	ubfx	x25, x16, 2, 1
	ubfx	x13, x30, 2, 1
	tbnz	x16, 2, .L40
.L2090:
	add	w19, w19, w13, lsl 2
	ubfx	x24, x16, 3, 1
	ubfx	x12, x30, 3, 1
	tbnz	x16, 3, .L42
.L2091:
	add	w19, w19, w12, lsl 3
	ubfx	x23, x16, 4, 1
	ubfx	x11, x30, 4, 1
	tbnz	x16, 4, .L44
.L2092:
	add	w19, w19, w11, lsl 4
	ubfx	x22, x16, 5, 1
	ubfx	x10, x30, 5, 1
	tbnz	x16, 5, .L46
.L2093:
	add	w19, w19, w10, lsl 5
	ubfx	x21, x16, 6, 1
	ubfx	x9, x30, 6, 1
	tbnz	x16, 6, .L48
.L2094:
	add	w19, w19, w9, lsl 6
	ubfx	x20, x16, 7, 1
	ubfx	x8, x30, 7, 1
	tbnz	x16, 7, .L50
.L2095:
	add	w19, w19, w8, lsl 7
	ubfx	x15, x16, 8, 1
	ubfx	x7, x30, 8, 1
	tbnz	x16, 8, .L52
.L2096:
	ubfx	x1, x16, 9, 1
	str	x1, [sp, 96]
	add	w19, w19, w7, lsl 8
	ubfx	x6, x30, 9, 1
	tbnz	x16, 9, .L54
.L2097:
	ubfx	x1, x16, 10, 1
	str	x1, [sp, 104]
	add	w19, w19, w6, lsl 9
	ubfx	x5, x30, 10, 1
	tbnz	x16, 10, .L56
.L2098:
	ubfx	x1, x16, 11, 1
	str	x1, [sp, 112]
	add	w19, w19, w5, lsl 10
	ubfx	x4, x30, 11, 1
	tbnz	x16, 11, .L58
.L2099:
	ubfx	x1, x16, 12, 1
	str	x1, [sp, 120]
	add	w19, w19, w4, lsl 11
	ubfx	x3, x30, 12, 1
	tbnz	x16, 12, .L60
.L2100:
	ubfx	x1, x16, 13, 1
	str	x1, [sp, 128]
	add	w19, w19, w3, lsl 12
	ubfx	x2, x30, 13, 1
	tbnz	x16, 13, .L62
.L2101:
	ubfx	x1, x16, 14, 1
	str	x1, [sp, 136]
	add	w19, w19, w2, lsl 13
	ubfx	x1, x30, 14, 1
	tbnz	x16, 14, .L64
.L2102:
	add	w19, w19, w1, lsl 14
	asr	w30, w30, 15
	asr	w16, w16, 15
	cmp	w30, 0
	add	w28, w19, 32768
	cbnz	w16, .L66
.L2103:
	csel	w19, w28, w19, ne
.L67:
	cmp	w27, 0
	csel	w0, w0, wzr, ne
	cmp	w26, 0
	add	w14, w0, w14, lsl 1
	csel	w0, w14, w0, ne
	cmp	w25, 0
	add	w13, w0, w13, lsl 2
	csel	w0, w13, w0, ne
	cmp	w24, 0
	add	w12, w0, w12, lsl 3
	csel	w0, w12, w0, ne
	cmp	w23, 0
	add	w11, w0, w11, lsl 4
	csel	w0, w11, w0, ne
	cmp	w22, 0
	add	w10, w0, w10, lsl 5
	csel	w0, w10, w0, ne
	cmp	w21, 0
	add	w9, w0, w9, lsl 6
	csel	w0, w9, w0, ne
	cmp	w20, 0
	add	w8, w0, w8, lsl 7
	csel	w0, w8, w0, ne
	cmp	w15, 0
	add	w7, w0, w7, lsl 8
	csel	w0, w7, w0, ne
	ldr	w7, [sp, 96]
	add	w6, w0, w6, lsl 9
	cmp	w7, 0
	csel	w0, w6, w0, ne
	ldr	w6, [sp, 104]
	add	w5, w0, w5, lsl 10
	cmp	w6, 0
	csel	w0, w5, w0, ne
	ldr	w5, [sp, 112]
	add	w4, w0, w4, lsl 11
	cmp	w5, 0
	csel	w0, w4, w0, ne
	ldr	w4, [sp, 120]
	add	w3, w0, w3, lsl 12
	cmp	w4, 0
	csel	w0, w3, w0, ne
	ldr	w3, [sp, 128]
	add	w2, w0, w2, lsl 13
	cmp	w3, 0
	csel	w0, w2, w0, ne
	ldr	w2, [sp, 136]
	add	w1, w0, w1, lsl 14
	cmp	w2, 0
	csel	w0, w1, w0, ne
	cbz	w16, .L17
	cmp	w30, 0
	add	w1, w0, 32768
	csel	w0, w1, w0, ne
.L17:
	ands	w1, w0, 1
	mov	w2, 4
	mov	w1, 6
	csel	w30, w1, w2, ne
	mov	w1, 2
	csel	w1, w1, wzr, ne
	tst	x0, 2
	csel	w30, w30, w1, ne
	tst	x0, 4
	add	w1, w30, 8
	csel	w30, w1, w30, ne
	tst	x0, 8
	add	w1, w30, 16
	csel	w30, w1, w30, ne
	tst	x0, 16
	add	w1, w30, 32
	csel	w30, w1, w30, ne
	tst	x0, 32
	add	w1, w30, 64
	csel	w30, w1, w30, ne
	tst	x0, 64
	add	w1, w30, 128
	csel	w30, w1, w30, ne
	tst	x0, 128
	add	w1, w30, 256
	csel	w30, w1, w30, ne
	tst	x0, 256
	add	w1, w30, 512
	csel	w30, w1, w30, ne
	tst	x0, 512
	add	w1, w30, 1024
	csel	w30, w1, w30, ne
	tst	x0, 1024
	add	w1, w30, 2048
	csel	w30, w1, w30, ne
	tst	x0, 2048
	add	w1, w30, 4096
	csel	w30, w1, w30, ne
	tst	x0, 4096
	add	w1, w30, 8192
	csel	w30, w1, w30, ne
	tbz	x0, 13, .L31
	add	w30, w30, 16384
	tbz	x0, 14, .L33
.L32:
	add	w30, w30, 32768
.L33:
	mov	w16, w19
.L2104:
	ands	w27, w19, 1
	mvn	w19, w30
	and	w19, w19, 1
	and	w0, w30, 1
	csel	w19, w19, w0, ne
	ubfx	x26, x16, 1, 1
	ubfx	x14, x30, 1, 1
	tbz	x16, 1, .L2089
.L38:
	cmp	w14, 0
	add	w1, w19, 2
	csel	w19, w1, w19, eq
	ubfx	x25, x16, 2, 1
	ubfx	x13, x30, 2, 1
	tbz	x16, 2, .L2090
.L40:
	cmp	w13, 0
	add	w1, w19, 4
	csel	w19, w1, w19, eq
	ubfx	x24, x16, 3, 1
	ubfx	x12, x30, 3, 1
	tbz	x16, 3, .L2091
.L42:
	cmp	w12, 0
	add	w1, w19, 8
	csel	w19, w1, w19, eq
	ubfx	x23, x16, 4, 1
	ubfx	x11, x30, 4, 1
	tbz	x16, 4, .L2092
.L44:
	cmp	w11, 0
	add	w1, w19, 16
	csel	w19, w1, w19, eq
	ubfx	x22, x16, 5, 1
	ubfx	x10, x30, 5, 1
	tbz	x16, 5, .L2093
.L46:
	cmp	w10, 0
	add	w1, w19, 32
	csel	w19, w1, w19, eq
	ubfx	x21, x16, 6, 1
	ubfx	x9, x30, 6, 1
	tbz	x16, 6, .L2094
.L48:
	cmp	w9, 0
	add	w1, w19, 64
	csel	w19, w1, w19, eq
	ubfx	x20, x16, 7, 1
	ubfx	x8, x30, 7, 1
	tbz	x16, 7, .L2095
.L50:
	cmp	w8, 0
	add	w1, w19, 128
	csel	w19, w1, w19, eq
	ubfx	x15, x16, 8, 1
	ubfx	x7, x30, 8, 1
	tbz	x16, 8, .L2096
.L52:
	add	w1, w19, 256
	cmp	w7, 0
	csel	w19, w1, w19, eq
	ubfx	x1, x16, 9, 1
	str	x1, [sp, 96]
	ubfx	x6, x30, 9, 1
	tbz	x16, 9, .L2097
.L54:
	add	w1, w19, 512
	cmp	w6, 0
	csel	w19, w1, w19, eq
	ubfx	x1, x16, 10, 1
	str	x1, [sp, 104]
	ubfx	x5, x30, 10, 1
	tbz	x16, 10, .L2098
.L56:
	add	w1, w19, 1024
	cmp	w5, 0
	csel	w19, w1, w19, eq
	ubfx	x1, x16, 11, 1
	str	x1, [sp, 112]
	ubfx	x4, x30, 11, 1
	tbz	x16, 11, .L2099
.L58:
	add	w1, w19, 2048
	cmp	w4, 0
	csel	w19, w1, w19, eq
	ubfx	x1, x16, 12, 1
	str	x1, [sp, 120]
	ubfx	x3, x30, 12, 1
	tbz	x16, 12, .L2100
.L60:
	add	w1, w19, 4096
	cmp	w3, 0
	csel	w19, w1, w19, eq
	ubfx	x1, x16, 13, 1
	str	x1, [sp, 128]
	ubfx	x2, x30, 13, 1
	tbz	x16, 13, .L2101
.L62:
	add	w1, w19, 8192
	cmp	w2, 0
	csel	w19, w1, w19, eq
	ubfx	x1, x16, 14, 1
	str	x1, [sp, 136]
	ubfx	x1, x30, 14, 1
	tbz	x16, 14, .L2102
.L64:
	cmp	w1, 0
	add	w28, w19, 16384
	csel	w19, w28, w19, eq
	asr	w30, w30, 15
	asr	w16, w16, 15
	cmp	w30, 0
	add	w28, w19, 32768
	cbz	w16, .L2103
.L66:
	csel	w19, w28, w19, eq
	b	.L67
.L31:
	tbnz	x0, 14, .L32
	cbz	w30, .L35
	mov	w16, w19
	b	.L2104
	.p2align 2,,3
.L369:
	cbnz	w2, .L370
	cbnz	w26, .L2038
.L341:
	ldr	w1, [sp, 560]
	mov	w0, 32767
	cmp	w1, w0
	ble	.L405
	asr	w0, w1, 1
	add	w0, w0, 32768
	str	w0, [sp, 560]
	ldr	x0, [sp, 560]
	tbz	x0, 0, .L408
.L2070:
	mov	w25, w30
	cbz	w30, .L341
	ldr	w27, [sp, 568]
	str	w30, [sp, 592]
	ubfx	x0, x27, 1, 1
	str	x0, [sp, 144]
	ubfx	x0, x25, 1, 1
	tbnz	x27, 1, .L310
.L2105:
	cmp	w0, 0
	mov	w2, 112
	mov	w1, 114
	csel	w1, w2, w1, eq
	mov	w3, 240
	str	w1, [sp, 112]
	mov	w1, 242
	csel	w1, w3, w1, eq
	mov	w2, 496
	str	w1, [sp, 120]
	mov	w1, 498
	csel	w1, w2, w1, eq
	mov	w3, 368
	str	w1, [sp, 128]
	mov	w1, 370
	csel	w1, w3, w1, eq
	mov	w2, 176
	str	w1, [sp, 136]
	mov	w1, 178
	csel	w1, w2, w1, eq
	str	w1, [sp, 192]
	mov	w1, 434
	mov	w9, 432
	csel	w9, w9, w1, eq
	mov	w1, 306
	mov	w10, 304
	csel	w10, w10, w1, eq
	mov	w1, 82
	mov	w11, 80
	csel	w11, w11, w1, eq
	mov	w1, 210
	mov	w12, 208
	csel	w12, w12, w1, eq
	mov	w1, 466
	mov	w13, 464
	csel	w13, w13, w1, eq
	mov	w1, 338
	mov	w14, 336
	csel	w14, w14, w1, eq
	mov	w1, 146
	mov	w15, 144
	csel	w15, w15, w1, eq
	mov	w1, 402
	mov	w16, 400
	csel	w16, w16, w1, eq
	mov	w1, 274
	mov	w17, 272
	csel	w17, w17, w1, eq
	mov	w1, 34
	mov	w6, 32
	csel	w6, w6, w1, eq
	mov	w1, 98
	mov	w3, 48
	mov	w7, 96
	csel	w7, w7, w1, eq
	mov	w1, 50
	csel	w1, w3, w1, eq
	mov	w2, 16
	str	w1, [sp, 104]
	mov	w1, 18
	csel	w1, w2, w1, eq
	str	w1, [sp, 96]
	mov	w1, 266
	mov	w3, 264
	mov	w2, 392
	csel	w4, w3, w1, eq
	mov	w1, 394
	csel	w1, w2, w1, eq
	mov	w3, 136
	str	w1, [sp, 304]
	mov	w1, 138
	csel	w1, w3, w1, eq
	mov	w2, 328
	str	w1, [sp, 300]
	mov	w1, 330
	csel	w1, w2, w1, eq
	mov	w3, 456
	str	w1, [sp, 296]
	mov	w1, 458
	csel	w1, w3, w1, eq
	mov	w2, 200
	str	w1, [sp, 292]
	mov	w1, 202
	csel	w1, w2, w1, eq
	mov	w3, 72
	str	w1, [sp, 288]
	mov	w1, 74
	csel	w1, w3, w1, eq
	mov	w2, 296
	str	w1, [sp, 284]
	mov	w1, 298
	csel	w1, w2, w1, eq
	mov	w3, 424
	str	w1, [sp, 280]
	mov	w1, 426
	csel	w1, w3, w1, eq
	mov	w2, 168
	str	w1, [sp, 276]
	mov	w1, 170
	csel	w1, w2, w1, eq
	mov	w3, 360
	str	w1, [sp, 272]
	mov	w1, 362
	csel	w1, w3, w1, eq
	mov	w2, 488
	str	w1, [sp, 268]
	mov	w1, 490
	csel	w1, w2, w1, eq
	mov	w3, 232
	str	w1, [sp, 264]
	mov	w1, 234
	csel	w1, w3, w1, eq
	mov	w2, 104
	str	w1, [sp, 260]
	mov	w1, 106
	csel	w1, w2, w1, eq
	mov	w3, 40
	str	w1, [sp, 256]
	mov	w1, 42
	csel	w1, w3, w1, eq
	mov	w2, 280
	str	w1, [sp, 252]
	mov	w1, 282
	csel	w1, w2, w1, eq
	mov	w3, 408
	str	w1, [sp, 248]
	mov	w1, 410
	csel	w1, w3, w1, eq
	mov	w2, 152
	str	w1, [sp, 244]
	mov	w1, 154
	csel	w1, w2, w1, eq
	mov	w3, 344
	str	w1, [sp, 240]
	mov	w1, 346
	csel	w1, w3, w1, eq
	mov	w2, 472
	str	w1, [sp, 236]
	mov	w1, 474
	csel	w1, w2, w1, eq
	mov	w3, 216
	str	w1, [sp, 232]
	mov	w1, 218
	csel	w1, w3, w1, eq
	mov	w2, 88
	str	w1, [sp, 228]
	mov	w1, 90
	csel	w1, w2, w1, eq
	mov	w3, 312
	str	w1, [sp, 224]
	mov	w1, 314
	csel	w1, w3, w1, eq
	mov	w2, 440
	str	w1, [sp, 220]
	mov	w1, 442
	csel	w1, w2, w1, eq
	mov	w3, 184
	str	w1, [sp, 216]
	mov	w1, 186
	csel	w1, w3, w1, eq
	mov	w2, 376
	str	w1, [sp, 212]
	mov	w1, 378
	csel	w1, w2, w1, eq
	mov	w3, 504
	str	w1, [sp, 208]
	mov	w1, 506
	csel	w1, w3, w1, eq
	mov	w2, 248
	str	w1, [sp, 204]
	mov	w1, 250
	csel	w1, w2, w1, eq
	mov	w3, 120
	str	w1, [sp, 200]
	mov	w1, 122
	csel	w1, w3, w1, eq
	mov	w2, 56
	str	w1, [sp, 196]
	mov	w1, 58
	csel	w1, w2, w1, eq
	mov	w3, 24
	str	w1, [sp, 184]
	mov	w1, 26
	csel	w1, w3, w1, eq
	mov	w2, 8
	str	w1, [sp, 176]
	mov	w1, 10
	csel	w1, w2, w1, eq
	mov	w3, 260
	str	w1, [sp, 168]
	mov	w1, 262
	csel	w1, w3, w1, eq
	mov	w2, 388
	str	w1, [sp, 568]
	mov	w1, 390
	csel	w1, w2, w1, eq
	mov	w3, 132
	str	w1, [sp, 556]
	mov	w1, 134
	csel	w1, w3, w1, eq
	mov	w2, 324
	str	w1, [sp, 552]
	mov	w1, 326
	csel	w1, w2, w1, eq
	mov	w3, 452
	str	w1, [sp, 548]
	mov	w1, 454
	csel	w1, w3, w1, eq
	mov	w2, 196
	str	w1, [sp, 544]
	mov	w1, 198
	csel	w1, w2, w1, eq
	mov	w3, 68
	str	w1, [sp, 540]
	mov	w1, 70
	csel	w1, w3, w1, eq
	mov	w2, 292
	str	w1, [sp, 536]
	mov	w1, 294
	csel	w1, w2, w1, eq
	mov	w3, 420
	str	w1, [sp, 532]
	mov	w1, 422
	csel	w1, w3, w1, eq
	mov	w2, 164
	str	w1, [sp, 528]
	mov	w1, 166
	csel	w1, w2, w1, eq
	mov	w3, 356
	str	w1, [sp, 524]
	mov	w1, 358
	csel	w1, w3, w1, eq
	mov	w2, 484
	str	w1, [sp, 520]
	mov	w1, 486
	csel	w1, w2, w1, eq
	mov	w3, 228
	str	w1, [sp, 516]
	mov	w1, 230
	csel	w1, w3, w1, eq
	mov	w2, 100
	str	w1, [sp, 512]
	mov	w1, 102
	csel	w1, w2, w1, eq
	mov	w3, 36
	str	w1, [sp, 508]
	mov	w1, 38
	csel	w1, w3, w1, eq
	mov	w2, 276
	str	w1, [sp, 504]
	mov	w1, 278
	csel	w1, w2, w1, eq
	mov	w3, 404
	str	w1, [sp, 500]
	mov	w1, 406
	csel	w1, w3, w1, eq
	mov	w2, 148
	str	w1, [sp, 496]
	mov	w1, 150
	csel	w1, w2, w1, eq
	mov	w3, 340
	str	w1, [sp, 492]
	mov	w1, 342
	csel	w1, w3, w1, eq
	mov	w2, 468
	str	w1, [sp, 488]
	mov	w1, 470
	csel	w1, w2, w1, eq
	mov	w3, 212
	str	w1, [sp, 484]
	mov	w1, 214
	csel	w1, w3, w1, eq
	mov	w2, 84
	str	w1, [sp, 480]
	mov	w1, 86
	csel	w1, w2, w1, eq
	mov	w3, 308
	str	w1, [sp, 476]
	mov	w1, 310
	csel	w1, w3, w1, eq
	mov	w2, 436
	str	w1, [sp, 472]
	mov	w1, 438
	csel	w1, w2, w1, eq
	mov	w3, 180
	str	w1, [sp, 468]
	mov	w1, 182
	csel	w1, w3, w1, eq
	mov	w2, 372
	str	w1, [sp, 464]
	mov	w1, 374
	csel	w1, w2, w1, eq
	mov	w3, 500
	str	w1, [sp, 460]
	mov	w1, 502
	csel	w1, w3, w1, eq
	mov	w2, 244
	str	w1, [sp, 456]
	mov	w1, 246
	csel	w1, w2, w1, eq
	mov	w3, 116
	str	w1, [sp, 452]
	mov	w1, 118
	csel	w1, w3, w1, eq
	mov	w2, 52
	str	w1, [sp, 448]
	mov	w1, 54
	csel	w1, w2, w1, eq
	mov	w3, 20
	str	w1, [sp, 444]
	mov	w1, 22
	csel	w1, w3, w1, eq
	mov	w2, 268
	str	w1, [sp, 440]
	mov	w1, 270
	csel	w1, w2, w1, eq
	mov	w3, 396
	str	w1, [sp, 436]
	mov	w1, 398
	csel	w1, w3, w1, eq
	mov	w2, 140
	str	w1, [sp, 432]
	mov	w1, 142
	csel	w1, w2, w1, eq
	mov	w3, 332
	str	w1, [sp, 428]
	mov	w1, 334
	csel	w1, w3, w1, eq
	mov	w2, 460
	str	w1, [sp, 424]
	mov	w1, 462
	csel	w1, w2, w1, eq
	mov	w3, 204
	str	w1, [sp, 420]
	mov	w1, 206
	csel	w1, w3, w1, eq
	mov	w2, 76
	str	w1, [sp, 416]
	mov	w1, 78
	csel	w1, w2, w1, eq
	mov	w3, 300
	str	w1, [sp, 160]
	mov	w1, 302
	csel	w1, w3, w1, eq
	mov	w2, 428
	str	w1, [sp, 412]
	mov	w1, 430
	csel	w1, w2, w1, eq
	mov	w3, 172
	str	w1, [sp, 408]
	mov	w1, 174
	csel	w1, w3, w1, eq
	mov	w2, 364
	str	w1, [sp, 404]
	mov	w1, 366
	csel	w1, w2, w1, eq
	mov	w3, 492
	str	w1, [sp, 400]
	mov	w1, 494
	csel	w1, w3, w1, eq
	mov	w2, 236
	str	w1, [sp, 396]
	mov	w1, 238
	csel	w1, w2, w1, eq
	mov	w3, 108
	str	w1, [sp, 392]
	mov	w1, 110
	csel	w1, w3, w1, eq
	mov	w2, 44
	str	w1, [sp, 388]
	mov	w1, 46
	csel	w1, w2, w1, eq
	mov	w3, 284
	str	w1, [sp, 384]
	mov	w1, 286
	csel	w1, w3, w1, eq
	mov	w2, 412
	str	w1, [sp, 380]
	mov	w1, 414
	csel	w1, w2, w1, eq
	mov	w3, 156
	str	w1, [sp, 376]
	mov	w1, 158
	csel	w1, w3, w1, eq
	mov	w2, 348
	str	w1, [sp, 372]
	mov	w1, 350
	csel	w1, w2, w1, eq
	mov	w3, 476
	str	w1, [sp, 368]
	mov	w1, 478
	csel	w1, w3, w1, eq
	mov	w2, 220
	str	w1, [sp, 364]
	mov	w1, 222
	csel	w1, w2, w1, eq
	mov	w3, 92
	str	w1, [sp, 360]
	mov	w1, 94
	csel	w1, w3, w1, eq
	mov	w2, 316
	str	w1, [sp, 356]
	mov	w1, 318
	csel	w1, w2, w1, eq
	mov	w3, 444
	str	w1, [sp, 352]
	mov	w1, 446
	csel	w1, w3, w1, eq
	mov	w2, 188
	str	w1, [sp, 348]
	mov	w1, 190
	csel	w1, w2, w1, eq
	mov	w3, 380
	str	w1, [sp, 344]
	mov	w1, 382
	csel	w1, w3, w1, eq
	mov	w2, 508
	str	w1, [sp, 340]
	mov	w1, 510
	csel	w1, w2, w1, eq
	mov	w3, 252
	str	w1, [sp, 336]
	mov	w1, 254
	csel	w1, w3, w1, eq
	mov	w2, 124
	str	w1, [sp, 332]
	mov	w1, 126
	csel	w1, w2, w1, eq
	mov	w3, 60
	str	w1, [sp, 328]
	mov	w1, 62
	csel	w1, w3, w1, eq
	mov	w2, 28
	str	w1, [sp, 324]
	mov	w1, 30
	csel	w1, w2, w1, eq
	mov	w3, 12
	str	w1, [sp, 320]
	mov	w1, 14
	csel	w1, w3, w1, eq
	mov	w2, 4
	str	w1, [sp, 316]
	mov	w1, 6
	csel	w1, w2, w1, eq
	str	w1, [sp, 312]
	mov	w1, 224
	mov	w8, 226
	csel	w8, w1, w8, eq
	mov	w1, 480
	mov	w2, 482
	csel	w22, w1, w2, eq
	mov	w1, 352
	mov	w2, 354
	csel	w23, w1, w2, eq
	mov	w1, 160
	mov	w2, 162
	csel	w24, w1, w2, eq
	mov	w1, 416
	mov	w2, 418
	csel	w26, w1, w2, eq
	mov	w1, 288
	mov	w2, 290
	csel	w30, w1, w2, eq
	mov	w1, 64
	mov	w2, 66
	csel	w18, w1, w2, eq
	mov	w1, 192
	mov	w2, 194
	csel	w19, w1, w2, eq
	mov	w1, 448
	mov	w2, 450
	csel	w20, w1, w2, eq
	mov	w1, 320
	mov	w2, 322
	csel	w21, w1, w2, eq
	mov	w1, 128
	mov	w5, 258
	mov	w2, 130
	csel	w2, w1, w2, eq
	mov	w1, 384
	mov	w3, 386
	csel	w3, w1, w3, eq
	mov	w1, 256
	csel	w1, w1, w5, eq
	ubfx	x5, x27, 2, 1
	str	x5, [sp, 152]
	ubfx	x5, x25, 2, 1
	str	w5, [sp, 308]
	mov	w28, 2
	csel	w28, wzr, w28, eq
	tbnz	x27, 2, .L312
.L2106:
	cbz	w5, .L313
.L2034:
	add	x30, sp, 472
	add	x1, sp, 488
	add	x2, sp, 504
	add	x3, sp, 520
	add	x5, sp, 536
	add	x28, sp, 552
	ldp	w4, w9, [x30, -8]
	str	w4, [sp, 192]
	ldr	w4, [sp, 460]
	str	w4, [sp, 136]
	ldr	w4, [sp, 456]
	str	w4, [sp, 128]
	ldr	w4, [sp, 452]
	ldp	w10, w11, [x30]
	str	w4, [sp, 120]
	ldp	w12, w13, [x1, -8]
	ldp	w14, w15, [x1]
	ldp	w16, w17, [x2, -8]
	ldp	w6, w7, [x2]
	ldp	w8, w22, [x3, -8]
	ldp	w23, w24, [x3]
	ldp	w26, w30, [x5, -8]
	ldp	w18, w19, [x5]
	ldp	w20, w21, [x28, -8]
	ldp	w2, w3, [x28]
	ldr	w1, [sp, 568]
	ldr	w4, [sp, 448]
	ldr	w5, [sp, 432]
	str	w5, [sp, 304]
	ldr	w5, [sp, 428]
	str	w5, [sp, 300]
	ldr	w5, [sp, 424]
	str	w5, [sp, 296]
	ldr	w5, [sp, 420]
	str	w5, [sp, 292]
	ldr	w5, [sp, 416]
	str	w5, [sp, 288]
	ldr	w5, [sp, 160]
	str	w5, [sp, 284]
	ldr	w5, [sp, 412]
	str	w5, [sp, 280]
	ldr	w5, [sp, 408]
	str	w5, [sp, 276]
	ldr	w5, [sp, 404]
	str	w5, [sp, 272]
	ldr	w5, [sp, 400]
	str	w4, [sp, 112]
	ldr	w4, [sp, 444]
	str	w5, [sp, 268]
	ldr	w5, [sp, 396]
	str	w4, [sp, 104]
	ldr	w4, [sp, 440]
	str	w5, [sp, 264]
	ldr	w5, [sp, 392]
	str	w4, [sp, 96]
	str	w5, [sp, 260]
	ldr	w5, [sp, 388]
	ldr	w4, [sp, 436]
	str	w5, [sp, 256]
	ldr	w5, [sp, 384]
	str	w5, [sp, 252]
	ldr	w5, [sp, 380]
	str	w5, [sp, 248]
	ldr	w5, [sp, 376]
	str	w5, [sp, 244]
	ldr	w5, [sp, 372]
	str	w5, [sp, 240]
	ldr	w5, [sp, 368]
	str	w5, [sp, 236]
	ldr	w5, [sp, 364]
	str	w5, [sp, 232]
	ldr	w5, [sp, 360]
	str	w5, [sp, 228]
	ldr	w5, [sp, 356]
	str	w5, [sp, 224]
	ldr	w5, [sp, 352]
	str	w5, [sp, 220]
	ldr	w5, [sp, 348]
	str	w5, [sp, 216]
	ldr	w5, [sp, 344]
	str	w5, [sp, 212]
	ldr	w5, [sp, 340]
	str	w5, [sp, 208]
	ldr	w5, [sp, 336]
	str	w5, [sp, 204]
	ldr	w5, [sp, 332]
	str	w5, [sp, 200]
	ldr	w5, [sp, 328]
	str	w5, [sp, 196]
	ldr	w5, [sp, 324]
	str	w5, [sp, 184]
	ldr	w5, [sp, 320]
	ldr	w28, [sp, 312]
	str	w5, [sp, 176]
	ldr	w5, [sp, 316]
	str	w5, [sp, 168]
.L313:
	ubfx	x5, x27, 3, 1
	str	x5, [sp, 160]
	ubfx	x5, x25, 3, 1
	tbnz	x27, 3, .L314
.L2107:
	cbz	w5, .L315
.L2035:
	mov	w1, w4
	add	x2, sp, 268
	ldp	w4, w9, [sp, 212]
	str	w4, [sp, 192]
	ldr	w4, [sp, 208]
	add	x3, sp, 284
	add	x28, sp, 300
	str	w4, [sp, 136]
	ldr	w4, [sp, 204]
	str	w4, [sp, 128]
	ldr	w4, [sp, 200]
	str	w4, [sp, 120]
	ldr	w4, [sp, 196]
	ldp	w8, w22, [x2, -8]
	ldp	w23, w24, [x2]
	ldp	w26, w30, [x3, -8]
	ldp	w18, w19, [x3]
	ldp	w20, w21, [x28, -8]
	ldp	w2, w3, [x28]
	ldp	w10, w11, [sp, 220]
	ldp	w12, w13, [sp, 228]
	ldp	w14, w15, [sp, 236]
	ldp	w16, w17, [sp, 244]
	ldp	w6, w7, [sp, 252]
	str	w4, [sp, 112]
	ldr	w4, [sp, 184]
	ldr	w28, [sp, 168]
	str	w4, [sp, 104]
	ldr	w4, [sp, 176]
	str	w4, [sp, 96]
.L315:
	ubfx	x4, x27, 4, 1
	str	x4, [sp, 168]
	ubfx	x4, x25, 4, 1
	tbnz	x27, 4, .L316
.L2108:
	cbz	w4, .L317
.L2036:
	ldr	w28, [sp, 96]
	mov	w1, w17
	ldr	w6, [sp, 104]
	mov	w3, w16
	ldr	w7, [sp, 112]
	mov	w2, w15
	ldr	w8, [sp, 120]
	mov	w21, w14
	ldr	w22, [sp, 128]
	mov	w20, w13
	ldr	w23, [sp, 136]
	mov	w19, w12
	ldr	w24, [sp, 192]
	mov	w18, w11
	mov	w30, w10
	mov	w26, w9
.L317:
	ubfx	x10, x27, 5, 1
	ubfx	x9, x25, 5, 1
	tbnz	x27, 5, .L318
.L2109:
	cbz	w9, .L319
.L2037:
	mov	w1, w30
	mov	w3, w26
	mov	w2, w24
	mov	w21, w23
	mov	w20, w22
	mov	w19, w8
	mov	w18, w7
	mov	w28, w6
.L319:
	ubfx	x14, x27, 6, 1
	ubfx	x13, x25, 6, 1
	tbnz	x27, 6, .L320
.L2110:
	cmp	w13, 0
	ubfx	x15, x27, 7, 1
	csel	w1, w1, w21, eq
	csel	w3, w3, w20, eq
	csel	w2, w2, w19, eq
	csel	w28, w28, w18, eq
	ubfx	x12, x25, 7, 1
	tbnz	x27, 7, .L322
.L2111:
	cmp	w12, 0
	ubfx	x16, x27, 8, 1
	csel	w1, w1, w3, eq
	csel	w28, w28, w2, eq
	ubfx	x11, x25, 8, 1
	tbnz	x27, 8, .L324
.L2112:
	cmp	w11, 0
	ubfx	x17, x27, 9, 1
	csel	w28, w28, w1, eq
	ubfx	x8, x25, 9, 1
	tbnz	x27, 9, .L326
.L2113:
	add	w28, w28, w8, lsl 9
	ubfx	x18, x27, 10, 1
	ubfx	x7, x25, 10, 1
	tbnz	x27, 10, .L328
.L2114:
	add	w28, w28, w7, lsl 10
	ubfx	x19, x27, 11, 1
	ubfx	x6, x25, 11, 1
	tbnz	x27, 11, .L330
.L2115:
	add	w28, w28, w6, lsl 11
	ubfx	x20, x27, 12, 1
	ubfx	x3, x25, 12, 1
	tbnz	x27, 12, .L332
.L2116:
	add	w28, w28, w3, lsl 12
	ubfx	x21, x27, 13, 1
	ubfx	x2, x25, 13, 1
	tbnz	x27, 13, .L334
.L2117:
	add	w28, w28, w2, lsl 13
	ubfx	x22, x27, 14, 1
	ubfx	x1, x25, 14, 1
	tbnz	x27, 14, .L336
.L2118:
	add	w28, w28, w1, lsl 14
	asr	w25, w25, 15
	asr	w27, w27, 15
	cmp	w25, 0
	add	w23, w28, 32768
	cbnz	w27, .L338
.L2119:
	csel	w28, w23, w28, ne
	ldr	w23, [sp, 144]
	cbnz	w23, .L340
.L2120:
	mov	w0, 0
	mov	w23, 4
.L278:
	ldr	w24, [sp, 152]
	cbz	w24, .L279
	ldr	w24, [sp, 308]
	cmp	w24, 0
	csel	w0, w0, w23, eq
.L279:
	ldr	w23, [sp, 160]
	add	w5, w0, w5, lsl 3
	cmp	w23, 0
	csel	w0, w5, w0, ne
	ldr	w5, [sp, 168]
	add	w4, w0, w4, lsl 4
	cmp	w5, 0
	csel	w0, w4, w0, ne
	cmp	w10, 0
	add	w9, w0, w9, lsl 5
	csel	w0, w9, w0, ne
	cmp	w14, 0
	add	w13, w0, w13, lsl 6
	csel	w0, w13, w0, ne
	cmp	w15, 0
	add	w12, w0, w12, lsl 7
	csel	w0, w12, w0, ne
	cmp	w16, 0
	add	w11, w0, w11, lsl 8
	csel	w0, w11, w0, ne
	cmp	w17, 0
	add	w8, w0, w8, lsl 9
	csel	w0, w8, w0, ne
	cmp	w18, 0
	add	w7, w0, w7, lsl 10
	csel	w0, w7, w0, ne
	cmp	w19, 0
	add	w6, w0, w6, lsl 11
	csel	w0, w6, w0, ne
	cmp	w20, 0
	add	w3, w0, w3, lsl 12
	csel	w0, w3, w0, ne
	cmp	w21, 0
	add	w2, w0, w2, lsl 13
	csel	w0, w2, w0, ne
	cmp	w22, 0
	add	w1, w0, w1, lsl 14
	csel	w0, w1, w0, ne
	cbz	w27, .L292
	cmp	w25, 0
	add	w1, w0, 32768
	csel	w0, w1, w0, ne
.L292:
	and	w1, w0, 2
	mov	w25, 8
	tbz	x0, 1, .L293
	mov	w25, 12
	mov	w1, 4
.L293:
	tst	x0, 4
	csel	w25, w25, w1, ne
	tst	x0, 8
	add	w1, w25, 16
	csel	w25, w1, w25, ne
	tst	x0, 16
	add	w1, w25, 32
	csel	w25, w1, w25, ne
	tst	x0, 32
	add	w1, w25, 64
	csel	w25, w1, w25, ne
	tst	x0, 64
	add	w1, w25, 128
	csel	w25, w1, w25, ne
	tst	x0, 128
	add	w1, w25, 256
	csel	w25, w1, w25, ne
	tst	x0, 256
	add	w1, w25, 512
	csel	w25, w1, w25, ne
	tst	x0, 512
	add	w1, w25, 1024
	csel	w25, w1, w25, ne
	tst	x0, 1024
	add	w1, w25, 2048
	csel	w25, w1, w25, ne
	tst	x0, 2048
	add	w1, w25, 4096
	csel	w25, w1, w25, ne
	tst	x0, 4096
	add	w1, w25, 8192
	csel	w25, w1, w25, ne
	tbz	x0, 13, .L305
	add	w25, w25, 16384
	tbnz	x0, 14, .L306
	.p2align 3,,7
.L307:
	mov	w27, w28
.L2138:
	ubfx	x0, x27, 1, 1
	str	x0, [sp, 144]
	ubfx	x0, x25, 1, 1
	tbz	x27, 1, .L2105
.L310:
	cmp	w0, 0
	mov	w2, 112
	mov	w1, 114
	csel	w1, w2, w1, ne
	mov	w3, 240
	str	w1, [sp, 112]
	mov	w1, 242
	csel	w1, w3, w1, ne
	mov	w2, 496
	str	w1, [sp, 120]
	mov	w1, 498
	csel	w1, w2, w1, ne
	mov	w3, 368
	str	w1, [sp, 128]
	mov	w1, 370
	csel	w1, w3, w1, ne
	mov	w2, 176
	str	w1, [sp, 136]
	mov	w1, 178
	csel	w1, w2, w1, ne
	str	w1, [sp, 192]
	mov	w1, 434
	mov	w9, 432
	csel	w9, w9, w1, ne
	mov	w1, 306
	mov	w10, 304
	csel	w10, w10, w1, ne
	mov	w1, 82
	mov	w11, 80
	csel	w11, w11, w1, ne
	mov	w1, 210
	mov	w12, 208
	csel	w12, w12, w1, ne
	mov	w1, 466
	mov	w13, 464
	csel	w13, w13, w1, ne
	mov	w1, 338
	mov	w14, 336
	csel	w14, w14, w1, ne
	mov	w1, 146
	mov	w15, 144
	csel	w15, w15, w1, ne
	mov	w1, 402
	mov	w16, 400
	csel	w16, w16, w1, ne
	mov	w1, 274
	mov	w17, 272
	csel	w17, w17, w1, ne
	mov	w1, 34
	mov	w6, 32
	csel	w6, w6, w1, ne
	mov	w1, 98
	mov	w3, 48
	mov	w7, 96
	csel	w7, w7, w1, ne
	mov	w1, 50
	csel	w1, w3, w1, ne
	mov	w2, 16
	str	w1, [sp, 104]
	mov	w1, 18
	csel	w1, w2, w1, ne
	str	w1, [sp, 96]
	mov	w1, 266
	mov	w3, 264
	mov	w2, 392
	csel	w4, w3, w1, ne
	mov	w1, 394
	csel	w1, w2, w1, ne
	mov	w3, 136
	str	w1, [sp, 304]
	mov	w1, 138
	csel	w1, w3, w1, ne
	mov	w2, 328
	str	w1, [sp, 300]
	mov	w1, 330
	csel	w1, w2, w1, ne
	mov	w3, 456
	str	w1, [sp, 296]
	mov	w1, 458
	csel	w1, w3, w1, ne
	mov	w2, 200
	str	w1, [sp, 292]
	mov	w1, 202
	csel	w1, w2, w1, ne
	mov	w3, 72
	str	w1, [sp, 288]
	mov	w1, 74
	csel	w1, w3, w1, ne
	mov	w2, 296
	str	w1, [sp, 284]
	mov	w1, 298
	csel	w1, w2, w1, ne
	mov	w3, 424
	str	w1, [sp, 280]
	mov	w1, 426
	csel	w1, w3, w1, ne
	mov	w2, 168
	str	w1, [sp, 276]
	mov	w1, 170
	csel	w1, w2, w1, ne
	mov	w3, 360
	str	w1, [sp, 272]
	mov	w1, 362
	csel	w1, w3, w1, ne
	mov	w2, 488
	str	w1, [sp, 268]
	mov	w1, 490
	csel	w1, w2, w1, ne
	mov	w3, 232
	str	w1, [sp, 264]
	mov	w1, 234
	csel	w1, w3, w1, ne
	mov	w2, 104
	str	w1, [sp, 260]
	mov	w1, 106
	csel	w1, w2, w1, ne
	mov	w3, 40
	str	w1, [sp, 256]
	mov	w1, 42
	csel	w1, w3, w1, ne
	mov	w2, 280
	str	w1, [sp, 252]
	mov	w1, 282
	csel	w1, w2, w1, ne
	mov	w3, 408
	str	w1, [sp, 248]
	mov	w1, 410
	csel	w1, w3, w1, ne
	mov	w2, 152
	str	w1, [sp, 244]
	mov	w1, 154
	csel	w1, w2, w1, ne
	mov	w3, 344
	str	w1, [sp, 240]
	mov	w1, 346
	csel	w1, w3, w1, ne
	mov	w2, 472
	str	w1, [sp, 236]
	mov	w1, 474
	csel	w1, w2, w1, ne
	mov	w3, 216
	str	w1, [sp, 232]
	mov	w1, 218
	csel	w1, w3, w1, ne
	mov	w2, 88
	str	w1, [sp, 228]
	mov	w1, 90
	csel	w1, w2, w1, ne
	mov	w3, 312
	str	w1, [sp, 224]
	mov	w1, 314
	csel	w1, w3, w1, ne
	mov	w2, 440
	str	w1, [sp, 220]
	mov	w1, 442
	csel	w1, w2, w1, ne
	mov	w3, 184
	str	w1, [sp, 216]
	mov	w1, 186
	csel	w1, w3, w1, ne
	mov	w2, 376
	str	w1, [sp, 212]
	mov	w1, 378
	csel	w1, w2, w1, ne
	mov	w3, 504
	str	w1, [sp, 208]
	mov	w1, 506
	csel	w1, w3, w1, ne
	mov	w2, 248
	str	w1, [sp, 204]
	mov	w1, 250
	csel	w1, w2, w1, ne
	mov	w3, 120
	str	w1, [sp, 200]
	mov	w1, 122
	csel	w1, w3, w1, ne
	mov	w2, 56
	str	w1, [sp, 196]
	mov	w1, 58
	csel	w1, w2, w1, ne
	mov	w3, 24
	str	w1, [sp, 184]
	mov	w1, 26
	csel	w1, w3, w1, ne
	mov	w2, 8
	str	w1, [sp, 176]
	mov	w1, 10
	csel	w1, w2, w1, ne
	mov	w3, 260
	str	w1, [sp, 168]
	mov	w1, 262
	csel	w1, w3, w1, ne
	mov	w2, 388
	str	w1, [sp, 568]
	mov	w1, 390
	csel	w1, w2, w1, ne
	mov	w3, 132
	str	w1, [sp, 556]
	mov	w1, 134
	csel	w1, w3, w1, ne
	mov	w2, 324
	str	w1, [sp, 552]
	mov	w1, 326
	csel	w1, w2, w1, ne
	mov	w3, 452
	str	w1, [sp, 548]
	mov	w1, 454
	csel	w1, w3, w1, ne
	mov	w2, 196
	str	w1, [sp, 544]
	mov	w1, 198
	csel	w1, w2, w1, ne
	mov	w3, 68
	str	w1, [sp, 540]
	mov	w1, 70
	csel	w1, w3, w1, ne
	mov	w2, 292
	str	w1, [sp, 536]
	mov	w1, 294
	csel	w1, w2, w1, ne
	mov	w3, 420
	str	w1, [sp, 532]
	mov	w1, 422
	csel	w1, w3, w1, ne
	mov	w2, 164
	str	w1, [sp, 528]
	mov	w1, 166
	csel	w1, w2, w1, ne
	mov	w3, 356
	str	w1, [sp, 524]
	mov	w1, 358
	csel	w1, w3, w1, ne
	mov	w2, 484
	str	w1, [sp, 520]
	mov	w1, 486
	csel	w1, w2, w1, ne
	mov	w3, 228
	str	w1, [sp, 516]
	mov	w1, 230
	csel	w1, w3, w1, ne
	mov	w2, 100
	str	w1, [sp, 512]
	mov	w1, 102
	csel	w1, w2, w1, ne
	mov	w3, 36
	str	w1, [sp, 508]
	mov	w1, 38
	csel	w1, w3, w1, ne
	mov	w2, 276
	str	w1, [sp, 504]
	mov	w1, 278
	csel	w1, w2, w1, ne
	mov	w3, 404
	str	w1, [sp, 500]
	mov	w1, 406
	csel	w1, w3, w1, ne
	mov	w2, 148
	str	w1, [sp, 496]
	mov	w1, 150
	csel	w1, w2, w1, ne
	mov	w3, 340
	str	w1, [sp, 492]
	mov	w1, 342
	csel	w1, w3, w1, ne
	mov	w2, 468
	str	w1, [sp, 488]
	mov	w1, 470
	csel	w1, w2, w1, ne
	mov	w3, 212
	str	w1, [sp, 484]
	mov	w1, 214
	csel	w1, w3, w1, ne
	mov	w2, 84
	str	w1, [sp, 480]
	mov	w1, 86
	csel	w1, w2, w1, ne
	mov	w3, 308
	str	w1, [sp, 476]
	mov	w1, 310
	csel	w1, w3, w1, ne
	mov	w2, 436
	str	w1, [sp, 472]
	mov	w1, 438
	csel	w1, w2, w1, ne
	mov	w3, 180
	str	w1, [sp, 468]
	mov	w1, 182
	csel	w1, w3, w1, ne
	mov	w2, 372
	str	w1, [sp, 464]
	mov	w1, 374
	csel	w1, w2, w1, ne
	mov	w3, 500
	str	w1, [sp, 460]
	mov	w1, 502
	csel	w1, w3, w1, ne
	mov	w2, 244
	str	w1, [sp, 456]
	mov	w1, 246
	csel	w1, w2, w1, ne
	mov	w3, 116
	str	w1, [sp, 452]
	mov	w1, 118
	csel	w1, w3, w1, ne
	mov	w2, 52
	str	w1, [sp, 448]
	mov	w1, 54
	csel	w1, w2, w1, ne
	mov	w3, 20
	str	w1, [sp, 444]
	mov	w1, 22
	csel	w1, w3, w1, ne
	mov	w2, 268
	str	w1, [sp, 440]
	mov	w1, 270
	csel	w1, w2, w1, ne
	mov	w3, 396
	str	w1, [sp, 436]
	mov	w1, 398
	csel	w1, w3, w1, ne
	mov	w2, 140
	str	w1, [sp, 432]
	mov	w1, 142
	csel	w1, w2, w1, ne
	mov	w3, 332
	str	w1, [sp, 428]
	mov	w1, 334
	csel	w1, w3, w1, ne
	mov	w2, 460
	str	w1, [sp, 424]
	mov	w1, 462
	csel	w1, w2, w1, ne
	mov	w3, 204
	str	w1, [sp, 420]
	mov	w1, 206
	csel	w1, w3, w1, ne
	mov	w2, 76
	str	w1, [sp, 416]
	mov	w1, 78
	csel	w1, w2, w1, ne
	mov	w3, 300
	str	w1, [sp, 160]
	mov	w1, 302
	csel	w1, w3, w1, ne
	mov	w2, 428
	str	w1, [sp, 412]
	mov	w1, 430
	csel	w1, w2, w1, ne
	mov	w3, 172
	str	w1, [sp, 408]
	mov	w1, 174
	csel	w1, w3, w1, ne
	mov	w2, 364
	str	w1, [sp, 404]
	mov	w1, 366
	csel	w1, w2, w1, ne
	mov	w3, 492
	str	w1, [sp, 400]
	mov	w1, 494
	csel	w1, w3, w1, ne
	mov	w2, 236
	str	w1, [sp, 396]
	mov	w1, 238
	csel	w1, w2, w1, ne
	mov	w3, 108
	str	w1, [sp, 392]
	mov	w1, 110
	csel	w1, w3, w1, ne
	mov	w2, 44
	str	w1, [sp, 388]
	mov	w1, 46
	csel	w1, w2, w1, ne
	mov	w3, 284
	str	w1, [sp, 384]
	mov	w1, 286
	csel	w1, w3, w1, ne
	mov	w2, 412
	str	w1, [sp, 380]
	mov	w1, 414
	csel	w1, w2, w1, ne
	mov	w3, 156
	str	w1, [sp, 376]
	mov	w1, 158
	csel	w1, w3, w1, ne
	mov	w2, 348
	str	w1, [sp, 372]
	mov	w1, 350
	csel	w1, w2, w1, ne
	mov	w3, 476
	str	w1, [sp, 368]
	mov	w1, 478
	csel	w1, w3, w1, ne
	mov	w2, 220
	str	w1, [sp, 364]
	mov	w1, 222
	csel	w1, w2, w1, ne
	mov	w3, 92
	str	w1, [sp, 360]
	mov	w1, 94
	csel	w1, w3, w1, ne
	mov	w2, 316
	str	w1, [sp, 356]
	mov	w1, 318
	csel	w1, w2, w1, ne
	mov	w3, 444
	str	w1, [sp, 352]
	mov	w1, 446
	csel	w1, w3, w1, ne
	mov	w2, 188
	str	w1, [sp, 348]
	mov	w1, 190
	csel	w1, w2, w1, ne
	mov	w3, 380
	str	w1, [sp, 344]
	mov	w1, 382
	csel	w1, w3, w1, ne
	mov	w2, 508
	str	w1, [sp, 340]
	mov	w1, 510
	csel	w1, w2, w1, ne
	mov	w3, 252
	str	w1, [sp, 336]
	mov	w1, 254
	csel	w1, w3, w1, ne
	mov	w2, 124
	str	w1, [sp, 332]
	mov	w1, 126
	csel	w1, w2, w1, ne
	mov	w3, 60
	str	w1, [sp, 328]
	mov	w1, 62
	csel	w1, w3, w1, ne
	mov	w2, 28
	str	w1, [sp, 324]
	mov	w1, 30
	csel	w1, w2, w1, ne
	mov	w3, 12
	str	w1, [sp, 320]
	mov	w1, 14
	csel	w1, w3, w1, ne
	mov	w2, 4
	str	w1, [sp, 316]
	mov	w1, 6
	csel	w1, w2, w1, ne
	str	w1, [sp, 312]
	mov	w1, 224
	mov	w8, 226
	csel	w8, w1, w8, ne
	mov	w1, 480
	mov	w2, 482
	csel	w22, w1, w2, ne
	mov	w1, 352
	mov	w2, 354
	csel	w23, w1, w2, ne
	mov	w1, 160
	mov	w2, 162
	csel	w24, w1, w2, ne
	mov	w1, 416
	mov	w2, 418
	csel	w26, w1, w2, ne
	mov	w1, 288
	mov	w2, 290
	csel	w30, w1, w2, ne
	mov	w1, 64
	mov	w2, 66
	csel	w18, w1, w2, ne
	mov	w1, 192
	mov	w2, 194
	csel	w19, w1, w2, ne
	mov	w1, 448
	mov	w2, 450
	csel	w20, w1, w2, ne
	mov	w1, 320
	mov	w2, 322
	csel	w21, w1, w2, ne
	mov	w1, 128
	mov	w5, 258
	mov	w2, 130
	csel	w2, w1, w2, ne
	mov	w1, 384
	mov	w3, 386
	csel	w3, w1, w3, ne
	mov	w1, 256
	csel	w1, w1, w5, ne
	ubfx	x5, x27, 2, 1
	str	x5, [sp, 152]
	ubfx	x5, x25, 2, 1
	str	w5, [sp, 308]
	mov	w28, 2
	csel	w28, wzr, w28, ne
	tbz	x27, 2, .L2106
.L312:
	ldr	w5, [sp, 308]
	cbz	w5, .L2034
	ubfx	x5, x27, 3, 1
	str	x5, [sp, 160]
	ubfx	x5, x25, 3, 1
	tbz	x27, 3, .L2107
.L314:
	cbz	w5, .L2035
	ubfx	x4, x27, 4, 1
	str	x4, [sp, 168]
	ubfx	x4, x25, 4, 1
	tbz	x27, 4, .L2108
.L316:
	cbz	w4, .L2036
	ubfx	x10, x27, 5, 1
	ubfx	x9, x25, 5, 1
	tbz	x27, 5, .L2109
.L318:
	cbz	w9, .L2037
	ubfx	x14, x27, 6, 1
	ubfx	x13, x25, 6, 1
	tbz	x27, 6, .L2110
.L320:
	cmp	w13, 0
	ubfx	x15, x27, 7, 1
	csel	w1, w1, w21, ne
	csel	w3, w3, w20, ne
	csel	w2, w2, w19, ne
	csel	w28, w28, w18, ne
	ubfx	x12, x25, 7, 1
	tbz	x27, 7, .L2111
.L322:
	cmp	w12, 0
	ubfx	x16, x27, 8, 1
	csel	w1, w1, w3, ne
	csel	w28, w28, w2, ne
	ubfx	x11, x25, 8, 1
	tbz	x27, 8, .L2112
.L324:
	cmp	w11, 0
	ubfx	x17, x27, 9, 1
	csel	w28, w28, w1, ne
	ubfx	x8, x25, 9, 1
	tbz	x27, 9, .L2113
.L326:
	cmp	w8, 0
	add	w1, w28, 512
	csel	w28, w1, w28, eq
	ubfx	x18, x27, 10, 1
	ubfx	x7, x25, 10, 1
	tbz	x27, 10, .L2114
.L328:
	cmp	w7, 0
	add	w1, w28, 1024
	csel	w28, w1, w28, eq
	ubfx	x19, x27, 11, 1
	ubfx	x6, x25, 11, 1
	tbz	x27, 11, .L2115
.L330:
	cmp	w6, 0
	add	w1, w28, 2048
	csel	w28, w1, w28, eq
	ubfx	x20, x27, 12, 1
	ubfx	x3, x25, 12, 1
	tbz	x27, 12, .L2116
.L332:
	cmp	w3, 0
	add	w1, w28, 4096
	csel	w28, w1, w28, eq
	ubfx	x21, x27, 13, 1
	ubfx	x2, x25, 13, 1
	tbz	x27, 13, .L2117
.L334:
	cmp	w2, 0
	add	w1, w28, 8192
	csel	w28, w1, w28, eq
	ubfx	x22, x27, 14, 1
	ubfx	x1, x25, 14, 1
	tbz	x27, 14, .L2118
.L336:
	cmp	w1, 0
	add	w23, w28, 16384
	csel	w28, w23, w28, eq
	asr	w25, w25, 15
	asr	w27, w27, 15
	cmp	w25, 0
	add	w23, w28, 32768
	cbz	w27, .L2119
.L338:
	csel	w28, w23, w28, eq
	ldr	w23, [sp, 144]
	cbz	w23, .L2120
.L340:
	cmp	w0, 0
	mov	w23, 6
	mov	w24, 4
	lsl	w0, w0, 1
	csel	w23, w23, w24, ne
	b	.L278
.L405:
	ldr	w0, [sp, 560]
	add	w0, w0, w0, lsr 31
	asr	w0, w0, 1
	str	w0, [sp, 560]
	cbnz	w0, .L407
.L277:
	ldr	w0, [sp, 576]
	asr	w0, w0, 1
	str	w0, [sp, 576]
	cbnz	w0, .L414
.L410:
	ldr	w28, [sp, 600]
	mov	w0, w28
	bl	putint
	ldr	w0, [sp, 584]
	add	w0, w0, 1
	mov	w19, w0
	mov	w0, 10
	str	w19, [sp, 584]
	bl	putch
	cmp	w19, 16
	bne	.L136
	str	xzr, [sp, 584]
.L413:
	ldr	x0, [sp, 584]
	mov	w28, 2
	str	w28, [sp, 152]
	mov	w30, 1
	str	w0, [sp, 592]
	cbz	x0, .L691
	mov	w0, w28
	mov	w28, w30
	mov	w30, w0
.L690:
	ldr	x0, [sp, 592]
	tbz	x0, 0, .L687
	str	w30, [sp, 128]
	mov	w17, 0
	cbz	w30, .L2121
	mov	w18, w17
	mov	w17, w28
	str	w30, [sp, 136]
.L688:
	ldr	x0, [sp, 128]
	tbnz	x0, 0, .L2122
.L551:
	cbz	w17, .L481
.L447:
	mov	w16, w17
	ands	w27, w17, 1
	mov	w30, w17
	mvn	w17, w16
	str	w18, [sp, 192]
	and	w17, w17, 1
	and	w0, w16, 1
	ubfx	x26, x30, 1, 1
	csel	w17, w17, w0, ne
	ubfx	x14, x16, 1, 1
	tbnz	x30, 1, .L517
.L2123:
	add	w17, w17, w14, lsl 1
	ubfx	x25, x30, 2, 1
	ubfx	x13, x16, 2, 1
	tbnz	x30, 2, .L519
.L2124:
	add	w17, w17, w13, lsl 2
	ubfx	x24, x30, 3, 1
	ubfx	x12, x16, 3, 1
	tbnz	x30, 3, .L521
.L2125:
	add	w17, w17, w12, lsl 3
	ubfx	x23, x30, 4, 1
	ubfx	x11, x16, 4, 1
	tbnz	x30, 4, .L523
.L2126:
	add	w17, w17, w11, lsl 4
	ubfx	x22, x30, 5, 1
	ubfx	x10, x16, 5, 1
	tbnz	x30, 5, .L525
.L2127:
	add	w17, w17, w10, lsl 5
	ubfx	x21, x30, 6, 1
	ubfx	x9, x16, 6, 1
	tbnz	x30, 6, .L527
.L2128:
	add	w17, w17, w9, lsl 6
	ubfx	x20, x30, 7, 1
	ubfx	x8, x16, 7, 1
	tbnz	x30, 7, .L529
.L2129:
	add	w17, w17, w8, lsl 7
	ubfx	x19, x30, 8, 1
	ubfx	x7, x16, 8, 1
	tbnz	x30, 8, .L531
.L2130:
	add	w17, w17, w7, lsl 8
	ubfx	x18, x30, 9, 1
	ubfx	x6, x16, 9, 1
	tbnz	x30, 9, .L533
.L2131:
	add	w17, w17, w6, lsl 9
	ubfx	x15, x30, 10, 1
	ubfx	x5, x16, 10, 1
	tbnz	x30, 10, .L535
.L2132:
	ubfx	x1, x30, 11, 1
	str	x1, [sp, 96]
	add	w17, w17, w5, lsl 10
	ubfx	x4, x16, 11, 1
	tbnz	x30, 11, .L537
.L2133:
	ubfx	x1, x30, 12, 1
	str	x1, [sp, 104]
	add	w17, w17, w4, lsl 11
	ubfx	x3, x16, 12, 1
	tbnz	x30, 12, .L539
.L2134:
	ubfx	x1, x30, 13, 1
	str	x1, [sp, 112]
	add	w17, w17, w3, lsl 12
	ubfx	x2, x16, 13, 1
	tbnz	x30, 13, .L541
.L2135:
	ubfx	x1, x30, 14, 1
	str	x1, [sp, 120]
	add	w17, w17, w2, lsl 13
	ubfx	x1, x16, 14, 1
	tbnz	x30, 14, .L543
.L2136:
	add	w17, w17, w1, lsl 14
	asr	w16, w16, 15
	asr	w30, w30, 15
	cmp	w16, 0
	add	w28, w17, 32768
	cbnz	w30, .L545
.L2137:
	csel	w17, w28, w17, ne
.L546:
	cmp	w27, 0
	csel	w0, w0, wzr, ne
	cmp	w26, 0
	add	w14, w0, w14, lsl 1
	csel	w0, w14, w0, ne
	cmp	w25, 0
	add	w13, w0, w13, lsl 2
	csel	w0, w13, w0, ne
	cmp	w24, 0
	add	w12, w0, w12, lsl 3
	csel	w0, w12, w0, ne
	cmp	w23, 0
	add	w11, w0, w11, lsl 4
	csel	w0, w11, w0, ne
	cmp	w22, 0
	add	w10, w0, w10, lsl 5
	csel	w0, w10, w0, ne
	cmp	w21, 0
	add	w9, w0, w9, lsl 6
	csel	w0, w9, w0, ne
	cmp	w20, 0
	add	w8, w0, w8, lsl 7
	csel	w0, w8, w0, ne
	cmp	w19, 0
	add	w7, w0, w7, lsl 8
	csel	w0, w7, w0, ne
	cmp	w18, 0
	add	w6, w0, w6, lsl 9
	csel	w0, w6, w0, ne
	cmp	w15, 0
	add	w5, w0, w5, lsl 10
	csel	w0, w5, w0, ne
	ldr	w5, [sp, 96]
	add	w4, w0, w4, lsl 11
	cmp	w5, 0
	csel	w0, w4, w0, ne
	ldr	w4, [sp, 104]
	add	w3, w0, w3, lsl 12
	cmp	w4, 0
	csel	w0, w3, w0, ne
	ldr	w3, [sp, 112]
	add	w2, w0, w2, lsl 13
	cmp	w3, 0
	csel	w0, w2, w0, ne
	ldr	w2, [sp, 120]
	add	w1, w0, w1, lsl 14
	cmp	w2, 0
	csel	w0, w1, w0, ne
	cbz	w30, .L496
	cmp	w16, 0
	add	w1, w0, 32768
	csel	w0, w1, w0, ne
.L496:
	ands	w2, w0, 1
	mov	w3, 6
	ldr	w2, [sp, 152]
	mov	w4, 4
	csel	w16, w3, w4, ne
	and	w1, w0, 16384
	csel	w2, w2, wzr, ne
	tst	x0, 2
	csel	w16, w16, w2, ne
	tst	x0, 4
	add	w2, w16, 8
	csel	w16, w2, w16, ne
	tst	x0, 8
	add	w2, w16, 16
	csel	w16, w2, w16, ne
	tst	x0, 16
	add	w2, w16, 32
	csel	w16, w2, w16, ne
	tst	x0, 32
	add	w2, w16, 64
	csel	w16, w2, w16, ne
	tst	x0, 64
	add	w2, w16, 128
	csel	w16, w2, w16, ne
	tst	x0, 128
	add	w2, w16, 256
	csel	w16, w2, w16, ne
	tst	x0, 256
	add	w2, w16, 512
	csel	w16, w2, w16, ne
	tst	x0, 512
	add	w2, w16, 1024
	csel	w16, w2, w16, ne
	tst	x0, 1024
	add	w2, w16, 2048
	csel	w16, w2, w16, ne
	tst	x0, 2048
	add	w2, w16, 4096
	csel	w16, w2, w16, ne
	tst	x0, 4096
	add	w2, w16, 8192
	csel	w16, w2, w16, ne
	tbz	x0, 13, .L510
	add	w16, w16, 16384
	cbz	w1, .L512
.L511:
	add	w16, w16, 32768
.L512:
	ands	w27, w17, 1
	mov	w30, w17
	mvn	w17, w16
	and	w0, w16, 1
	and	w17, w17, 1
	ubfx	x26, x30, 1, 1
	csel	w17, w17, w0, ne
	ubfx	x14, x16, 1, 1
	tbz	x30, 1, .L2123
.L517:
	cmp	w14, 0
	add	w1, w17, 2
	csel	w17, w1, w17, eq
	ubfx	x25, x30, 2, 1
	ubfx	x13, x16, 2, 1
	tbz	x30, 2, .L2124
.L519:
	cmp	w13, 0
	add	w1, w17, 4
	csel	w17, w1, w17, eq
	ubfx	x24, x30, 3, 1
	ubfx	x12, x16, 3, 1
	tbz	x30, 3, .L2125
.L521:
	cmp	w12, 0
	add	w1, w17, 8
	csel	w17, w1, w17, eq
	ubfx	x23, x30, 4, 1
	ubfx	x11, x16, 4, 1
	tbz	x30, 4, .L2126
.L523:
	cmp	w11, 0
	add	w1, w17, 16
	csel	w17, w1, w17, eq
	ubfx	x22, x30, 5, 1
	ubfx	x10, x16, 5, 1
	tbz	x30, 5, .L2127
.L525:
	cmp	w10, 0
	add	w1, w17, 32
	csel	w17, w1, w17, eq
	ubfx	x21, x30, 6, 1
	ubfx	x9, x16, 6, 1
	tbz	x30, 6, .L2128
.L527:
	cmp	w9, 0
	add	w1, w17, 64
	csel	w17, w1, w17, eq
	ubfx	x20, x30, 7, 1
	ubfx	x8, x16, 7, 1
	tbz	x30, 7, .L2129
.L529:
	cmp	w8, 0
	add	w1, w17, 128
	csel	w17, w1, w17, eq
	ubfx	x19, x30, 8, 1
	ubfx	x7, x16, 8, 1
	tbz	x30, 8, .L2130
.L531:
	cmp	w7, 0
	add	w1, w17, 256
	csel	w17, w1, w17, eq
	ubfx	x18, x30, 9, 1
	ubfx	x6, x16, 9, 1
	tbz	x30, 9, .L2131
.L533:
	cmp	w6, 0
	add	w1, w17, 512
	csel	w17, w1, w17, eq
	ubfx	x15, x30, 10, 1
	ubfx	x5, x16, 10, 1
	tbz	x30, 10, .L2132
.L535:
	add	w1, w17, 1024
	cmp	w5, 0
	csel	w17, w1, w17, eq
	ubfx	x1, x30, 11, 1
	str	x1, [sp, 96]
	ubfx	x4, x16, 11, 1
	tbz	x30, 11, .L2133
.L537:
	add	w1, w17, 2048
	cmp	w4, 0
	csel	w17, w1, w17, eq
	ubfx	x1, x30, 12, 1
	str	x1, [sp, 104]
	ubfx	x3, x16, 12, 1
	tbz	x30, 12, .L2134
.L539:
	add	w1, w17, 4096
	cmp	w3, 0
	csel	w17, w1, w17, eq
	ubfx	x1, x30, 13, 1
	str	x1, [sp, 112]
	ubfx	x2, x16, 13, 1
	tbz	x30, 13, .L2135
.L541:
	add	w1, w17, 8192
	cmp	w2, 0
	csel	w17, w1, w17, eq
	ubfx	x1, x30, 14, 1
	str	x1, [sp, 120]
	ubfx	x1, x16, 14, 1
	tbz	x30, 14, .L2136
.L543:
	cmp	w1, 0
	add	w28, w17, 16384
	csel	w17, w28, w17, eq
	asr	w16, w16, 15
	asr	w30, w30, 15
	cmp	w16, 0
	add	w28, w17, 32768
	cbz	w30, .L2137
.L545:
	csel	w17, w28, w17, eq
	b	.L546
.L306:
	add	w25, w25, 32768
	mov	w27, w28
	b	.L2138
.L305:
	tbnz	x0, 14, .L306
	cbnz	w25, .L307
	ldr	w30, [sp, 592]
	str	w28, [sp, 568]
	b	.L309
.L2069:
	ldr	w0, [sp, 568]
	mov	w18, 0
	str	w0, [sp, 136]
	cbz	w0, .L2017
	ldr	w17, [sp, 600]
	mov	w30, w18
.L412:
	ldr	w0, [sp, 136]
	asr	w1, w0, 1
	str	w1, [sp, 192]
	tbnz	x0, 0, .L2139
.L275:
	cbz	w17, .L205
.L171:
	mov	w18, w17
	mov	w16, w17
	str	w30, [sp, 144]
	.p2align 3,,7
.L238:
	ands	w30, w17, 1
	add	w1, w16, w16, lsr 31
	mvn	w17, w18
	add	w15, w18, w18, lsr 31
	and	w17, w17, 1
	and	w0, w18, 1
	csel	w17, w17, w0, ne
	ubfx	x28, x1, 1, 1
	ubfx	x15, x15, 1, 1
	tbnz	x1, 1, .L241
	add	w17, w17, w15, lsl 1
.L242:
	cmp	w16, 0
	add	w1, w16, 3
	csel	w1, w1, w16, lt
	add	w13, w18, 3
	cmp	w18, 0
	csel	w13, w13, w18, lt
	ubfx	x27, x1, 2, 1
	ubfx	x13, x13, 2, 1
	tbnz	x1, 2, .L243
	add	w17, w17, w13, lsl 2
.L244:
	cmp	w16, 0
	add	w1, w16, 7
	csel	w1, w1, w16, lt
	add	w12, w18, 7
	cmp	w18, 0
	csel	w12, w12, w18, lt
	ubfx	x26, x1, 3, 1
	ubfx	x12, x12, 3, 1
	tbnz	x1, 3, .L245
	add	w17, w17, w12, lsl 3
.L246:
	cmp	w16, 0
	add	w1, w16, 15
	csel	w1, w1, w16, lt
	add	w11, w18, 15
	cmp	w18, 0
	csel	w11, w11, w18, lt
	ubfx	x25, x1, 4, 1
	ubfx	x11, x11, 4, 1
	tbnz	x1, 4, .L247
	add	w17, w17, w11, lsl 4
.L248:
	cmp	w16, 0
	add	w1, w16, 31
	csel	w1, w1, w16, lt
	add	w10, w18, 31
	cmp	w18, 0
	csel	w10, w10, w18, lt
	ubfx	x24, x1, 5, 1
	ubfx	x10, x10, 5, 1
	tbnz	x1, 5, .L249
	add	w17, w17, w10, lsl 5
.L250:
	cmp	w16, 0
	add	w1, w16, 63
	csel	w1, w1, w16, lt
	add	w9, w18, 63
	cmp	w18, 0
	csel	w9, w9, w18, lt
	ubfx	x23, x1, 6, 1
	ubfx	x9, x9, 6, 1
	tbnz	x1, 6, .L251
	add	w17, w17, w9, lsl 6
.L252:
	cmp	w16, 0
	add	w1, w16, 127
	csel	w1, w1, w16, lt
	add	w8, w18, 127
	cmp	w18, 0
	csel	w8, w8, w18, lt
	ubfx	x22, x1, 7, 1
	ubfx	x8, x8, 7, 1
	tbnz	x1, 7, .L253
	add	w17, w17, w8, lsl 7
.L254:
	cmp	w16, 0
	add	w1, w16, 255
	csel	w1, w1, w16, lt
	add	w7, w18, 255
	cmp	w18, 0
	csel	w7, w7, w18, lt
	ubfx	x21, x1, 8, 1
	ubfx	x7, x7, 8, 1
	tbnz	x1, 8, .L255
	add	w17, w17, w7, lsl 8
.L256:
	cmp	w16, 0
	add	w1, w16, 511
	csel	w1, w1, w16, lt
	add	w6, w18, 511
	cmp	w18, 0
	csel	w6, w6, w18, lt
	ubfx	x20, x1, 9, 1
	ubfx	x6, x6, 9, 1
	tbnz	x1, 9, .L257
	add	w17, w17, w6, lsl 9
.L258:
	cmp	w16, 0
	add	w1, w16, 1023
	csel	w1, w1, w16, lt
	add	w5, w18, 1023
	cmp	w18, 0
	csel	w5, w5, w18, lt
	ubfx	x19, x1, 10, 1
	ubfx	x5, x5, 10, 1
	tbnz	x1, 10, .L259
	add	w17, w17, w5, lsl 10
.L260:
	cmp	w16, 0
	add	w1, w16, 2047
	csel	w1, w1, w16, lt
	add	w4, w18, 2047
	cmp	w18, 0
	csel	w4, w4, w18, lt
	ubfx	x2, x1, 11, 1
	str	x2, [sp, 96]
	ubfx	x4, x4, 11, 1
	tbnz	x1, 11, .L261
	add	w17, w17, w4, lsl 11
.L262:
	cmp	w16, 0
	add	w1, w16, 4095
	csel	w1, w1, w16, lt
	add	w3, w18, 4095
	cmp	w18, 0
	csel	w3, w3, w18, lt
	ubfx	x2, x1, 12, 1
	str	x2, [sp, 104]
	ubfx	x3, x3, 12, 1
	tbnz	x1, 12, .L263
	add	w17, w17, w3, lsl 12
.L264:
	cmp	w16, 0
	mov	w2, 8191
	add	w1, w16, w2
	mov	w14, 8191
	csel	w1, w1, w16, lt
	add	w2, w18, w14
	cmp	w18, 0
	csel	w2, w2, w18, lt
	ubfx	x14, x1, 13, 1
	str	x14, [sp, 112]
	ubfx	x2, x2, 13, 1
	tbnz	x1, 13, .L265
	add	w17, w17, w2, lsl 13
.L266:
	cmp	w16, 0
	mov	w1, 16383
	add	w14, w16, w1
	mov	w1, 16383
	csel	w14, w14, w16, lt
	add	w1, w18, w1
	cmp	w18, 0
	csel	w1, w1, w18, lt
	str	w1, [sp, 128]
	ubfx	x1, x14, 14, 1
	str	x1, [sp, 120]
	ldr	x1, [sp, 128]
	ubfx	x1, x1, 14, 1
	tbnz	x14, 14, .L267
	add	w17, w17, w1, lsl 14
.L268:
	cmp	w16, 0
	mov	w14, 32767
	add	w14, w16, w14
	csel	w16, w14, w16, lt
	cmp	w18, 0
	mov	w14, 32767
	add	w14, w18, w14
	csel	w14, w14, w18, lt
	ubfx	x18, x16, 15, 1
	ubfx	x14, x14, 15, 1
	tbnz	x16, 15, .L269
	add	w17, w17, w14, lsl 15
.L270:
	cmp	w30, 0
	csel	w0, w0, wzr, ne
	cmp	w28, 0
	add	w15, w0, w15, lsl 1
	csel	w0, w15, w0, ne
	cmp	w27, 0
	add	w13, w0, w13, lsl 2
	csel	w0, w13, w0, ne
	cmp	w26, 0
	add	w12, w0, w12, lsl 3
	csel	w0, w12, w0, ne
	cmp	w25, 0
	add	w11, w0, w11, lsl 4
	csel	w0, w11, w0, ne
	cmp	w24, 0
	add	w10, w0, w10, lsl 5
	csel	w0, w10, w0, ne
	cmp	w23, 0
	add	w9, w0, w9, lsl 6
	csel	w0, w9, w0, ne
	cmp	w22, 0
	add	w8, w0, w8, lsl 7
	csel	w0, w8, w0, ne
	cmp	w21, 0
	add	w7, w0, w7, lsl 8
	csel	w0, w7, w0, ne
	cmp	w20, 0
	add	w6, w0, w6, lsl 9
	csel	w0, w6, w0, ne
	cmp	w19, 0
	add	w5, w0, w5, lsl 10
	csel	w0, w5, w0, ne
	ldr	w5, [sp, 96]
	add	w4, w0, w4, lsl 11
	cmp	w5, 0
	csel	w0, w4, w0, ne
	ldr	w4, [sp, 104]
	add	w3, w0, w3, lsl 12
	cmp	w4, 0
	mov	w4, 4
	csel	w0, w3, w0, ne
	ldr	w3, [sp, 112]
	add	w2, w0, w2, lsl 13
	cmp	w3, 0
	mov	w3, 6
	csel	w0, w2, w0, ne
	ldr	w2, [sp, 120]
	add	w1, w0, w1, lsl 14
	cmp	w2, 0
	csel	w0, w1, w0, ne
	cmp	w18, 0
	add	w14, w0, w14, lsl 15
	csel	w0, w14, w0, ne
	ands	w2, w0, 1
	and	w1, w0, 16384
	csel	w18, w3, w4, ne
	mov	w2, 2
	csel	w2, w2, wzr, ne
	tst	x0, 2
	csel	w18, w18, w2, ne
	tst	x0, 4
	add	w2, w18, 8
	csel	w18, w2, w18, ne
	tst	x0, 8
	add	w2, w18, 16
	csel	w18, w2, w18, ne
	tst	x0, 16
	add	w2, w18, 32
	csel	w18, w2, w18, ne
	tst	x0, 32
	add	w2, w18, 64
	csel	w18, w2, w18, ne
	tst	x0, 64
	add	w2, w18, 128
	csel	w18, w2, w18, ne
	tst	x0, 128
	add	w2, w18, 256
	csel	w18, w2, w18, ne
	tst	x0, 256
	add	w2, w18, 512
	csel	w18, w2, w18, ne
	tst	x0, 512
	add	w2, w18, 1024
	csel	w18, w2, w18, ne
	tst	x0, 1024
	add	w2, w18, 2048
	csel	w18, w2, w18, ne
	tst	x0, 2048
	add	w2, w18, 4096
	csel	w18, w2, w18, ne
	tst	x0, 4096
	add	w2, w18, 8192
	csel	w18, w2, w18, ne
	tbz	x0, 13, .L234
	add	w18, w18, 16384
	cbnz	w1, .L235
	.p2align 3,,7
.L236:
	mov	w16, w17
	b	.L238
.L235:
	add	w18, w18, 32768
	mov	w16, w17
	b	.L238
.L234:
	cbnz	w1, .L235
	cbnz	w18, .L236
	ldr	w30, [sp, 144]
.L205:
	ldr	w0, [sp, 136]
	mov	w1, 32767
	cmp	w0, w1
	ldr	w0, [sp, 192]
	ble	.L272
	add	w0, w0, 32768
	str	w0, [sp, 136]
	ldr	w0, [sp, 136]
	asr	w1, w0, 1
	str	w1, [sp, 192]
	tbz	x0, 0, .L275
.L2139:
	mov	w16, w17
	cbz	w17, .L205
	str	w17, [sp, 128]
.L276:
	ands	w28, w30, 1
	mvn	w18, w16
	add	w15, w16, w16, lsr 31
	and	w18, w18, 1
	and	w0, w16, 1
	ubfx	x27, x30, 1, 1
	csel	w18, w18, w0, ne
	ubfx	x15, x15, 1, 1
	tbnz	x30, 1, .L174
	add	w18, w18, w15, lsl 1
.L175:
	cmp	w16, 0
	add	w14, w16, 3
	csel	w14, w14, w16, lt
	ubfx	x26, x30, 2, 1
	ubfx	x14, x14, 2, 1
	tbnz	x30, 2, .L176
	add	w18, w18, w14, lsl 2
.L177:
	cmp	w16, 0
	add	w13, w16, 7
	csel	w13, w13, w16, lt
	ubfx	x25, x30, 3, 1
	ubfx	x13, x13, 3, 1
	tbnz	x30, 3, .L178
	add	w18, w18, w13, lsl 3
.L179:
	cmp	w16, 0
	add	w12, w16, 15
	csel	w12, w12, w16, lt
	ubfx	x24, x30, 4, 1
	ubfx	x12, x12, 4, 1
	tbnz	x30, 4, .L180
	add	w18, w18, w12, lsl 4
.L181:
	cmp	w16, 0
	add	w11, w16, 31
	csel	w11, w11, w16, lt
	ubfx	x23, x30, 5, 1
	ubfx	x11, x11, 5, 1
	tbnz	x30, 5, .L182
	add	w18, w18, w11, lsl 5
.L183:
	cmp	w16, 0
	add	w10, w16, 63
	csel	w10, w10, w16, lt
	ubfx	x22, x30, 6, 1
	ubfx	x10, x10, 6, 1
	tbnz	x30, 6, .L184
	add	w18, w18, w10, lsl 6
.L185:
	cmp	w16, 0
	add	w9, w16, 127
	csel	w9, w9, w16, lt
	ubfx	x21, x30, 7, 1
	ubfx	x9, x9, 7, 1
	tbnz	x30, 7, .L186
	add	w18, w18, w9, lsl 7
.L187:
	cmp	w16, 0
	add	w8, w16, 255
	csel	w8, w8, w16, lt
	ubfx	x20, x30, 8, 1
	ubfx	x8, x8, 8, 1
	tbnz	x30, 8, .L188
	add	w18, w18, w8, lsl 8
.L189:
	cmp	w16, 0
	add	w7, w16, 511
	csel	w7, w7, w16, lt
	ubfx	x19, x30, 9, 1
	ubfx	x7, x7, 9, 1
	tbnz	x30, 9, .L190
	add	w18, w18, w7, lsl 9
.L191:
	cmp	w16, 0
	add	w6, w16, 1023
	csel	w6, w6, w16, lt
	ubfx	x17, x30, 10, 1
	ubfx	x6, x6, 10, 1
	tbnz	x30, 10, .L192
	add	w18, w18, w6, lsl 10
.L193:
	cmp	w16, 0
	add	w5, w16, 2047
	csel	w5, w5, w16, lt
	ubfx	x1, x30, 11, 1
	str	x1, [sp, 96]
	ubfx	x5, x5, 11, 1
	tbnz	x30, 11, .L194
	add	w18, w18, w5, lsl 11
.L195:
	cmp	w16, 0
	add	w4, w16, 4095
	csel	w4, w4, w16, lt
	ubfx	x1, x30, 12, 1
	str	x1, [sp, 104]
	ubfx	x4, x4, 12, 1
	tbnz	x30, 12, .L196
	add	w18, w18, w4, lsl 12
.L197:
	cmp	w16, 0
	mov	w3, 8191
	add	w3, w16, w3
	ubfx	x1, x30, 13, 1
	csel	w3, w3, w16, lt
	str	x1, [sp, 112]
	ubfx	x3, x3, 13, 1
	tbnz	x30, 13, .L198
	add	w18, w18, w3, lsl 13
.L199:
	cmp	w16, 0
	mov	w2, 16383
	add	w2, w16, w2
	ubfx	x1, x30, 14, 1
	csel	w2, w2, w16, lt
	str	x1, [sp, 120]
	ubfx	x2, x2, 14, 1
	tbnz	x30, 14, .L200
	add	w18, w18, w2, lsl 14
.L201:
	cmp	w16, 0
	mov	w1, 32767
	add	w1, w16, w1
	asr	w30, w30, 15
	csel	w1, w1, w16, lt
	ubfx	x1, x1, 15, 1
	cbnz	w30, .L202
	add	w18, w18, w1, lsl 15
.L203:
	cmp	w28, 0
	csel	w0, w0, wzr, ne
	cmp	w27, 0
	add	w15, w0, w15, lsl 1
	csel	w0, w15, w0, ne
	cmp	w26, 0
	add	w14, w0, w14, lsl 2
	csel	w0, w14, w0, ne
	cmp	w25, 0
	add	w13, w0, w13, lsl 3
	csel	w0, w13, w0, ne
	cmp	w24, 0
	add	w12, w0, w12, lsl 4
	csel	w0, w12, w0, ne
	cmp	w23, 0
	add	w11, w0, w11, lsl 5
	csel	w0, w11, w0, ne
	cmp	w22, 0
	add	w10, w0, w10, lsl 6
	csel	w0, w10, w0, ne
	cmp	w21, 0
	add	w9, w0, w9, lsl 7
	csel	w0, w9, w0, ne
	cmp	w20, 0
	add	w8, w0, w8, lsl 8
	csel	w0, w8, w0, ne
	cmp	w19, 0
	add	w7, w0, w7, lsl 9
	csel	w0, w7, w0, ne
	cmp	w17, 0
	add	w6, w0, w6, lsl 10
	csel	w0, w6, w0, ne
	ldr	w6, [sp, 96]
	add	w5, w0, w5, lsl 11
	cmp	w6, 0
	csel	w0, w5, w0, ne
	ldr	w5, [sp, 104]
	add	w4, w0, w4, lsl 12
	cmp	w5, 0
	csel	w0, w4, w0, ne
	ldr	w4, [sp, 112]
	add	w3, w0, w3, lsl 13
	cmp	w4, 0
	csel	w0, w3, w0, ne
	ldr	w3, [sp, 120]
	add	w2, w0, w2, lsl 14
	cmp	w3, 0
	mov	w3, 4
	csel	w0, w2, w0, ne
	cmp	w30, 0
	add	w1, w0, w1, lsl 15
	mov	w2, 6
	csel	w0, w1, w0, ne
	ands	w1, w0, 1
	csel	w16, w2, w3, ne
	mov	w1, 2
	csel	w1, w1, wzr, ne
	tst	x0, 2
	csel	w16, w16, w1, ne
	tst	x0, 4
	add	w1, w16, 8
	csel	w16, w1, w16, ne
	tst	x0, 8
	add	w1, w16, 16
	csel	w16, w1, w16, ne
	tst	x0, 16
	add	w1, w16, 32
	csel	w16, w1, w16, ne
	tst	x0, 32
	add	w1, w16, 64
	csel	w16, w1, w16, ne
	tst	x0, 64
	add	w1, w16, 128
	csel	w16, w1, w16, ne
	tst	x0, 128
	add	w1, w16, 256
	csel	w16, w1, w16, ne
	tst	x0, 256
	add	w1, w16, 512
	csel	w16, w1, w16, ne
	tst	x0, 512
	add	w1, w16, 1024
	csel	w16, w1, w16, ne
	tst	x0, 1024
	add	w1, w16, 2048
	csel	w16, w1, w16, ne
	tst	x0, 2048
	add	w1, w16, 4096
	csel	w16, w1, w16, ne
	tst	x0, 4096
	add	w1, w16, 8192
	csel	w16, w1, w16, ne
	tbz	x0, 13, .L167
	add	w16, w16, 16384
	tbz	x0, 14, .L169
.L168:
	add	w16, w16, 32768
.L169:
	mov	w30, w18
	b	.L276
.L267:
	cmp	w1, 0
	add	w14, w17, 16384
	csel	w17, w14, w17, eq
	b	.L268
.L265:
	cmp	w2, 0
	add	w1, w17, 8192
	csel	w17, w1, w17, eq
	b	.L266
.L269:
	cmp	w14, 0
	add	w16, w17, 32768
	csel	w17, w16, w17, eq
	b	.L270
.L263:
	cmp	w3, 0
	add	w1, w17, 4096
	csel	w17, w1, w17, eq
	b	.L264
.L261:
	cmp	w4, 0
	add	w1, w17, 2048
	csel	w17, w1, w17, eq
	b	.L262
.L259:
	cmp	w5, 0
	add	w1, w17, 1024
	csel	w17, w1, w17, eq
	b	.L260
.L257:
	cmp	w6, 0
	add	w1, w17, 512
	csel	w17, w1, w17, eq
	b	.L258
.L247:
	cmp	w11, 0
	add	w1, w17, 16
	csel	w17, w1, w17, eq
	b	.L248
.L245:
	cmp	w12, 0
	add	w1, w17, 8
	csel	w17, w1, w17, eq
	b	.L246
.L243:
	cmp	w13, 0
	add	w1, w17, 4
	csel	w17, w1, w17, eq
	b	.L244
.L241:
	cmp	w15, 0
	add	w1, w17, 2
	csel	w17, w1, w17, eq
	b	.L242
.L255:
	cmp	w7, 0
	add	w1, w17, 256
	csel	w17, w1, w17, eq
	b	.L256
.L253:
	cmp	w8, 0
	add	w1, w17, 128
	csel	w17, w1, w17, eq
	b	.L254
.L251:
	cmp	w9, 0
	add	w1, w17, 64
	csel	w17, w1, w17, eq
	b	.L252
.L249:
	cmp	w10, 0
	add	w1, w17, 32
	csel	w17, w1, w17, eq
	b	.L250
.L272:
	cbz	w0, .L699
	str	w0, [sp, 136]
	b	.L412
.L167:
	tbnz	x0, 14, .L168
	cbnz	w16, .L169
	ldr	w17, [sp, 128]
	mov	w30, w18
	b	.L171
.L202:
	cmp	w1, 0
	add	w16, w18, 32768
	csel	w18, w16, w18, eq
	b	.L203
.L200:
	cmp	w2, 0
	add	w1, w18, 16384
	csel	w18, w1, w18, eq
	b	.L201
.L198:
	cmp	w3, 0
	add	w1, w18, 8192
	csel	w18, w1, w18, eq
	b	.L199
.L196:
	cmp	w4, 0
	add	w1, w18, 4096
	csel	w18, w1, w18, eq
	b	.L197
.L194:
	cmp	w5, 0
	add	w1, w18, 2048
	csel	w18, w1, w18, eq
	b	.L195
.L192:
	cmp	w6, 0
	add	w1, w18, 1024
	csel	w18, w1, w18, eq
	b	.L193
.L190:
	cmp	w7, 0
	add	w1, w18, 512
	csel	w18, w1, w18, eq
	b	.L191
.L188:
	cmp	w8, 0
	add	w1, w18, 256
	csel	w18, w1, w18, eq
	b	.L189
.L186:
	cmp	w9, 0
	add	w1, w18, 128
	csel	w18, w1, w18, eq
	b	.L187
.L184:
	cmp	w10, 0
	add	w1, w18, 64
	csel	w18, w1, w18, eq
	b	.L185
.L182:
	cmp	w11, 0
	add	w1, w18, 32
	csel	w18, w1, w18, eq
	b	.L183
.L180:
	cmp	w12, 0
	add	w1, w18, 16
	csel	w18, w1, w18, eq
	b	.L181
.L178:
	cmp	w13, 0
	add	w1, w18, 8
	csel	w18, w1, w18, eq
	b	.L179
.L176:
	cmp	w14, 0
	add	w1, w18, 4
	csel	w18, w1, w18, eq
	b	.L177
.L174:
	cmp	w15, 0
	add	w1, w18, 2
	csel	w18, w1, w18, eq
	b	.L175
.L699:
	str	w30, [sp, 600]
	b	.L274
.L2017:
	ldr	w0, [sp, 576]
	str	wzr, [sp, 600]
	asr	w0, w0, 1
	str	w0, [sp, 576]
	cbnz	w0, .L414
	b	.L410
	.p2align 2,,3
.L510:
	cbnz	w1, .L511
	cbnz	w16, .L512
	ldr	w18, [sp, 192]
.L481:
	ldr	w0, [sp, 128]
	mov	w1, 32767
	cmp	w0, w1
	ble	.L548
	asr	w0, w0, 1
	add	w0, w0, 32768
	str	w0, [sp, 128]
	ldr	x0, [sp, 128]
	tbz	x0, 0, .L551
.L2122:
	mov	w16, w17
	cbz	w17, .L481
	ands	w28, w18, 1
	mvn	w19, w16
	str	w17, [sp, 192]
	and	w19, w19, 1
	and	w0, w16, 1
	ubfx	x27, x18, 1, 1
	csel	w19, w19, w0, ne
	ubfx	x14, x16, 1, 1
	tbnz	x18, 1, .L450
.L2140:
	add	w19, w19, w14, lsl 1
	ubfx	x26, x18, 2, 1
	ubfx	x13, x16, 2, 1
	tbnz	x18, 2, .L452
.L2141:
	add	w19, w19, w13, lsl 2
	ubfx	x25, x18, 3, 1
	ubfx	x12, x16, 3, 1
	tbnz	x18, 3, .L454
.L2142:
	add	w19, w19, w12, lsl 3
	ubfx	x24, x18, 4, 1
	ubfx	x11, x16, 4, 1
	tbnz	x18, 4, .L456
.L2143:
	add	w19, w19, w11, lsl 4
	ubfx	x23, x18, 5, 1
	ubfx	x10, x16, 5, 1
	tbnz	x18, 5, .L458
.L2144:
	add	w19, w19, w10, lsl 5
	ubfx	x22, x18, 6, 1
	ubfx	x9, x16, 6, 1
	tbnz	x18, 6, .L460
.L2145:
	add	w19, w19, w9, lsl 6
	ubfx	x21, x18, 7, 1
	ubfx	x8, x16, 7, 1
	tbnz	x18, 7, .L462
.L2146:
	add	w19, w19, w8, lsl 7
	ubfx	x20, x18, 8, 1
	ubfx	x7, x16, 8, 1
	tbnz	x18, 8, .L464
.L2147:
	add	w19, w19, w7, lsl 8
	ubfx	x17, x18, 9, 1
	ubfx	x6, x16, 9, 1
	tbnz	x18, 9, .L466
.L2148:
	add	w19, w19, w6, lsl 9
	ubfx	x15, x18, 10, 1
	ubfx	x5, x16, 10, 1
	tbnz	x18, 10, .L468
.L2149:
	ubfx	x1, x18, 11, 1
	str	x1, [sp, 96]
	add	w19, w19, w5, lsl 10
	ubfx	x4, x16, 11, 1
	tbnz	x18, 11, .L470
.L2150:
	ubfx	x1, x18, 12, 1
	str	x1, [sp, 104]
	add	w19, w19, w4, lsl 11
	ubfx	x3, x16, 12, 1
	tbnz	x18, 12, .L472
.L2151:
	ubfx	x1, x18, 13, 1
	str	x1, [sp, 112]
	add	w19, w19, w3, lsl 12
	ubfx	x2, x16, 13, 1
	tbnz	x18, 13, .L474
.L2152:
	ubfx	x1, x18, 14, 1
	str	x1, [sp, 120]
	add	w19, w19, w2, lsl 13
	ubfx	x1, x16, 14, 1
	tbnz	x18, 14, .L476
.L2153:
	add	w19, w19, w1, lsl 14
	asr	w16, w16, 15
	asr	w18, w18, 15
	cmp	w16, 0
	add	w30, w19, 32768
	cbnz	w18, .L478
.L2154:
	csel	w19, w30, w19, ne
.L479:
	cmp	w28, 0
	csel	w0, w0, wzr, ne
	cmp	w27, 0
	add	w14, w0, w14, lsl 1
	csel	w0, w14, w0, ne
	cmp	w26, 0
	add	w13, w0, w13, lsl 2
	csel	w0, w13, w0, ne
	cmp	w25, 0
	add	w12, w0, w12, lsl 3
	csel	w0, w12, w0, ne
	cmp	w24, 0
	add	w11, w0, w11, lsl 4
	csel	w0, w11, w0, ne
	cmp	w23, 0
	add	w10, w0, w10, lsl 5
	csel	w0, w10, w0, ne
	cmp	w22, 0
	add	w9, w0, w9, lsl 6
	csel	w0, w9, w0, ne
	cmp	w21, 0
	add	w8, w0, w8, lsl 7
	csel	w0, w8, w0, ne
	cmp	w20, 0
	add	w7, w0, w7, lsl 8
	csel	w0, w7, w0, ne
	cmp	w17, 0
	add	w6, w0, w6, lsl 9
	csel	w0, w6, w0, ne
	cmp	w15, 0
	add	w5, w0, w5, lsl 10
	csel	w0, w5, w0, ne
	ldr	w5, [sp, 96]
	add	w4, w0, w4, lsl 11
	cmp	w5, 0
	csel	w0, w4, w0, ne
	ldr	w4, [sp, 104]
	add	w3, w0, w3, lsl 12
	cmp	w4, 0
	csel	w0, w3, w0, ne
	ldr	w3, [sp, 112]
	add	w2, w0, w2, lsl 13
	cmp	w3, 0
	csel	w0, w2, w0, ne
	ldr	w2, [sp, 120]
	add	w1, w0, w1, lsl 14
	cmp	w2, 0
	csel	w0, w1, w0, ne
	cbz	w18, .L429
	cmp	w16, 0
	add	w1, w0, 32768
	csel	w0, w1, w0, ne
.L429:
	ands	w1, w0, 1
	mov	w2, 6
	ldr	w1, [sp, 152]
	mov	w3, 4
	csel	w16, w2, w3, ne
	csel	w1, w1, wzr, ne
	tst	x0, 2
	csel	w16, w16, w1, ne
	tst	x0, 4
	add	w1, w16, 8
	csel	w16, w1, w16, ne
	tst	x0, 8
	add	w1, w16, 16
	csel	w16, w1, w16, ne
	tst	x0, 16
	add	w1, w16, 32
	csel	w16, w1, w16, ne
	tst	x0, 32
	add	w1, w16, 64
	csel	w16, w1, w16, ne
	tst	x0, 64
	add	w1, w16, 128
	csel	w16, w1, w16, ne
	tst	x0, 128
	add	w1, w16, 256
	csel	w16, w1, w16, ne
	tst	x0, 256
	add	w1, w16, 512
	csel	w16, w1, w16, ne
	tst	x0, 512
	add	w1, w16, 1024
	csel	w16, w1, w16, ne
	tst	x0, 1024
	add	w1, w16, 2048
	csel	w16, w1, w16, ne
	tst	x0, 2048
	add	w1, w16, 4096
	csel	w16, w1, w16, ne
	tst	x0, 4096
	add	w1, w16, 8192
	csel	w16, w1, w16, ne
	tbz	x0, 13, .L443
	add	w16, w16, 16384
	tbnz	x0, 14, .L444
.L445:
	mov	w18, w19
.L2186:
	ands	w28, w18, 1
	mvn	w19, w16
	and	w19, w19, 1
	and	w0, w16, 1
	csel	w19, w19, w0, ne
	ubfx	x27, x18, 1, 1
	ubfx	x14, x16, 1, 1
	tbz	x18, 1, .L2140
.L450:
	cmp	w14, 0
	add	w1, w19, 2
	csel	w19, w1, w19, eq
	ubfx	x26, x18, 2, 1
	ubfx	x13, x16, 2, 1
	tbz	x18, 2, .L2141
.L452:
	cmp	w13, 0
	add	w1, w19, 4
	csel	w19, w1, w19, eq
	ubfx	x25, x18, 3, 1
	ubfx	x12, x16, 3, 1
	tbz	x18, 3, .L2142
.L454:
	cmp	w12, 0
	add	w1, w19, 8
	csel	w19, w1, w19, eq
	ubfx	x24, x18, 4, 1
	ubfx	x11, x16, 4, 1
	tbz	x18, 4, .L2143
.L456:
	cmp	w11, 0
	add	w1, w19, 16
	csel	w19, w1, w19, eq
	ubfx	x23, x18, 5, 1
	ubfx	x10, x16, 5, 1
	tbz	x18, 5, .L2144
.L458:
	cmp	w10, 0
	add	w1, w19, 32
	csel	w19, w1, w19, eq
	ubfx	x22, x18, 6, 1
	ubfx	x9, x16, 6, 1
	tbz	x18, 6, .L2145
.L460:
	cmp	w9, 0
	add	w1, w19, 64
	csel	w19, w1, w19, eq
	ubfx	x21, x18, 7, 1
	ubfx	x8, x16, 7, 1
	tbz	x18, 7, .L2146
.L462:
	cmp	w8, 0
	add	w1, w19, 128
	csel	w19, w1, w19, eq
	ubfx	x20, x18, 8, 1
	ubfx	x7, x16, 8, 1
	tbz	x18, 8, .L2147
.L464:
	cmp	w7, 0
	add	w1, w19, 256
	csel	w19, w1, w19, eq
	ubfx	x17, x18, 9, 1
	ubfx	x6, x16, 9, 1
	tbz	x18, 9, .L2148
.L466:
	cmp	w6, 0
	add	w1, w19, 512
	csel	w19, w1, w19, eq
	ubfx	x15, x18, 10, 1
	ubfx	x5, x16, 10, 1
	tbz	x18, 10, .L2149
.L468:
	add	w1, w19, 1024
	cmp	w5, 0
	csel	w19, w1, w19, eq
	ubfx	x1, x18, 11, 1
	str	x1, [sp, 96]
	ubfx	x4, x16, 11, 1
	tbz	x18, 11, .L2150
.L470:
	add	w1, w19, 2048
	cmp	w4, 0
	csel	w19, w1, w19, eq
	ubfx	x1, x18, 12, 1
	str	x1, [sp, 104]
	ubfx	x3, x16, 12, 1
	tbz	x18, 12, .L2151
.L472:
	add	w1, w19, 4096
	cmp	w3, 0
	csel	w19, w1, w19, eq
	ubfx	x1, x18, 13, 1
	str	x1, [sp, 112]
	ubfx	x2, x16, 13, 1
	tbz	x18, 13, .L2152
.L474:
	add	w1, w19, 8192
	cmp	w2, 0
	csel	w19, w1, w19, eq
	ubfx	x1, x18, 14, 1
	str	x1, [sp, 120]
	ubfx	x1, x16, 14, 1
	tbz	x18, 14, .L2153
.L476:
	cmp	w1, 0
	add	w30, w19, 16384
	csel	w19, w30, w19, eq
	asr	w16, w16, 15
	asr	w18, w18, 15
	cmp	w16, 0
	add	w30, w19, 32768
	cbz	w18, .L2154
.L478:
	csel	w19, w30, w19, eq
	b	.L479
.L548:
	ldr	w0, [sp, 128]
	asr	w0, w0, 1
	str	w0, [sp, 128]
	cbnz	w0, .L688
	ldr	w30, [sp, 136]
	mov	w28, w18
.L550:
	mov	w27, w30
	str	w28, [sp, 604]
	mov	w28, w27
	mov	w30, 0
	str	w27, [sp, 568]
.L683:
	ldr	x0, [sp, 568]
	tbnz	x0, 0, .L2155
.L684:
	cbz	w28, .L617
.L585:
	mov	w25, w28
	ubfx	x0, x28, 1, 1
	str	x0, [sp, 160]
	mov	w24, w28
	str	w30, [sp, 600]
	ubfx	x30, x25, 1, 1
	tbnz	x28, 1, .L650
	.p2align 3,,7
.L2156:
	cmp	w30, 0
	mov	w2, 112
	mov	w0, 114
	csel	w0, w2, w0, eq
	mov	w1, 240
	str	w0, [sp, 112]
	mov	w0, 242
	csel	w0, w1, w0, eq
	mov	w2, 496
	str	w0, [sp, 120]
	mov	w0, 498
	csel	w0, w2, w0, eq
	mov	w1, 368
	str	w0, [sp, 128]
	mov	w0, 370
	csel	w0, w1, w0, eq
	mov	w2, 176
	str	w0, [sp, 136]
	mov	w0, 178
	csel	w0, w2, w0, eq
	mov	w1, 432
	str	w0, [sp, 192]
	mov	w0, 434
	csel	w0, w1, w0, eq
	str	w0, [sp, 144]
	mov	w0, 306
	mov	w8, 304
	csel	w8, w8, w0, eq
	mov	w0, 82
	mov	w9, 80
	csel	w9, w9, w0, eq
	mov	w0, 210
	mov	w10, 208
	csel	w10, w10, w0, eq
	mov	w0, 466
	mov	w11, 464
	csel	w11, w11, w0, eq
	mov	w0, 338
	mov	w12, 336
	csel	w12, w12, w0, eq
	mov	w0, 146
	mov	w13, 144
	csel	w13, w13, w0, eq
	mov	w0, 402
	mov	w14, 400
	csel	w14, w14, w0, eq
	mov	w0, 274
	mov	w15, 272
	csel	w15, w15, w0, eq
	mov	w0, 34
	mov	w5, 32
	csel	w5, w5, w0, eq
	mov	w0, 98
	mov	w2, 48
	mov	w6, 96
	csel	w6, w6, w0, eq
	mov	w0, 50
	csel	w0, w2, w0, eq
	mov	w1, 16
	str	w0, [sp, 104]
	mov	w0, 18
	csel	w0, w1, w0, eq
	str	w0, [sp, 96]
	mov	w0, 266
	mov	w2, 264
	mov	w1, 392
	csel	w3, w2, w0, eq
	mov	w0, 394
	csel	w0, w1, w0, eq
	mov	w2, 136
	str	w0, [sp, 312]
	mov	w0, 138
	csel	w0, w2, w0, eq
	mov	w1, 328
	str	w0, [sp, 308]
	mov	w0, 330
	csel	w0, w1, w0, eq
	mov	w2, 456
	str	w0, [sp, 304]
	mov	w0, 458
	csel	w0, w2, w0, eq
	mov	w1, 200
	str	w0, [sp, 300]
	mov	w0, 202
	csel	w0, w1, w0, eq
	mov	w2, 72
	str	w0, [sp, 296]
	mov	w0, 74
	csel	w0, w2, w0, eq
	mov	w1, 296
	str	w0, [sp, 292]
	mov	w0, 298
	csel	w0, w1, w0, eq
	mov	w2, 424
	str	w0, [sp, 288]
	mov	w0, 426
	csel	w0, w2, w0, eq
	mov	w1, 168
	str	w0, [sp, 284]
	mov	w0, 170
	csel	w0, w1, w0, eq
	mov	w2, 360
	str	w0, [sp, 280]
	mov	w0, 362
	csel	w0, w2, w0, eq
	mov	w1, 488
	str	w0, [sp, 276]
	mov	w0, 490
	csel	w0, w1, w0, eq
	mov	w2, 232
	str	w0, [sp, 272]
	mov	w0, 234
	csel	w0, w2, w0, eq
	mov	w1, 104
	str	w0, [sp, 268]
	mov	w0, 106
	csel	w0, w1, w0, eq
	mov	w2, 40
	str	w0, [sp, 264]
	mov	w0, 42
	csel	w0, w2, w0, eq
	mov	w1, 280
	str	w0, [sp, 260]
	mov	w0, 282
	csel	w0, w1, w0, eq
	mov	w2, 408
	str	w0, [sp, 256]
	mov	w0, 410
	csel	w0, w2, w0, eq
	mov	w1, 152
	str	w0, [sp, 252]
	mov	w0, 154
	csel	w0, w1, w0, eq
	mov	w2, 344
	str	w0, [sp, 248]
	mov	w0, 346
	csel	w0, w2, w0, eq
	mov	w1, 472
	str	w0, [sp, 244]
	mov	w0, 474
	csel	w0, w1, w0, eq
	mov	w2, 216
	str	w0, [sp, 240]
	mov	w0, 218
	csel	w0, w2, w0, eq
	mov	w1, 88
	str	w0, [sp, 236]
	mov	w0, 90
	csel	w0, w1, w0, eq
	mov	w2, 312
	str	w0, [sp, 232]
	mov	w0, 314
	csel	w0, w2, w0, eq
	mov	w1, 440
	str	w0, [sp, 228]
	mov	w0, 442
	csel	w0, w1, w0, eq
	mov	w2, 184
	str	w0, [sp, 224]
	mov	w0, 186
	csel	w0, w2, w0, eq
	mov	w1, 376
	str	w0, [sp, 220]
	mov	w0, 378
	csel	w0, w1, w0, eq
	mov	w2, 504
	str	w0, [sp, 216]
	mov	w0, 506
	csel	w0, w2, w0, eq
	mov	w1, 248
	str	w0, [sp, 212]
	mov	w0, 250
	csel	w0, w1, w0, eq
	mov	w2, 120
	str	w0, [sp, 208]
	mov	w0, 122
	csel	w0, w2, w0, eq
	mov	w1, 56
	str	w0, [sp, 204]
	mov	w0, 58
	csel	w0, w1, w0, eq
	mov	w2, 24
	str	w0, [sp, 200]
	mov	w0, 26
	csel	w0, w2, w0, eq
	mov	w1, 8
	str	w0, [sp, 196]
	mov	w0, 10
	csel	w0, w1, w0, eq
	str	w0, [sp, 184]
	mov	w0, 262
	mov	w2, 260
	mov	w1, 388
	csel	w4, w2, w0, eq
	mov	w0, 390
	csel	w0, w1, w0, eq
	mov	w2, 132
	str	w0, [sp, 560]
	mov	w0, 134
	csel	w0, w2, w0, eq
	mov	w1, 324
	str	w0, [sp, 556]
	mov	w0, 326
	csel	w0, w1, w0, eq
	mov	w2, 452
	str	w0, [sp, 552]
	mov	w0, 454
	csel	w0, w2, w0, eq
	mov	w1, 196
	str	w0, [sp, 548]
	mov	w0, 198
	csel	w0, w1, w0, eq
	mov	w2, 68
	str	w0, [sp, 544]
	mov	w0, 70
	csel	w0, w2, w0, eq
	mov	w1, 292
	str	w0, [sp, 540]
	mov	w0, 294
	csel	w0, w1, w0, eq
	mov	w2, 420
	str	w0, [sp, 536]
	mov	w0, 422
	csel	w0, w2, w0, eq
	mov	w1, 164
	str	w0, [sp, 532]
	mov	w0, 166
	csel	w0, w1, w0, eq
	mov	w2, 356
	str	w0, [sp, 528]
	mov	w0, 358
	csel	w0, w2, w0, eq
	mov	w1, 484
	str	w0, [sp, 524]
	mov	w0, 486
	csel	w0, w1, w0, eq
	mov	w2, 228
	str	w0, [sp, 520]
	mov	w0, 230
	csel	w0, w2, w0, eq
	mov	w1, 100
	str	w0, [sp, 516]
	mov	w0, 102
	csel	w0, w1, w0, eq
	mov	w2, 36
	str	w0, [sp, 512]
	mov	w0, 38
	csel	w0, w2, w0, eq
	mov	w1, 276
	str	w0, [sp, 508]
	mov	w0, 278
	csel	w0, w1, w0, eq
	mov	w2, 404
	str	w0, [sp, 504]
	mov	w0, 406
	csel	w0, w2, w0, eq
	mov	w1, 148
	str	w0, [sp, 500]
	mov	w0, 150
	csel	w0, w1, w0, eq
	mov	w2, 340
	str	w0, [sp, 496]
	mov	w0, 342
	csel	w0, w2, w0, eq
	mov	w1, 468
	str	w0, [sp, 492]
	mov	w0, 470
	csel	w0, w1, w0, eq
	mov	w2, 212
	str	w0, [sp, 488]
	mov	w0, 214
	csel	w0, w2, w0, eq
	mov	w1, 84
	str	w0, [sp, 484]
	mov	w0, 86
	csel	w0, w1, w0, eq
	mov	w2, 308
	str	w0, [sp, 480]
	mov	w0, 310
	csel	w0, w2, w0, eq
	mov	w1, 436
	str	w0, [sp, 476]
	mov	w0, 438
	csel	w0, w1, w0, eq
	mov	w2, 180
	str	w0, [sp, 472]
	mov	w0, 182
	csel	w0, w2, w0, eq
	mov	w1, 372
	str	w0, [sp, 468]
	mov	w0, 374
	csel	w0, w1, w0, eq
	mov	w2, 500
	str	w0, [sp, 464]
	mov	w0, 502
	csel	w0, w2, w0, eq
	mov	w1, 244
	str	w0, [sp, 460]
	mov	w0, 246
	csel	w0, w1, w0, eq
	mov	w2, 116
	str	w0, [sp, 456]
	mov	w0, 118
	csel	w0, w2, w0, eq
	mov	w1, 52
	str	w0, [sp, 452]
	mov	w0, 54
	csel	w0, w1, w0, eq
	mov	w2, 20
	str	w0, [sp, 448]
	mov	w0, 22
	csel	w0, w2, w0, eq
	mov	w1, 268
	str	w0, [sp, 444]
	mov	w0, 270
	csel	w0, w1, w0, eq
	mov	w2, 396
	str	w0, [sp, 440]
	mov	w0, 398
	csel	w0, w2, w0, eq
	mov	w1, 140
	str	w0, [sp, 436]
	mov	w0, 142
	csel	w0, w1, w0, eq
	mov	w2, 332
	str	w0, [sp, 432]
	mov	w0, 334
	csel	w0, w2, w0, eq
	mov	w1, 460
	str	w0, [sp, 428]
	mov	w0, 462
	csel	w0, w1, w0, eq
	mov	w2, 204
	str	w0, [sp, 424]
	mov	w0, 206
	csel	w0, w2, w0, eq
	mov	w1, 76
	str	w0, [sp, 420]
	mov	w0, 78
	csel	w0, w1, w0, eq
	mov	w2, 300
	str	w0, [sp, 416]
	mov	w0, 302
	csel	w0, w2, w0, eq
	mov	w1, 428
	str	w0, [sp, 412]
	mov	w0, 430
	csel	w0, w1, w0, eq
	mov	w2, 172
	str	w0, [sp, 408]
	mov	w0, 174
	csel	w0, w2, w0, eq
	mov	w1, 364
	str	w0, [sp, 404]
	mov	w0, 366
	csel	w0, w1, w0, eq
	mov	w2, 492
	str	w0, [sp, 400]
	mov	w0, 494
	csel	w0, w2, w0, eq
	mov	w1, 236
	str	w0, [sp, 396]
	mov	w0, 238
	csel	w0, w1, w0, eq
	mov	w2, 108
	str	w0, [sp, 392]
	mov	w0, 110
	csel	w0, w2, w0, eq
	mov	w1, 44
	str	w0, [sp, 388]
	mov	w0, 46
	csel	w0, w1, w0, eq
	mov	w2, 284
	str	w0, [sp, 384]
	mov	w0, 286
	csel	w0, w2, w0, eq
	mov	w1, 412
	str	w0, [sp, 380]
	mov	w0, 414
	csel	w0, w1, w0, eq
	mov	w2, 156
	str	w0, [sp, 376]
	mov	w0, 158
	csel	w0, w2, w0, eq
	mov	w1, 348
	str	w0, [sp, 372]
	mov	w0, 350
	csel	w0, w1, w0, eq
	mov	w2, 476
	str	w0, [sp, 368]
	mov	w0, 478
	csel	w0, w2, w0, eq
	mov	w1, 220
	str	w0, [sp, 364]
	mov	w0, 222
	csel	w0, w1, w0, eq
	mov	w2, 92
	str	w0, [sp, 360]
	mov	w0, 94
	csel	w0, w2, w0, eq
	mov	w1, 316
	str	w0, [sp, 356]
	mov	w0, 318
	csel	w0, w1, w0, eq
	mov	w2, 444
	str	w0, [sp, 352]
	mov	w0, 446
	csel	w0, w2, w0, eq
	mov	w1, 188
	str	w0, [sp, 348]
	mov	w0, 190
	csel	w0, w1, w0, eq
	mov	w2, 380
	str	w0, [sp, 344]
	mov	w0, 382
	csel	w0, w2, w0, eq
	mov	w1, 508
	str	w0, [sp, 340]
	mov	w0, 510
	csel	w0, w1, w0, eq
	mov	w2, 252
	str	w0, [sp, 336]
	mov	w0, 254
	csel	w0, w2, w0, eq
	mov	w1, 124
	str	w0, [sp, 332]
	mov	w0, 126
	csel	w0, w1, w0, eq
	mov	w2, 60
	str	w0, [sp, 328]
	mov	w0, 62
	csel	w0, w2, w0, eq
	mov	w1, 28
	str	w0, [sp, 324]
	mov	w0, 30
	csel	w0, w1, w0, eq
	mov	w2, 12
	str	w0, [sp, 320]
	mov	w0, 14
	csel	w0, w2, w0, eq
	mov	w1, 4
	str	w0, [sp, 316]
	mov	w0, 6
	csel	w0, w1, w0, eq
	str	w0, [sp, 176]
	mov	w0, 224
	mov	w7, 226
	csel	w7, w0, w7, eq
	mov	w0, 480
	mov	w1, 482
	csel	w20, w0, w1, eq
	mov	w0, 352
	mov	w1, 354
	csel	w21, w0, w1, eq
	mov	w0, 160
	mov	w1, 162
	csel	w22, w0, w1, eq
	mov	w0, 416
	mov	w1, 418
	csel	w23, w0, w1, eq
	mov	w0, 288
	mov	w1, 290
	csel	w26, w0, w1, eq
	mov	w0, 64
	mov	w1, 66
	csel	w16, w0, w1, eq
	mov	w0, 192
	mov	w1, 194
	csel	w17, w0, w1, eq
	mov	w0, 448
	mov	w1, 450
	csel	w18, w0, w1, eq
	mov	w0, 320
	mov	w1, 322
	csel	w19, w0, w1, eq
	mov	w0, 128
	mov	w27, 258
	mov	w1, 130
	csel	w1, w0, w1, eq
	mov	w0, 384
	mov	w2, 386
	csel	w2, w0, w2, eq
	mov	w0, 256
	csel	w0, w0, w27, eq
	ldr	w27, [sp, 152]
	csel	w28, wzr, w27, eq
	ubfx	x27, x24, 2, 1
	str	x27, [sp, 168]
	ubfx	x27, x25, 2, 1
	tbnz	x24, 2, .L652
.L2157:
	cbz	w27, .L653
.L2047:
	add	x20, sp, 480
	add	x21, sp, 496
	add	x22, sp, 512
	add	x26, sp, 528
	add	x28, sp, 544
	ldr	w19, [sp, 552]
	ldp	w3, w8, [x20, -8]
	str	w3, [sp, 144]
	ldr	w3, [sp, 468]
	mov	w0, w4
	str	w3, [sp, 192]
	ldr	w3, [sp, 464]
	str	w3, [sp, 136]
	ldr	w3, [sp, 460]
	str	w3, [sp, 128]
	ldr	w3, [sp, 456]
	ldp	w9, w10, [x20]
	str	w3, [sp, 120]
	ldp	w11, w12, [x21, -8]
	ldp	w13, w14, [x21]
	ldp	w15, w5, [x22, -8]
	ldp	w6, w7, [x22]
	ldp	w20, w21, [x26, -8]
	ldp	w22, w23, [x26]
	ldp	w17, w18, [x28]
	ldp	w26, w16, [x28, -8]
	ldr	w1, [sp, 556]
	ldr	w2, [sp, 560]
	ldr	w3, [sp, 452]
	ldr	w4, [sp, 436]
	str	w4, [sp, 312]
	ldr	w4, [sp, 432]
	str	w4, [sp, 308]
	ldr	w4, [sp, 428]
	str	w4, [sp, 304]
	ldr	w4, [sp, 424]
	str	w4, [sp, 300]
	ldr	w4, [sp, 420]
	str	w4, [sp, 296]
	ldr	w4, [sp, 416]
	str	w4, [sp, 292]
	ldr	w4, [sp, 412]
	str	w4, [sp, 288]
	ldr	w4, [sp, 408]
	str	w4, [sp, 284]
	ldr	w4, [sp, 404]
	str	w4, [sp, 280]
	ldr	w4, [sp, 400]
	str	w3, [sp, 112]
	ldr	w3, [sp, 448]
	str	w4, [sp, 276]
	ldr	w4, [sp, 396]
	str	w3, [sp, 104]
	ldr	w3, [sp, 444]
	str	w4, [sp, 272]
	ldr	w4, [sp, 392]
	str	w3, [sp, 96]
	str	w4, [sp, 268]
	ldr	w4, [sp, 388]
	ldr	w3, [sp, 440]
	str	w4, [sp, 264]
	ldr	w4, [sp, 384]
	str	w4, [sp, 260]
	ldr	w4, [sp, 380]
	str	w4, [sp, 256]
	ldr	w4, [sp, 376]
	str	w4, [sp, 252]
	ldr	w4, [sp, 372]
	str	w4, [sp, 248]
	ldr	w4, [sp, 368]
	str	w4, [sp, 244]
	ldr	w4, [sp, 364]
	str	w4, [sp, 240]
	ldr	w4, [sp, 360]
	str	w4, [sp, 236]
	ldr	w4, [sp, 356]
	str	w4, [sp, 232]
	ldr	w4, [sp, 352]
	str	w4, [sp, 228]
	ldr	w4, [sp, 348]
	str	w4, [sp, 224]
	ldr	w4, [sp, 344]
	str	w4, [sp, 220]
	ldr	w4, [sp, 340]
	str	w4, [sp, 216]
	ldr	w4, [sp, 336]
	str	w4, [sp, 212]
	ldr	w4, [sp, 332]
	str	w4, [sp, 208]
	ldr	w4, [sp, 328]
	str	w4, [sp, 204]
	ldr	w4, [sp, 324]
	str	w4, [sp, 200]
	ldr	w4, [sp, 320]
	ldr	w28, [sp, 176]
	str	w4, [sp, 196]
	ldr	w4, [sp, 316]
	str	w4, [sp, 184]
.L653:
	ubfx	x4, x24, 3, 1
	str	x4, [sp, 176]
	ubfx	x4, x25, 3, 1
	tbnz	x24, 3, .L654
.L2158:
	cbz	w4, .L655
.L2048:
	mov	w0, w3
	add	x1, sp, 264
	ldp	w3, w8, [sp, 224]
	str	w3, [sp, 144]
	ldr	w3, [sp, 220]
	add	x2, sp, 280
	add	x19, sp, 296
	str	w3, [sp, 192]
	ldr	w3, [sp, 216]
	str	w3, [sp, 136]
	ldr	w3, [sp, 212]
	str	w3, [sp, 128]
	ldr	w3, [sp, 208]
	ldp	w15, w5, [x1, -8]
	str	w3, [sp, 120]
	ldp	w6, w7, [x1]
	ldp	w20, w21, [x2, -8]
	ldp	w22, w23, [x2]
	ldp	w26, w16, [x19, -8]
	ldp	w17, w18, [x19]
	ldp	w9, w10, [sp, 232]
	ldp	w11, w12, [sp, 240]
	ldp	w13, w14, [sp, 248]
	ldr	w19, [sp, 304]
	ldr	w1, [sp, 308]
	ldr	w2, [sp, 312]
	ldr	w3, [sp, 204]
	ldr	w28, [sp, 184]
	str	w3, [sp, 112]
	ldr	w3, [sp, 200]
	str	w3, [sp, 104]
	ldr	w3, [sp, 196]
	str	w3, [sp, 96]
.L655:
	ubfx	x3, x24, 4, 1
	str	x3, [sp, 184]
	ubfx	x3, x25, 4, 1
	tbnz	x24, 4, .L656
.L2159:
	cbz	w3, .L657
.L2049:
	ldr	w28, [sp, 96]
	mov	w0, w15
	ldr	w5, [sp, 104]
	mov	w2, w14
	ldr	w6, [sp, 112]
	mov	w1, w13
	ldr	w7, [sp, 120]
	mov	w19, w12
	ldr	w20, [sp, 128]
	mov	w18, w11
	ldr	w21, [sp, 136]
	mov	w17, w10
	ldr	w23, [sp, 144]
	mov	w16, w9
	ldr	w22, [sp, 192]
	mov	w26, w8
.L657:
	ubfx	x9, x24, 5, 1
	ubfx	x8, x25, 5, 1
	tbnz	x24, 5, .L658
.L2160:
	cbz	w8, .L659
.L2050:
	mov	w0, w26
	mov	w2, w23
	mov	w1, w22
	mov	w19, w21
	mov	w18, w20
	mov	w17, w7
	mov	w16, w6
	mov	w28, w5
.L659:
	ubfx	x13, x24, 6, 1
	ubfx	x12, x25, 6, 1
	tbnz	x24, 6, .L660
.L2161:
	cmp	w12, 0
	ubfx	x14, x24, 7, 1
	csel	w0, w0, w19, eq
	csel	w2, w2, w18, eq
	csel	w1, w1, w17, eq
	csel	w28, w28, w16, eq
	ubfx	x11, x25, 7, 1
	tbnz	x24, 7, .L662
.L2162:
	cmp	w11, 0
	ubfx	x15, x24, 8, 1
	csel	w0, w0, w2, eq
	csel	w28, w28, w1, eq
	ubfx	x10, x25, 8, 1
	tbnz	x24, 8, .L664
.L2163:
	cmp	w10, 0
	ubfx	x16, x24, 9, 1
	csel	w28, w28, w0, eq
	ubfx	x7, x25, 9, 1
	tbnz	x24, 9, .L666
.L2164:
	add	w28, w28, w7, lsl 9
	ubfx	x17, x24, 10, 1
	ubfx	x6, x25, 10, 1
	tbnz	x24, 10, .L668
.L2165:
	add	w28, w28, w6, lsl 10
	ubfx	x18, x24, 11, 1
	ubfx	x5, x25, 11, 1
	tbnz	x24, 11, .L670
.L2166:
	add	w28, w28, w5, lsl 11
	ubfx	x19, x24, 12, 1
	ubfx	x2, x25, 12, 1
	tbnz	x24, 12, .L672
.L2167:
	add	w28, w28, w2, lsl 12
	ubfx	x20, x24, 13, 1
	ubfx	x1, x25, 13, 1
	tbnz	x24, 13, .L674
.L2168:
	add	w28, w28, w1, lsl 13
	ubfx	x21, x24, 14, 1
	ubfx	x0, x25, 14, 1
	tbnz	x24, 14, .L676
.L2169:
	add	w28, w28, w0, lsl 14
	asr	w25, w25, 15
	asr	w24, w24, 15
	cmp	w25, 0
	add	w22, w28, 32768
	cbnz	w24, .L678
.L2170:
	csel	w28, w22, w28, ne
.L679:
	ldr	w22, [sp, 160]
	mov	w23, 4
	cbz	w22, .L618
	cmp	w30, 0
	mov	w22, 6
	mov	w23, 4
	csel	w23, w22, w23, ne
	ldr	w22, [sp, 152]
	csel	w22, w22, wzr, ne
.L618:
	ldr	w26, [sp, 168]
	cbz	w26, .L619
	cmp	w27, 0
	csel	w22, w22, w23, eq
.L619:
	ldr	w23, [sp, 176]
	add	w4, w22, w4, lsl 3
	cmp	w23, 0
	csel	w22, w4, w22, ne
	ldr	w4, [sp, 184]
	add	w3, w22, w3, lsl 4
	cmp	w4, 0
	csel	w22, w3, w22, ne
	cmp	w9, 0
	add	w8, w22, w8, lsl 5
	csel	w22, w8, w22, ne
	cmp	w13, 0
	add	w12, w22, w12, lsl 6
	csel	w22, w12, w22, ne
	cmp	w14, 0
	add	w11, w22, w11, lsl 7
	csel	w22, w11, w22, ne
	cmp	w15, 0
	add	w10, w22, w10, lsl 8
	csel	w22, w10, w22, ne
	cmp	w16, 0
	add	w7, w22, w7, lsl 9
	csel	w22, w7, w22, ne
	cmp	w17, 0
	add	w6, w22, w6, lsl 10
	csel	w22, w6, w22, ne
	cmp	w18, 0
	add	w5, w22, w5, lsl 11
	csel	w22, w5, w22, ne
	cmp	w19, 0
	add	w2, w22, w2, lsl 12
	csel	w22, w2, w22, ne
	cmp	w20, 0
	add	w1, w22, w1, lsl 13
	csel	w22, w1, w22, ne
	cmp	w21, 0
	add	w0, w22, w0, lsl 14
	csel	w22, w0, w22, ne
	cbz	w24, .L632
	cmp	w25, 0
	add	w0, w22, 32768
	csel	w22, w0, w22, ne
.L632:
	and	w0, w22, 2
	mov	w25, 8
	tbz	x22, 1, .L633
	mov	w25, 12
	mov	w0, 4
.L633:
	tst	x22, 4
	and	w1, w22, 16384
	csel	w25, w25, w0, ne
	tst	x22, 8
	add	w0, w25, 16
	csel	w25, w0, w25, ne
	tst	x22, 16
	add	w0, w25, 32
	csel	w25, w0, w25, ne
	tst	x22, 32
	add	w0, w25, 64
	csel	w25, w0, w25, ne
	tst	x22, 64
	add	w0, w25, 128
	csel	w25, w0, w25, ne
	tst	x22, 128
	add	w0, w25, 256
	csel	w25, w0, w25, ne
	tst	x22, 256
	add	w0, w25, 512
	csel	w25, w0, w25, ne
	tst	x22, 512
	add	w0, w25, 1024
	csel	w25, w0, w25, ne
	tst	x22, 1024
	add	w0, w25, 2048
	csel	w25, w0, w25, ne
	tst	x22, 2048
	add	w0, w25, 4096
	csel	w25, w0, w25, ne
	tst	x22, 4096
	add	w0, w25, 8192
	csel	w25, w0, w25, ne
	tbz	x22, 13, .L645
	add	w25, w25, 16384
	cbz	w1, .L647
.L646:
	add	w25, w25, 32768
.L647:
	ubfx	x0, x28, 1, 1
	str	x0, [sp, 160]
	mov	w24, w28
	ubfx	x30, x25, 1, 1
	tbz	x28, 1, .L2156
.L650:
	cmp	w30, 0
	mov	w2, 112
	mov	w0, 114
	csel	w0, w2, w0, ne
	mov	w1, 240
	str	w0, [sp, 112]
	mov	w0, 242
	csel	w0, w1, w0, ne
	mov	w2, 496
	str	w0, [sp, 120]
	mov	w0, 498
	csel	w0, w2, w0, ne
	mov	w1, 368
	str	w0, [sp, 128]
	mov	w0, 370
	csel	w0, w1, w0, ne
	mov	w2, 176
	str	w0, [sp, 136]
	mov	w0, 178
	csel	w0, w2, w0, ne
	mov	w1, 432
	str	w0, [sp, 192]
	mov	w0, 434
	csel	w0, w1, w0, ne
	str	w0, [sp, 144]
	mov	w0, 306
	mov	w8, 304
	csel	w8, w8, w0, ne
	mov	w0, 82
	mov	w9, 80
	csel	w9, w9, w0, ne
	mov	w0, 210
	mov	w10, 208
	csel	w10, w10, w0, ne
	mov	w0, 466
	mov	w11, 464
	csel	w11, w11, w0, ne
	mov	w0, 338
	mov	w12, 336
	csel	w12, w12, w0, ne
	mov	w0, 146
	mov	w13, 144
	csel	w13, w13, w0, ne
	mov	w0, 402
	mov	w14, 400
	csel	w14, w14, w0, ne
	mov	w0, 274
	mov	w15, 272
	csel	w15, w15, w0, ne
	mov	w0, 34
	mov	w5, 32
	csel	w5, w5, w0, ne
	mov	w0, 98
	mov	w2, 48
	mov	w6, 96
	csel	w6, w6, w0, ne
	mov	w0, 50
	csel	w0, w2, w0, ne
	mov	w1, 16
	str	w0, [sp, 104]
	mov	w0, 18
	csel	w0, w1, w0, ne
	str	w0, [sp, 96]
	mov	w0, 266
	mov	w2, 264
	mov	w1, 392
	csel	w3, w2, w0, ne
	mov	w0, 394
	csel	w0, w1, w0, ne
	mov	w2, 136
	str	w0, [sp, 312]
	mov	w0, 138
	csel	w0, w2, w0, ne
	mov	w1, 328
	str	w0, [sp, 308]
	mov	w0, 330
	csel	w0, w1, w0, ne
	mov	w2, 456
	str	w0, [sp, 304]
	mov	w0, 458
	csel	w0, w2, w0, ne
	mov	w1, 200
	str	w0, [sp, 300]
	mov	w0, 202
	csel	w0, w1, w0, ne
	mov	w2, 72
	str	w0, [sp, 296]
	mov	w0, 74
	csel	w0, w2, w0, ne
	mov	w1, 296
	str	w0, [sp, 292]
	mov	w0, 298
	csel	w0, w1, w0, ne
	mov	w2, 424
	str	w0, [sp, 288]
	mov	w0, 426
	csel	w0, w2, w0, ne
	mov	w1, 168
	str	w0, [sp, 284]
	mov	w0, 170
	csel	w0, w1, w0, ne
	mov	w2, 360
	str	w0, [sp, 280]
	mov	w0, 362
	csel	w0, w2, w0, ne
	mov	w1, 488
	str	w0, [sp, 276]
	mov	w0, 490
	csel	w0, w1, w0, ne
	mov	w2, 232
	str	w0, [sp, 272]
	mov	w0, 234
	csel	w0, w2, w0, ne
	mov	w1, 104
	str	w0, [sp, 268]
	mov	w0, 106
	csel	w0, w1, w0, ne
	mov	w2, 40
	str	w0, [sp, 264]
	mov	w0, 42
	csel	w0, w2, w0, ne
	mov	w1, 280
	str	w0, [sp, 260]
	mov	w0, 282
	csel	w0, w1, w0, ne
	mov	w2, 408
	str	w0, [sp, 256]
	mov	w0, 410
	csel	w0, w2, w0, ne
	mov	w1, 152
	str	w0, [sp, 252]
	mov	w0, 154
	csel	w0, w1, w0, ne
	mov	w2, 344
	str	w0, [sp, 248]
	mov	w0, 346
	csel	w0, w2, w0, ne
	mov	w1, 472
	str	w0, [sp, 244]
	mov	w0, 474
	csel	w0, w1, w0, ne
	mov	w2, 216
	str	w0, [sp, 240]
	mov	w0, 218
	csel	w0, w2, w0, ne
	mov	w1, 88
	str	w0, [sp, 236]
	mov	w0, 90
	csel	w0, w1, w0, ne
	mov	w2, 312
	str	w0, [sp, 232]
	mov	w0, 314
	csel	w0, w2, w0, ne
	mov	w1, 440
	str	w0, [sp, 228]
	mov	w0, 442
	csel	w0, w1, w0, ne
	mov	w2, 184
	str	w0, [sp, 224]
	mov	w0, 186
	csel	w0, w2, w0, ne
	mov	w1, 376
	str	w0, [sp, 220]
	mov	w0, 378
	csel	w0, w1, w0, ne
	mov	w2, 504
	str	w0, [sp, 216]
	mov	w0, 506
	csel	w0, w2, w0, ne
	mov	w1, 248
	str	w0, [sp, 212]
	mov	w0, 250
	csel	w0, w1, w0, ne
	mov	w2, 120
	str	w0, [sp, 208]
	mov	w0, 122
	csel	w0, w2, w0, ne
	mov	w1, 56
	str	w0, [sp, 204]
	mov	w0, 58
	csel	w0, w1, w0, ne
	mov	w2, 24
	str	w0, [sp, 200]
	mov	w0, 26
	csel	w0, w2, w0, ne
	mov	w1, 8
	str	w0, [sp, 196]
	mov	w0, 10
	csel	w0, w1, w0, ne
	str	w0, [sp, 184]
	mov	w0, 262
	mov	w2, 260
	mov	w1, 388
	csel	w4, w2, w0, ne
	mov	w0, 390
	csel	w0, w1, w0, ne
	mov	w2, 132
	str	w0, [sp, 560]
	mov	w0, 134
	csel	w0, w2, w0, ne
	mov	w1, 324
	str	w0, [sp, 556]
	mov	w0, 326
	csel	w0, w1, w0, ne
	mov	w2, 452
	str	w0, [sp, 552]
	mov	w0, 454
	csel	w0, w2, w0, ne
	mov	w1, 196
	str	w0, [sp, 548]
	mov	w0, 198
	csel	w0, w1, w0, ne
	mov	w2, 68
	str	w0, [sp, 544]
	mov	w0, 70
	csel	w0, w2, w0, ne
	mov	w1, 292
	str	w0, [sp, 540]
	mov	w0, 294
	csel	w0, w1, w0, ne
	mov	w2, 420
	str	w0, [sp, 536]
	mov	w0, 422
	csel	w0, w2, w0, ne
	mov	w1, 164
	str	w0, [sp, 532]
	mov	w0, 166
	csel	w0, w1, w0, ne
	mov	w2, 356
	str	w0, [sp, 528]
	mov	w0, 358
	csel	w0, w2, w0, ne
	mov	w1, 484
	str	w0, [sp, 524]
	mov	w0, 486
	csel	w0, w1, w0, ne
	mov	w2, 228
	str	w0, [sp, 520]
	mov	w0, 230
	csel	w0, w2, w0, ne
	mov	w1, 100
	str	w0, [sp, 516]
	mov	w0, 102
	csel	w0, w1, w0, ne
	mov	w2, 36
	str	w0, [sp, 512]
	mov	w0, 38
	csel	w0, w2, w0, ne
	mov	w1, 276
	str	w0, [sp, 508]
	mov	w0, 278
	csel	w0, w1, w0, ne
	mov	w2, 404
	str	w0, [sp, 504]
	mov	w0, 406
	csel	w0, w2, w0, ne
	mov	w1, 148
	str	w0, [sp, 500]
	mov	w0, 150
	csel	w0, w1, w0, ne
	mov	w2, 340
	str	w0, [sp, 496]
	mov	w0, 342
	csel	w0, w2, w0, ne
	mov	w1, 468
	str	w0, [sp, 492]
	mov	w0, 470
	csel	w0, w1, w0, ne
	mov	w2, 212
	str	w0, [sp, 488]
	mov	w0, 214
	csel	w0, w2, w0, ne
	mov	w1, 84
	str	w0, [sp, 484]
	mov	w0, 86
	csel	w0, w1, w0, ne
	mov	w2, 308
	str	w0, [sp, 480]
	mov	w0, 310
	csel	w0, w2, w0, ne
	mov	w1, 436
	str	w0, [sp, 476]
	mov	w0, 438
	csel	w0, w1, w0, ne
	mov	w2, 180
	str	w0, [sp, 472]
	mov	w0, 182
	csel	w0, w2, w0, ne
	mov	w1, 372
	str	w0, [sp, 468]
	mov	w0, 374
	csel	w0, w1, w0, ne
	mov	w2, 500
	str	w0, [sp, 464]
	mov	w0, 502
	csel	w0, w2, w0, ne
	mov	w1, 244
	str	w0, [sp, 460]
	mov	w0, 246
	csel	w0, w1, w0, ne
	mov	w2, 116
	str	w0, [sp, 456]
	mov	w0, 118
	csel	w0, w2, w0, ne
	mov	w1, 52
	str	w0, [sp, 452]
	mov	w0, 54
	csel	w0, w1, w0, ne
	mov	w2, 20
	str	w0, [sp, 448]
	mov	w0, 22
	csel	w0, w2, w0, ne
	mov	w1, 268
	str	w0, [sp, 444]
	mov	w0, 270
	csel	w0, w1, w0, ne
	mov	w2, 396
	str	w0, [sp, 440]
	mov	w0, 398
	csel	w0, w2, w0, ne
	mov	w1, 140
	str	w0, [sp, 436]
	mov	w0, 142
	csel	w0, w1, w0, ne
	mov	w2, 332
	str	w0, [sp, 432]
	mov	w0, 334
	csel	w0, w2, w0, ne
	mov	w1, 460
	str	w0, [sp, 428]
	mov	w0, 462
	csel	w0, w1, w0, ne
	mov	w2, 204
	str	w0, [sp, 424]
	mov	w0, 206
	csel	w0, w2, w0, ne
	mov	w1, 76
	str	w0, [sp, 420]
	mov	w0, 78
	csel	w0, w1, w0, ne
	mov	w2, 300
	str	w0, [sp, 416]
	mov	w0, 302
	csel	w0, w2, w0, ne
	mov	w1, 428
	str	w0, [sp, 412]
	mov	w0, 430
	csel	w0, w1, w0, ne
	mov	w2, 172
	str	w0, [sp, 408]
	mov	w0, 174
	csel	w0, w2, w0, ne
	mov	w1, 364
	str	w0, [sp, 404]
	mov	w0, 366
	csel	w0, w1, w0, ne
	mov	w2, 492
	str	w0, [sp, 400]
	mov	w0, 494
	csel	w0, w2, w0, ne
	mov	w1, 236
	str	w0, [sp, 396]
	mov	w0, 238
	csel	w0, w1, w0, ne
	mov	w2, 108
	str	w0, [sp, 392]
	mov	w0, 110
	csel	w0, w2, w0, ne
	mov	w1, 44
	str	w0, [sp, 388]
	mov	w0, 46
	csel	w0, w1, w0, ne
	mov	w2, 284
	str	w0, [sp, 384]
	mov	w0, 286
	csel	w0, w2, w0, ne
	mov	w1, 412
	str	w0, [sp, 380]
	mov	w0, 414
	csel	w0, w1, w0, ne
	mov	w2, 156
	str	w0, [sp, 376]
	mov	w0, 158
	csel	w0, w2, w0, ne
	mov	w1, 348
	str	w0, [sp, 372]
	mov	w0, 350
	csel	w0, w1, w0, ne
	mov	w2, 476
	str	w0, [sp, 368]
	mov	w0, 478
	csel	w0, w2, w0, ne
	mov	w1, 220
	str	w0, [sp, 364]
	mov	w0, 222
	csel	w0, w1, w0, ne
	mov	w2, 92
	str	w0, [sp, 360]
	mov	w0, 94
	csel	w0, w2, w0, ne
	mov	w1, 316
	str	w0, [sp, 356]
	mov	w0, 318
	csel	w0, w1, w0, ne
	mov	w2, 444
	str	w0, [sp, 352]
	mov	w0, 446
	csel	w0, w2, w0, ne
	mov	w1, 188
	str	w0, [sp, 348]
	mov	w0, 190
	csel	w0, w1, w0, ne
	mov	w2, 380
	str	w0, [sp, 344]
	mov	w0, 382
	csel	w0, w2, w0, ne
	mov	w1, 508
	str	w0, [sp, 340]
	mov	w0, 510
	csel	w0, w1, w0, ne
	mov	w2, 252
	str	w0, [sp, 336]
	mov	w0, 254
	csel	w0, w2, w0, ne
	mov	w1, 124
	str	w0, [sp, 332]
	mov	w0, 126
	csel	w0, w1, w0, ne
	mov	w2, 60
	str	w0, [sp, 328]
	mov	w0, 62
	csel	w0, w2, w0, ne
	mov	w1, 28
	str	w0, [sp, 324]
	mov	w0, 30
	csel	w0, w1, w0, ne
	mov	w2, 12
	str	w0, [sp, 320]
	mov	w0, 14
	csel	w0, w2, w0, ne
	mov	w1, 4
	str	w0, [sp, 316]
	mov	w0, 6
	csel	w0, w1, w0, ne
	str	w0, [sp, 176]
	mov	w0, 224
	mov	w7, 226
	csel	w7, w0, w7, ne
	mov	w0, 480
	mov	w1, 482
	csel	w20, w0, w1, ne
	mov	w0, 352
	mov	w1, 354
	csel	w21, w0, w1, ne
	mov	w0, 160
	mov	w1, 162
	csel	w22, w0, w1, ne
	mov	w0, 416
	mov	w1, 418
	csel	w23, w0, w1, ne
	mov	w0, 288
	mov	w1, 290
	csel	w26, w0, w1, ne
	mov	w0, 64
	mov	w1, 66
	csel	w16, w0, w1, ne
	mov	w0, 192
	mov	w1, 194
	csel	w17, w0, w1, ne
	mov	w0, 448
	mov	w1, 450
	csel	w18, w0, w1, ne
	mov	w0, 320
	mov	w1, 322
	csel	w19, w0, w1, ne
	mov	w0, 128
	mov	w27, 258
	mov	w1, 130
	csel	w1, w0, w1, ne
	mov	w0, 384
	mov	w2, 386
	csel	w2, w0, w2, ne
	mov	w0, 256
	csel	w0, w0, w27, ne
	ldr	w27, [sp, 152]
	csel	w28, wzr, w27, ne
	ubfx	x27, x24, 2, 1
	str	x27, [sp, 168]
	ubfx	x27, x25, 2, 1
	tbz	x24, 2, .L2157
.L652:
	cbz	w27, .L2047
	ubfx	x4, x24, 3, 1
	str	x4, [sp, 176]
	ubfx	x4, x25, 3, 1
	tbz	x24, 3, .L2158
.L654:
	cbz	w4, .L2048
	ubfx	x3, x24, 4, 1
	str	x3, [sp, 184]
	ubfx	x3, x25, 4, 1
	tbz	x24, 4, .L2159
.L656:
	cbz	w3, .L2049
	ubfx	x9, x24, 5, 1
	ubfx	x8, x25, 5, 1
	tbz	x24, 5, .L2160
.L658:
	cbz	w8, .L2050
	ubfx	x13, x24, 6, 1
	ubfx	x12, x25, 6, 1
	tbz	x24, 6, .L2161
.L660:
	cmp	w12, 0
	ubfx	x14, x24, 7, 1
	csel	w0, w0, w19, ne
	csel	w2, w2, w18, ne
	csel	w1, w1, w17, ne
	csel	w28, w28, w16, ne
	ubfx	x11, x25, 7, 1
	tbz	x24, 7, .L2162
.L662:
	cmp	w11, 0
	ubfx	x15, x24, 8, 1
	csel	w0, w0, w2, ne
	csel	w28, w28, w1, ne
	ubfx	x10, x25, 8, 1
	tbz	x24, 8, .L2163
.L664:
	cmp	w10, 0
	ubfx	x16, x24, 9, 1
	csel	w28, w28, w0, ne
	ubfx	x7, x25, 9, 1
	tbz	x24, 9, .L2164
.L666:
	cmp	w7, 0
	add	w0, w28, 512
	csel	w28, w0, w28, eq
	ubfx	x17, x24, 10, 1
	ubfx	x6, x25, 10, 1
	tbz	x24, 10, .L2165
.L668:
	cmp	w6, 0
	add	w0, w28, 1024
	csel	w28, w0, w28, eq
	ubfx	x18, x24, 11, 1
	ubfx	x5, x25, 11, 1
	tbz	x24, 11, .L2166
.L670:
	cmp	w5, 0
	add	w0, w28, 2048
	csel	w28, w0, w28, eq
	ubfx	x19, x24, 12, 1
	ubfx	x2, x25, 12, 1
	tbz	x24, 12, .L2167
.L672:
	cmp	w2, 0
	add	w0, w28, 4096
	csel	w28, w0, w28, eq
	ubfx	x20, x24, 13, 1
	ubfx	x1, x25, 13, 1
	tbz	x24, 13, .L2168
.L674:
	cmp	w1, 0
	add	w0, w28, 8192
	csel	w28, w0, w28, eq
	ubfx	x21, x24, 14, 1
	ubfx	x0, x25, 14, 1
	tbz	x24, 14, .L2169
.L676:
	cmp	w0, 0
	add	w22, w28, 16384
	csel	w28, w22, w28, eq
	asr	w25, w25, 15
	asr	w24, w24, 15
	cmp	w25, 0
	add	w22, w28, 32768
	cbz	w24, .L2170
.L678:
	csel	w28, w22, w28, eq
	b	.L679
	.p2align 2,,3
.L645:
	cbnz	w1, .L646
	cbnz	w25, .L647
	ldr	w30, [sp, 600]
.L617:
	ldr	w1, [sp, 568]
	mov	w0, 32767
	cmp	w1, w0
	ble	.L681
	asr	w0, w1, 1
	add	w0, w0, 32768
	str	w0, [sp, 568]
	ldr	x0, [sp, 568]
	tbz	x0, 0, .L684
.L2155:
	mov	w25, w28
	cbz	w28, .L617
	ubfx	x0, x30, 1, 1
	str	x0, [sp, 160]
	str	w28, [sp, 600]
	ubfx	x28, x25, 1, 1
	tbnz	x30, 1, .L586
.L2171:
	cmp	w28, 0
	mov	w2, 112
	mov	w0, 114
	csel	w0, w2, w0, eq
	mov	w1, 240
	str	w0, [sp, 112]
	mov	w0, 242
	csel	w0, w1, w0, eq
	mov	w2, 496
	str	w0, [sp, 120]
	mov	w0, 498
	csel	w0, w2, w0, eq
	mov	w1, 368
	str	w0, [sp, 128]
	mov	w0, 370
	csel	w0, w1, w0, eq
	mov	w2, 176
	str	w0, [sp, 136]
	mov	w0, 178
	csel	w0, w2, w0, eq
	mov	w1, 432
	str	w0, [sp, 192]
	mov	w0, 434
	csel	w0, w1, w0, eq
	str	w0, [sp, 144]
	mov	w0, 306
	mov	w8, 304
	csel	w8, w8, w0, eq
	mov	w0, 82
	mov	w9, 80
	csel	w9, w9, w0, eq
	mov	w0, 210
	mov	w10, 208
	csel	w10, w10, w0, eq
	mov	w0, 466
	mov	w11, 464
	csel	w11, w11, w0, eq
	mov	w0, 338
	mov	w12, 336
	csel	w12, w12, w0, eq
	mov	w0, 146
	mov	w13, 144
	csel	w13, w13, w0, eq
	mov	w0, 402
	mov	w14, 400
	csel	w14, w14, w0, eq
	mov	w0, 274
	mov	w15, 272
	csel	w15, w15, w0, eq
	mov	w0, 34
	mov	w5, 32
	csel	w5, w5, w0, eq
	mov	w0, 98
	mov	w2, 48
	mov	w6, 96
	csel	w6, w6, w0, eq
	mov	w0, 50
	csel	w0, w2, w0, eq
	mov	w1, 16
	str	w0, [sp, 104]
	mov	w0, 18
	csel	w0, w1, w0, eq
	str	w0, [sp, 96]
	mov	w0, 266
	mov	w2, 264
	mov	w1, 392
	csel	w3, w2, w0, eq
	mov	w0, 394
	csel	w0, w1, w0, eq
	mov	w2, 136
	str	w0, [sp, 312]
	mov	w0, 138
	csel	w0, w2, w0, eq
	mov	w1, 328
	str	w0, [sp, 308]
	mov	w0, 330
	csel	w0, w1, w0, eq
	mov	w2, 456
	str	w0, [sp, 304]
	mov	w0, 458
	csel	w0, w2, w0, eq
	mov	w1, 200
	str	w0, [sp, 300]
	mov	w0, 202
	csel	w0, w1, w0, eq
	mov	w2, 72
	str	w0, [sp, 296]
	mov	w0, 74
	csel	w0, w2, w0, eq
	mov	w1, 296
	str	w0, [sp, 292]
	mov	w0, 298
	csel	w0, w1, w0, eq
	mov	w2, 424
	str	w0, [sp, 288]
	mov	w0, 426
	csel	w0, w2, w0, eq
	mov	w1, 168
	str	w0, [sp, 284]
	mov	w0, 170
	csel	w0, w1, w0, eq
	mov	w2, 360
	str	w0, [sp, 280]
	mov	w0, 362
	csel	w0, w2, w0, eq
	mov	w1, 488
	str	w0, [sp, 276]
	mov	w0, 490
	csel	w0, w1, w0, eq
	mov	w2, 232
	str	w0, [sp, 272]
	mov	w0, 234
	csel	w0, w2, w0, eq
	mov	w1, 104
	str	w0, [sp, 268]
	mov	w0, 106
	csel	w0, w1, w0, eq
	mov	w2, 40
	str	w0, [sp, 264]
	mov	w0, 42
	csel	w0, w2, w0, eq
	mov	w1, 280
	str	w0, [sp, 260]
	mov	w0, 282
	csel	w0, w1, w0, eq
	mov	w2, 408
	str	w0, [sp, 256]
	mov	w0, 410
	csel	w0, w2, w0, eq
	mov	w1, 152
	str	w0, [sp, 252]
	mov	w0, 154
	csel	w0, w1, w0, eq
	mov	w2, 344
	str	w0, [sp, 248]
	mov	w0, 346
	csel	w0, w2, w0, eq
	mov	w1, 472
	str	w0, [sp, 244]
	mov	w0, 474
	csel	w0, w1, w0, eq
	mov	w2, 216
	str	w0, [sp, 240]
	mov	w0, 218
	csel	w0, w2, w0, eq
	mov	w1, 88
	str	w0, [sp, 236]
	mov	w0, 90
	csel	w0, w1, w0, eq
	mov	w2, 312
	str	w0, [sp, 232]
	mov	w0, 314
	csel	w0, w2, w0, eq
	mov	w1, 440
	str	w0, [sp, 228]
	mov	w0, 442
	csel	w0, w1, w0, eq
	mov	w2, 184
	str	w0, [sp, 224]
	mov	w0, 186
	csel	w0, w2, w0, eq
	mov	w1, 376
	str	w0, [sp, 220]
	mov	w0, 378
	csel	w0, w1, w0, eq
	mov	w2, 504
	str	w0, [sp, 216]
	mov	w0, 506
	csel	w0, w2, w0, eq
	mov	w1, 248
	str	w0, [sp, 212]
	mov	w0, 250
	csel	w0, w1, w0, eq
	mov	w2, 120
	str	w0, [sp, 208]
	mov	w0, 122
	csel	w0, w2, w0, eq
	mov	w1, 56
	str	w0, [sp, 204]
	mov	w0, 58
	csel	w0, w1, w0, eq
	mov	w2, 24
	str	w0, [sp, 200]
	mov	w0, 26
	csel	w0, w2, w0, eq
	mov	w1, 8
	str	w0, [sp, 196]
	mov	w0, 10
	csel	w0, w1, w0, eq
	str	w0, [sp, 184]
	mov	w0, 262
	mov	w2, 260
	mov	w1, 388
	csel	w4, w2, w0, eq
	mov	w0, 390
	csel	w0, w1, w0, eq
	mov	w2, 132
	str	w0, [sp, 560]
	mov	w0, 134
	csel	w0, w2, w0, eq
	mov	w1, 324
	str	w0, [sp, 556]
	mov	w0, 326
	csel	w0, w1, w0, eq
	mov	w2, 452
	str	w0, [sp, 552]
	mov	w0, 454
	csel	w0, w2, w0, eq
	mov	w1, 196
	str	w0, [sp, 548]
	mov	w0, 198
	csel	w0, w1, w0, eq
	mov	w2, 68
	str	w0, [sp, 544]
	mov	w0, 70
	csel	w0, w2, w0, eq
	mov	w1, 292
	str	w0, [sp, 540]
	mov	w0, 294
	csel	w0, w1, w0, eq
	mov	w2, 420
	str	w0, [sp, 536]
	mov	w0, 422
	csel	w0, w2, w0, eq
	mov	w1, 164
	str	w0, [sp, 532]
	mov	w0, 166
	csel	w0, w1, w0, eq
	mov	w2, 356
	str	w0, [sp, 528]
	mov	w0, 358
	csel	w0, w2, w0, eq
	mov	w1, 484
	str	w0, [sp, 524]
	mov	w0, 486
	csel	w0, w1, w0, eq
	mov	w2, 228
	str	w0, [sp, 520]
	mov	w0, 230
	csel	w0, w2, w0, eq
	mov	w1, 100
	str	w0, [sp, 516]
	mov	w0, 102
	csel	w0, w1, w0, eq
	mov	w2, 36
	str	w0, [sp, 512]
	mov	w0, 38
	csel	w0, w2, w0, eq
	mov	w1, 276
	str	w0, [sp, 508]
	mov	w0, 278
	csel	w0, w1, w0, eq
	mov	w2, 404
	str	w0, [sp, 504]
	mov	w0, 406
	csel	w0, w2, w0, eq
	mov	w1, 148
	str	w0, [sp, 500]
	mov	w0, 150
	csel	w0, w1, w0, eq
	mov	w2, 340
	str	w0, [sp, 496]
	mov	w0, 342
	csel	w0, w2, w0, eq
	mov	w1, 468
	str	w0, [sp, 492]
	mov	w0, 470
	csel	w0, w1, w0, eq
	mov	w2, 212
	str	w0, [sp, 488]
	mov	w0, 214
	csel	w0, w2, w0, eq
	mov	w1, 84
	str	w0, [sp, 484]
	mov	w0, 86
	csel	w0, w1, w0, eq
	mov	w2, 308
	str	w0, [sp, 480]
	mov	w0, 310
	csel	w0, w2, w0, eq
	mov	w1, 436
	str	w0, [sp, 476]
	mov	w0, 438
	csel	w0, w1, w0, eq
	mov	w2, 180
	str	w0, [sp, 472]
	mov	w0, 182
	csel	w0, w2, w0, eq
	mov	w1, 372
	str	w0, [sp, 468]
	mov	w0, 374
	csel	w0, w1, w0, eq
	mov	w2, 500
	str	w0, [sp, 464]
	mov	w0, 502
	csel	w0, w2, w0, eq
	mov	w1, 244
	str	w0, [sp, 460]
	mov	w0, 246
	csel	w0, w1, w0, eq
	mov	w2, 116
	str	w0, [sp, 456]
	mov	w0, 118
	csel	w0, w2, w0, eq
	mov	w1, 52
	str	w0, [sp, 452]
	mov	w0, 54
	csel	w0, w1, w0, eq
	mov	w2, 20
	str	w0, [sp, 448]
	mov	w0, 22
	csel	w0, w2, w0, eq
	mov	w1, 268
	str	w0, [sp, 444]
	mov	w0, 270
	csel	w0, w1, w0, eq
	mov	w2, 396
	str	w0, [sp, 440]
	mov	w0, 398
	csel	w0, w2, w0, eq
	mov	w1, 140
	str	w0, [sp, 436]
	mov	w0, 142
	csel	w0, w1, w0, eq
	mov	w2, 332
	str	w0, [sp, 432]
	mov	w0, 334
	csel	w0, w2, w0, eq
	mov	w1, 460
	str	w0, [sp, 428]
	mov	w0, 462
	csel	w0, w1, w0, eq
	mov	w2, 204
	str	w0, [sp, 424]
	mov	w0, 206
	csel	w0, w2, w0, eq
	mov	w1, 76
	str	w0, [sp, 420]
	mov	w0, 78
	csel	w0, w1, w0, eq
	mov	w2, 300
	str	w0, [sp, 416]
	mov	w0, 302
	csel	w0, w2, w0, eq
	mov	w1, 428
	str	w0, [sp, 412]
	mov	w0, 430
	csel	w0, w1, w0, eq
	mov	w2, 172
	str	w0, [sp, 408]
	mov	w0, 174
	csel	w0, w2, w0, eq
	mov	w1, 364
	str	w0, [sp, 404]
	mov	w0, 366
	csel	w0, w1, w0, eq
	mov	w2, 492
	str	w0, [sp, 400]
	mov	w0, 494
	csel	w0, w2, w0, eq
	mov	w1, 236
	str	w0, [sp, 396]
	mov	w0, 238
	csel	w0, w1, w0, eq
	mov	w2, 108
	str	w0, [sp, 392]
	mov	w0, 110
	csel	w0, w2, w0, eq
	mov	w1, 44
	str	w0, [sp, 388]
	mov	w0, 46
	csel	w0, w1, w0, eq
	mov	w2, 284
	str	w0, [sp, 384]
	mov	w0, 286
	csel	w0, w2, w0, eq
	mov	w1, 412
	str	w0, [sp, 380]
	mov	w0, 414
	csel	w0, w1, w0, eq
	mov	w2, 156
	str	w0, [sp, 376]
	mov	w0, 158
	csel	w0, w2, w0, eq
	mov	w1, 348
	str	w0, [sp, 372]
	mov	w0, 350
	csel	w0, w1, w0, eq
	mov	w2, 476
	str	w0, [sp, 368]
	mov	w0, 478
	csel	w0, w2, w0, eq
	mov	w1, 220
	str	w0, [sp, 364]
	mov	w0, 222
	csel	w0, w1, w0, eq
	mov	w2, 92
	str	w0, [sp, 360]
	mov	w0, 94
	csel	w0, w2, w0, eq
	mov	w1, 316
	str	w0, [sp, 356]
	mov	w0, 318
	csel	w0, w1, w0, eq
	mov	w2, 444
	str	w0, [sp, 352]
	mov	w0, 446
	csel	w0, w2, w0, eq
	mov	w1, 188
	str	w0, [sp, 348]
	mov	w0, 190
	csel	w0, w1, w0, eq
	mov	w2, 380
	str	w0, [sp, 344]
	mov	w0, 382
	csel	w0, w2, w0, eq
	mov	w1, 508
	str	w0, [sp, 340]
	mov	w0, 510
	csel	w0, w1, w0, eq
	mov	w2, 252
	str	w0, [sp, 336]
	mov	w0, 254
	csel	w0, w2, w0, eq
	mov	w1, 124
	str	w0, [sp, 332]
	mov	w0, 126
	csel	w0, w1, w0, eq
	mov	w2, 60
	str	w0, [sp, 328]
	mov	w0, 62
	csel	w0, w2, w0, eq
	mov	w1, 28
	str	w0, [sp, 324]
	mov	w0, 30
	csel	w0, w1, w0, eq
	mov	w2, 12
	str	w0, [sp, 320]
	mov	w0, 14
	csel	w0, w2, w0, eq
	mov	w1, 4
	str	w0, [sp, 316]
	mov	w0, 6
	csel	w0, w1, w0, eq
	str	w0, [sp, 176]
	mov	w0, 224
	mov	w7, 226
	csel	w7, w0, w7, eq
	mov	w0, 480
	mov	w1, 482
	csel	w20, w0, w1, eq
	mov	w0, 352
	mov	w1, 354
	csel	w21, w0, w1, eq
	mov	w0, 160
	mov	w1, 162
	csel	w22, w0, w1, eq
	mov	w0, 416
	mov	w1, 418
	csel	w23, w0, w1, eq
	mov	w0, 288
	mov	w1, 290
	csel	w24, w0, w1, eq
	mov	w0, 64
	mov	w1, 66
	csel	w16, w0, w1, eq
	mov	w0, 192
	mov	w1, 194
	csel	w17, w0, w1, eq
	mov	w0, 448
	mov	w1, 450
	csel	w18, w0, w1, eq
	mov	w0, 320
	mov	w1, 322
	csel	w19, w0, w1, eq
	mov	w0, 128
	mov	w26, 258
	mov	w1, 130
	csel	w1, w0, w1, eq
	mov	w0, 384
	ubfx	x27, x30, 2, 1
	mov	w2, 386
	csel	w2, w0, w2, eq
	mov	w0, 256
	csel	w0, w0, w26, eq
	ldr	w26, [sp, 152]
	str	x27, [sp, 168]
	ubfx	x27, x25, 2, 1
	csel	w26, wzr, w26, eq
	tbnz	x30, 2, .L588
.L2172:
	cbz	w27, .L589
.L2043:
	add	x20, sp, 480
	add	x21, sp, 496
	add	x22, sp, 512
	add	x24, sp, 528
	add	x26, sp, 544
	ldr	w19, [sp, 552]
	ldp	w3, w8, [x20, -8]
	str	w3, [sp, 144]
	ldr	w3, [sp, 468]
	mov	w0, w4
	str	w3, [sp, 192]
	ldr	w3, [sp, 464]
	str	w3, [sp, 136]
	ldr	w3, [sp, 460]
	str	w3, [sp, 128]
	ldr	w3, [sp, 456]
	ldp	w9, w10, [x20]
	str	w3, [sp, 120]
	ldp	w11, w12, [x21, -8]
	ldp	w13, w14, [x21]
	ldp	w15, w5, [x22, -8]
	ldp	w6, w7, [x22]
	ldp	w20, w21, [x24, -8]
	ldp	w22, w23, [x24]
	ldp	w17, w18, [x26]
	ldp	w24, w16, [x26, -8]
	ldr	w1, [sp, 556]
	ldr	w2, [sp, 560]
	ldr	w3, [sp, 452]
	ldr	w4, [sp, 436]
	str	w4, [sp, 312]
	ldr	w4, [sp, 432]
	str	w4, [sp, 308]
	ldr	w4, [sp, 428]
	str	w4, [sp, 304]
	ldr	w4, [sp, 424]
	str	w4, [sp, 300]
	ldr	w4, [sp, 420]
	str	w4, [sp, 296]
	ldr	w4, [sp, 416]
	str	w4, [sp, 292]
	ldr	w4, [sp, 412]
	str	w4, [sp, 288]
	ldr	w4, [sp, 408]
	str	w4, [sp, 284]
	ldr	w4, [sp, 404]
	str	w4, [sp, 280]
	ldr	w4, [sp, 400]
	str	w3, [sp, 112]
	ldr	w3, [sp, 448]
	str	w4, [sp, 276]
	ldr	w4, [sp, 396]
	str	w3, [sp, 104]
	ldr	w3, [sp, 444]
	str	w4, [sp, 272]
	ldr	w4, [sp, 392]
	str	w3, [sp, 96]
	str	w4, [sp, 268]
	ldr	w4, [sp, 388]
	ldr	w3, [sp, 440]
	str	w4, [sp, 264]
	ldr	w4, [sp, 384]
	str	w4, [sp, 260]
	ldr	w4, [sp, 380]
	str	w4, [sp, 256]
	ldr	w4, [sp, 376]
	str	w4, [sp, 252]
	ldr	w4, [sp, 372]
	str	w4, [sp, 248]
	ldr	w4, [sp, 368]
	str	w4, [sp, 244]
	ldr	w4, [sp, 364]
	str	w4, [sp, 240]
	ldr	w4, [sp, 360]
	str	w4, [sp, 236]
	ldr	w4, [sp, 356]
	str	w4, [sp, 232]
	ldr	w4, [sp, 352]
	str	w4, [sp, 228]
	ldr	w4, [sp, 348]
	str	w4, [sp, 224]
	ldr	w4, [sp, 344]
	str	w4, [sp, 220]
	ldr	w4, [sp, 340]
	str	w4, [sp, 216]
	ldr	w4, [sp, 336]
	str	w4, [sp, 212]
	ldr	w4, [sp, 332]
	str	w4, [sp, 208]
	ldr	w4, [sp, 328]
	str	w4, [sp, 204]
	ldr	w4, [sp, 324]
	str	w4, [sp, 200]
	ldr	w4, [sp, 320]
	ldr	w26, [sp, 176]
	str	w4, [sp, 196]
	ldr	w4, [sp, 316]
	str	w4, [sp, 184]
.L589:
	ubfx	x4, x30, 3, 1
	str	x4, [sp, 176]
	ubfx	x4, x25, 3, 1
	tbnz	x30, 3, .L590
.L2173:
	cbz	w4, .L591
.L2044:
	mov	w0, w3
	add	x1, sp, 264
	ldp	w3, w8, [sp, 224]
	str	w3, [sp, 144]
	ldr	w3, [sp, 220]
	add	x2, sp, 280
	add	x19, sp, 296
	str	w3, [sp, 192]
	ldr	w3, [sp, 216]
	str	w3, [sp, 136]
	ldr	w3, [sp, 212]
	str	w3, [sp, 128]
	ldr	w3, [sp, 208]
	ldp	w15, w5, [x1, -8]
	str	w3, [sp, 120]
	ldp	w6, w7, [x1]
	ldp	w20, w21, [x2, -8]
	ldp	w22, w23, [x2]
	ldp	w24, w16, [x19, -8]
	ldp	w17, w18, [x19]
	ldp	w9, w10, [sp, 232]
	ldp	w11, w12, [sp, 240]
	ldp	w13, w14, [sp, 248]
	ldr	w19, [sp, 304]
	ldr	w1, [sp, 308]
	ldr	w2, [sp, 312]
	ldr	w3, [sp, 204]
	ldr	w26, [sp, 184]
	str	w3, [sp, 112]
	ldr	w3, [sp, 200]
	str	w3, [sp, 104]
	ldr	w3, [sp, 196]
	str	w3, [sp, 96]
.L591:
	ubfx	x3, x30, 4, 1
	str	x3, [sp, 184]
	ubfx	x3, x25, 4, 1
	tbnz	x30, 4, .L592
.L2174:
	cbz	w3, .L593
.L2045:
	ldr	w26, [sp, 96]
	mov	w0, w15
	ldr	w5, [sp, 104]
	mov	w2, w14
	ldr	w6, [sp, 112]
	mov	w1, w13
	ldr	w7, [sp, 120]
	mov	w19, w12
	ldr	w20, [sp, 128]
	mov	w18, w11
	ldr	w21, [sp, 136]
	mov	w17, w10
	ldr	w23, [sp, 144]
	mov	w16, w9
	ldr	w22, [sp, 192]
	mov	w24, w8
.L593:
	ubfx	x9, x30, 5, 1
	ubfx	x8, x25, 5, 1
	tbnz	x30, 5, .L594
.L2175:
	cbz	w8, .L595
.L2046:
	mov	w0, w24
	mov	w2, w23
	mov	w1, w22
	mov	w19, w21
	mov	w18, w20
	mov	w17, w7
	mov	w16, w6
	mov	w26, w5
.L595:
	ubfx	x13, x30, 6, 1
	ubfx	x12, x25, 6, 1
	tbnz	x30, 6, .L596
.L2176:
	cmp	w12, 0
	ubfx	x14, x30, 7, 1
	csel	w0, w0, w19, eq
	csel	w2, w2, w18, eq
	csel	w1, w1, w17, eq
	csel	w26, w26, w16, eq
	ubfx	x11, x25, 7, 1
	tbnz	x30, 7, .L598
.L2177:
	cmp	w11, 0
	ubfx	x15, x30, 8, 1
	csel	w0, w0, w2, eq
	csel	w26, w26, w1, eq
	ubfx	x10, x25, 8, 1
	tbnz	x30, 8, .L600
.L2178:
	cmp	w10, 0
	ubfx	x16, x30, 9, 1
	csel	w26, w26, w0, eq
	ubfx	x7, x25, 9, 1
	tbnz	x30, 9, .L602
.L2179:
	add	w26, w26, w7, lsl 9
	ubfx	x17, x30, 10, 1
	ubfx	x6, x25, 10, 1
	tbnz	x30, 10, .L604
.L2180:
	add	w26, w26, w6, lsl 10
	ubfx	x18, x30, 11, 1
	ubfx	x5, x25, 11, 1
	tbnz	x30, 11, .L606
.L2181:
	add	w26, w26, w5, lsl 11
	ubfx	x19, x30, 12, 1
	ubfx	x2, x25, 12, 1
	tbnz	x30, 12, .L608
.L2182:
	add	w26, w26, w2, lsl 12
	ubfx	x20, x30, 13, 1
	ubfx	x1, x25, 13, 1
	tbnz	x30, 13, .L610
.L2183:
	add	w26, w26, w1, lsl 13
	ubfx	x21, x30, 14, 1
	ubfx	x0, x25, 14, 1
	tbnz	x30, 14, .L612
.L2184:
	add	w26, w26, w0, lsl 14
	asr	w25, w25, 15
	asr	w30, w30, 15
	cmp	w25, 0
	add	w22, w26, 32768
	cbnz	w30, .L614
.L2185:
	csel	w26, w22, w26, ne
.L615:
	ldr	w22, [sp, 160]
	mov	w23, 4
	cbz	w22, .L554
	cmp	w28, 0
	mov	w22, 6
	mov	w23, 4
	csel	w23, w22, w23, ne
	ldr	w22, [sp, 152]
	csel	w22, w22, wzr, ne
.L554:
	ldr	w24, [sp, 168]
	cbz	w24, .L555
	cmp	w27, 0
	csel	w22, w22, w23, eq
.L555:
	ldr	w23, [sp, 176]
	add	w4, w22, w4, lsl 3
	cmp	w23, 0
	csel	w22, w4, w22, ne
	ldr	w4, [sp, 184]
	add	w3, w22, w3, lsl 4
	cmp	w4, 0
	csel	w22, w3, w22, ne
	cmp	w9, 0
	add	w8, w22, w8, lsl 5
	csel	w22, w8, w22, ne
	cmp	w13, 0
	add	w12, w22, w12, lsl 6
	csel	w22, w12, w22, ne
	cmp	w14, 0
	add	w11, w22, w11, lsl 7
	csel	w22, w11, w22, ne
	cmp	w15, 0
	add	w10, w22, w10, lsl 8
	csel	w22, w10, w22, ne
	cmp	w16, 0
	add	w7, w22, w7, lsl 9
	csel	w22, w7, w22, ne
	cmp	w17, 0
	add	w6, w22, w6, lsl 10
	csel	w22, w6, w22, ne
	cmp	w18, 0
	add	w5, w22, w5, lsl 11
	csel	w22, w5, w22, ne
	cmp	w19, 0
	add	w2, w22, w2, lsl 12
	csel	w22, w2, w22, ne
	cmp	w20, 0
	add	w1, w22, w1, lsl 13
	csel	w22, w1, w22, ne
	cmp	w21, 0
	add	w0, w22, w0, lsl 14
	csel	w22, w0, w22, ne
	cbz	w30, .L568
	cmp	w25, 0
	add	w0, w22, 32768
	csel	w22, w0, w22, ne
.L568:
	and	w0, w22, 2
	mov	w25, 8
	tbz	x22, 1, .L569
	mov	w25, 12
	mov	w0, 4
.L569:
	tst	x22, 4
	and	w1, w22, 16384
	csel	w25, w25, w0, ne
	tst	x22, 8
	add	w0, w25, 16
	csel	w25, w0, w25, ne
	tst	x22, 16
	add	w0, w25, 32
	csel	w25, w0, w25, ne
	tst	x22, 32
	add	w0, w25, 64
	csel	w25, w0, w25, ne
	tst	x22, 64
	add	w0, w25, 128
	csel	w25, w0, w25, ne
	tst	x22, 128
	add	w0, w25, 256
	csel	w25, w0, w25, ne
	tst	x22, 256
	add	w0, w25, 512
	csel	w25, w0, w25, ne
	tst	x22, 512
	add	w0, w25, 1024
	csel	w25, w0, w25, ne
	tst	x22, 1024
	add	w0, w25, 2048
	csel	w25, w0, w25, ne
	tst	x22, 2048
	add	w0, w25, 4096
	csel	w25, w0, w25, ne
	tst	x22, 4096
	add	w0, w25, 8192
	csel	w25, w0, w25, ne
	tbz	x22, 13, .L581
	add	w25, w25, 16384
	cbz	w1, .L583
.L582:
	add	w25, w25, 32768
.L583:
	mov	w30, w26
	ubfx	x28, x25, 1, 1
	ubfx	x0, x30, 1, 1
	str	x0, [sp, 160]
	tbz	x30, 1, .L2171
.L586:
	cmp	w28, 0
	mov	w2, 112
	mov	w0, 114
	csel	w0, w2, w0, ne
	mov	w1, 240
	str	w0, [sp, 112]
	mov	w0, 242
	csel	w0, w1, w0, ne
	mov	w2, 496
	str	w0, [sp, 120]
	mov	w0, 498
	csel	w0, w2, w0, ne
	mov	w1, 368
	str	w0, [sp, 128]
	mov	w0, 370
	csel	w0, w1, w0, ne
	mov	w2, 176
	str	w0, [sp, 136]
	mov	w0, 178
	csel	w0, w2, w0, ne
	mov	w1, 432
	str	w0, [sp, 192]
	mov	w0, 434
	csel	w0, w1, w0, ne
	str	w0, [sp, 144]
	mov	w0, 306
	mov	w8, 304
	csel	w8, w8, w0, ne
	mov	w0, 82
	mov	w9, 80
	csel	w9, w9, w0, ne
	mov	w0, 210
	mov	w10, 208
	csel	w10, w10, w0, ne
	mov	w0, 466
	mov	w11, 464
	csel	w11, w11, w0, ne
	mov	w0, 338
	mov	w12, 336
	csel	w12, w12, w0, ne
	mov	w0, 146
	mov	w13, 144
	csel	w13, w13, w0, ne
	mov	w0, 402
	mov	w14, 400
	csel	w14, w14, w0, ne
	mov	w0, 274
	mov	w15, 272
	csel	w15, w15, w0, ne
	mov	w0, 34
	mov	w5, 32
	csel	w5, w5, w0, ne
	mov	w0, 98
	mov	w2, 48
	mov	w6, 96
	csel	w6, w6, w0, ne
	mov	w0, 50
	csel	w0, w2, w0, ne
	mov	w1, 16
	str	w0, [sp, 104]
	mov	w0, 18
	csel	w0, w1, w0, ne
	str	w0, [sp, 96]
	mov	w0, 266
	mov	w2, 264
	mov	w1, 392
	csel	w3, w2, w0, ne
	mov	w0, 394
	csel	w0, w1, w0, ne
	mov	w2, 136
	str	w0, [sp, 312]
	mov	w0, 138
	csel	w0, w2, w0, ne
	mov	w1, 328
	str	w0, [sp, 308]
	mov	w0, 330
	csel	w0, w1, w0, ne
	mov	w2, 456
	str	w0, [sp, 304]
	mov	w0, 458
	csel	w0, w2, w0, ne
	mov	w1, 200
	str	w0, [sp, 300]
	mov	w0, 202
	csel	w0, w1, w0, ne
	mov	w2, 72
	str	w0, [sp, 296]
	mov	w0, 74
	csel	w0, w2, w0, ne
	mov	w1, 296
	str	w0, [sp, 292]
	mov	w0, 298
	csel	w0, w1, w0, ne
	mov	w2, 424
	str	w0, [sp, 288]
	mov	w0, 426
	csel	w0, w2, w0, ne
	mov	w1, 168
	str	w0, [sp, 284]
	mov	w0, 170
	csel	w0, w1, w0, ne
	mov	w2, 360
	str	w0, [sp, 280]
	mov	w0, 362
	csel	w0, w2, w0, ne
	mov	w1, 488
	str	w0, [sp, 276]
	mov	w0, 490
	csel	w0, w1, w0, ne
	mov	w2, 232
	str	w0, [sp, 272]
	mov	w0, 234
	csel	w0, w2, w0, ne
	mov	w1, 104
	str	w0, [sp, 268]
	mov	w0, 106
	csel	w0, w1, w0, ne
	mov	w2, 40
	str	w0, [sp, 264]
	mov	w0, 42
	csel	w0, w2, w0, ne
	mov	w1, 280
	str	w0, [sp, 260]
	mov	w0, 282
	csel	w0, w1, w0, ne
	mov	w2, 408
	str	w0, [sp, 256]
	mov	w0, 410
	csel	w0, w2, w0, ne
	mov	w1, 152
	str	w0, [sp, 252]
	mov	w0, 154
	csel	w0, w1, w0, ne
	mov	w2, 344
	str	w0, [sp, 248]
	mov	w0, 346
	csel	w0, w2, w0, ne
	mov	w1, 472
	str	w0, [sp, 244]
	mov	w0, 474
	csel	w0, w1, w0, ne
	mov	w2, 216
	str	w0, [sp, 240]
	mov	w0, 218
	csel	w0, w2, w0, ne
	mov	w1, 88
	str	w0, [sp, 236]
	mov	w0, 90
	csel	w0, w1, w0, ne
	mov	w2, 312
	str	w0, [sp, 232]
	mov	w0, 314
	csel	w0, w2, w0, ne
	mov	w1, 440
	str	w0, [sp, 228]
	mov	w0, 442
	csel	w0, w1, w0, ne
	mov	w2, 184
	str	w0, [sp, 224]
	mov	w0, 186
	csel	w0, w2, w0, ne
	mov	w1, 376
	str	w0, [sp, 220]
	mov	w0, 378
	csel	w0, w1, w0, ne
	mov	w2, 504
	str	w0, [sp, 216]
	mov	w0, 506
	csel	w0, w2, w0, ne
	mov	w1, 248
	str	w0, [sp, 212]
	mov	w0, 250
	csel	w0, w1, w0, ne
	mov	w2, 120
	str	w0, [sp, 208]
	mov	w0, 122
	csel	w0, w2, w0, ne
	mov	w1, 56
	str	w0, [sp, 204]
	mov	w0, 58
	csel	w0, w1, w0, ne
	mov	w2, 24
	str	w0, [sp, 200]
	mov	w0, 26
	csel	w0, w2, w0, ne
	mov	w1, 8
	str	w0, [sp, 196]
	mov	w0, 10
	csel	w0, w1, w0, ne
	str	w0, [sp, 184]
	mov	w0, 262
	mov	w2, 260
	mov	w1, 388
	csel	w4, w2, w0, ne
	mov	w0, 390
	csel	w0, w1, w0, ne
	mov	w2, 132
	str	w0, [sp, 560]
	mov	w0, 134
	csel	w0, w2, w0, ne
	mov	w1, 324
	str	w0, [sp, 556]
	mov	w0, 326
	csel	w0, w1, w0, ne
	mov	w2, 452
	str	w0, [sp, 552]
	mov	w0, 454
	csel	w0, w2, w0, ne
	mov	w1, 196
	str	w0, [sp, 548]
	mov	w0, 198
	csel	w0, w1, w0, ne
	mov	w2, 68
	str	w0, [sp, 544]
	mov	w0, 70
	csel	w0, w2, w0, ne
	mov	w1, 292
	str	w0, [sp, 540]
	mov	w0, 294
	csel	w0, w1, w0, ne
	mov	w2, 420
	str	w0, [sp, 536]
	mov	w0, 422
	csel	w0, w2, w0, ne
	mov	w1, 164
	str	w0, [sp, 532]
	mov	w0, 166
	csel	w0, w1, w0, ne
	mov	w2, 356
	str	w0, [sp, 528]
	mov	w0, 358
	csel	w0, w2, w0, ne
	mov	w1, 484
	str	w0, [sp, 524]
	mov	w0, 486
	csel	w0, w1, w0, ne
	mov	w2, 228
	str	w0, [sp, 520]
	mov	w0, 230
	csel	w0, w2, w0, ne
	mov	w1, 100
	str	w0, [sp, 516]
	mov	w0, 102
	csel	w0, w1, w0, ne
	mov	w2, 36
	str	w0, [sp, 512]
	mov	w0, 38
	csel	w0, w2, w0, ne
	mov	w1, 276
	str	w0, [sp, 508]
	mov	w0, 278
	csel	w0, w1, w0, ne
	mov	w2, 404
	str	w0, [sp, 504]
	mov	w0, 406
	csel	w0, w2, w0, ne
	mov	w1, 148
	str	w0, [sp, 500]
	mov	w0, 150
	csel	w0, w1, w0, ne
	mov	w2, 340
	str	w0, [sp, 496]
	mov	w0, 342
	csel	w0, w2, w0, ne
	mov	w1, 468
	str	w0, [sp, 492]
	mov	w0, 470
	csel	w0, w1, w0, ne
	mov	w2, 212
	str	w0, [sp, 488]
	mov	w0, 214
	csel	w0, w2, w0, ne
	mov	w1, 84
	str	w0, [sp, 484]
	mov	w0, 86
	csel	w0, w1, w0, ne
	mov	w2, 308
	str	w0, [sp, 480]
	mov	w0, 310
	csel	w0, w2, w0, ne
	mov	w1, 436
	str	w0, [sp, 476]
	mov	w0, 438
	csel	w0, w1, w0, ne
	mov	w2, 180
	str	w0, [sp, 472]
	mov	w0, 182
	csel	w0, w2, w0, ne
	mov	w1, 372
	str	w0, [sp, 468]
	mov	w0, 374
	csel	w0, w1, w0, ne
	mov	w2, 500
	str	w0, [sp, 464]
	mov	w0, 502
	csel	w0, w2, w0, ne
	mov	w1, 244
	str	w0, [sp, 460]
	mov	w0, 246
	csel	w0, w1, w0, ne
	mov	w2, 116
	str	w0, [sp, 456]
	mov	w0, 118
	csel	w0, w2, w0, ne
	mov	w1, 52
	str	w0, [sp, 452]
	mov	w0, 54
	csel	w0, w1, w0, ne
	mov	w2, 20
	str	w0, [sp, 448]
	mov	w0, 22
	csel	w0, w2, w0, ne
	mov	w1, 268
	str	w0, [sp, 444]
	mov	w0, 270
	csel	w0, w1, w0, ne
	mov	w2, 396
	str	w0, [sp, 440]
	mov	w0, 398
	csel	w0, w2, w0, ne
	mov	w1, 140
	str	w0, [sp, 436]
	mov	w0, 142
	csel	w0, w1, w0, ne
	mov	w2, 332
	str	w0, [sp, 432]
	mov	w0, 334
	csel	w0, w2, w0, ne
	mov	w1, 460
	str	w0, [sp, 428]
	mov	w0, 462
	csel	w0, w1, w0, ne
	mov	w2, 204
	str	w0, [sp, 424]
	mov	w0, 206
	csel	w0, w2, w0, ne
	mov	w1, 76
	str	w0, [sp, 420]
	mov	w0, 78
	csel	w0, w1, w0, ne
	mov	w2, 300
	str	w0, [sp, 416]
	mov	w0, 302
	csel	w0, w2, w0, ne
	mov	w1, 428
	str	w0, [sp, 412]
	mov	w0, 430
	csel	w0, w1, w0, ne
	mov	w2, 172
	str	w0, [sp, 408]
	mov	w0, 174
	csel	w0, w2, w0, ne
	mov	w1, 364
	str	w0, [sp, 404]
	mov	w0, 366
	csel	w0, w1, w0, ne
	mov	w2, 492
	str	w0, [sp, 400]
	mov	w0, 494
	csel	w0, w2, w0, ne
	mov	w1, 236
	str	w0, [sp, 396]
	mov	w0, 238
	csel	w0, w1, w0, ne
	mov	w2, 108
	str	w0, [sp, 392]
	mov	w0, 110
	csel	w0, w2, w0, ne
	mov	w1, 44
	str	w0, [sp, 388]
	mov	w0, 46
	csel	w0, w1, w0, ne
	mov	w2, 284
	str	w0, [sp, 384]
	mov	w0, 286
	csel	w0, w2, w0, ne
	mov	w1, 412
	str	w0, [sp, 380]
	mov	w0, 414
	csel	w0, w1, w0, ne
	mov	w2, 156
	str	w0, [sp, 376]
	mov	w0, 158
	csel	w0, w2, w0, ne
	mov	w1, 348
	str	w0, [sp, 372]
	mov	w0, 350
	csel	w0, w1, w0, ne
	mov	w2, 476
	str	w0, [sp, 368]
	mov	w0, 478
	csel	w0, w2, w0, ne
	mov	w1, 220
	str	w0, [sp, 364]
	mov	w0, 222
	csel	w0, w1, w0, ne
	mov	w2, 92
	str	w0, [sp, 360]
	mov	w0, 94
	csel	w0, w2, w0, ne
	mov	w1, 316
	str	w0, [sp, 356]
	mov	w0, 318
	csel	w0, w1, w0, ne
	mov	w2, 444
	str	w0, [sp, 352]
	mov	w0, 446
	csel	w0, w2, w0, ne
	mov	w1, 188
	str	w0, [sp, 348]
	mov	w0, 190
	csel	w0, w1, w0, ne
	mov	w2, 380
	str	w0, [sp, 344]
	mov	w0, 382
	csel	w0, w2, w0, ne
	mov	w1, 508
	str	w0, [sp, 340]
	mov	w0, 510
	csel	w0, w1, w0, ne
	mov	w2, 252
	str	w0, [sp, 336]
	mov	w0, 254
	csel	w0, w2, w0, ne
	mov	w1, 124
	str	w0, [sp, 332]
	mov	w0, 126
	csel	w0, w1, w0, ne
	mov	w2, 60
	str	w0, [sp, 328]
	mov	w0, 62
	csel	w0, w2, w0, ne
	mov	w1, 28
	str	w0, [sp, 324]
	mov	w0, 30
	csel	w0, w1, w0, ne
	mov	w2, 12
	str	w0, [sp, 320]
	mov	w0, 14
	csel	w0, w2, w0, ne
	mov	w1, 4
	str	w0, [sp, 316]
	mov	w0, 6
	csel	w0, w1, w0, ne
	str	w0, [sp, 176]
	mov	w0, 224
	mov	w7, 226
	csel	w7, w0, w7, ne
	mov	w0, 480
	mov	w1, 482
	csel	w20, w0, w1, ne
	mov	w0, 352
	mov	w1, 354
	csel	w21, w0, w1, ne
	mov	w0, 160
	mov	w1, 162
	csel	w22, w0, w1, ne
	mov	w0, 416
	mov	w1, 418
	csel	w23, w0, w1, ne
	mov	w0, 288
	mov	w1, 290
	csel	w24, w0, w1, ne
	mov	w0, 64
	mov	w1, 66
	csel	w16, w0, w1, ne
	mov	w0, 192
	mov	w1, 194
	csel	w17, w0, w1, ne
	mov	w0, 448
	mov	w1, 450
	csel	w18, w0, w1, ne
	mov	w0, 320
	mov	w1, 322
	csel	w19, w0, w1, ne
	mov	w0, 128
	mov	w26, 258
	mov	w1, 130
	csel	w1, w0, w1, ne
	mov	w0, 384
	ubfx	x27, x30, 2, 1
	mov	w2, 386
	csel	w2, w0, w2, ne
	mov	w0, 256
	csel	w0, w0, w26, ne
	ldr	w26, [sp, 152]
	str	x27, [sp, 168]
	ubfx	x27, x25, 2, 1
	csel	w26, wzr, w26, ne
	tbz	x30, 2, .L2172
.L588:
	cbz	w27, .L2043
	ubfx	x4, x30, 3, 1
	str	x4, [sp, 176]
	ubfx	x4, x25, 3, 1
	tbz	x30, 3, .L2173
.L590:
	cbz	w4, .L2044
	ubfx	x3, x30, 4, 1
	str	x3, [sp, 184]
	ubfx	x3, x25, 4, 1
	tbz	x30, 4, .L2174
.L592:
	cbz	w3, .L2045
	ubfx	x9, x30, 5, 1
	ubfx	x8, x25, 5, 1
	tbz	x30, 5, .L2175
.L594:
	cbz	w8, .L2046
	ubfx	x13, x30, 6, 1
	ubfx	x12, x25, 6, 1
	tbz	x30, 6, .L2176
.L596:
	cmp	w12, 0
	ubfx	x14, x30, 7, 1
	csel	w0, w0, w19, ne
	csel	w2, w2, w18, ne
	csel	w1, w1, w17, ne
	csel	w26, w26, w16, ne
	ubfx	x11, x25, 7, 1
	tbz	x30, 7, .L2177
.L598:
	cmp	w11, 0
	ubfx	x15, x30, 8, 1
	csel	w0, w0, w2, ne
	csel	w26, w26, w1, ne
	ubfx	x10, x25, 8, 1
	tbz	x30, 8, .L2178
.L600:
	cmp	w10, 0
	ubfx	x16, x30, 9, 1
	csel	w26, w26, w0, ne
	ubfx	x7, x25, 9, 1
	tbz	x30, 9, .L2179
.L602:
	cmp	w7, 0
	add	w0, w26, 512
	csel	w26, w0, w26, eq
	ubfx	x17, x30, 10, 1
	ubfx	x6, x25, 10, 1
	tbz	x30, 10, .L2180
.L604:
	cmp	w6, 0
	add	w0, w26, 1024
	csel	w26, w0, w26, eq
	ubfx	x18, x30, 11, 1
	ubfx	x5, x25, 11, 1
	tbz	x30, 11, .L2181
.L606:
	cmp	w5, 0
	add	w0, w26, 2048
	csel	w26, w0, w26, eq
	ubfx	x19, x30, 12, 1
	ubfx	x2, x25, 12, 1
	tbz	x30, 12, .L2182
.L608:
	cmp	w2, 0
	add	w0, w26, 4096
	csel	w26, w0, w26, eq
	ubfx	x20, x30, 13, 1
	ubfx	x1, x25, 13, 1
	tbz	x30, 13, .L2183
.L610:
	cmp	w1, 0
	add	w0, w26, 8192
	csel	w26, w0, w26, eq
	ubfx	x21, x30, 14, 1
	ubfx	x0, x25, 14, 1
	tbz	x30, 14, .L2184
.L612:
	cmp	w0, 0
	add	w22, w26, 16384
	csel	w26, w22, w26, eq
	asr	w25, w25, 15
	asr	w30, w30, 15
	cmp	w25, 0
	add	w22, w26, 32768
	cbz	w30, .L2185
.L614:
	csel	w26, w22, w26, eq
	b	.L615
.L681:
	ldr	w0, [sp, 568]
	add	w0, w0, w0, lsr 31
	asr	w0, w0, 1
	str	w0, [sp, 568]
	cbnz	w0, .L683
	ldr	w28, [sp, 604]
.L553:
	ldr	w0, [sp, 592]
	asr	w0, w0, 1
	str	w0, [sp, 592]
	cbnz	w0, .L690
	ldr	x1, [sp, 584]
	adrp	x0, .LANCHOR0
	add	x0, x0, :lo12:.LANCHOR0
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, w28
	bne	.L733
.L691:
	ldr	x0, [sp, 584]
	add	x0, x0, 1
	str	x0, [sp, 584]
	cmp	x0, 16
	bne	.L413
.L1:
	ldr	w0, [sp, 576]
	ldp	x29, x30, [sp]
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x25, x26, [sp, 64]
	ldp	x27, x28, [sp, 80]
	add	sp, sp, 608
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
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
.L581:
	.cfi_restore_state
	cbnz	w1, .L582
	cbnz	w25, .L583
	ldr	w28, [sp, 600]
	mov	w30, w26
	b	.L585
.L687:
	cbnz	w30, .L550
	b	.L553
.L444:
	add	w16, w16, 32768
	mov	w18, w19
	b	.L2186
.L443:
	tbnz	x0, 14, .L444
	cbnz	w16, .L445
	ldr	w17, [sp, 192]
	mov	w18, w19
	b	.L447
.L2121:
	mov	w28, 0
	b	.L553
.L733:
	mov	w0, 1
	str	w0, [sp, 576]
	b	.L1
	.cfi_endproc
.LFE0:
	.size	_Z9long_funcv, .-_Z9long_funcv
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	b	_Z9long_funcv
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.section	.rodata
	.align	4
	.set	.LANCHOR0,. + 0
	.type	_ZL11SHIFT_TABLE, %object
	.size	_ZL11SHIFT_TABLE, 64
_ZL11SHIFT_TABLE:
	.word	1
	.word	2
	.word	4
	.word	8
	.word	16
	.word	32
	.word	64
	.word	128
	.word	256
	.word	512
	.word	1024
	.word	2048
	.word	4096
	.word	8192
	.word	16384
	.word	32768
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
