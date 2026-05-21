	.arch armv8-a
	.file	"87_many_params.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z4sortPii
	.type	_Z4sortPii, %function
_Z4sortPii:
.LFB0:
	.cfi_startproc
	cmp	w1, 1
	ble	.L1
	sub	w7, w1, #2
	sub	x6, x0, #4
	add	x7, x7, 2
	mov	x5, 1
	.p2align 3,,7
.L6:
	cmp	w1, w5
	ble	.L3
	mov	x2, x5
	.p2align 3,,7
.L5:
	ldr	w3, [x6, x5, lsl 2]
	ldr	w4, [x0, x2, lsl 2]
	cmp	w3, w4
	bge	.L4
	str	w4, [x6, x5, lsl 2]
	str	w3, [x0, x2, lsl 2]
.L4:
	add	x2, x2, 1
	cmp	w1, w2
	bgt	.L5
.L3:
	add	x5, x5, 1
	cmp	x5, x7
	bne	.L6
.L1:
	ret
	.cfi_endproc
.LFE0:
	.size	_Z4sortPii, .-_Z4sortPii
	.align	2
	.p2align 4,,11
	.global	_Z11param32_reciiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii
	.type	_Z11param32_reciiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii, %function
_Z11param32_reciiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -112]!
	.cfi_def_cfa_offset 112
	.cfi_offset 29, -112
	.cfi_offset 30, -104
	mov	w8, w0
	mov	w0, w1
	mov	x29, sp
	ldr	w9, [sp, 136]
	ldr	w10, [sp, 144]
	ldr	w11, [sp, 152]
	ldr	w12, [sp, 160]
	ldr	w13, [sp, 168]
	ldr	w14, [sp, 176]
	ldr	w15, [sp, 184]
	ldr	w16, [sp, 192]
	ldr	w17, [sp, 200]
	ldr	w18, [sp, 208]
	ldr	w30, [sp, 216]
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -96
	.cfi_offset 20, -88
	ldr	w19, [sp, 224]
	ldr	w20, [sp, 232]
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -80
	.cfi_offset 22, -72
	ldr	w21, [sp, 240]
	ldr	w22, [sp, 248]
	stp	x23, x24, [sp, 48]
	.cfi_offset 23, -64
	.cfi_offset 24, -56
	ldr	w23, [sp, 256]
	ldr	w24, [sp, 264]
	stp	x25, x26, [sp, 64]
	.cfi_offset 25, -48
	.cfi_offset 26, -40
	ldr	w25, [sp, 272]
	ldr	w26, [sp, 280]
	stp	x27, x28, [sp, 80]
	.cfi_offset 27, -32
	.cfi_offset 28, -24
	ldr	w27, [sp, 288]
	ldr	w28, [sp, 296]
	cbz	w8, .L14
	str	w8, [sp, 108]
	.p2align 3,,7
.L11:
	add	w1, w0, w2
	mov	w2, w3
	mov	w3, w4
	mov	w4, w5
	mov	w5, w6
	mov	w6, w7
	ldp	w0, w7, [sp, 108]
	ldr	w8, [sp, 120]
	subs	w0, w0, #1
	stp	w0, w8, [sp, 108]
	mov	w0, 51217
	ldr	w8, [sp, 128]
	movk	w0, 0x1135, lsl 16
	str	w8, [sp, 120]
	mov	w8, 1
	str	w9, [sp, 128]
	smull	x0, w1, w0
	movk	w8, 0x3b80, lsl 16
	mov	w9, w10
	mov	w10, w11
	mov	w11, w12
	mov	w12, w13
	asr	x0, x0, 58
	mov	w13, w14
	sub	w0, w0, w1, asr 31
	mov	w14, w15
	mov	w15, w16
	mov	w16, w17
	mov	w17, w18
	mov	w18, w30
	msub	w0, w0, w8, w1
	mov	w30, w19
	mov	w19, w20
	mov	w20, w21
	mov	w21, w22
	mov	w22, w23
	mov	w23, w24
	mov	w24, w25
	mov	w25, w26
	mov	w26, w27
	mov	w27, w28
	mov	w28, 0
	bne	.L11
