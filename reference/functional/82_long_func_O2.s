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
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	w0, 1
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	adrp	x20, .LANCHOR0
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	add	x22, x20, :lo12:.LANCHOR0
	add	x19, x22, 64
	str	x23, [sp, 48]
	.cfi_offset 23, -16
	bl	putint
	mov	w0, 10
	bl	putch
	mov	w8, 2
	mov	w9, w8
	mov	w0, 0
	mov	w7, 1
.L2:
	cmp	w9, w8
	bne	.L396
	cbz	w7, .L3
.L12:
	mov	w3, w7
	mov	w4, w7
.L20:
	mov	w1, w7
	mov	x5, x22
	mov	w2, w3
	mov	w7, 0
	b	.L15
.L398:
	cbnz	w6, .L14
.L376:
	ldr	w6, [x5]
	add	w7, w7, w6
.L14:
	add	w1, w1, w1, lsr 31
	add	w2, w2, w2, lsr 31
	add	x5, x5, 4
	asr	w1, w1, 1
	asr	w2, w2, 1
	cmp	x5, x19
	beq	.L397
.L15:
	and	w6, w2, 1
	tbnz	x1, 0, .L398
	cbnz	w6, .L376
	add	w1, w1, w1, lsr 31
	add	w2, w2, w2, lsr 31
	add	x5, x5, 4
	asr	w1, w1, 1
	asr	w2, w2, 1
	cmp	x5, x19
	bne	.L15
.L397:
	mov	x2, x22
	mov	w1, 0
	.p2align 3,,7
.L17:
	add	w6, w4, w4, lsr 31
	add	w5, w3, w3, lsr 31
	tbz	x4, 0, .L16
	tbz	x3, 0, .L16
	ldr	w3, [x2]
	add	w1, w1, w3
.L16:
	add	x2, x2, 4
	asr	w4, w6, 1
	asr	w3, w5, 1
	cmp	x19, x2
	bne	.L17
	lsl	w1, w1, 1
	mov	x4, x22
	mov	w2, 65535
	mov	w3, 0
	.p2align 3,,7
.L19:
	add	w6, w1, w1, lsr 31
	add	w5, w2, w2, lsr 31
	tbz	x1, 0, .L18
	tbz	x2, 0, .L18
	ldr	w1, [x4]
	add	w3, w3, w1
.L18:
	add	x4, x4, 4
	asr	w1, w6, 1
	asr	w2, w5, 1
	cmp	x4, x19
	bne	.L19
	cbz	w3, .L3
	mov	w4, w7
	b	.L20
.L3:
	asr	w8, w8, 1
	cbnz	w8, .L2
	bl	putint
	mov	w21, 2
	mov	w0, 10
	bl	putch
.L23:
	mov	w23, w21
	mov	w0, 1
	mov	w8, 2
	mov	w10, 32767
.L74:
	tbnz	x23, 0, .L399
	cbz	w8, .L24
.L46:
	mov	w9, w8
	mov	w7, w8
	mov	w8, 0
.L69:
	tbnz	x9, 0, .L400
.L48:
	cbz	w7, .L49
.L58:
	mov	w3, w7
	mov	w4, w7
	.p2align 3,,7
.L66:
	mov	w1, w7
	mov	x5, x22
	mov	w2, w3
	mov	w7, 0
	b	.L61
	.p2align 2,,3
.L402:
	cbnz	w6, .L60
.L380:
	ldr	w6, [x5]
	add	w7, w7, w6
.L60:
	add	w1, w1, w1, lsr 31
	add	w2, w2, w2, lsr 31
	add	x5, x5, 4
	asr	w1, w1, 1
	asr	w2, w2, 1
	cmp	x19, x5
	beq	.L401
.L61:
	and	w6, w2, 1
	tbnz	x1, 0, .L402
	cbnz	w6, .L380
	add	w1, w1, w1, lsr 31
	add	w2, w2, w2, lsr 31
	add	x5, x5, 4
	asr	w1, w1, 1
	asr	w2, w2, 1
	cmp	x19, x5
	bne	.L61
.L401:
	mov	x2, x22
	mov	w1, 0
	.p2align 3,,7
