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
	sub	w4, w1, #1
	cmp	w1, 2
	ble	.L47
	cmp	w1, 4
	ble	.L36
	ldr	w5, [x0, 8]
	add	w2, w2, w5
	cmp	w3, w2
	beq	.L7
	cmp	w2, w3
	csel	w2, w2, w3, ge
.L7:
	ldr	w5, [x0, 12]
	str	w2, [sp, 16]
	add	w3, w3, w5
	cmp	w2, w3
	beq	.L8
	cmp	w3, w2
	csel	w3, w3, w2, ge
.L8:
	str	w3, [sp, 20]
	cmp	w4, 5
	ble	.L37
	ldr	w5, [x0, 16]
	add	w2, w2, w5
	cmp	w3, w2
	beq	.L9
	cmp	w2, w3
	csel	w2, w2, w3, ge
.L9:
	ldr	w5, [x0, 20]
	str	w2, [sp, 24]
	add	w3, w3, w5
	cmp	w2, w3
	beq	.L10
	cmp	w3, w2
	csel	w3, w3, w2, ge
.L10:
	str	w3, [sp, 28]
	cmp	w4, 7
	ble	.L38
	ldr	w5, [x0, 24]
	add	w2, w2, w5
	cmp	w3, w2
	beq	.L11
	cmp	w2, w3
	csel	w2, w2, w3, ge
.L11:
	ldr	w5, [x0, 28]
	str	w2, [sp, 32]
	add	w3, w3, w5
	cmp	w2, w3
	beq	.L12
	cmp	w3, w2
	csel	w3, w3, w2, ge
.L12:
	str	w3, [sp, 36]
	cmp	w4, 9
	ble	.L39
	ldr	w5, [x0, 32]
	add	w2, w2, w5
	cmp	w3, w2
	beq	.L13
	cmp	w2, w3
	csel	w2, w2, w3, ge
.L13:
	ldr	w5, [x0, 36]
	str	w2, [sp, 40]
	add	w3, w3, w5
	cmp	w2, w3
	beq	.L14
	cmp	w3, w2
	csel	w3, w3, w2, ge
.L14:
	str	w3, [sp, 44]
	cmp	w4, 11
	ble	.L40
	ldr	w5, [x0, 40]
	add	w2, w2, w5
	cmp	w3, w2
	beq	.L15
	cmp	w2, w3
	csel	w2, w2, w3, ge
.L15:
	ldr	w5, [x0, 44]
	str	w2, [sp, 48]
	add	w3, w3, w5
	cmp	w2, w3
	beq	.L16
	cmp	w3, w2
	csel	w3, w3, w2, ge
.L16:
	str	w3, [sp, 52]
	cmp	w4, 13
	ble	.L41
	ldr	w5, [x0, 48]
	add	w2, w2, w5
	cmp	w3, w2
	beq	.L17
	cmp	w2, w3
	csel	w2, w2, w3, ge
.L17:
	ldr	w5, [x0, 52]
	str	w2, [sp, 56]
	add	w3, w3, w5
	cmp	w2, w3
	beq	.L18
	cmp	w3, w2
	csel	w3, w3, w2, ge
.L18:
	str	w3, [sp, 60]
	cmp	w4, 15
	ble	.L42
	ldp	w6, w5, [x0, 56]
	add	w2, w2, w6
	add	w5, w3, w5
	cmp	w2, w3
	csel	w2, w2, w3, ge
	csel	w2, w2, w3, ne
	str	w2, [sp, 64]
	cmp	w2, w5
	beq	.L20
	cmp	w5, w2
	csel	w5, w5, w2, ge
.L20:
	mov	w3, 16
	str	w5, [sp, 68]
.L6:
	sub	w5, w3, #1
	add	x2, sp, 8
	sub	w6, w3, #2
	sxtw	x9, w3
	sxtw	x5, w5
	sbfiz	x10, x3, 2, 32
	ldr	w7, [x2, w6, sxtw 2]
	ldr	w8, [x0, x9, lsl 2]
	ldr	w6, [x2, x5, lsl 2]
	add	w7, w7, w8
	cmp	w7, w6
	beq	.L21
	cmp	w6, w7
	csel	w6, w6, w7, ge
