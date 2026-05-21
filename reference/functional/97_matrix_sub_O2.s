	.arch armv8-a
	.file	"97_matrix_sub.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z3subPfS_S_S_S_S_S_S_S_
	.type	_Z3subPfS_S_S_S_S_S_S_S_, %function
_Z3subPfS_S_S_S_S_S_S_S_:
.LFB0:
	.cfi_startproc
	ldr	x9, [sp]
	mov	x8, 0
.L2:
	ldr	s1, [x3, x8]
	ldr	s0, [x0, x8]
	fsub	s0, s0, s1
	str	s0, [x6, x8]
	ldr	s1, [x4, x8]
	ldr	s0, [x1, x8]
	fsub	s0, s0, s1
	str	s0, [x7, x8]
	ldr	s0, [x2, x8]
	ldr	s1, [x5, x8]
	fsub	s0, s0, s1
	str	s0, [x9, x8]
	add	x8, x8, 4
	cmp	x8, 12
	bne	.L2
	mov	w0, 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z3subPfS_S_S_S_S_S_S_S_, .-_Z3subPfS_S_S_S_S_S_S_S_
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #224
	.cfi_def_cfa_offset 224
	adrp	x1, :got:__stack_chk_guard
	adrp	x2, .LANCHOR0
	add	x10, x2, :lo12:.LANCHOR0
	fmov	s0, 2.0e+0
	mov	x8, 4575657221408423936
	stp	x29, x30, [sp, 176]
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	add	x29, sp, 176
	add	x0, sp, 128
	ldr	x1, [x1, #:got_lo12:__stack_chk_guard]
	str	x21, [sp, 208]
	mov	w9, 3
	.cfi_offset 21, -16
	add	x21, sp, 144
	ldr	x3, [x1]
	str	x3, [sp, 168]
	mov	x3, 0
	str	x0, [sp]
	str	w9, [x2, #:lo12:.LANCHOR0]
	add	x7, sp, 112
	add	x5, sp, 96
	add	x4, sp, 80
	mov	x6, x21
	add	x3, sp, 64
	add	x2, sp, 48
	add	x1, sp, 32
	add	x0, sp, 16
	stp	w9, w9, [x10, 4]
	str	x8, [sp, 16]
	str	s0, [sp, 24]
	str	x8, [sp, 32]
	str	s0, [sp, 40]
	str	x8, [sp, 48]
	str	s0, [sp, 56]
	str	x8, [sp, 64]
	str	s0, [sp, 72]
	str	x8, [sp, 80]
	str	s0, [sp, 88]
	str	x8, [sp, 96]
	str	s0, [sp, 104]
	bl	_Z3subPfS_S_S_S_S_S_S_S_
	cmp	w0, 2
	bgt	.L6
	stp	x19, x20, [sp, 192]
	.cfi_offset 20, -24
	.cfi_offset 19, -32
	add	w20, w0, 2
	add	w19, w0, 1
	mov	w1, 2
	sub	w0, w1, w0
	add	x20, x0, w20, sxtw
	sxtw	x19, w19
	.p2align 3,,7
.L7:
	add	x0, x21, x19, lsl 2
	add	x19, x19, 1
	ldr	s0, [x0, -4]
	fcvtzs	w0, s0
	bl	putint
	cmp	x20, x19
	bne	.L7
	ldp	x19, x20, [sp, 192]
	.cfi_restore 20
	.cfi_restore 19
.L6:
	mov	w0, 10
	bl	putch
	ldr	s0, [sp, 112]
	fcvtzs	w0, s0
	bl	putint
	ldr	s0, [sp, 116]
	fcvtzs	w0, s0
	bl	putint
	ldr	s0, [sp, 120]
	fcvtzs	w0, s0
	bl	putint
	mov	w0, 10
	bl	putch
	ldr	s0, [sp, 128]
	fcvtzs	w0, s0
	bl	putint
	ldr	s0, [sp, 132]
	fcvtzs	w0, s0
	bl	putint
	ldr	s0, [sp, 136]
	fcvtzs	w0, s0
	bl	putint
	mov	w0, 10
	bl	putch
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 168]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L11
	mov	w0, 0
	ldp	x29, x30, [sp, 176]
	ldr	x21, [sp, 208]
	add	sp, sp, 224
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
	.cfi_restore 21
	.cfi_def_cfa_offset 0
	ret
.L11:
	.cfi_restore_state
	stp	x19, x20, [sp, 192]
	.cfi_offset 20, -24
	.cfi_offset 19, -32
	bl	__stack_chk_fail
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.global	L
	.global	M
	.global	N
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	N, %object
	.size	N, 4
N:
	.zero	4
	.type	M, %object
	.size	M, 4
M:
	.zero	4
	.type	L, %object
	.size	L, 4
L:
	.zero	4
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
