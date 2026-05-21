	.arch armv8-a
	.file	"63_big_int_mul.cpp"
	.text
	.section	.rodata
	.align	2
	.type	_ZL3len, %object
	.size	_ZL3len, 4
_ZL3len:
	.word	20
	.text
	.align	2
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	sub	sp, sp, #576
	.cfi_def_cfa_offset 592
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 568]
	mov	x1, 0
	adrp	x0, .LC0
	add	x1, x0, :lo12:.LC0
	add	x0, sp, 40
	ldp	q0, q1, [x1]
	stp	q0, q1, [x0]
	ldp	q0, q1, [x1, 32]
	stp	q0, q1, [x0, 32]
	ldr	q0, [x1, 64]
	str	q0, [x0, 64]
	adrp	x0, .LC1
	add	x1, x0, :lo12:.LC1
	add	x0, sp, 120
	ldp	q0, q1, [x1]
	stp	q0, q1, [x0]
	ldp	q0, q1, [x1, 32]
	stp	q0, q1, [x0, 32]
	ldr	q0, [x1, 64]
	str	q0, [x0, 64]
	mov	w0, 20
	str	w0, [sp, 24]
	mov	w0, 20
	str	w0, [sp, 28]
	add	x0, sp, 408
	movi	v0.4s, 0
	stp	q0, q0, [x0]
	stp	q0, q0, [x0, 32]
	stp	q0, q0, [x0, 64]
	stp	q0, q0, [x0, 96]
	stp	q0, q0, [x0, 128]
	str	wzr, [sp, 12]
	b	.L2
.L3:
	ldrsw	x0, [sp, 12]
	lsl	x0, x0, 2
	add	x1, sp, 40
	ldr	w2, [x1, x0]
	ldrsw	x0, [sp, 12]
	lsl	x0, x0, 2
	add	x1, sp, 200
	str	w2, [x1, x0]
	ldr	w0, [sp, 12]
	add	w0, w0, 1
	str	w0, [sp, 12]
.L2:
	ldr	w1, [sp, 12]
	ldr	w0, [sp, 24]
	cmp	w1, w0
	blt	.L3
	str	wzr, [sp, 12]
	b	.L4
.L5:
	ldrsw	x0, [sp, 12]
	lsl	x0, x0, 2
	add	x1, sp, 120
	ldr	w2, [x1, x0]
	ldrsw	x0, [sp, 12]
	lsl	x0, x0, 2
	add	x1, sp, 304
	str	w2, [x1, x0]
	ldr	w0, [sp, 12]
	add	w0, w0, 1
	str	w0, [sp, 12]
.L4:
	ldr	w1, [sp, 12]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	blt	.L5
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 28]
	add	w0, w1, w0
	sub	w0, w0, #1
	str	w0, [sp, 20]
	str	wzr, [sp, 12]
	b	.L6
.L7:
	ldrsw	x0, [sp, 12]
	lsl	x0, x0, 2
	add	x1, sp, 408
	str	wzr, [x1, x0]
	ldr	w0, [sp, 12]
	add	w0, w0, 1
	str	w0, [sp, 12]
.L6:
	ldr	w1, [sp, 12]
	ldr	w0, [sp, 20]
	cmp	w1, w0
	ble	.L7
	str	wzr, [sp, 32]
	ldr	w0, [sp, 28]
	sub	w0, w0, #1
	str	w0, [sp, 12]
	b	.L8
.L13:
	ldrsw	x0, [sp, 12]
	lsl	x0, x0, 2
	add	x1, sp, 304
	ldr	w0, [x1, x0]
	str	w0, [sp, 36]
	ldr	w0, [sp, 24]
	sub	w0, w0, #1
	str	w0, [sp, 16]
	b	.L9
.L12:
	ldrsw	x0, [sp, 20]
	lsl	x0, x0, 2
	add	x1, sp, 408
	ldr	w1, [x1, x0]
	ldrsw	x0, [sp, 16]
	lsl	x0, x0, 2
	add	x2, sp, 200
	ldr	w2, [x2, x0]
	ldr	w0, [sp, 36]
	mul	w0, w2, w0
	add	w0, w1, w0
	str	w0, [sp, 32]
	ldr	w0, [sp, 32]
	cmp	w0, 9
	ble	.L10
	ldrsw	x0, [sp, 20]
	lsl	x0, x0, 2
	add	x1, sp, 408
	ldr	w2, [sp, 32]
	str	w2, [x1, x0]
	ldr	w0, [sp, 20]
	sub	w0, w0, #1
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x1, sp, 408
	ldr	w1, [x1, x0]
	ldr	w0, [sp, 32]
	mov	w2, 26215
	movk	w2, 0x6666, lsl 16
	smull	x2, w0, w2
	lsr	x2, x2, 32
	asr	w2, w2, 2
	asr	w0, w0, 31
	sub	w0, w2, w0
	ldr	w2, [sp, 20]
	sub	w3, w2, #1
	add	w2, w1, w0
	sxtw	x0, w3
	lsl	x0, x0, 2
	add	x1, sp, 408
	str	w2, [x1, x0]
	b	.L11
.L10:
	ldrsw	x0, [sp, 20]
	lsl	x0, x0, 2
	add	x1, sp, 408
	ldr	w2, [sp, 32]
	str	w2, [x1, x0]
.L11:
	ldr	w0, [sp, 16]
	sub	w0, w0, #1
	str	w0, [sp, 16]
	ldr	w0, [sp, 20]
	sub	w0, w0, #1
	str	w0, [sp, 20]
.L9:
	ldr	w0, [sp, 16]
	cmp	w0, 0
	bge	.L12
	ldr	w1, [sp, 20]
	ldr	w0, [sp, 24]
	add	w0, w1, w0
	sub	w0, w0, #1
	str	w0, [sp, 20]
	ldr	w0, [sp, 12]
	sub	w0, w0, #1
	str	w0, [sp, 12]
.L8:
	ldr	w0, [sp, 12]
	cmp	w0, 0
	bge	.L13
	ldr	w0, [sp, 408]
	cmp	w0, 0
	beq	.L14
	ldr	w0, [sp, 408]
	bl	putint
.L14:
	mov	w0, 1
	str	w0, [sp, 12]
	b	.L15
.L16:
	ldrsw	x0, [sp, 12]
	lsl	x0, x0, 2
	add	x1, sp, 408
	ldr	w0, [x1, x0]
	bl	putint
	ldr	w0, [sp, 12]
	add	w0, w0, 1
	str	w0, [sp, 12]
.L15:
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 28]
	add	w0, w1, w0
	ldr	w1, [sp, 12]
	cmp	w1, w0
	blt	.L16
	mov	w0, 0
	mov	w1, w0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 568]
	ldr	x2, [x0]
	subs	x3, x3, x2
	mov	x2, 0
	beq	.L18
	bl	__stack_chk_fail
.L18:
	mov	w0, w1
	add	sp, sp, 576
	.cfi_def_cfa_offset 16
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.section	.rodata
	.align	3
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
	.align	3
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
	.text
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