.L21:
	add	w7, w3, 1
	str	w6, [x2, x9, lsl 2]
	cmp	w1, w7
	ble	.L5
	add	x0, x0, x10
	ldr	w8, [x2, x5, lsl 2]
	ldr	w5, [x0, 4]
	add	w5, w5, w8
	cmp	w6, w5
	beq	.L22
	cmp	w5, w6
	csel	w5, w5, w6, ge
.L22:
	sxtw	x7, w7
	add	w8, w3, 2
	str	w5, [x2, x7, lsl 2]
	cmp	w1, w8
	ble	.L5
	ldr	w9, [x2, x9, lsl 2]
	ldr	w6, [x0, 8]
	add	w6, w6, w9
	cmp	w5, w6
	beq	.L23
	cmp	w6, w5
	csel	w6, w6, w5, ge
.L23:
	sxtw	x8, w8
	add	w9, w3, 3
	str	w6, [x2, x8, lsl 2]
	cmp	w1, w9
	ble	.L5
	ldr	w7, [x2, x7, lsl 2]
	ldr	w5, [x0, 12]
	add	w5, w5, w7
	cmp	w6, w5
	beq	.L24
	cmp	w5, w6
	csel	w5, w5, w6, ge
.L24:
	sxtw	x9, w9
	add	w7, w3, 4
	str	w5, [x2, x9, lsl 2]
	cmp	w1, w7
	ble	.L5
	ldr	w8, [x2, x8, lsl 2]
	ldr	w6, [x0, 16]
	add	w6, w6, w8
	cmp	w5, w6
	beq	.L25
	cmp	w6, w5
	csel	w6, w6, w5, ge
.L25:
	sxtw	x7, w7
	add	w8, w3, 5
	str	w6, [x2, x7, lsl 2]
	cmp	w1, w8
	ble	.L5
	ldr	w9, [x2, x9, lsl 2]
	ldr	w5, [x0, 20]
	add	w5, w5, w9
	cmp	w6, w5
	beq	.L26
	cmp	w5, w6
	csel	w5, w5, w6, ge
.L26:
	sxtw	x8, w8
	add	w9, w3, 6
	str	w5, [x2, x8, lsl 2]
	cmp	w1, w9
	ble	.L5
	ldr	w7, [x2, x7, lsl 2]
	ldr	w6, [x0, 24]
	add	w6, w6, w7
	cmp	w5, w6
	beq	.L27
	cmp	w6, w5
	csel	w6, w6, w5, ge
.L27:
	sxtw	x9, w9
	add	w7, w3, 7
	str	w6, [x2, x9, lsl 2]
	cmp	w1, w7
	ble	.L5
	ldr	w8, [x2, x8, lsl 2]
	ldr	w5, [x0, 28]
	add	w5, w5, w8
	cmp	w6, w5
	beq	.L28
	cmp	w5, w6
	csel	w5, w5, w6, ge
.L28:
	sxtw	x7, w7
	add	w8, w3, 8
	str	w5, [x2, x7, lsl 2]
	cmp	w1, w8
	ble	.L5
	ldr	w9, [x2, x9, lsl 2]
	ldr	w6, [x0, 32]
	add	w6, w6, w9
	cmp	w5, w6
	beq	.L29
	cmp	w6, w5
	csel	w6, w6, w5, ge
.L29:
	sxtw	x8, w8
	add	w9, w3, 9
	str	w6, [x2, x8, lsl 2]
	cmp	w1, w9
	ble	.L5
	ldr	w7, [x2, x7, lsl 2]
	ldr	w5, [x0, 36]
	add	w5, w5, w7
	cmp	w6, w5
	beq	.L30
	cmp	w5, w6
	csel	w5, w5, w6, ge
.L30:
	sxtw	x9, w9
	add	w7, w3, 10
	str	w5, [x2, x9, lsl 2]
	cmp	w1, w7
	ble	.L5
	ldr	w8, [x2, x8, lsl 2]
	ldr	w6, [x0, 40]
	add	w6, w6, w8
	cmp	w5, w6
	beq	.L31
	cmp	w6, w5
	csel	w6, w6, w5, ge
.L31:
	sxtw	x5, w7
	add	w8, w3, 11
	str	w6, [x2, x5, lsl 2]
	cmp	w1, w8
	ble	.L5
	ldr	w9, [x2, x9, lsl 2]
	ldr	w7, [x0, 44]
	add	w7, w7, w9
	cmp	w6, w7
	beq	.L32
	cmp	w7, w6
	csel	w7, w7, w6, ge