.L63:
	add	w6, w4, w4, lsr 31
	add	w5, w3, w3, lsr 31
	tbz	x4, 0, .L62
	tbz	x3, 0, .L62
	ldr	w3, [x2]
	add	w1, w1, w3
.L62:
	add	x2, x2, 4
	asr	w4, w6, 1
	asr	w3, w5, 1
	cmp	x19, x2
	bne	.L63
	lsl	w1, w1, 1
	mov	x4, x22
	mov	w3, 0
	mov	w2, 65535
	.p2align 3,,7
.L65:
	add	w6, w1, w1, lsr 31
	add	w5, w2, w2, lsr 31
	tbz	x1, 0, .L64
	tbz	x2, 0, .L64
	ldr	w1, [x4]
	add	w3, w3, w1
.L64:
	add	x4, x4, 4
	asr	w1, w6, 1
	asr	w2, w5, 1
	cmp	x19, x4
	bne	.L65
	cbz	w3, .L49
	mov	w4, w7
	b	.L66
.L49:
	cmp	w9, w10
	ble	.L67
	asr	w9, w9, 1
	add	w9, w9, 32768
	tbz	x9, 0, .L48
.L400:
	cbz	w7, .L49
	mov	w3, w7
	.p2align 3,,7
.L57:
	mov	x4, x22
	mov	w2, w3
	mov	w1, w8
	mov	w11, 0
	b	.L52
	.p2align 2,,3
.L404:
	cbnz	w5, .L51
.L379:
	ldr	w5, [x4]
	add	w11, w11, w5
.L51:
	add	w1, w1, w1, lsr 31
	add	w2, w2, w2, lsr 31
	add	x4, x4, 4
	asr	w1, w1, 1
	asr	w2, w2, 1
	cmp	x19, x4
	beq	.L403
.L52:
	and	w5, w2, 1
	tbnz	x1, 0, .L404
	cbnz	w5, .L379
	add	w1, w1, w1, lsr 31
	add	w2, w2, w2, lsr 31
	add	x4, x4, 4
	asr	w1, w1, 1
	asr	w2, w2, 1
	cmp	x19, x4
	bne	.L52
.L403:
	mov	x2, x22
	mov	w1, 0
	.p2align 3,,7
.L54:
	add	w5, w8, w8, lsr 31
	add	w4, w3, w3, lsr 31
	tbz	x8, 0, .L53
	tbz	x3, 0, .L53
	ldr	w3, [x2]
	add	w1, w1, w3
.L53:
	add	x2, x2, 4
	asr	w8, w5, 1
	asr	w3, w4, 1
	cmp	x19, x2
	bne	.L54
	lsl	w1, w1, 1
	mov	x4, x22
	mov	w3, 0
	mov	w2, 65535
	.p2align 3,,7
.L56:
	add	w6, w1, w1, lsr 31
	add	w5, w2, w2, lsr 31
	tbz	x1, 0, .L55
	tbz	x2, 0, .L55
	ldr	w1, [x4]
	add	w3, w3, w1
.L55:
	add	x4, x4, 4
	asr	w1, w6, 1
	asr	w2, w5, 1
	cmp	x19, x4
	bne	.L56
	mov	w8, w11
	cbnz	w3, .L57
	b	.L58
.L67:
	add	w9, w9, w9, lsr 31
	asr	w9, w9, 1
	cbnz	w9, .L69
.L24:
	asr	w23, w23, 1
	cbnz	w23, .L74
.L70:
	bl	putint
	add	w21, w21, 1
	mov	w0, 10
	bl	putch
	cmp	w21, 16
	bne	.L23
	add	x20, x20, :lo12:.LANCHOR0
	mov	x10, 0
	mov	w11, 32767
.L73:
	mov	w12, w10
	mov	w8, 1
	mov	w7, 2
	cbz	x10, .L124
.L122:
	tbnz	x12, 0, .L405
	cbz	w7, .L76
.L98:
	mov	w9, w7
	mov	w6, w7
	mov	w7, 0
.L121:
	tbnz	x9, 0, .L406
