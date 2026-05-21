	.arch armv8-a
	.file	"38_light2d.cpp"
	.text
	.section	.rodata
	.align	2
	.type	_ZL1W, %object
	.size	_ZL1W, 4
_ZL1W:
	.word	12
	.align	2
	.type	_ZL1H, %object
	.size	_ZL1H, 4
_ZL1H:
	.word	12
	.align	2
	.type	_ZL1N, %object
	.size	_ZL1N, 4
_ZL1N:
	.word	24
	.align	2
	.type	_ZL2PI, %object
	.size	_ZL2PI, 4
_ZL2PI:
	.word	1078530011
	.align	2
	.type	_ZL6TWO_PI, %object
	.size	_ZL6TWO_PI, 4
_ZL6TWO_PI:
	.word	1086918619
	.align	2
	.type	_ZL8MAX_STEP, %object
	.size	_ZL8MAX_STEP, 4
_ZL8MAX_STEP:
	.word	10
	.align	2
	.type	_ZL12MAX_DISTANCE, %object
	.size	_ZL12MAX_DISTANCE, 4
_ZL12MAX_DISTANCE:
	.word	1073741824
	.align	2
	.type	_ZL7EPSILON, %object
	.size	_ZL7EPSILON, 4
_ZL7EPSILON:
	.word	897988541
	.align	2
	.type	_ZL8RAND_MAX, %object
	.size	_ZL8RAND_MAX, 4
_ZL8RAND_MAX:
	.word	100000006
	.global	seed
	.bss
	.align	2
	.type	seed, %object
	.size	seed, 4
seed:
	.zero	4
	.text
	.align	2
	.global	_Z4randv
	.type	_Z4randv, %function
_Z4randv:
.LFB0:
	.cfi_startproc
	adrp	x0, seed
	add	x0, x0, :lo12:seed
	ldr	w1, [x0]
	mov	w0, 57186
	movk	w0, 0x130, lsl 16
	mul	w1, w1, w0
	mov	w0, 23333
	add	w1, w1, w0
	mov	w0, 36553
	movk	w0, 0x1579, lsl 16
	smull	x0, w1, w0
	lsr	x0, x0, 32
	asr	w2, w0, 23
	asr	w0, w1, 31
	sub	w0, w2, w0
	mov	w2, 57607
	movk	w2, 0x5f5, lsl 16
	mul	w0, w0, w2
	sub	w0, w1, w0
	adrp	x1, seed
	add	x1, x1, :lo12:seed
	str	w0, [x1]
	adrp	x0, seed
	add	x0, x0, :lo12:seed
	ldr	w0, [x0]
	cmp	w0, 0
	bge	.L2
	adrp	x0, seed
	add	x0, x0, :lo12:seed
	ldr	w1, [x0]
	mov	w0, 57607
	movk	w0, 0x5f5, lsl 16
	add	w1, w1, w0
	adrp	x0, seed
	add	x0, x0, :lo12:seed
	str	w1, [x0]
.L2:
	adrp	x0, seed
	add	x0, x0, :lo12:seed
	ldr	w0, [x0]
	ret
	.cfi_endproc
.LFE0:
	.size	_Z4randv, .-_Z4randv
	.align	2
	.global	_Z7my_fabsf
	.type	_Z7my_fabsf, %function
_Z7my_fabsf:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	s0, [sp, 12]
	ldr	s0, [sp, 12]
	fcmpe	s0, #0.0
	bgt	.L8
	b	.L9
.L8:
	ldr	s0, [sp, 12]
	b	.L7
.L9:
	ldr	s0, [sp, 12]
	fneg	s0, s0
.L7:
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z7my_fabsf, .-_Z7my_fabsf
	.align	2
	.global	_Z7my_sqrtf
	.type	_Z7my_sqrtf, %function
_Z7my_sqrtf:
.LFB2:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	s0, [sp, 12]
	fmov	s0, 8.0e+0
	ldr	s1, [sp, 12]
	fdiv	s0, s1, s0
	fcvt	d1, s0
	fmov	d0, 5.0e-1
	fadd	d1, d1, d0
	ldr	s0, [sp, 12]
	fadd	s2, s0, s0
	ldr	s3, [sp, 12]
	fmov	s0, 4.0e+0
	fadd	s0, s3, s0
	fdiv	s0, s2, s0
	fcvt	d0, s0
	fadd	d0, d1, d0
	fcvt	s0, d0
	str	s0, [sp, 24]
	mov	w0, 10
	str	w0, [sp, 28]
	b	.L11