.L14:
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x25, x26, [sp, 64]
	ldp	x27, x28, [sp, 80]
	ldp	x29, x30, [sp], 112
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
	.cfi_endproc
.LFE1:
	.size	_Z11param32_reciiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii, .-_Z11param32_reciiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii
	.align	2
	.p2align 4,,11
	.global	_Z11param32_arrPiS_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_
	.type	_Z11param32_arrPiS_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_, %function
_Z11param32_arrPiS_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -96]!
	.cfi_def_cfa_offset 96
	.cfi_offset 29, -96
	.cfi_offset 30, -88
	mov	x29, sp
	ldp	w8, w0, [x0]
	stp	x19, x20, [sp, 16]
	ldp	w9, w1, [x1]
	add	w0, w8, w0
	stp	x21, x22, [sp, 32]
	add	w0, w0, w9
	add	w0, w0, w1
	stp	x23, x24, [sp, 48]
	ldp	w8, w1, [x2]
	stp	x25, x26, [sp, 64]
	add	w0, w0, w8
	stp	x27, x28, [sp, 80]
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
	add	w0, w0, w1
	ldp	w2, w1, [x3]
	ldp	x27, x26, [sp, 96]
	add	w0, w0, w2
	ldp	x25, x24, [sp, 112]
	add	w0, w0, w1
	ldp	x23, x22, [sp, 128]
	ldp	x21, x20, [sp, 144]
	ldp	x19, x30, [sp, 160]
	ldp	x18, x17, [sp, 176]
	ldp	w28, w4, [x4]
	ldp	x16, x15, [sp, 192]
	add	w0, w0, w28
	add	w0, w0, w4
	ldp	w28, w4, [x5]
	ldp	w5, w6, [x6]
	add	w0, w0, w28
	add	w0, w0, w4
	add	w0, w0, w5
	ldp	w4, w5, [x7]
	add	w0, w0, w6
	ldp	x14, x13, [sp, 208]
	add	w0, w0, w4
	add	w0, w0, w5
	ldp	w4, w5, [x27]
	ldp	x12, x11, [sp, 224]
	add	w0, w0, w4
	add	w0, w0, w5
	ldp	w4, w5, [x26]
	ldp	x10, x9, [sp, 240]
	add	w0, w0, w4
	add	w0, w0, w5
	ldp	w4, w5, [x25]
	ldp	x8, x3, [sp, 256]
	add	w0, w0, w4
	add	w0, w0, w5
	ldp	w4, w5, [x24]
	ldp	x2, x1, [sp, 272]
	add	w0, w0, w4
	add	w0, w0, w5
	ldp	w4, w5, [x23]
	add	w0, w0, w4
	add	w0, w0, w5
	ldp	w4, w5, [x22]
	add	w0, w0, w4
	add	w0, w0, w5
	ldp	w4, w5, [x21]
	add	w0, w0, w4
	add	w0, w0, w5
	ldp	w4, w5, [x20]
	add	w0, w0, w4
	add	w0, w0, w5
	ldp	w4, w5, [x19]
	add	w0, w0, w4
	add	w0, w0, w5
	ldp	w4, w5, [x30]
	add	w0, w0, w4
	add	w0, w0, w5
	ldp	w4, w5, [x18]
	add	w0, w0, w4
	add	w0, w0, w5
	ldp	w4, w5, [x17]
	add	w0, w0, w4
	add	w0, w0, w5
	ldp	w4, w5, [x16]
	add	w0, w0, w4
	add	w0, w0, w5
	ldp	w4, w5, [x15]
	add	w0, w0, w4
	add	w0, w0, w5
	ldp	w4, w5, [x14]
	add	w0, w0, w4
	add	w0, w0, w5
	ldp	w4, w5, [x13]
	add	w0, w0, w4
	add	w0, w0, w5
	ldp	w4, w5, [x12]
	add	w0, w0, w4
	add	w0, w0, w5
	ldp	w4, w5, [x11]
	add	w0, w0, w4
	add	w0, w0, w5
	ldp	w4, w5, [x10]
	add	w0, w0, w4
	add	w0, w0, w5
	ldp	w4, w5, [x9]
	add	w0, w0, w4
	add	w0, w0, w5
	ldp	w4, w5, [x8]
	add	w0, w0, w4
	ldp	w4, w3, [x3]
	add	w0, w0, w5
	ldp	x19, x20, [sp, 16]
	add	w0, w0, w4
	add	w0, w0, w3
	ldp	w4, w3, [x2]
	ldp	w2, w1, [x1]
	add	w0, w0, w4
	add	w0, w0, w3
	add	w0, w0, w2
	add	w0, w0, w1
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
	.cfi_endproc