.L100:
	cbz	w6, .L101
.L110:
	mov	w2, w6
	mov	w3, w6
	.p2align 3,,7
.L118:
	mov	w0, w6
	mov	x4, x22
	mov	w1, w2
	mov	w6, 0
	b	.L113
	.p2align 2,,3
.L408:
	cbnz	w5, .L112
.L384:
	ldr	w5, [x4]
	add	w6, w6, w5
.L112:
	add	w0, w0, w0, lsr 31
	add	w1, w1, w1, lsr 31
	add	x4, x4, 4
	asr	w0, w0, 1
	asr	w1, w1, 1
	cmp	x4, x19
	beq	.L407
.L113:
	and	w5, w1, 1
	tbnz	x0, 0, .L408
	cbnz	w5, .L384
	add	w0, w0, w0, lsr 31
	add	w1, w1, w1, lsr 31
	add	x4, x4, 4
	asr	w0, w0, 1
	asr	w1, w1, 1
	cmp	x4, x19
	bne	.L113
.L407:
	mov	x1, x22
	mov	w0, 0
	.p2align 3,,7
.L115:
	add	w5, w3, w3, lsr 31
	add	w4, w2, w2, lsr 31
	tbz	x3, 0, .L114
	tbz	x2, 0, .L114
	ldr	w2, [x1]
	add	w0, w0, w2
.L114:
	add	x1, x1, 4
	asr	w3, w5, 1
	asr	w2, w4, 1
	cmp	x1, x19
	bne	.L115
	lsl	w0, w0, 1
	mov	x3, x22
	mov	w2, 0
	mov	w1, 65535
	.p2align 3,,7
.L117:
	add	w5, w0, w0, lsr 31
	add	w4, w1, w1, lsr 31
	tbz	x0, 0, .L116
	tbz	x1, 0, .L116
	ldr	w0, [x3]
	add	w2, w2, w0
.L116:
	add	x3, x3, 4
	asr	w0, w5, 1
	asr	w1, w4, 1
	cmp	x19, x3
	bne	.L117
	cbz	w2, .L101
	mov	w3, w6
	b	.L118
.L399:
	cbz	w8, .L128
	mov	w9, w8
	mov	w7, 0
.L47:
	tbnz	x9, 0, .L409
.L25:
	cbz	w0, .L26
.L35:
	mov	w3, w0
	mov	w4, w0
	.p2align 3,,7
.L43:
	mov	w1, w0
	mov	x5, x22
	mov	w2, w3
	mov	w0, 0
	b	.L38
	.p2align 2,,3
.L411:
	cbnz	w6, .L37
.L378:
	ldr	w6, [x5]
	add	w0, w0, w6
.L37:
	add	w1, w1, w1, lsr 31
	add	w2, w2, w2, lsr 31
	add	x5, x5, 4
	asr	w1, w1, 1
	asr	w2, w2, 1
	cmp	x19, x5
	beq	.L410
.L38:
	and	w6, w2, 1
	tbnz	x1, 0, .L411
	cbnz	w6, .L378
	add	w1, w1, w1, lsr 31
	add	w2, w2, w2, lsr 31
	add	x5, x5, 4
	asr	w1, w1, 1
	asr	w2, w2, 1
	cmp	x19, x5
	bne	.L38
.L410:
	mov	x2, x22
	mov	w1, 0
	.p2align 3,,7
.L40:
	add	w6, w4, w4, lsr 31
	add	w5, w3, w3, lsr 31
	tbz	x4, 0, .L39
	tbz	x3, 0, .L39
	ldr	w3, [x2]
	add	w1, w1, w3
.L39:
	add	x2, x2, 4
	asr	w4, w6, 1
	asr	w3, w5, 1
	cmp	x19, x2
	bne	.L40
	lsl	w1, w1, 1
	mov	x4, x22
	mov	w3, 0
	mov	w2, 65535
	.p2align 3,,7
.L42:
	add	w6, w1, w1, lsr 31
	add	w5, w2, w2, lsr 31
	tbz	x1, 0, .L41
	tbz	x2, 0, .L41
	ldr	w1, [x4]
	add	w3, w3, w1
