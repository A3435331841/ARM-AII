	.arch armv8-a
	.file	"88_many_params2.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z4funciPA59_iiPiiiS1_ii
	.type	_Z4funciPA59_iiPiiiS1_ii, %function
_Z4funciPA59_iiPiiiS1_ii:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -96]!
	.cfi_def_cfa_offset 96
	.cfi_offset 29, -96
	.cfi_offset 30, -88
	mov	w8, 236
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -80
	.cfi_offset 20, -72
	smaddl	x19, w0, w8, x1
	stp	x21, x22, [sp, 32]
	add	x20, x19, 40
	.cfi_offset 21, -64
	.cfi_offset 22, -56
	ldr	w21, [sp, 96]
	mov	w22, w7
	stp	x23, x24, [sp, 48]
	.cfi_offset 23, -48
	.cfi_offset 24, -40
	mov	w24, w5
	mov	x23, x6
	stp	x25, x26, [sp, 64]
	.cfi_offset 25, -32
	.cfi_offset 26, -24
	mov	x26, x3
	mov	w25, w4
	str	x27, [sp, 80]
	.cfi_offset 27, -16
	mov	w27, w2
	.p2align 3,,7
.L2:
	ldr	w0, [x19], 4
	bl	putint
	cmp	x20, x19
	bne	.L2
	mov	w0, 10
	bl	putch
	ldr	w0, [x26, w27, sxtw 2]
	bl	putint
	mov	w0, 10
	bl	putch
	cmp	w21, 9
	bgt	.L3
	mov	w0, 9
	sub	w0, w0, w21
	mov	w3, 10
	sub	w3, w3, w21
	cmp	w0, 5
	bls	.L4
	adrp	x0, .LC0
	adrp	x4, .LC1
	dup	v2.4s, w22
	lsr	w2, w3, 2
	ldr	q0, [x0, #:lo12:.LC0]
	sub	w2, w2, #1
	ldr	q7, [x4, #:lo12:.LC1]
	adrp	x4, .LC2
	add	v2.4s, v2.4s, v0.4s
	add	x1, x23, w21, sxtw 2
	ldr	q3, [x4, #:lo12:.LC2]
	adrp	x4, .LC3
	movi	v16.4s, 0x1c
	add	x0, x1, 16
	ldr	q6, [x4, #:lo12:.LC3]
	add	x2, x0, w2, uxtw 4
	b	.L5
	.p2align 2,,3
.L27:
	add	x0, x0, 16
.L5:
	mov	v0.16b, v2.16b
	add	v2.4s, v2.4s, v16.4s
	mul	v0.4s, v0.4s, v7.4s
	smull	v1.2d, v0.2s, v3.2s
	smull2	v5.2d, v0.4s, v3.4s
	sshr	v4.4s, v0.4s, 31
	uzp2	v1.4s, v1.4s, v5.4s
	add	v1.4s, v1.4s, v0.4s
	sshr	v1.4s, v1.4s, 11
	sub	v1.4s, v1.4s, v4.4s
	mls	v0.4s, v1.4s, v6.4s
	str	q0, [x1]
	mov	x1, x0
	cmp	x0, x2
	bne	.L27
	and	w0, w3, -4
	add	w21, w21, w0
	lsl	w1, w0, 3
	sub	w1, w1, w0
	add	w22, w22, w1
	cmp	w3, w0
	beq	.L3
.L4:
	mov	w0, 63339
	mov	w2, 18373
	movk	w0, 0x1, lsl 16
	movk	w2, 0x8cc9, lsl 16
	mov	w3, 3724
	sbfiz	x4, x21, 2, 32
	mul	w0, w22, w0
	smull	x1, w0, w2
	lsr	x1, x1, 32
	add	w1, w0, w1
	asr	w1, w1, 11
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w3, w0
	str	w1, [x23, w21, sxtw 2]
	cmp	w21, 9
	beq	.L3
	add	w5, w0, 901120
	add	x4, x23, x4
	add	w5, w5, 1005
	smull	x1, w5, w2
	lsr	x1, x1, 32
	add	w1, w5, w1
	asr	w1, w1, 11
	sub	w1, w1, w5, asr 31
	msub	w1, w1, w3, w5
	str	w1, [x4, 4]
	cmp	w21, 8
	beq	.L3
	add	w5, w0, 1802240
	add	w5, w5, 2010
	smull	x1, w5, w2
	lsr	x1, x1, 32
	add	w1, w5, w1
	asr	w1, w1, 11
	sub	w1, w1, w5, asr 31
	msub	w1, w1, w3, w5
	str	w1, [x4, 8]
	cmp	w21, 7
	beq	.L3
	add	w5, w0, 2703360
	add	w5, w5, 3015
	smull	x1, w5, w2
	lsr	x1, x1, 32
	add	w1, w5, w1
	asr	w1, w1, 11
	sub	w1, w1, w5, asr 31
	msub	w1, w1, w3, w5
	str	w1, [x4, 12]
	cmp	w21, 6
	beq	.L3
	add	w5, w0, 3604480
	add	w5, w5, 4020
	smull	x1, w5, w2
	lsr	x1, x1, 32
	add	w1, w5, w1
	asr	w1, w1, 11
	sub	w1, w1, w5, asr 31
	msub	w1, w1, w3, w5
	str	w1, [x4, 16]
	cmp	w21, 5
	beq	.L3
	add	w1, w0, 4509696
	add	w1, w1, 929
	smull	x0, w1, w2
	lsr	x0, x0, 32
	add	w0, w1, w0
	asr	w0, w0, 11
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w3, w1
	str	w0, [x4, 20]
.L3:
	add	w0, w25, w24
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x25, x26, [sp, 64]
	ldr	x27, [sp, 80]
	ldp	x29, x30, [sp], 96
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 27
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
.LFE0:
	.size	_Z4funciPA59_iiPiiiS1_ii, .-_Z4funciPA59_iiPiiiS1_ii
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
	mov	x13, 28896
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	sub	sp, sp, x13
	.cfi_def_cfa_offset 28928
	.cfi_offset 19, -16
	.cfi_offset 20, -8
	str	xzr, [sp, 1024]
	adrp	x4, :got:__stack_chk_guard
	mov	x0, 12536
	add	x19, sp, x0
	ldr	x4, [x4, #:got_lo12:__stack_chk_guard]
	add	x20, sp, 24
	mov	x2, 16348
	mov	w1, 0
	ldr	x3, [x4]
	str	x3, [sp, 28888]
	mov	x3, 0
	mov	x0, x19
	bl	memset
	mov	x2, 12508
	mov	w1, 0
	mov	x0, x20
	bl	memset
	adrp	x0, .LC4
	add	x10, sp, 1536
	str	wzr, [sp]
	mov	w8, 9
	ldr	d0, [x0, #:lo12:.LC4]
	adrp	x0, .LC5
	mov	w9, 11
	mov	x1, 17092
	ldr	d1, [x0, #:lo12:.LC5]
	mov	w0, 6
	add	x3, sp, x1
	mov	w4, 3
	add	x6, x20, 1416
	mov	x1, x20
	str	d1, [x10, -92]
	add	x10, sp, 16384
	mov	w7, 0
	mov	w5, 0
	mov	w2, 7
	str	w4, [sp, 1452]
	str	w0, [x10, 712]
	str	w8, [x10, 736]
	str	w9, [x10, 752]
	str	w8, [sp, 1476]
	str	d0, [sp, 17104]
	bl	_Z4funciPA59_iiPiiiS1_ii
	adds	w0, w0, w0, lsl 1
	bmi	.L29
	sxtw	x19, w0
	.p2align 3,,7
.L30:
	add	x0, x20, x19, lsl 2
	sub	x19, x19, #1
	ldr	w0, [x0, 1416]
	bl	putint
	mov	w0, 32
	bl	putch
	tbz	w19, #31, .L30
.L29:
	mov	w0, 10
	bl	putch
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 28888]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L34
	mov	x13, 28896
	add	sp, sp, x13
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	mov	w0, 0
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L34:
	.cfi_restore_state
	bl	__stack_chk_fail
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.section	.rodata.cst16,"aM",@progbits,16
	.align	4
.LC0:
	.word	0
	.word	7
	.word	14
	.word	21
	.align	4
.LC1:
	.word	128875
	.word	128875
	.word	128875
	.word	128875
	.align	4
.LC2:
	.word	-1932965947
	.word	-1932965947
	.word	-1932965947
	.word	-1932965947
	.align	4
.LC3:
	.word	3724
	.word	3724
	.word	3724
	.word	3724
	.section	.rodata.cst8,"aM",@progbits,8
	.align	3
.LC4:
	.word	7
	.word	4
	.align	3
.LC5:
	.word	1
	.word	2
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
