	.arch armv8-a
	.file	"63_big_int_mul.cpp"
	.text
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	adrp	x1, .LANCHOR0
	adrp	x0, :got:__stack_chk_guard
	mov	x29, sp
	add	x1, x1, :lo12:.LANCHOR0
	stp	x19, x20, [sp, 16]
	add	x5, x1, 80
	sub	sp, sp, #544
	.cfi_def_cfa_offset 576
	.cfi_offset 19, -16
	.cfi_offset 20, -8
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	add	x4, sp, 88
	ldp	q17, q18, [x5]
	ldr	x7, [x0]
	str	x7, [sp, 536]
	mov	x7, 0
	ldp	q7, q16, [x1]
	add	x2, sp, 272
	ldp	q5, q6, [x5, 32]
	add	x3, sp, 8
	movi	v0.4s, 0
	add	x6, sp, 168
	ldp	q3, q4, [x1, 32]
	add	x0, sp, 376
	ldr	q2, [x1, 64]
	mov	w7, 26215
	ldr	q1, [x5, 64]
	add	x10, sp, 348
	add	x9, sp, 532
	add	x11, sp, 244
	mov	w8, 39
	movk	w7, 0x6666, lsl 16
	stp	q17, q18, [x4]
	stp	q7, q16, [x6]
	stp	q17, q18, [x2]
	stp	q7, q16, [x3]
	stp	q5, q6, [x4, 32]
	stp	q5, q6, [x2, 32]
	stp	q3, q4, [x3, 32]
	stp	q0, q0, [x0]
	stp	q3, q4, [x6, 32]
	stp	q0, q0, [x0, 32]
	stp	q0, q0, [x0, 64]
	str	q1, [x2, 64]
	str	q2, [x3, 64]
	str	q1, [x4, 64]
	str	q2, [x6, 64]
	stp	q0, q0, [x0, 96]
	stp	q0, q0, [x0, 128]
	.p2align 3,,7
.L5:
	ldr	w5, [x10]
	mov	x2, x11
	mov	x1, x9
	b	.L4
	.p2align 2,,3
.L18:
	smull	x4, w0, w7
	ldr	w3, [x1, -4]
	str	w0, [x1]
	sub	x1, x1, #4
	asr	x4, x4, 34
	sub	w0, w4, w0, asr 31
	add	w0, w3, w0
	str	w0, [x1]
	sub	x0, x2, #4
	cmp	x6, x2
	beq	.L17
.L9:
	mov	x2, x0
.L4:
	ldr	w3, [x1]
	ldr	w0, [x2]
	madd	w0, w5, w0, w3
	cmp	w0, 9
	bgt	.L18
	str	w0, [x1]
	sub	x1, x1, #4
	sub	x0, x2, #4
	cmp	x6, x2
	bne	.L9
.L17:
	sub	w8, w8, #1
	sub	x10, x10, #4
	sub	x9, x9, #4
	cmp	w8, 19
	bne	.L5
	ldr	w0, [sp, 376]
	cbnz	w0, .L19
.L6:
	add	x19, sp, 380
	add	x20, sp, 536
	.p2align 3,,7
.L7:
	ldr	w0, [x19], 4
	bl	putint
	cmp	x20, x19
	bne	.L7
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 536]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L20
	add	sp, sp, 544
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
.L19:
	.cfi_restore_state
	bl	putint
	b	.L6
.L20:
	bl	__stack_chk_fail
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.section	.rodata
	.align	3
	.set	.LANCHOR0,. + 0
.LC0:
	.word	1
	.word	2
	.word	3
	.word	4
	.word	5
	.word	6
	.word	7
	.word	8
	.word	9
	.word	0
	.word	1
	.word	2
	.word	3
	.word	4
	.word	5
	.word	6
	.word	7
	.word	8
	.word	9
	.word	0
.LC1:
	.word	2
	.word	3
	.word	4
	.word	2
	.word	5
	.word	7
	.word	9
	.word	9
	.word	0
	.word	1
	.word	9
	.word	8
	.word	7
	.word	6
	.word	4
	.word	3
	.word	2
	.word	1
	.word	2
	.word	2
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