.L41:
	add	x4, x4, 4
	asr	w1, w6, 1
	asr	w2, w5, 1
	cmp	x19, x4
	bne	.L42
	cbz	w3, .L26
	mov	w4, w0
	b	.L43
.L26:
	cmp	w9, w10
	ble	.L44
	asr	w9, w9, 1
	add	w9, w9, 32768
	tbz	x9, 0, .L25
.L409:
	cbz	w0, .L26
	mov	w3, w0
.L34:
	mov	x4, x22
	mov	w2, w3
	mov	w1, w7
	mov	w11, 0
	b	.L29
	.p2align 2,,3
.L413:
	cbnz	w5, .L28
.L377:
	ldr	w5, [x4]
	add	w11, w11, w5
.L28:
	add	w1, w1, w1, lsr 31
	add	w2, w2, w2, lsr 31
	add	x4, x4, 4
	asr	w1, w1, 1
	asr	w2, w2, 1
	cmp	x19, x4
	beq	.L412
.L29:
	and	w5, w2, 1
	tbnz	x1, 0, .L413
	cbnz	w5, .L377
	add	w1, w1, w1, lsr 31
	add	w2, w2, w2, lsr 31
	add	x4, x4, 4
	asr	w1, w1, 1
	asr	w2, w2, 1
	cmp	x19, x4
	bne	.L29
.L412:
	mov	x2, x22
	mov	w1, 0
	.p2align 3,,7
.L31:
	add	w5, w7, w7, lsr 31
	add	w4, w3, w3, lsr 31
	tbz	x7, 0, .L30
	tbz	x3, 0, .L30
	ldr	w3, [x2]
	add	w1, w1, w3
.L30:
	add	x2, x2, 4
	asr	w7, w5, 1
	asr	w3, w4, 1
	cmp	x19, x2
	bne	.L31
	lsl	w1, w1, 1
	mov	x4, x22
	mov	w3, 0
	mov	w2, 65535
	.p2align 3,,7
.L33:
	add	w6, w1, w1, lsr 31
	add	w5, w2, w2, lsr 31
	tbz	x1, 0, .L32
	tbz	x2, 0, .L32
	ldr	w1, [x4]
	add	w3, w3, w1
.L32:
	add	x4, x4, 4
	asr	w1, w6, 1
	asr	w2, w5, 1
	cmp	x19, x4
	bne	.L33
	mov	w7, w11
	cbnz	w3, .L34
	b	.L35
.L44:
	add	w9, w9, w9, lsr 31
	asr	w9, w9, 1
	cbnz	w9, .L47
	mov	w0, w7
	b	.L46
.L128:
	asr	w23, w23, 1
	mov	w0, 0
	cbnz	w23, .L74
	b	.L70
	.p2align 2,,3
.L101:
	cmp	w9, w11
	ble	.L119
	asr	w9, w9, 1
	add	w9, w9, 32768
	tbz	x9, 0, .L100
.L406:
	cbz	w6, .L101
	mov	w2, w6
.L109:
	mov	x3, x22
	mov	w1, w2
	mov	w0, w7
	mov	w13, 0
	b	.L104
	.p2align 2,,3
.L415:
	cbnz	w4, .L103
.L383:
	ldr	w4, [x3]
	add	w13, w13, w4
.L103:
	add	w0, w0, w0, lsr 31
	add	w1, w1, w1, lsr 31
	add	x3, x3, 4
	asr	w0, w0, 1
	asr	w1, w1, 1
	cmp	x19, x3
	beq	.L414
.L104:
	and	w4, w1, 1
	tbnz	x0, 0, .L415
	cbnz	w4, .L383
	add	w0, w0, w0, lsr 31
	add	w1, w1, w1, lsr 31
	add	x3, x3, 4
	asr	w0, w0, 1
	asr	w1, w1, 1
	cmp	x19, x3
	bne	.L104
.L414:
	mov	x1, x22
	mov	w0, 0
	.p2align 3,,7
.L106:
	add	w4, w7, w7, lsr 31
	add	w3, w2, w2, lsr 31
	tbz	x7, 0, .L105
	tbz	x2, 0, .L105
	ldr	w2, [x1]
	add	w0, w0, w2