.L12:
	ldr	s0, [sp, 24]
	ldr	s1, [sp, 12]
	fdiv	s1, s1, s0
	ldr	s0, [sp, 24]
	fadd	s1, s1, s0
	fmov	s0, 2.0e+0
	fdiv	s0, s1, s0
	str	s0, [sp, 24]
	ldr	w0, [sp, 28]
	sub	w0, w0, #1
	str	w0, [sp, 28]
.L11:
	ldr	w0, [sp, 28]
	cmp	w0, 0
	bne	.L12
	ldr	s0, [sp, 24]
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z7my_sqrtf, .-_Z7my_sqrtf
	.align	2
	.global	_Z1pf
	.type	_Z1pf, %function
_Z1pf:
.LFB3:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	s0, [sp, 12]
	ldr	s1, [sp, 12]
	fmov	s0, 3.0e+0
	fmul	s1, s1, s0
	ldr	s2, [sp, 12]
	fmov	s0, 4.0e+0
	fmul	s2, s2, s0
	ldr	s0, [sp, 12]
	fmul	s2, s2, s0
	ldr	s0, [sp, 12]
	fmul	s0, s2, s0
	fsub	s0, s1, s0
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	_Z1pf, .-_Z1pf
	.align	2
	.global	_Z11my_sin_implf
	.type	_Z11my_sin_implf, %function
_Z11my_sin_implf:
.LFB4:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	s0, [sp, 28]
	ldr	s0, [sp, 28]
	bl	_Z7my_fabsf
	mov	w0, 14269
	movk	w0, 0x3586, lsl 16
	fmov	s1, w0
	fcmpe	s0, s1
	cset	w0, ls
	and	w0, w0, 255
	cmp	w0, 0
	beq	.L17
	ldr	s0, [sp, 28]
	b	.L18
.L17:
	fmov	s0, 3.0e+0
	ldr	s1, [sp, 28]
	fdiv	s0, s1, s0
	bl	_Z11my_sin_implf
	bl	_Z1pf
	nop
.L18:
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE4:
	.size	_Z11my_sin_implf, .-_Z11my_sin_implf
	.align	2
	.global	_Z6my_sinf
	.type	_Z6my_sinf, %function
_Z6my_sinf:
.LFB5:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	s0, [sp, 28]
	ldr	s0, [sp, 28]
	mov	w0, 4059
	movk	w0, 0x40c9, lsl 16
	fmov	s1, w0
	fcmpe	s0, s1
	bgt	.L20
	ldr	s0, [sp, 28]
	mov	w0, 4059
	movk	w0, 0xc0c9, lsl 16
	fmov	s1, w0
	fcmpe	s0, s1
	bmi	.L20
	b	.L21
.L20:
	mov	w0, 4059
	movk	w0, 0x40c9, lsl 16
	fmov	s1, w0
	ldr	s0, [sp, 28]
	fdiv	s0, s0, s1
	fcvtzs	s0, s0
	str	s0, [sp, 44]
	ldr	s0, [sp, 44]
	scvtf	s0, s0
	mov	w0, 4059
	movk	w0, 0x40c9, lsl 16
	fmov	s1, w0
	fmul	s0, s0, s1
	ldr	s1, [sp, 28]
	fsub	s0, s1, s0
	str	s0, [sp, 28]
.L21:
	ldr	s0, [sp, 28]
	mov	w0, 4059
	movk	w0, 0x4049, lsl 16
	fmov	s1, w0
	fcmpe	s0, s1
	bgt	.L28
	b	.L23
.L28:
	ldr	s0, [sp, 28]
	mov	w0, 4059
	movk	w0, 0x40c9, lsl 16
	fmov	s1, w0
	fsub	s0, s0, s1
	str	s0, [sp, 28]
.L23:
	ldr	s0, [sp, 28]
	mov	w0, 4059
	movk	w0, 0xc049, lsl 16
	fmov	s1, w0
	fcmpe	s0, s1
	bmi	.L29
	b	.L25
.L29:
	ldr	s0, [sp, 28]
	mov	w0, 4059
	movk	w0, 0x40c9, lsl 16
	fmov	s1, w0
	fadd	s0, s0, s1
	str	s0, [sp, 28]
.L25:
	ldr	s0, [sp, 28]
	bl	_Z11my_sin_implf
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE5:
	.size	_Z6my_sinf, .-_Z6my_sinf
	.align	2
	.global	_Z6my_cosf
	.type	_Z6my_cosf, %function