.LFE2:
	.size	_Z11param32_arrPiS_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_, .-_Z11param32_arrPiS_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_
	.align	2
	.p2align 4,,11
	.global	_Z7param16iiiiiiiiiiiiiiii
	.type	_Z7param16iiiiiiiiiiiiiiii, %function
_Z7param16iiiiiiiiiiiiiiii:
.LFB3:
	.cfi_startproc
	sub	sp, sp, #176
	.cfi_def_cfa_offset 176
	adrp	x8, :got:__stack_chk_guard
	mov	w9, w0
	mov	x18, 1
	mov	w17, w9
	stp	x29, x30, [sp, 80]
	.cfi_offset 29, -96
	.cfi_offset 30, -88
	add	x29, sp, 80
	ldr	x0, [x8, #:got_lo12:__stack_chk_guard]
	stp	x19, x20, [sp, 96]
	ldr	w11, [sp, 200]
	stp	x21, x22, [sp, 112]
	.cfi_offset 19, -80
	.cfi_offset 20, -72
	.cfi_offset 21, -64
	.cfi_offset 22, -56
	add	x19, sp, 8
	ldr	w12, [sp, 208]
	stp	x23, x24, [sp, 128]
	ldr	w13, [sp, 216]
	stp	x25, x26, [sp, 144]
	ldr	w14, [sp, 224]
	stp	x27, x28, [sp, 160]
	.cfi_offset 23, -48
	.cfi_offset 24, -40
	.cfi_offset 25, -32
	.cfi_offset 26, -24
	.cfi_offset 27, -16
	.cfi_offset 28, -8
	ldr	w15, [sp, 232]
	ldr	x8, [x0]
	str	x8, [sp, 72]
	mov	x8, 0
	ldr	w0, [sp, 176]
	stp	w9, w1, [sp, 8]
	stp	w2, w3, [sp, 16]
	stp	w4, w5, [sp, 24]
	stp	w6, w7, [sp, 32]
	str	w0, [sp, 40]
	ldr	w0, [sp, 184]
	str	w0, [sp, 44]
	ldr	w0, [sp, 192]
	str	w0, [sp, 48]
	stp	w11, w12, [sp, 52]
	stp	w13, w14, [sp, 60]
	str	w15, [sp, 68]
	.p2align 3,,7
.L26:
	add	x20, x18, 1
	add	x16, x19, x18, lsl 2
	mov	x0, x20
	b	.L24
	.p2align 2,,3
.L35:
	ldr	w17, [x16, -4]
	add	x0, x0, 1
.L24:
	add	x8, x19, x0, lsl 2
	ldr	w10, [x8, -4]
	cmp	w17, w10
	bge	.L22
	str	w10, [x16, -4]
	str	w17, [x8, -4]
.L22:
	cmp	w0, 16
	bne	.L35
	cmp	x20, 16
	beq	.L25
	add	x0, x19, x20, lsl 2
	mov	x18, x20
	ldr	w17, [x0, -4]
	b	.L26
	.p2align 2,,3
.L25:
	ldp	w10, w0, [sp, 8]
	ldp	w17, w26, [sp, 16]
	ldp	w22, w23, [sp, 24]
	ldp	w19, w27, [sp, 32]
	ldp	w21, w20, [sp, 40]
	ldp	w16, w25, [sp, 48]
	ldp	w30, w18, [sp, 56]
	ldp	w24, w28, [sp, 64]
	cbz	w10, .L21
	.p2align 3,,7
.L27:
	add	w8, w0, w17
	mov	w0, 51217
	movk	w0, 0x1135, lsl 16
	mov	w17, w26
	mov	w26, w22
	mov	w22, w23
	smull	x0, w8, w0
	mov	w23, w19
	mov	w19, w27
	mov	w27, w21
	mov	w21, w20
	mov	w20, w16
	asr	x0, x0, 58
	mov	w16, w25
	sub	w0, w0, w8, asr 31
	mov	w25, w30
	mov	w30, w18
	mov	w18, w24
	mov	w24, w28
	mov	w28, w9
	mov	w9, w1
	mov	w1, 1
	movk	w1, 0x3b80, lsl 16
	subs	w10, w10, #1
	msub	w0, w0, w1, w8
	ldr	w8, [sp, 184]
	mov	w1, w2
	mov	w2, w3
	mov	w3, w4
	mov	w4, w5
	mov	w5, w6
	mov	w6, w7
	ldr	w7, [sp, 176]
	str	w8, [sp, 176]
	ldr	w8, [sp, 192]
	str	w8, [sp, 184]
	str	w11, [sp, 192]
	mov	w11, w12
	mov	w12, w13
	mov	w13, w14
	mov	w14, w15
	mov	w15, 0
	bne	.L27
.L21:
	adrp	x1, :got:__stack_chk_guard
	ldr	x1, [x1, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 72]
	ldr	x2, [x1]
	subs	x3, x3, x2
	mov	x2, 0
	bne	.L36
	ldp	x29, x30, [sp, 80]
	ldp	x19, x20, [sp, 96]
	ldp	x21, x22, [sp, 112]
	ldp	x23, x24, [sp, 128]
	ldp	x25, x26, [sp, 144]
	ldp	x27, x28, [sp, 160]
	add	sp, sp, 176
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
.L36:
	.cfi_restore_state
	bl	__stack_chk_fail
	.cfi_endproc
.LFE3:
	.size	_Z7param16iiiiiiiiiiiiiiii, .-_Z7param16iiiiiiiiiiiiiiii
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB4:
	.cfi_startproc
	stp	x29, x30, [sp, -96]!
	.cfi_def_cfa_offset 96
	.cfi_offset 29, -96
	.cfi_offset 30, -88
	adrp	x0, :got:__stack_chk_guard
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -80
	.cfi_offset 20, -72
	mov	w19, 8848
	stp	x21, x22, [sp, 32]
	stp	x23, x24, [sp, 48]
	stp	x25, x26, [sp, 64]
	stp	x27, x28, [sp, 80]
	sub	sp, sp, #496
	.cfi_def_cfa_offset 592
	.cfi_offset 21, -64
	.cfi_offset 22, -56
	.cfi_offset 23, -48
	.cfi_offset 24, -40
	.cfi_offset 25, -32
	.cfi_offset 26, -24
	.cfi_offset 27, -16
	.cfi_offset 28, -8
	add	x20, sp, 240
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 488]
	mov	x1, 0
	bl	getint
	mov	w21, w0
	bl	getint
	mov	w22, w0
	bl	getint
	mov	w23, w0
	bl	getint
	mov	w24, w0
	bl	getint
	mov	w26, w0
	bl	getint
	mov	w28, w0
	bl	getint
	str	w0, [sp, 220]
	bl	getint
	str	w0, [sp, 216]
	bl	getint
	str	w0, [sp, 212]
	bl	getint
	str	w0, [sp, 208]
	bl	getint
	str	w0, [sp, 204]
	bl	getint
	str	w0, [sp, 200]
	bl	getint
	str	w0, [sp, 196]
	bl	getint
	mov	w27, w0
	bl	getint
	mov	w25, w0
	bl	getint
	str	w27, [sp, 40]
	movi	v0.4s, 0
	str	w25, [sp, 48]
	ldp	w1, w2, [sp, 196]
	str	w2, [sp, 24]
	ldp	w3, w4, [sp, 204]
	str	w4, [sp, 8]
	ldp	w5, w7, [sp, 212]
	str	w5, [sp]
	str	w3, [sp, 16]
	mov	w8, w0
	str	w1, [sp, 32]
	mov	w3, w24
	ldr	w6, [sp, 220]
	mov	w2, w23
	stp	q0, q0, [x20]
	mov	w1, w22
	mov	w0, w21
	stp	q0, q0, [x20, 32]
	mov	w5, w28
	mov	w4, w26
	str	w8, [sp, 56]
	str	w19, [sp, 236]
	stp	q0, q0, [x20, 64]
	stp	q0, q0, [x20, 96]
	stp	q0, q0, [x20, 128]
	stp	q0, q0, [x20, 160]
	stp	q0, q0, [x20, 192]
	str	q0, [x20, 224]
	str	xzr, [x20, 240]
	bl	_Z7param16iiiiiiiiiiiiiiii
	mov	w2, w0
	add	x0, sp, 232
	mov	w1, w19
	mov	x8, x0
	add	x3, sp, 480
	str	w2, [sp, 232]
	b	.L39
	.p2align 2,,3
