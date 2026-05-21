	.arch armv8-a
	.file	"81_skip_spaces.cpp"
	.text
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #448
	.cfi_def_cfa_offset 448
	adrp	x0, :got:__stack_chk_guard
	stp	x29, x30, [sp, 416]
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	add	x29, sp, 416
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	stp	x19, x20, [sp, 432]
	.cfi_offset 19, -16
	.cfi_offset 20, -8
	add	x20, sp, 8
	ldr	x1, [x0]
	str	x1, [sp, 408]
	mov	x1, 0
	mov	x19, 0
	b	.L2
	.p2align 2,,3
.L3:
	bl	getint
	add	x1, x20, x19, lsl 2
	str	w0, [x1, -4]
.L2:
	bl	getint
	mov	w1, w19
	mov	w2, w19
	add	x19, x19, 1
	cbnz	w0, .L3
	cbz	w1, .L4
	add	x5, sp, 8
	cmp	w1, 3
	ble	.L5
	lsr	w4, w1, 2
	add	x3, x5, w1, sxtw 2
	sub	w4, w4, #1
	adrp	x6, .LC0
	movi	v0.4s, 0
	sub	x0, x3, #32
	ldr	q1, [x6, #:lo12:.LC0]
	sub	x3, x3, #16
	sub	x4, x0, w4, uxtw 4
	b	.L6
	.p2align 2,,3
.L26:
	sub	x0, x0, #16
.L6:
	ldr	q2, [x3]
	mov	x3, x0
	mov	v3.16b, v2.16b
	tbl	v2.16b, {v2.16b - v3.16b}, v1.16b
	add	v0.4s, v0.4s, v2.4s
	cmp	x0, x4
	bne	.L26
	addv	s0, v0.4s
	and	w3, w1, -4
	sub	w2, w2, w3
	fmov	w0, s0
	cmp	w3, w1
	beq	.L4
.L5:
	sub	w1, w2, #1
	ldr	w3, [x5, w1, sxtw 2]
	add	w0, w0, w3
	cbz	w1, .L4
	sub	w1, w2, #2
	ldr	w3, [x5, w1, sxtw 2]
	add	w0, w0, w3
	cbz	w1, .L4
	sub	w2, w2, #3
	ldr	w1, [x5, w2, sxtw 2]
	add	w0, w0, w1
.L4:
	mov	w1, 14933
	adrp	x2, :got:__stack_chk_guard
	movk	w1, 0x67b2, lsl 16
	mov	w3, 79
	ldr	x2, [x2, #:got_lo12:__stack_chk_guard]
	smull	x1, w0, w1
	ldr	x5, [sp, 408]
	ldr	x4, [x2]
	subs	x5, x5, x4
	mov	x4, 0
	asr	x1, x1, 37
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w3, w0
	bne	.L27
	mov	w0, w1
	ldp	x29, x30, [sp, 416]
	ldp	x19, x20, [sp, 432]
	add	sp, sp, 448
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L27:
	.cfi_restore_state
	bl	__stack_chk_fail
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.section	.rodata.cst16,"aM",@progbits,16
	.align	4
.LC0:
	.byte	12
	.byte	13
	.byte	14
	.byte	15
	.byte	8
	.byte	9
	.byte	10
	.byte	11
	.byte	4
	.byte	5
	.byte	6
	.byte	7
	.byte	0
	.byte	1
	.byte	2
	.byte	3
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
