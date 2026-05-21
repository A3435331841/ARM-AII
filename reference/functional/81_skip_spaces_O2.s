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
	sxtw	x1, w19
	add	x19, x19, 1
	cbnz	w0, .L3
	cbz	w1, .L4
	add	x3, sp, 8
	.p2align 3,,7
.L5:
	add	x2, x3, x1, lsl 2
	sub	x1, x1, #1
	ldr	w2, [x2, -4]
	add	w0, w0, w2
	cbnz	w1, .L5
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
	bne	.L14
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
.L14:
	.cfi_restore_state
	bl	__stack_chk_fail
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
