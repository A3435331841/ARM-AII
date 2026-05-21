	.arch armv8-a
	.file	"77_substr.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z3MAXii
	.type	_Z3MAXii, %function
_Z3MAXii:
.LFB0:
	.cfi_startproc
	cmp	w0, w1
	csel	w0, w0, w1, ge
	ret
	.cfi_endproc
.LFE0:
	.size	_Z3MAXii, .-_Z3MAXii
	.align	2
	.p2align 4,,11
	.global	_Z19max_sum_nonadjacentPii
	.type	_Z19max_sum_nonadjacentPii, %function
_Z19max_sum_nonadjacentPii:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #96
	.cfi_def_cfa_offset 96
	adrp	x2, :got:__stack_chk_guard
	movi	v0.4s, 0
	add	x4, sp, 16
	stp	x29, x30, [sp, 80]
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	add	x29, sp, 80
	ldr	x5, [x2, #:got_lo12:__stack_chk_guard]
	ldp	w2, w3, [x0]
	ldr	x6, [x5]
	str	x6, [sp, 72]
	mov	x6, 0
	stp	q0, q0, [x4]
	str	w2, [sp, 8]
	str	q0, [x4, 32]
	str	xzr, [x4, 48]
	cmp	w2, w3
	beq	.L4
	cmp	w3, w2
	csel	w3, w3, w2, ge
.L4:
	str	w3, [sp, 12]
	cmp	w1, 2
	ble	.L5
	sub	w6, w1, #3
	add	x6, x0, w6, uxtw 2
	b	.L7
	.p2align 2,,3
.L10:
	ldr	w2, [x4, -4]
	add	x0, x0, 4
	add	x4, x4, 4
.L7:
	ldr	w5, [x0, 8]
	add	w2, w2, w5
	cmp	w2, w3
	beq	.L6
	cmp	w3, w2
	csel	w3, w3, w2, ge
.L6:
	str	w3, [x4]
	cmp	x0, x6
	bne	.L10
.L5:
	adrp	x2, :got:__stack_chk_guard
	sub	w1, w1, #1
	add	x0, sp, 8
	ldr	x2, [x2, #:got_lo12:__stack_chk_guard]
	ldr	w0, [x0, w1, sxtw 2]
	ldr	x1, [sp, 72]
	ldr	x3, [x2]
	subs	x1, x1, x3
	mov	x3, 0
	bne	.L11
	ldp	x29, x30, [sp, 80]
	add	sp, sp, 96
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
.L11:
	.cfi_restore_state
	bl	__stack_chk_fail
	.cfi_endproc
.LFE1:
	.size	_Z19max_sum_nonadjacentPii, .-_Z19max_sum_nonadjacentPii
	.align	2
	.p2align 4,,11
	.global	_Z21longest_common_subseqPiiS_i
	.type	_Z21longest_common_subseqPiiS_i, %function
_Z21longest_common_subseqPiiS_i:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	stp	x21, x22, [sp, 32]
	sub	sp, sp, #1040
	.cfi_def_cfa_offset 1088
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	.cfi_offset 21, -16
	.cfi_offset 22, -8
	str	xzr, [sp, 1024]
	adrp	x4, :got:__stack_chk_guard
	add	x11, sp, 8
	mov	x19, x0
	ldr	x4, [x4, #:got_lo12:__stack_chk_guard]
	mov	w22, w1
	mov	x21, x2
	mov	w20, w3
	ldr	x0, [x4]
	str	x0, [sp, 1032]
	mov	x0, 0
	mov	x2, 1024
	mov	x0, x11
	mov	w1, 0
	bl	memset
	mov	x11, x0
	cmp	w22, 0
	ble	.L13
	sub	w3, w22, #1
	sub	w8, w20, #1
	add	x1, x19, 4
	add	x0, x21, 4
	mov	x9, x19
	add	x3, x1, w3, uxtw 2
	add	x8, x0, w8, uxtw 2
	add	x10, sp, 72
	.p2align 3,,7
.L14:
	cmp	w20, 0
	ble	.L20
	ldr	w7, [x9]
	mov	x5, x10
	mov	x4, x21
	b	.L18
	.p2align 2,,3
.L15:
	ldr	w6, [x5, -60]
	ldr	w0, [x5]
	cmp	w6, w0
	beq	.L16
	cmp	w0, w6
	csel	w0, w0, w6, ge
.L16:
	add	x4, x4, 4
	str	w0, [x5, 4]!
	cmp	x4, x8
	beq	.L20
.L18:
	ldr	w0, [x4]
	cmp	w7, w0
	bne	.L15
	ldr	w0, [x5, -64]
	add	x4, x4, 4
	add	w0, w0, 1
	str	w0, [x5, 4]!
	cmp	x4, x8
	bne	.L18
.L20:
	add	x9, x9, 4
	add	x10, x10, 64
	cmp	x9, x3
	bne	.L14
.L13:
	adrp	x1, :got:__stack_chk_guard
	sbfiz	x22, x22, 4, 32
	add	x20, x22, w20, sxtw
	ldr	x1, [x1, #:got_lo12:__stack_chk_guard]
	ldr	w0, [x11, x20, lsl 2]
	ldr	x3, [sp, 1032]
	ldr	x2, [x1]
	subs	x3, x3, x2
	mov	x2, 0
	bne	.L24
	add	sp, sp, 1040
	.cfi_remember_state
	.cfi_def_cfa_offset 48
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L24:
	.cfi_restore_state
	bl	__stack_chk_fail
	.cfi_endproc
.LFE2:
	.size	_Z21longest_common_subseqPiiS_i, .-_Z21longest_common_subseqPiiS_i
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB3:
	.cfi_startproc
	sub	sp, sp, #160
	.cfi_def_cfa_offset 160
	adrp	x2, .LANCHOR0
	add	x2, x2, :lo12:.LANCHOR0
	adrp	x4, :got:__stack_chk_guard
	add	x3, x2, 64
	mov	w1, 15
	stp	x29, x30, [sp, 128]
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	add	x29, sp, 128
	ldp	q0, q4, [x3]
	stp	x19, x20, [sp, 144]
	.cfi_offset 19, -16
	.cfi_offset 20, -8
	mov	x19, sp
	ldr	q1, [x2, 32]
	add	x20, sp, 56
	ldr	x4, [x4, #:got_lo12:__stack_chk_guard]
	mov	x0, x20
	ldp	q2, q3, [x2]
	ldr	x5, [x4]
	str	x5, [sp, 120]
	mov	x5, 0
	ldr	w4, [x3, 48]
	stp	q0, q4, [x19]
	str	q1, [sp, 88]
	ldr	q1, [x3, 32]
	stp	q2, q3, [x20]
	ldr	q0, [x2, 44]
	str	q1, [x19, 32]
	str	w4, [x19, 48]
	str	q0, [x20, 44]
	bl	_Z19max_sum_nonadjacentPii
	bl	putint
	mov	w0, 10
	bl	putch
	mov	x2, x19
	mov	w1, 15
	mov	w3, 13
	mov	x0, x20
	bl	_Z21longest_common_subseqPiiS_i
	bl	putint
	mov	w0, 10
	bl	putch
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 120]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L28
	mov	w0, 0
	ldp	x29, x30, [sp, 128]
	ldp	x19, x20, [sp, 144]
	add	sp, sp, 160
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L28:
	.cfi_restore_state
	bl	__stack_chk_fail
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.section	.rodata
	.align	3
	.set	.LANCHOR0,. + 0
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
	.zero	4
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
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