_Z6my_cosf:
.LFB6:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	s0, [sp, 28]
	ldr	s0, [sp, 28]
	mov	w0, 4059
	movk	w0, 0x3fc9, lsl 16
	fmov	s1, w0
	fadd	s0, s0, s1
	bl	_Z6my_sinf
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE6:
	.size	_Z6my_cosf, .-_Z6my_cosf
	.align	2
	.global	_Z10circle_sdffffff
	.type	_Z10circle_sdffffff, %function
_Z10circle_sdffffff:
.LFB7:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp
	str	s0, [sp, 44]
	str	s1, [sp, 40]
	str	s2, [sp, 36]
	str	s3, [sp, 32]
	str	s4, [sp, 28]
	ldr	s1, [sp, 44]
	ldr	s0, [sp, 36]
	fsub	s0, s1, s0
	str	s0, [sp, 56]
	ldr	s1, [sp, 40]
	ldr	s0, [sp, 32]
	fsub	s0, s1, s0
	str	s0, [sp, 60]
	ldr	s0, [sp, 56]
	fmul	s1, s0, s0
	ldr	s0, [sp, 60]
	fmul	s0, s0, s0
	fadd	s0, s1, s0
	bl	_Z7my_sqrtf
	fmov	s1, s0
	ldr	s0, [sp, 28]
	fsub	s0, s1, s0
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE7:
	.size	_Z10circle_sdffffff, .-_Z10circle_sdffffff
	.align	2
	.global	_Z5sceneffPf
	.type	_Z5sceneffPf, %function
_Z5sceneffPf:
.LFB8:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	s0, [sp, 28]
	str	s1, [sp, 24]
	str	x0, [sp, 16]
	mov	w0, 52429
	movk	w0, 0x3dcc, lsl 16
	fmov	s4, w0
	mov	w0, 52429
	movk	w0, 0x3ecc, lsl 16
	fmov	s3, w0
	mov	w0, 52429
	movk	w0, 0x3ecc, lsl 16
	fmov	s2, w0
	ldr	s1, [sp, 24]
	ldr	s0, [sp, 28]
	bl	_Z10circle_sdffffff
	str	s0, [sp, 40]
	mov	w0, 52429
	movk	w0, 0x3d4c, lsl 16
	fmov	s4, w0
	mov	w0, 39322
	movk	w0, 0x3f19, lsl 16
	fmov	s3, w0
	mov	w0, 39322
	movk	w0, 0x3f19, lsl 16
	fmov	s2, w0
	ldr	s1, [sp, 24]
	ldr	s0, [sp, 28]
	bl	_Z10circle_sdffffff
	str	s0, [sp, 44]
	ldr	s1, [sp, 40]
	ldr	s0, [sp, 44]
	fcmpe	s1, s0
	bmi	.L38
	b	.L39
.L38:
	ldr	x0, [sp, 16]
	ldr	s0, [sp, 40]
	str	s0, [x0]
	ldr	x0, [sp, 16]
	add	x0, x0, 4
	fmov	s0, 3.0e+0
	str	s0, [x0]
	b	.L40
.L39:
	ldr	x0, [sp, 16]
	ldr	s0, [sp, 44]
	str	s0, [x0]
	ldr	x0, [sp, 16]
	add	x0, x0, 4
	str	wzr, [x0]
.L40:
	nop
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE8:
	.size	_Z5sceneffPf, .-_Z5sceneffPf
	.align	2
	.global	_Z5traceffff
	.type	_Z5traceffff, %function
_Z5traceffff:
.LFB9:
	.cfi_startproc
	sub	sp, sp, #64
	.cfi_def_cfa_offset 64
	stp	x29, x30, [sp, 48]
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	add	x29, sp, 48
	str	s0, [sp, 12]
	str	s1, [sp, 8]
	str	s2, [sp, 4]
	str	s3, [sp]
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 40]
	mov	x1, 0
	str	wzr, [sp, 24]
	str	wzr, [sp, 28]
	b	.L42
.L47:
	ldr	s1, [sp, 4]
	ldr	s0, [sp, 24]
	fmul	s1, s1, s0
	ldr	s0, [sp, 12]
	fadd	s2, s1, s0
	ldr	s1, [sp]
	ldr	s0, [sp, 24]
	fmul	s1, s1, s0
	ldr	s0, [sp, 8]
	fadd	s0, s1, s0
	add	x0, sp, 32
	fmov	s1, s0
	fmov	s0, s2
	bl	_Z5sceneffPf
	ldr	s0, [sp, 32]
	mov	w0, 14269
	movk	w0, 0x3586, lsl 16
	fmov	s1, w0
	fcmpe	s0, s1
	bmi	.L49
	b	.L50
.L49:
	ldr	s0, [sp, 36]
	b	.L45