.L105:
	add	x1, x1, 4
	asr	w7, w4, 1
	asr	w2, w3, 1
	cmp	x19, x1
	bne	.L106
	lsl	w0, w0, 1
	mov	x3, x22
	mov	w2, 0
	mov	w1, 65535
	.p2align 3,,7
.L108:
	add	w5, w0, w0, lsr 31
	add	w4, w1, w1, lsr 31
	tbz	x0, 0, .L107
	tbz	x1, 0, .L107
	ldr	w0, [x3]
	add	w2, w2, w0
.L107:
	add	x3, x3, 4
	asr	w0, w5, 1
	asr	w1, w4, 1
	cmp	x19, x3
	bne	.L108
	mov	w7, w13
	cbnz	w2, .L109
	b	.L110
.L119:
	add	w9, w9, w9, lsr 31
	asr	w9, w9, 1
	cbnz	w9, .L121
.L76:
	asr	w12, w12, 1
	cbnz	w12, .L122
.L421:
	ldr	w0, [x20, x10, lsl 2]
	cmp	w0, w8
	bne	.L141
.L124:
	add	x10, x10, 1
	cmp	x10, 16
	bne	.L73
	mov	w0, w23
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
.L405:
	.cfi_restore_state
	cbz	w7, .L135
	mov	w9, w7
	mov	w6, 0
.L99:
	tbnz	x9, 0, .L416
.L77:
	cbz	w8, .L78
.L87:
	mov	w2, w8
	mov	w3, w8
.L95:
	mov	w0, w8
	mov	x4, x22
	mov	w1, w2
	mov	w8, 0
	b	.L90
	.p2align 2,,3
.L418:
	cbnz	w5, .L89
.L382:
	ldr	w5, [x4]
	add	w8, w8, w5
.L89:
	add	w0, w0, w0, lsr 31
	add	w1, w1, w1, lsr 31
	add	x4, x4, 4
	asr	w0, w0, 1
	asr	w1, w1, 1
	cmp	x19, x4
	beq	.L417
.L90:
	and	w5, w1, 1
	tbnz	x0, 0, .L418
	cbnz	w5, .L382
	add	w0, w0, w0, lsr 31
	add	w1, w1, w1, lsr 31
	add	x4, x4, 4
	asr	w0, w0, 1
	asr	w1, w1, 1
	cmp	x19, x4
	bne	.L90
.L417:
	mov	x1, x22
	mov	w0, 0
	.p2align 3,,7
.L92:
	add	w5, w3, w3, lsr 31
	add	w4, w2, w2, lsr 31
	tbz	x3, 0, .L91
	tbz	x2, 0, .L91
	ldr	w2, [x1]
	add	w0, w0, w2
.L91:
	add	x1, x1, 4
	asr	w3, w5, 1
	asr	w2, w4, 1
	cmp	x19, x1
	bne	.L92
	lsl	w0, w0, 1
	mov	x3, x22
	mov	w2, 0
	mov	w1, 65535
	.p2align 3,,7
.L94:
	add	w5, w0, w0, lsr 31
	add	w4, w1, w1, lsr 31
	tbz	x0, 0, .L93
	tbz	x1, 0, .L93
	ldr	w0, [x3]
	add	w2, w2, w0
.L93:
	add	x3, x3, 4
	asr	w0, w5, 1
	asr	w1, w4, 1
	cmp	x19, x3
	bne	.L94
	cbz	w2, .L78
	mov	w3, w8
	b	.L95
.L78:
	cmp	w9, w11
	ble	.L96
	asr	w9, w9, 1
	add	w9, w9, 32768
	tbz	x9, 0, .L77
.L416:
	cbz	w8, .L78
	mov	w2, w8
.L86:
	mov	x3, x22
	mov	w1, w2
	mov	w0, w6
	mov	w13, 0
	b	.L81
	.p2align 2,,3
.L420:
	cbnz	w4, .L80
.L381:
	ldr	w4, [x3]
	add	w13, w13, w4
