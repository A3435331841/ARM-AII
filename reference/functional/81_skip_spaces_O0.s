	.arch armv8-a
	.file	"81_skip_spaces.cpp"
	.text
	.align	2
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #432
	.cfi_def_cfa_offset 432
	stp	x29, x30, [sp, 416]
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	add	x29, sp, 416
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 408]
	mov	x1, 0
	str	wzr, [sp]
	str	wzr, [sp, 4]
	b	.L2
.L3:
	bl	getint
	mov	w2, w0
	ldrsw	x0, [sp]
	lsl	x0, x0, 2
	add	x1, sp, 8
	str	w2, [x1, x0]
	ldr	w0, [sp]
	add	w0, w0, 1
	str	w0, [sp]
.L2:
	bl	getint
	cmp	w0, 0
	cset	w0, ne
	and	w0, w0, 255
	cmp	w0, 0
	bne	.L3
	b	.L4
.L5:
	ldr	w0, [sp]
	sub	w0, w0, #1
	str	w0, [sp]
	ldrsw	x0, [sp]
	lsl	x0, x0, 2
	add	x1, sp, 8
	ldr	w0, [x1, x0]
	ldr	w1, [sp, 4]
	add	w0, w1, w0
	str	w0, [sp, 4]
.L4:
	ldr	w0, [sp]
	cmp	w0, 0
	bne	.L5
	ldr	w0, [sp, 4]
	mov	w1, 14933
	movk	w1, 0x67b2, lsl 16
	smull	x1, w0, w1
	lsr	x1, x1, 32
	asr	w2, w1, 5
	asr	w1, w0, 31
	sub	w1, w2, w1
	mov	w2, 79
	mul	w1, w1, w2
	sub	w1, w0, w1
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 408]
	ldr	x2, [x0]
	subs	x3, x3, x2
	mov	x2, 0
	beq	.L7
	bl	__stack_chk_fail
.L7:
	mov	w0, w1
	ldp	x29, x30, [sp, 416]
	add	sp, sp, 432
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