.L50:
	ldr	s0, [sp, 32]
	ldr	s1, [sp, 24]
	fadd	s0, s1, s0
	str	s0, [sp, 24]
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L42:
	ldr	w0, [sp, 28]
	cmp	w0, 9
	bgt	.L46
	ldr	s1, [sp, 24]
	fmov	s0, 2.0e+0
	fcmpe	s1, s0
	bmi	.L47
.L46:
	movi	v0.2s, #0
.L45:
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 40]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	beq	.L48
	bl	__stack_chk_fail
.L48:
	ldp	x29, x30, [sp, 48]
	add	sp, sp, 64
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE9:
	.size	_Z5traceffff, .-_Z5traceffff
	.align	2
	.global	_Z6sampleff
	.type	_Z6sampleff, %function
_Z6sampleff:
.LFB10:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp
	str	d8, [sp, 16]
	.cfi_offset 72, -48
	str	s0, [sp, 44]
	str	s1, [sp, 40]
	str	wzr, [sp, 48]
	str	wzr, [sp, 52]
	b	.L52
.L53:
	bl	_Z4randv
	scvtf	s0, w0
	str	s0, [sp, 56]
	ldr	s0, [sp, 52]
	scvtf	s1, s0
	mov	w0, 48161
	movk	w0, 0x4cbe, lsl 16
	fmov	s2, w0
	ldr	s0, [sp, 56]
	fdiv	s0, s0, s2
	fadd	s0, s1, s0
	mov	w0, 4059
	movk	w0, 0x40c9, lsl 16
	fmov	s1, w0
	fmul	s1, s0, s1
	fmov	s0, 2.4e+1
	fdiv	s0, s1, s0
	str	s0, [sp, 60]
	ldr	s0, [sp, 60]
	bl	_Z6my_cosf
	fmov	s8, s0
	ldr	s0, [sp, 60]
	bl	_Z6my_sinf
	fmov	s3, s0
	fmov	s2, s8
	ldr	s1, [sp, 40]
	ldr	s0, [sp, 44]
	bl	_Z5traceffff
	fmov	s1, s0
	ldr	s0, [sp, 48]
	fadd	s0, s0, s1
	str	s0, [sp, 48]
	ldr	w0, [sp, 52]
	add	w0, w0, 1
	str	w0, [sp, 52]
.L52:
	ldr	w0, [sp, 52]
	cmp	w0, 23
	ble	.L53
	fmov	s0, 2.4e+1
	ldr	s1, [sp, 48]
	fdiv	s0, s1, s0
	ldr	d8, [sp, 16]
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 72
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE10:
	.size	_Z6sampleff, .-_Z6sampleff
	.align	2
	.global	_Z9write_pgmv
	.type	_Z9write_pgmv, %function
_Z9write_pgmv:
.LFB11:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	mov	w0, 80
	bl	putch
	mov	w0, 50
	bl	putch
	mov	w0, 10
	bl	putch
	mov	w0, 12
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, 12
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, 255
	bl	putint
	mov	w0, 10
	bl	putch
	str	wzr, [sp, 28]
	b	.L56
.L60:
	str	wzr, [sp, 32]
	b	.L57
.L59:
	ldr	s0, [sp, 32]
	scvtf	s0, s0
	str	s0, [sp, 40]
	ldr	s0, [sp, 28]
	scvtf	s0, s0
	str	s0, [sp, 44]
	fmov	s0, 1.2e+1
	ldr	s1, [sp, 40]
	fdiv	s2, s1, s0
	fmov	s0, 1.2e+1
	ldr	s1, [sp, 44]
	fdiv	s0, s1, s0
	fmov	s1, s0
	fmov	s0, s2
	bl	_Z6sampleff
	fcvt	d0, s0
	mov	x0, 246290604621824
	movk	x0, 0x406f, lsl 48
	fmov	d1, x0
	fmul	d0, d0, d1
	fcvtzs	w0, d0
	str	w0, [sp, 36]
	ldr	w0, [sp, 36]
	cmp	w0, 255
	ble	.L58
	mov	w0, 255
	str	w0, [sp, 36]
.L58:
	ldr	w0, [sp, 36]
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L57:
	ldr	w0, [sp, 32]
	cmp	w0, 11
	ble	.L59
	mov	w0, 10
	bl	putch
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L56:
	ldr	w0, [sp, 28]
	cmp	w0, 11
	ble	.L60
	nop
	nop
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE11:
	.size	_Z9write_pgmv, .-_Z9write_pgmv
	.align	2
	.global	main
	.type	main, %function
main:
.LFB12:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	bl	_Z9write_pgmv
	mov	w0, 0
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE12:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
