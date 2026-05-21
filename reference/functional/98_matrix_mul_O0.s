	.arch armv8-a
	.file	"98_matrix_mul.cpp"
	.text
	.global	M
	.bss
	.align	2
	.type	M, %object
	.size	M, 4
M:
	.zero	4
	.global	L
	.align	2
	.type	L, %object
	.size	L, 4
L:
	.zero	4
	.global	N
	.align	2
	.type	N, %object
	.size	N, 4
N:
	.zero	4
	.text
	.align	2
	.global	_Z3mulPfS_S_S_S_S_S_S_S_
	.type	_Z3mulPfS_S_S_S_S_S_S_S_, %function
_Z3mulPfS_S_S_S_S_S_S_S_:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #80
	.cfi_def_cfa_offset 80
	str	x0, [sp, 56]
	str	x1, [sp, 48]
	str	x2, [sp, 40]
	str	x3, [sp, 32]
	str	x4, [sp, 24]
	str	x5, [sp, 16]
	str	x6, [sp, 8]
	str	x7, [sp]
	str	wzr, [sp, 76]
	ldr	x0, [sp, 56]
	ldr	s1, [x0]
	ldr	x0, [sp, 32]
	ldr	s0, [x0]
	fmul	s1, s1, s0
	ldr	x0, [sp, 56]
	add	x0, x0, 4
	ldr	s2, [x0]
	ldr	x0, [sp, 24]
	ldr	s0, [x0]
	fmul	s0, s2, s0
	fadd	s1, s1, s0
	ldr	x0, [sp, 56]
	add	x0, x0, 8
	ldr	s2, [x0]
	ldr	x0, [sp, 16]
	ldr	s0, [x0]
	fmul	s0, s2, s0
	fadd	s0, s1, s0
	ldr	x0, [sp, 8]
	str	s0, [x0]
	ldr	x0, [sp, 56]
	ldr	s1, [x0]
	ldr	x0, [sp, 32]
	add	x0, x0, 4
	ldr	s0, [x0]
	fmul	s1, s1, s0
	ldr	x0, [sp, 56]
	add	x0, x0, 4
	ldr	s2, [x0]
	ldr	x0, [sp, 24]
	add	x0, x0, 4
	ldr	s0, [x0]
	fmul	s0, s2, s0
	fadd	s1, s1, s0
	ldr	x0, [sp, 56]
	add	x0, x0, 8
	ldr	s2, [x0]
	ldr	x0, [sp, 16]
	add	x0, x0, 4
	ldr	s0, [x0]
	fmul	s0, s2, s0
	ldr	x0, [sp, 8]
	add	x0, x0, 4
	fadd	s0, s1, s0
	str	s0, [x0]
	ldr	x0, [sp, 56]
	ldr	s1, [x0]
	ldr	x0, [sp, 32]
	add	x0, x0, 8
	ldr	s0, [x0]
	fmul	s1, s1, s0
	ldr	x0, [sp, 56]
	add	x0, x0, 4
	ldr	s2, [x0]
	ldr	x0, [sp, 24]
	add	x0, x0, 8
	ldr	s0, [x0]
	fmul	s0, s2, s0
	fadd	s1, s1, s0
	ldr	x0, [sp, 56]
	add	x0, x0, 8
	ldr	s2, [x0]
	ldr	x0, [sp, 16]
	add	x0, x0, 8
	ldr	s0, [x0]
	fmul	s0, s2, s0
	ldr	x0, [sp, 8]
	add	x0, x0, 8
	fadd	s0, s1, s0
	str	s0, [x0]
	ldr	x0, [sp, 48]
	ldr	s1, [x0]
	ldr	x0, [sp, 32]
	ldr	s0, [x0]
	fmul	s1, s1, s0
	ldr	x0, [sp, 48]
	add	x0, x0, 4
	ldr	s2, [x0]
	ldr	x0, [sp, 24]
	ldr	s0, [x0]
	fmul	s0, s2, s0
	fadd	s1, s1, s0
	ldr	x0, [sp, 48]
	add	x0, x0, 8
	ldr	s2, [x0]
	ldr	x0, [sp, 16]
	ldr	s0, [x0]
	fmul	s0, s2, s0
	fadd	s0, s1, s0
	ldr	x0, [sp]
	str	s0, [x0]
	ldr	x0, [sp, 48]
	ldr	s1, [x0]
	ldr	x0, [sp, 32]
	add	x0, x0, 4
	ldr	s0, [x0]
	fmul	s1, s1, s0
	ldr	x0, [sp, 48]
	add	x0, x0, 4
	ldr	s2, [x0]
	ldr	x0, [sp, 24]
	add	x0, x0, 4
	ldr	s0, [x0]
	fmul	s0, s2, s0
	fadd	s1, s1, s0
	ldr	x0, [sp, 48]
	add	x0, x0, 8
	ldr	s2, [x0]
	ldr	x0, [sp, 16]
	add	x0, x0, 4
	ldr	s0, [x0]
	fmul	s0, s2, s0
	ldr	x0, [sp]
	add	x0, x0, 4
	fadd	s0, s1, s0
	str	s0, [x0]
	ldr	x0, [sp, 48]
	ldr	s1, [x0]
	ldr	x0, [sp, 32]
	add	x0, x0, 8
	ldr	s0, [x0]
	fmul	s1, s1, s0
	ldr	x0, [sp, 48]
	add	x0, x0, 4
	ldr	s2, [x0]
	ldr	x0, [sp, 24]
	add	x0, x0, 8
	ldr	s0, [x0]
	fmul	s0, s2, s0
	fadd	s1, s1, s0
	ldr	x0, [sp, 48]
	add	x0, x0, 8
	ldr	s2, [x0]
	ldr	x0, [sp, 16]
	add	x0, x0, 8
	ldr	s0, [x0]
	fmul	s0, s2, s0
	ldr	x0, [sp]
	add	x0, x0, 8
	fadd	s0, s1, s0
	str	s0, [x0]
	ldr	x0, [sp, 40]
	ldr	s1, [x0]
	ldr	x0, [sp, 32]
	ldr	s0, [x0]
	fmul	s1, s1, s0
	ldr	x0, [sp, 40]
	add	x0, x0, 4
	ldr	s2, [x0]
	ldr	x0, [sp, 24]
	ldr	s0, [x0]
	fmul	s0, s2, s0
	fadd	s1, s1, s0
	ldr	x0, [sp, 40]
	add	x0, x0, 8
	ldr	s2, [x0]
	ldr	x0, [sp, 16]
	ldr	s0, [x0]
	fmul	s0, s2, s0
	fadd	s0, s1, s0
	ldr	x0, [sp, 80]
	str	s0, [x0]
	ldr	x0, [sp, 40]
	ldr	s1, [x0]
	ldr	x0, [sp, 32]
	add	x0, x0, 4
	ldr	s0, [x0]
	fmul	s1, s1, s0
	ldr	x0, [sp, 40]
	add	x0, x0, 4
	ldr	s2, [x0]
	ldr	x0, [sp, 24]
	add	x0, x0, 4
	ldr	s0, [x0]
	fmul	s0, s2, s0
	fadd	s1, s1, s0
	ldr	x0, [sp, 40]
	add	x0, x0, 8
	ldr	s2, [x0]
	ldr	x0, [sp, 16]
	add	x0, x0, 4
	ldr	s0, [x0]
	fmul	s0, s2, s0
	ldr	x0, [sp, 80]
	add	x0, x0, 4
	fadd	s0, s1, s0
	str	s0, [x0]
	ldr	x0, [sp, 40]
	ldr	s1, [x0]
	ldr	x0, [sp, 32]
	add	x0, x0, 8
	ldr	s0, [x0]
	fmul	s1, s1, s0
	ldr	x0, [sp, 40]
	add	x0, x0, 4
	ldr	s2, [x0]
	ldr	x0, [sp, 24]
	add	x0, x0, 8
	ldr	s0, [x0]
	fmul	s0, s2, s0
	fadd	s1, s1, s0
	ldr	x0, [sp, 40]
	add	x0, x0, 8
	ldr	s2, [x0]
	ldr	x0, [sp, 16]
	add	x0, x0, 8
	ldr	s0, [x0]
	fmul	s0, s2, s0
	ldr	x0, [sp, 80]
	add	x0, x0, 8
	fadd	s0, s1, s0
	str	s0, [x0]
	mov	w0, 0
	add	sp, sp, 80
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z3mulPfS_S_S_S_S_S_S_S_, .-_Z3mulPfS_S_S_S_S_S_S_S_
	.align	2
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #208
	.cfi_def_cfa_offset 208
	stp	x29, x30, [sp, 192]
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	add	x29, sp, 192
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 184]
	mov	x1, 0
	adrp	x0, N
	add	x0, x0, :lo12:N
	mov	w1, 3
	str	w1, [x0]
	adrp	x0, M
	add	x0, x0, :lo12:M
	mov	w1, 3
	str	w1, [x0]
	adrp	x0, L
	add	x0, x0, :lo12:L
	mov	w1, 3
	str	w1, [x0]
	str	wzr, [sp, 24]
	b	.L4
