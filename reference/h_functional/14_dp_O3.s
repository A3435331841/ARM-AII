	.arch armv8-a
	.file	"14_dp.cpp"
	.text
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -96]!
	.cfi_def_cfa_offset 96
	.cfi_offset 29, -96
	.cfi_offset 30, -88
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	stp	x23, x24, [sp, 48]
	stp	x25, x26, [sp, 64]
	.cfi_offset 19, -80
	.cfi_offset 20, -72
	.cfi_offset 23, -48
	.cfi_offset 24, -40
	.cfi_offset 25, -32
	.cfi_offset 26, -24
	bl	getint
	mov	w25, w0
	bl	getint
	mov	w24, w0
	cmp	w25, 0
	ble	.L2
	adrp	x19, dp
	stp	x21, x22, [sp, 32]
	.cfi_offset 22, -56
	.cfi_offset 21, -64
	add	x21, x19, :lo12:dp
	mov	w26, 1
	adrp	x20, t
	mov	w23, w26
	add	x22, x20, :lo12:t
	stp	x27, x28, [sp, 80]
	.cfi_offset 28, -8
	.cfi_offset 27, -16
	adrp	x28, t+12
	mov	x27, x21
	add	x28, x28, :lo12:t+12
	.p2align 3,,7
.L3:
	bl	getint
	cmp	w0, 0
	and	w1, w0, 1
	sbfiz	x2, x26, 1, 32
	csneg	w1, w1, w1, ge
	ldr	w0, [x27]
	add	w26, w26, 1
	add	x1, x2, w1, sxtw
	str	w23, [x22, x1, lsl 2]
	ldr	w1, [x28], 8
	add	w0, w0, w1
	str	w0, [x27, 140]!
	cmp	w25, w26
	bge	.L3
	cmp	w24, 0
	ble	.L70
	mov	w9, 1
	cmp	w25, 2
	ble	.L5
	adrp	x13, t+8
	mov	x14, x21
	add	x13, x13, :lo12:t+8
	add	x17, x19, :lo12:dp
	add	x6, x20, :lo12:t
	mov	x16, 35
	mov	x10, -4
	mov	x8, 0
	mov	x7, -140
	mov	w15, 2
	mov	w9, 1
.L21:
	cmp	w24, 2
	ble	.L37
	mov	x0, x14
	ldr	w1, [x14, 140]
	ldp	w27, w26, [x13]
	mov	x12, x14
	ldr	w3, [x0], 144
	mov	w5, 2
	ldp	w23, w22, [x13, 8]
.L15:
	add	w18, w3, w27
	ldr	w11, [x12, 4]
	add	w4, w1, w23
	add	x0, x0, 8
	cmp	w3, w11
	add	w2, w11, w27
	csel	w2, w2, w18, lt
	str	w2, [x0, -8]
	cmp	w1, w2
	add	w1, w2, w23
	csel	w1, w1, w4, lt
	str	w1, [x0, 132]
	add	w1, w11, w26
	add	w18, w2, w22
	ldr	w3, [x12, 8]!
	add	w4, w5, 1
	add	w5, w5, 2
	cmp	w3, w11
	add	w11, w3, w26
	csel	w1, w1, w11, le
	str	w1, [x0, -4]
	cmp	w2, w1
	add	w2, w1, w22
	csel	w2, w18, w2, ge
	str	w2, [x0, 136]
	cmp	w24, w5
	bgt	.L15
.L6:
	add	x2, x16, w4, sxtw
	sbfiz	x12, x9, 1, 32
	sbfiz	x11, x15, 1, 32
	add	x2, x17, x2, lsl 2
	.p2align 3,,7
.L20:
	add	w4, w4, 1
	add	x18, x2, x7
	and	x0, x4, 1
	ldr	w5, [x2, -4]
	add	x22, x12, x0
	add	x1, x11, x0
	ldr	w3, [x18, x10]
	add	x2, x2, 4
	ldr	w18, [x18, x8]
	ldr	w0, [x6, x22, lsl 2]
	cmp	w3, w18
	ldr	w1, [x6, x1, lsl 2]
	add	w3, w0, w3
	add	w0, w0, w18
	csel	w0, w0, w3, lt
	add	w3, w1, w5
	cmp	w0, w5
	add	w1, w0, w1
	csel	w1, w1, w3, gt
	str	w0, [x2, -4]
	str	w1, [x2, 136]
	cmp	w4, w24
	ble	.L20
	add	w15, w15, 2
	add	w9, w9, 2
	sub	x7, x7, #280
	add	x8, x8, 280
	add	x10, x10, 280
	add	x16, x16, 70
	add	x13, x13, 16
	add	x14, x14, 280
	cmp	w25, w15
	bgt	.L21
.L5:
	sxtw	x8, w9
	mov	x0, -140
	mov	w11, 35
	mov	x1, -35
	add	x20, x20, :lo12:t
	adrp	x12, dp-140
	mul	x0, x8, x0
	add	x21, x21, 4
	smaddl	x11, w9, w11, x1
	add	x10, x20, x8, lsl 3
	add	x7, x0, 140
	add	x12, x12, :lo12:dp-140
	neg	x0, x0
	add	x14, x19, :lo12:dp
	mov	x13, 144
	cmp	w24, 2
	ble	.L38
	.p2align 3,,7
.L73:
	ldr	w2, [x12, x0]
	sub	x1, x21, x7
	ldp	w16, w15, [x10]
	sub	x18, x13, x7
	mov	w3, 2