.L42:
	ldr	w1, [x8, 4]
.L39:
	ldr	w2, [x8]
	sub	w1, w1, #1
	add	x8, x8, 8
	str	w1, [x8]
	sub	w1, w2, #2
	str	w1, [x8, 4]
	cmp	x8, x3
	bne	.L42
	add	x14, sp, 352
	add	x13, sp, 344
	add	x12, sp, 336
	add	x11, sp, 328
	add	x10, sp, 320
	add	x9, sp, 312
	add	x15, sp, 304
	add	x16, sp, 296
	add	x19, sp, 392
	mov	x1, x20
	add	x2, sp, 248
	add	x17, sp, 408
	add	x18, sp, 400
	add	x7, sp, 288
	add	x6, sp, 280
	add	x5, sp, 272
	add	x4, sp, 264
	add	x3, sp, 256
	stp	x16, x15, [sp]
	add	x15, sp, 424
	add	x16, sp, 416
	stp	x9, x10, [sp, 16]
	add	x9, sp, 472
	add	x10, sp, 464
	stp	x11, x12, [sp, 32]
	add	x11, sp, 456
	add	x12, sp, 448
	stp	x13, x14, [sp, 48]
	add	x13, sp, 440
	add	x14, sp, 432
	stp	x19, x18, [sp, 96]
	add	x19, sp, 384
	str	x19, [sp, 88]
	add	x19, sp, 376
	str	x19, [sp, 80]
	add	x19, sp, 368
	str	x19, [sp, 72]
	add	x19, sp, 360
	str	x19, [sp, 64]
	str	x17, [sp, 112]
	stp	x16, x15, [sp, 120]
	stp	x14, x13, [sp, 136]
	stp	x12, x11, [sp, 152]
	stp	x10, x9, [sp, 168]
	str	x8, [sp, 184]
	bl	_Z11param32_arrPiS_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_
	bl	putint
	mov	w0, 10
	bl	putch
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 488]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L43
	add	sp, sp, 496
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
.L43:
	.cfi_restore_state
	bl	__stack_chk_fail
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
