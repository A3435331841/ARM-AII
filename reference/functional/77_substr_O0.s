	.arch armv8-a
	.file	"77_substr.cpp"
	.text
	.align	2
	.global	_Z3MAXii
	.type	_Z3MAXii, %function
_Z3MAXii:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	str	w1, [sp, 8]
	ldr	w1, [sp, 12]
	ldr	w0, [sp, 8]
	cmp	w1, w0
	bne	.L2
	ldr	w0, [sp, 12]
	b	.L3
.L2:
	ldr	w1, [sp, 12]
	ldr	w0, [sp, 8]
	cmp	w1, w0
	ble	.L4
	ldr	w0, [sp, 12]
	b	.L3
.L4:
	ldr	w0, [sp, 8]
.L3:
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z3MAXii, .-_Z3MAXii
	.align	2
	.global	_Z19max_sum_nonadjacentPii
	.type	_Z19max_sum_nonadjacentPii, %function
_Z19max_sum_nonadjacentPii:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	stp	x29, x30, [sp, 96]
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	add	x29, sp, 96
	str	x0, [sp, 8]
	str	w1, [sp, 4]
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 88]
	mov	x1, 0
	add	x0, sp, 24
	movi	v0.4s, 0
	stp	q0, q0, [x0]
	stp	q0, q0, [x0, 32]
	ldr	x0, [sp, 8]
	ldr	w0, [x0]
	str	w0, [sp, 24]
	ldr	x0, [sp, 8]
	ldr	w2, [x0]
	ldr	x0, [sp, 8]
	add	x0, x0, 4
	ldr	w0, [x0]
	mov	w1, w0
	mov	w0, w2
	bl	_Z3MAXii
	str	w0, [sp, 28]
	mov	w0, 2
	str	w0, [sp, 20]
	b	.L6
.L7:
	ldr	w0, [sp, 20]
	sub	w0, w0, #2
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x1, sp, 24
	ldr	w1, [x1, x0]
	ldrsw	x0, [sp, 20]
	lsl	x0, x0, 2
	ldr	x2, [sp, 8]
	add	x0, x2, x0
	ldr	w0, [x0]
	add	w2, w1, w0
	ldr	w0, [sp, 20]
	sub	w0, w0, #1
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x1, sp, 24
	ldr	w0, [x1, x0]
	mov	w1, w0
	mov	w0, w2
	bl	_Z3MAXii
	mov	w2, w0
	ldrsw	x0, [sp, 20]
	lsl	x0, x0, 2
	add	x1, sp, 24
	str	w2, [x1, x0]
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	str	w0, [sp, 20]
.L6:
	ldr	w1, [sp, 20]
	ldr	w0, [sp, 4]
	cmp	w1, w0
	blt	.L7
	ldr	w0, [sp, 4]
	sub	w0, w0, #1
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x1, sp, 24
	ldr	w0, [x1, x0]
	mov	w1, w0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 88]
	ldr	x2, [x0]
	subs	x3, x3, x2
	mov	x2, 0
	beq	.L9
	bl	__stack_chk_fail
.L9:
	mov	w0, w1
	ldp	x29, x30, [sp, 96]
	add	sp, sp, 112
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z19max_sum_nonadjacentPii, .-_Z19max_sum_nonadjacentPii
	.align	2
	.global	_Z21longest_common_subseqPiiS_i
	.type	_Z21longest_common_subseqPiiS_i, %function
_Z21longest_common_subseqPiiS_i:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	sub	sp, sp, #1072
	.cfi_def_cfa_offset 1088
	str	xzr, [sp, 1024]
	str	x0, [sp, 24]
	str	w1, [sp, 20]
	str	x2, [sp, 8]
	str	w3, [sp, 16]
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 1064]
	mov	x1, 0
	add	x0, sp, 40
	mov	x1, 1024
	mov	x2, x1
	mov	w1, 0
	bl	memset
	mov	w0, 1
	str	w0, [sp, 32]
	b	.L11
.L16:
	mov	w0, 1
	str	w0, [sp, 36]
	b	.L12
.L15:
	ldrsw	x0, [sp, 32]
	lsl	x0, x0, 2
	sub	x0, x0, #4
	ldr	x1, [sp, 24]
	add	x0, x1, x0
	ldr	w1, [x0]
	ldrsw	x0, [sp, 36]
	lsl	x0, x0, 2
	sub	x0, x0, #4
	ldr	x2, [sp, 8]
	add	x0, x2, x0
	ldr	w0, [x0]
	cmp	w1, w0
	bne	.L13
	ldr	w0, [sp, 32]
	sub	w1, w0, #1
	ldr	w0, [sp, 36]
	sub	w0, w0, #1
	sxtw	x0, w0
	sxtw	x1, w1
	lsl	x1, x1, 4
	add	x0, x1, x0
	lsl	x0, x0, 2
	add	x1, sp, 40
	ldr	w0, [x1, x0]
	add	w2, w0, 1
	ldrsw	x0, [sp, 36]
	ldrsw	x1, [sp, 32]
	lsl	x1, x1, 4
	add	x0, x1, x0
	lsl	x0, x0, 2
	add	x1, sp, 40
	str	w2, [x1, x0]
	b	.L14