.L27:
	ldr	w5, [x1]
	add	x17, x1, x7
	add	w6, w16, w2
	add	w4, w3, 1
	cmp	w5, w2
	add	w2, w5, w16
	csel	w2, w2, w6, gt
	str	w2, [x17, x0]
	add	w6, w5, w15
	add	w3, w3, 2
	ldr	w2, [x1, 4]
	add	x1, x1, 8
	cmp	w5, w2
	add	w5, w2, w15
	csel	w5, w6, w5, ge
	str	w5, [x17, x18]
	cmp	w24, w3
	bgt	.L27
.L22:
	add	x2, x11, w4, sxtw
	lsl	x8, x8, 1
	add	x2, x14, x2, lsl 2
	.p2align 3,,7
.L30:
	add	w4, w4, 1
	add	x6, x2, x7
	and	x1, x4, 1
	add	x1, x8, x1
	ldp	w3, w5, [x2, -4]
	add	x2, x2, 4
	ldr	w1, [x20, x1, lsl 2]
	cmp	w3, w5
	add	w3, w3, w1
	add	w1, w1, w5
	csel	w1, w1, w3, lt
	str	w1, [x6, x0]
	cmp	w24, w4
	bge	.L30
	add	w9, w9, 1
	sub	x7, x7, #140
	add	x0, x0, 140
	add	x11, x11, 35
	add	x10, x10, 8
	cmp	w25, w9
	blt	.L71
	sxtw	x8, w9
	cmp	w24, 2
	bgt	.L73
.L38:
	mov	w4, 1
	b	.L22
.L70:
	ldp	x21, x22, [sp, 32]
	.cfi_restore 22
	.cfi_restore 21
	ldp	x27, x28, [sp, 80]
	.cfi_restore 28
	.cfi_restore 27
.L2:
	tbz	w24, #31, .L74
	mov	w0, 0
.L1:
	ldp	x19, x20, [sp, 16]
	ldp	x23, x24, [sp, 48]
	ldp	x25, x26, [sp, 64]
	ldp	x29, x30, [sp], 96
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 25
	.cfi_restore 26
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L74:
	.cfi_restore_state
	adrp	x19, dp
	.p2align 3,,7
.L32:
	add	w4, w24, 1
	cmp	w24, 2
	bls	.L40
	mov	w1, 140
	add	x2, x19, :lo12:dp
	movi	v1.4s, 0
	lsr	w0, w4, 2
	smull	x1, w25, w1
	add	x3, x1, x2
	ldr	q0, [x2, x1]
	smax	v0.4s, v0.4s, v1.4s
	cmp	w0, 1
	beq	.L35
	ldr	q1, [x3, 16]
	smax	v0.4s, v0.4s, v1.4s
	cmp	w0, 2
	beq	.L35
	ldr	q1, [x3, 32]
	smax	v0.4s, v0.4s, v1.4s
	cmp	w0, 3
	beq	.L35
	ldr	q1, [x3, 48]
	smax	v0.4s, v0.4s, v1.4s
	cmp	w0, 4
	beq	.L35
	ldr	q1, [x3, 64]
	smax	v0.4s, v0.4s, v1.4s
	cmp	w0, 5
	beq	.L35
	ldr	q1, [x3, 80]
	smax	v0.4s, v0.4s, v1.4s
	cmp	w0, 6
	beq	.L35
	ldr	q1, [x3, 96]
	smax	v0.4s, v0.4s, v1.4s
	cmp	w0, 7
	beq	.L35
	ldr	q1, [x3, 112]
	smax	v0.4s, v0.4s, v1.4s
.L35:
	smaxv	s0, v0.4s
	and	w2, w4, -4
	fmov	w0, s0
	tst	x4, 3
	beq	.L1
.L34:
	sxtw	x4, w25
	add	x19, x19, :lo12:dp
	add	x1, x4, w25, sxtw 3
	add	w3, w2, 1
	lsl	x1, x1, 2
	sub	x1, x1, x4
	add	x4, x1, w2, sxtw
	ldr	w4, [x19, x4, lsl 2]
	cmp	w0, w4
	csel	w0, w0, w4, ge
	cmp	w24, w3
	blt	.L1
	add	x3, x1, w3, sxtw
	add	w2, w2, 2
	ldr	w3, [x19, x3, lsl 2]
	cmp	w0, w3
	csel	w0, w0, w3, ge
	cmp	w24, w2
	blt	.L1
	add	x2, x1, w2, sxtw
	ldr	w1, [x19, x2, lsl 2]
	cmp	w0, w1
	csel	w0, w0, w1, ge
	b	.L1
	.p2align 2,,3
.L71:
	.cfi_offset 21, -64
	.cfi_offset 22, -56
	.cfi_offset 27, -16
	.cfi_offset 28, -8
	ldp	x21, x22, [sp, 32]
	.cfi_restore 22
	.cfi_restore 21
	ldp	x27, x28, [sp, 80]
	.cfi_restore 28
	.cfi_restore 27
	b	.L32
.L40:
	mov	w0, 0
	mov	w2, 0
	b	.L34
.L37:
	.cfi_offset 21, -64
	.cfi_offset 22, -56
	.cfi_offset 27, -16
	.cfi_offset 28, -8
	mov	w4, 1
	b	.L6
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.global	dp
	.global	t
	.bss
	.align	4
	.type	dp, %object
	.size	dp, 140700
dp:
	.zero	140700
	.zero	4
	.type	t, %object
	.size	t, 8040
t:
	.zero	8040
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