.L80:
	add	w0, w0, w0, lsr 31
	add	w1, w1, w1, lsr 31
	add	x3, x3, 4
	asr	w0, w0, 1
	asr	w1, w1, 1
	cmp	x19, x3
	beq	.L419
.L81:
	and	w4, w1, 1
	tbnz	x0, 0, .L420
	cbnz	w4, .L381
	add	w0, w0, w0, lsr 31
	add	w1, w1, w1, lsr 31
	add	x3, x3, 4
	asr	w0, w0, 1
	asr	w1, w1, 1
	cmp	x19, x3
	bne	.L81
.L419:
	mov	x1, x22
	mov	w0, 0
	.p2align 3,,7
.L83:
	add	w4, w6, w6, lsr 31
	add	w3, w2, w2, lsr 31
	tbz	x6, 0, .L82
	tbz	x2, 0, .L82
	ldr	w2, [x1]
	add	w0, w0, w2
.L82:
	add	x1, x1, 4
	asr	w6, w4, 1
	asr	w2, w3, 1
	cmp	x19, x1
	bne	.L83
	lsl	w0, w0, 1
	mov	x3, x22
	mov	w2, 0
	mov	w1, 65535
	.p2align 3,,7
.L85:
	add	w5, w0, w0, lsr 31
	add	w4, w1, w1, lsr 31
	tbz	x0, 0, .L84
	tbz	x1, 0, .L84
	ldr	w0, [x3]
	add	w2, w2, w0
.L84:
	add	x3, x3, 4
	asr	w0, w5, 1
	asr	w1, w4, 1
	cmp	x19, x3
	bne	.L85
	mov	w6, w13
	cbnz	w2, .L86
	b	.L87
.L96:
	add	w9, w9, w9, lsr 31
	asr	w9, w9, 1
	cbnz	w9, .L99
	mov	w8, w6
	b	.L98
.L135:
	asr	w12, w12, 1
	mov	w8, 0
	cbnz	w12, .L122
	b	.L421
	.p2align 2,,3
.L396:
	cbz	w7, .L3
	mov	w3, w7
	mov	w4, w0
.L11:
	mov	w1, w0
	mov	x5, x22
	mov	w2, w3
	mov	w0, 0
	b	.L6
.L423:
	cbnz	w6, .L5
.L375:
	ldr	w6, [x5]
	add	w0, w0, w6
.L5:
	add	w1, w1, w1, lsr 31
	add	w2, w2, w2, lsr 31
	add	x5, x5, 4
	asr	w1, w1, 1
	asr	w2, w2, 1
	cmp	x5, x19
	beq	.L422
.L6:
	and	w6, w2, 1
	tbnz	x1, 0, .L423
	cbnz	w6, .L375
	add	w1, w1, w1, lsr 31
	add	w2, w2, w2, lsr 31
	add	x5, x5, 4
	asr	w1, w1, 1
	asr	w2, w2, 1
	cmp	x5, x19
	bne	.L6
.L422:
	mov	x2, x22
	mov	w1, 0
.L8:
	add	w6, w4, w4, lsr 31
	add	w5, w3, w3, lsr 31
	tbz	x4, 0, .L7
	tbz	x3, 0, .L7
	ldr	w3, [x2]
	add	w1, w1, w3
.L7:
	add	x2, x2, 4
	asr	w4, w6, 1
	asr	w3, w5, 1
	cmp	x2, x19
	bne	.L8
	lsl	w1, w1, 1
	mov	x4, x22
	mov	w2, 65535
	mov	w3, 0
.L10:
	add	w6, w1, w1, lsr 31
	add	w5, w2, w2, lsr 31
	tbz	x1, 0, .L9
	tbz	x2, 0, .L9
	ldr	w1, [x4]
	add	w3, w3, w1
.L9:
	add	x4, x4, 4
	asr	w1, w6, 1
	asr	w2, w5, 1
	cmp	x4, x19
	bne	.L10
	cbz	w3, .L12
	mov	w4, w0
	b	.L11
.L141:
	mov	w23, 1
	mov	w0, w23
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldr	x23, [sp, 48]
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 23
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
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
	.align	3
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