.L13:
	ldr	w0, [sp, 32]
	sub	w1, w0, #1
	ldrsw	x0, [sp, 36]
	sxtw	x1, w1
	lsl	x1, x1, 4
	add	x0, x1, x0
	lsl	x0, x0, 2
	add	x1, sp, 40
	ldr	w2, [x1, x0]
	ldr	w0, [sp, 36]
	sub	w0, w0, #1
	sxtw	x0, w0
	ldrsw	x1, [sp, 32]
	lsl	x1, x1, 4
	add	x0, x1, x0
	lsl	x0, x0, 2
	add	x1, sp, 40
	ldr	w0, [x1, x0]
	mov	w1, w0
	mov	w0, w2
	bl	_Z3MAXii
	mov	w2, w0
	ldrsw	x0, [sp, 36]
	ldrsw	x1, [sp, 32]
	lsl	x1, x1, 4
	add	x0, x1, x0
	lsl	x0, x0, 2
	add	x1, sp, 40
	str	w2, [x1, x0]
.L14:
	ldr	w0, [sp, 36]
	add	w0, w0, 1
	str	w0, [sp, 36]
.L12:
	ldr	w1, [sp, 36]
	ldr	w0, [sp, 16]
	cmp	w1, w0
	ble	.L15
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L11:
	ldr	w1, [sp, 32]
	ldr	w0, [sp, 20]
	cmp	w1, w0
	ble	.L16
	ldrsw	x0, [sp, 16]
	ldrsw	x1, [sp, 20]
	lsl	x1, x1, 4
	add	x0, x1, x0
	lsl	x0, x0, 2
	add	x1, sp, 40
	ldr	w0, [x1, x0]
	mov	w1, w0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 1064]
	ldr	x2, [x0]
	subs	x3, x3, x2
	mov	x2, 0
	beq	.L18
	bl	__stack_chk_fail
.L18:
	mov	w0, w1
	add	sp, sp, 1072
	.cfi_def_cfa_offset 16
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z21longest_common_subseqPiiS_i, .-_Z21longest_common_subseqPiiS_i
	.align	2
	.global	main
	.type	main, %function
main:
.LFB3:
	.cfi_startproc
	sub	sp, sp, #144
	.cfi_def_cfa_offset 144
	stp	x29, x30, [sp, 128]
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	add	x29, sp, 128
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 120]
	mov	x1, 0
	adrp	x0, .LC0
	add	x1, x0, :lo12:.LC0
	add	x0, sp, 56
	ldp	q0, q1, [x1]
	stp	q0, q1, [x0]
	ldr	q0, [x1, 32]
	str	q0, [x0, 32]
	ldr	q0, [x1, 44]
	str	q0, [x0, 44]
	adrp	x0, .LC1
	add	x1, x0, :lo12:.LC1
	mov	x0, sp
	ldp	q0, q1, [x1]
	stp	q0, q1, [x0]
	ldr	q0, [x1, 32]
	str	q0, [x0, 32]
	ldr	w1, [x1, 48]
	str	w1, [x0, 48]
	add	x0, sp, 56
	mov	w1, 15
	bl	_Z19max_sum_nonadjacentPii
	bl	putint
	mov	w0, 10
	bl	putch
	mov	x1, sp
	add	x0, sp, 56
	mov	w3, 13
	mov	x2, x1
	mov	w1, 15
	bl	_Z21longest_common_subseqPiiS_i
	bl	putint
	mov	w0, 10
	bl	putch
	mov	w0, 0
	mov	w1, w0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 120]
	ldr	x2, [x0]
	subs	x3, x3, x2
	mov	x2, 0
	beq	.L21
	bl	__stack_chk_fail
.L21:
	mov	w0, w1
	ldp	x29, x30, [sp, 128]
	add	sp, sp, 144
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.section	.rodata
	.align	3
.LC0:
	.word	8
	.word	7
	.word	4
	.word	1
	.word	2
	.word	7
	.word	0
	.word	1
	.word	9
	.word	3
	.word	4
	.word	8
	.word	3
	.word	7
	.word	0
	.align	3
.LC1:
	.word	3
	.word	9
	.word	7
	.word	1
	.word	4
	.word	2
	.word	4
	.word	3
	.word	6
	.word	8
	.word	0
	.word	1
	.word	5
	.text
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