.L5:
	ldr	s0, [sp, 24]
	scvtf	s0, s0
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	add	x1, sp, 32
	str	s0, [x1, x0]
	ldr	s0, [sp, 24]
	scvtf	s0, s0
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	add	x1, sp, 48
	str	s0, [x1, x0]
	ldr	s0, [sp, 24]
	scvtf	s0, s0
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	add	x1, sp, 64
	str	s0, [x1, x0]
	ldr	s0, [sp, 24]
	scvtf	s0, s0
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	add	x1, sp, 80
	str	s0, [x1, x0]
	ldr	s0, [sp, 24]
	scvtf	s0, s0
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	add	x1, sp, 96
	str	s0, [x1, x0]
	ldr	s0, [sp, 24]
	scvtf	s0, s0
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	add	x1, sp, 112
	str	s0, [x1, x0]
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L4:
	adrp	x0, M
	add	x0, x0, :lo12:M
	ldr	w0, [x0]
	ldr	w1, [sp, 24]
	cmp	w1, w0
	blt	.L5
	add	x7, sp, 128
	add	x6, sp, 160
	add	x5, sp, 112
	add	x4, sp, 96
	add	x3, sp, 80
	add	x2, sp, 64
	add	x1, sp, 48
	add	x8, sp, 32
	add	x0, sp, 144
	str	x0, [sp]
	mov	x0, x8
	bl	_Z3mulPfS_S_S_S_S_S_S_S_
	str	w0, [sp, 24]
	b	.L6