.L32:
	sxtw	x8, w8
	add	w6, w3, 12
	str	w7, [x2, x8, lsl 2]
	cmp	w1, w6
	ble	.L5
	ldr	w9, [x2, x5, lsl 2]
	ldr	w5, [x0, 48]
	add	w5, w5, w9
	cmp	w7, w5
	beq	.L33
	cmp	w5, w7
	csel	w5, w5, w7, ge
.L33:
	add	w3, w3, 13
	str	w5, [x2, w6, sxtw 2]
	cmp	w1, w3
	ble	.L5
	ldr	w1, [x2, x8, lsl 2]
	ldr	w0, [x0, 52]
	add	w0, w0, w1
	cmp	w0, w5
	beq	.L34
	cmp	w5, w0
	csel	w5, w5, w0, ge
.L34:
	str	w5, [x2, w3, sxtw 2]
	.p2align 3,,7
.L5:
	adrp	x1, :got:__stack_chk_guard
	ldr	w0, [x2, w4, sxtw 2]
	ldr	x1, [x1, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 72]
	ldr	x2, [x1]
	subs	x3, x3, x2
	mov	x2, 0
	bne	.L48
	ldp	x29, x30, [sp, 80]
	add	sp, sp, 96
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L39:
	.cfi_restore_state
	mov	w3, 8
	b	.L6
	.p2align 2,,3
.L37:
	mov	w3, 4
	b	.L6
	.p2align 2,,3
.L38:
	mov	w3, 6
	b	.L6
	.p2align 2,,3
.L47:
	add	x2, sp, 8
	b	.L5
.L36:
	mov	w3, 2
	b	.L6
.L40:
	mov	w3, 10
	b	.L6
.L41:
	mov	w3, 12
	b	.L6
.L42:
	mov	w3, 14
	b	.L6
.L48:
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
	add	x13, sp, 8
	mov	x19, x0
	ldr	x4, [x4, #:got_lo12:__stack_chk_guard]
	mov	w20, w1
	mov	x21, x2
	mov	w22, w3
	ldr	x0, [x4]
	str	x0, [sp, 1032]
	mov	x0, 0
	mov	x2, 1024
	mov	x0, x13
	mov	w1, 0
	bl	memset
	mov	x13, x0
	cmp	w20, 0
	ble	.L63
	cmp	w22, 0
	ble	.L63
	sub	w8, w22, #1
	add	x0, x21, 4
	mov	x11, x19
	sxtw	x3, w20
	add	x8, x0, w8, uxtw 2
	sbfiz	x12, x20, 6, 32
	add	x2, sp, 68
	mov	x9, 4
	mov	x10, 0
	mov	x6, -64
	.p2align 3,,7
.L51:
	ldr	w7, [x11]
	add	x4, x2, x9
	mov	x1, x21
	b	.L55
	.p2align 2,,3
.L52:
	add	x5, x4, x6
	ldr	w0, [x4]
	ldr	w5, [x5, x9]
	cmp	w5, w0
	beq	.L53
	cmp	w0, w5
	csel	w0, w0, w5, ge
.L53:
	add	x1, x1, 4
	str	w0, [x4, 4]!
	cmp	x8, x1
	beq	.L64
.L55:
	ldr	w0, [x1]
	cmp	w7, w0
	bne	.L52
	add	x0, x4, x6
	add	x1, x1, 4
	ldr	w0, [x0, x10]
	add	w0, w0, 1
	str	w0, [x4, 4]!
	cmp	x8, x1
	bne	.L55
.L64:
	add	x10, x10, 64
	add	x11, x11, 4
	sub	x6, x6, #64
	add	x9, x9, 64
	cmp	x10, x12
	bne	.L51
.L50:
	adrp	x1, :got:__stack_chk_guard
	lsl	x0, x3, 4
	add	x22, x0, w22, sxtw
	ldr	x1, [x1, #:got_lo12:__stack_chk_guard]
	ldr	w0, [x13, x22, lsl 2]
	ldr	x3, [sp, 1032]
	ldr	x2, [x1]
	subs	x3, x3, x2
	mov	x2, 0
	bne	.L65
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
.L63:
	.cfi_restore_state
	sxtw	x3, w20
	b	.L50
.L65:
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
	bne	.L69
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
.L69:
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
