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
	cmp	x7, x5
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
	sub	sp, sp, #96
	.cfi_def_cfa_offset 96
	fmov	s0, w0
	fmov	s4, w4
	fmov	s1, w1
	mov	v27.16b, v0.16b
	mov	w1, 2
	stp	x29, x30, [sp, 80]
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	add	x29, sp, 80
	fmov	s5, w5
	ldr	s16, [sp, 96]
	ldr	s20, [sp, 128]
	fmov	s2, w2
	mov	v26.16b, v4.16b
	ldr	s17, [sp, 104]
	mov	v25.16b, v16.16b
	ldr	s21, [sp, 136]
	mov	v24.16b, v20.16b
	ldr	s18, [sp, 112]
	ins	v27.s[1], v1.s[0]
	ldr	s22, [sp, 144]
	ins	v26.s[1], v5.s[0]
	ldr	s19, [sp, 120]
	ins	v25.s[1], v17.s[0]
	ldr	s23, [sp, 152]
	ins	v24.s[1], v21.s[0]
	adrp	x2, :got:__stack_chk_guard
	fmov	s6, w6
	fmov	s3, w3
	ins	v27.s[2], v2.s[0]
	mov	w3, w0
	ins	v26.s[2], v6.s[0]
	mov	x0, sp
	ins	v25.s[2], v18.s[0]
	ins	v24.s[2], v22.s[0]
	fmov	s7, w7
	ins	v27.s[3], v3.s[0]
	ins	v26.s[3], v7.s[0]
	ins	v25.s[3], v19.s[0]
	ins	v24.s[3], v23.s[0]
	ldr	x2, [x2, #:got_lo12:__stack_chk_guard]
	ldr	x4, [x2]
	str	x4, [sp, 72]
	mov	x4, 0
	stp	q27, q26, [sp]
	stp	q25, q24, [sp, 32]
	.p2align 3,,7
.L39:
	ldr	w2, [x0, 4]
	cmp	w3, w2
	bge	.L22
	stp	w2, w3, [x0]
.L22:
	cmp	w1, 16
	beq	.L23
	ldr	w2, [x0]
	ldr	w3, [x0, 8]
	cmp	w3, w2
	ble	.L24
	str	w3, [x0]
	str	w2, [x0, 8]
.L24:
	cmp	w1, 15
	beq	.L25
	ldr	w2, [x0]
	ldr	w3, [x0, 12]
	cmp	w2, w3
	bge	.L26
	str	w3, [x0]
	str	w2, [x0, 12]
.L26:
	cmp	w1, 14
	beq	.L25
	ldr	w2, [x0]
	ldr	w3, [x0, 16]
	cmp	w2, w3
	bge	.L27
	str	w3, [x0]
	str	w2, [x0, 16]
.L27:
	cmp	w1, 13
	beq	.L25
	ldr	w2, [x0]
	ldr	w3, [x0, 20]
	cmp	w2, w3
	bge	.L28
	str	w3, [x0]
	str	w2, [x0, 20]
.L28:
	cmp	w1, 12
	beq	.L25
	ldr	w2, [x0]
	ldr	w3, [x0, 24]
	cmp	w2, w3
	bge	.L29
	str	w3, [x0]
	str	w2, [x0, 24]
.L29:
	cmp	w1, 11
	beq	.L25
	ldr	w2, [x0]
	ldr	w3, [x0, 28]
	cmp	w2, w3
	bge	.L30
	str	w3, [x0]
	str	w2, [x0, 28]
.L30:
	cmp	w1, 10
	beq	.L25
	ldr	w2, [x0]
	ldr	w3, [x0, 32]
	cmp	w2, w3
	bge	.L31
	str	w3, [x0]
	str	w2, [x0, 32]
.L31:
	cmp	w1, 9
	beq	.L25
	ldr	w2, [x0]
	ldr	w3, [x0, 36]
	cmp	w2, w3
	bge	.L32
	str	w3, [x0]
	str	w2, [x0, 36]
.L32:
	cmp	w1, 8
	beq	.L25
	ldr	w2, [x0]
	ldr	w3, [x0, 40]
	cmp	w2, w3
	bge	.L33
	str	w3, [x0]
	str	w2, [x0, 40]
.L33:
	cmp	w1, 7
	beq	.L25
	ldr	w2, [x0]
	ldr	w3, [x0, 44]
	cmp	w2, w3
	bge	.L34
	str	w3, [x0]
	str	w2, [x0, 44]
.L34:
	cmp	w1, 6
	beq	.L25
	ldr	w2, [x0]
	ldr	w3, [x0, 48]
	cmp	w2, w3
	bge	.L35
	str	w3, [x0]
	str	w2, [x0, 48]
.L35:
	cmp	w1, 5
	beq	.L25
	ldr	w2, [x0]
	ldr	w3, [x0, 52]
	cmp	w2, w3
	bge	.L36
	str	w3, [x0]
	str	w2, [x0, 52]
.L36:
	cmp	w1, 4
	beq	.L25
	ldr	w2, [x0]
	ldr	w3, [x0, 56]
	cmp	w2, w3
	bge	.L37
	str	w3, [x0]
	str	w2, [x0, 56]
.L37:
	cmp	w1, 3
	beq	.L25
	ldr	w2, [x0]
	ldr	w3, [x0, 60]
	cmp	w3, w2
	ble	.L38
	str	w3, [x0]
	str	w2, [x0, 60]
.L38:
	add	w1, w1, 1
	add	x0, x0, 4
	cmp	w1, 17
	beq	.L23
	ldr	w3, [x0]
	b	.L39
	.p2align 2,,3
.L25:
	add	x0, x0, 4
	add	w1, w1, 1
	ldr	w3, [x0]
	b	.L39
	.p2align 2,,3
.L23:
	ldp	w2, w0, [sp]
	ldp	w4, w5, [sp, 8]
	ldp	w6, w3, [sp, 16]
	ldp	w7, w8, [sp, 24]
	ldp	w9, w10, [sp, 32]
	ldp	w11, w12, [sp, 40]
	ldp	w13, w14, [sp, 48]
	ldp	w15, w16, [sp, 56]
	cbz	w2, .L21
	mov	w18, 51217
	mov	w17, 1
	movk	w18, 0x1135, lsl 16
	movk	w17, 0x3b80, lsl 16
	.p2align 3,,7
.L40:
	add	w1, w0, w4
	subs	w2, w2, #1
	mov	w4, w5
	mov	w5, w6
	mov	w6, w3
	mov	w3, w7
	smull	x0, w1, w18
	mov	w7, w8
	mov	w8, w9
	mov	w9, w10
	mov	w10, w11
	mov	w11, w12
	asr	x0, x0, 58
	mov	w12, w13
	sub	w0, w0, w1, asr 31
	mov	w13, w14
	mov	w14, w15
	mov	w15, w16
	fmov	w16, s0
	fmov	s0, s1
	msub	w0, w0, w17, w1
	fmov	s1, s2
	fmov	s2, s3
	fmov	s3, s4
	fmov	s4, s5
	fmov	s5, s6
	fmov	s6, s7
	fmov	s7, s16
	fmov	s16, s17
	fmov	s17, s18
	fmov	s18, s19
	fmov	s19, s20
	fmov	s20, s21
	fmov	s21, s22
	fmov	s22, s23
	fmov	s23, wzr
	bne	.L40
.L21:
	adrp	x1, :got:__stack_chk_guard
	ldr	x1, [x1, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 72]
	ldr	x2, [x1]
	subs	x3, x3, x2
	mov	x2, 0
	bne	.L94
	ldp	x29, x30, [sp, 80]
	add	sp, sp, 96
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
.L94:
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
	stp	x21, x22, [sp, 32]
	stp	x23, x24, [sp, 48]
	stp	x25, x26, [sp, 64]
	stp	x27, x28, [sp, 80]
	sub	sp, sp, #496
	.cfi_def_cfa_offset 592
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
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 488]
	mov	x1, 0
	bl	getint
	mov	w19, w0
	bl	getint
	mov	w20, w0
	bl	getint
	mov	w21, w0
	bl	getint
	mov	w23, w0
	bl	getint
	mov	w25, w0
	bl	getint
	mov	w27, w0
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
	mov	w28, w0
	bl	getint
	mov	w26, w0
	bl	getint
	mov	w24, w0
	bl	getint
	mov	w22, w0
	bl	getint
	str	w28, [sp, 24]
	ldp	w3, w7, [sp, 212]
	str	w3, [sp]
	ldr	w6, [sp, 220]
	mov	w5, w27
	ldp	w1, w2, [sp, 204]
	str	w2, [sp, 8]
	str	w1, [sp, 16]
	mov	w2, w21
	str	w26, [sp, 32]
	mov	w1, w20
	str	w24, [sp, 40]
	mov	w4, w25
	str	w22, [sp, 48]
	mov	w3, w23
	str	w0, [sp, 56]
	mov	w0, w19
	add	x21, sp, 512
	mov	x20, 8848
	bl	_Z7param16iiiiiiiiiiiiiiii
	sub	w10, w0, #6
	mov	x6, 8845
	mov	x18, 8842
	movk	x6, 0x228c, lsl 32
	str	x6, [sp, 252]
	add	x6, sp, 272
	mov	x14, 8839
	sub	w11, w0, #5
	movk	x18, 0x2289, lsl 32
	movk	x14, 0x2286, lsl 32
	str	x18, [x21, -244]
	str	x14, [x21, -228]
	add	x21, sp, 544
	stp	w11, w10, [x6, -12]
	add	x10, sp, 304
	add	x11, sp, 336
	movk	x20, 0x228f, lsl 32
	mov	x5, 8836
	mov	x1, 8833
	str	x20, [sp, 236]
	mov	x20, 8830
	sub	w16, w0, #2
	sub	w13, w0, #3
	sub	w17, w0, #8
	sub	w15, w0, #9
	sub	w12, w0, #11
	sub	w7, w0, #12
	sub	w4, w0, #14
	sub	w2, w0, #15
	movk	x5, 0x2283, lsl 32
	movk	x1, 0x2280, lsl 32
	movk	x20, 0x227d, lsl 32
	str	x5, [x21, -244]
	str	x1, [x21, -228]
	sub	w8, w0, #17
	stp	w12, w7, [x10, -12]
	sub	w9, w0, #18
	stp	w17, w15, [x6, 4]
	sub	w3, w0, #20
	stp	w4, w2, [x10, 4]
	sub	w19, w0, #21
	str	w0, [sp, 232]
	sub	w6, w0, #24
	stp	w16, w13, [sp, 244]
	mov	x16, 8827
	stp	w8, w9, [x11, -12]
	sub	w13, w0, #23
	str	x20, [x21, -212]
	add	x20, sp, 368
	stp	w3, w19, [x11, 4]
	mov	x3, 8824
	sub	w11, w0, #26
	sub	w10, w0, #27
	movk	x16, 0x227a, lsl 32
	movk	x3, 0x2277, lsl 32
	mov	x19, 8821
	str	x16, [x21, -196]
	mov	x16, 8818
	str	x3, [x21, -180]
	mov	x3, 8809
	stp	w13, w6, [x20, -12]
	mov	x13, 8815
	mov	x6, 8812
	stp	w11, w10, [x20, 4]
	mov	x11, 8806
	mov	x10, 8803
	sub	w18, w0, #29
	sub	w14, w0, #33
	sub	w5, w0, #38
	sub	w1, w0, #42
	sub	w17, w0, #30
	sub	w15, w0, #32
	sub	w12, w0, #35
	sub	w7, w0, #36
	sub	w4, w0, #39
	sub	w2, w0, #41
	sub	w8, w0, #44
	sub	w9, w0, #45
	movk	x19, 0x2274, lsl 32
	sub	w0, w0, #47
	movk	x16, 0x2271, lsl 32
	movk	x3, 0x2268, lsl 32
	movk	x13, 0x226e, lsl 32
	movk	x6, 0x226b, lsl 32
	movk	x11, 0x2265, lsl 32
	movk	x10, 0x2262, lsl 32
	str	x19, [x21, -164]
	str	x16, [x21, -148]
	add	x30, sp, 480
	str	x13, [x21, -132]
	add	x16, sp, 456
	str	x6, [x21, -116]
	add	x13, sp, 432
	str	x3, [x21, -100]
	add	x6, sp, 280
	str	x11, [x21, -84]
	add	x3, sp, 256
	str	x10, [x21, -68]
	add	x11, sp, 384
	str	w18, [sp, 388]
	add	x18, sp, 472
	str	w17, [sp, 392]
	add	x17, sp, 464
	str	w15, [sp, 404]
	add	x15, sp, 448
	str	w14, [sp, 408]
	add	x14, sp, 440
	str	w12, [sp, 420]
	add	x12, sp, 424
	stp	x12, x13, [sp, 128]
	add	x10, sp, 392
	add	x12, sp, 376
	str	w7, [sp, 424]
	add	x13, sp, 368
	str	w5, [sp, 436]
	add	x7, sp, 288
	str	w4, [sp, 440]
	add	x5, sp, 272
	str	w2, [sp, 452]
	add	x4, sp, 264
	str	w1, [sp, 456]
	add	x2, sp, 248
	str	w8, [sp, 468]
	add	x1, sp, 240
	str	w9, [sp, 472]
	add	x8, sp, 408
	str	w0, [sp, 484]
	add	x0, sp, 312
	add	x9, sp, 400
	stp	x14, x15, [sp, 144]
	add	x14, sp, 360
	add	x15, sp, 352
	str	x0, [sp, 16]
	add	x0, sp, 304
	stp	x16, x17, [sp, 160]
	add	x16, sp, 344
	add	x17, sp, 336
	stp	x18, x30, [sp, 176]
	add	x18, sp, 328
	add	x30, sp, 320
	str	x0, [sp, 8]
	add	x0, sp, 296
	str	x0, [sp]
	stp	x30, x18, [sp, 24]
	add	x19, sp, 416
	add	x0, sp, 232
	stp	x17, x16, [sp, 40]
	stp	x15, x14, [sp, 56]
	stp	x13, x12, [sp, 72]
	str	x11, [sp, 88]
	stp	x10, x9, [sp, 96]
	stp	x8, x19, [sp, 112]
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
	bne	.L98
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
.L98:
	.cfi_restore_state
	bl	__stack_chk_fail
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