.L7:
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	add	x1, sp, 160
	ldr	s0, [x1, x0]
	fcvtzs	s0, s0
	str	s0, [sp, 28]
	ldr	w0, [sp, 28]
	bl	putint
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L6:
	adrp	x0, N
	add	x0, x0, :lo12:N
	ldr	w0, [x0]
	ldr	w1, [sp, 24]
	cmp	w1, w0
	blt	.L7
	mov	w0, 10
	str	w0, [sp, 28]
	str	wzr, [sp, 24]
	ldr	w0, [sp, 28]
	bl	putch
	b	.L8
.L9:
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	add	x1, sp, 128
	ldr	s0, [x1, x0]
	fcvtzs	s0, s0
	str	s0, [sp, 28]
	ldr	w0, [sp, 28]
	bl	putint
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L8:
	adrp	x0, N
	add	x0, x0, :lo12:N
	ldr	w0, [x0]
	ldr	w1, [sp, 24]
	cmp	w1, w0
	blt	.L9
	mov	w0, 10
	str	w0, [sp, 28]
	str	wzr, [sp, 24]
	ldr	w0, [sp, 28]
	bl	putch
	b	.L10
.L11:
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	add	x1, sp, 144
	ldr	s0, [x1, x0]
	fcvtzs	s0, s0
	str	s0, [sp, 28]
	ldr	w0, [sp, 28]
	bl	putint
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L10:
	adrp	x0, N
	add	x0, x0, :lo12:N
	ldr	w0, [x0]
	ldr	w1, [sp, 24]
	cmp	w1, w0
	blt	.L11
	mov	w0, 10
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	bl	putch
	mov	w0, 0
	mov	w1, w0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 184]
	ldr	x2, [x0]
	subs	x3, x3, x2
	mov	x2, 0
	beq	.L13
	bl	__stack_chk_fail
.L13:
	mov	w0, w1
	ldp	x29, x30, [sp, 192]
	add	sp, sp, 208
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
