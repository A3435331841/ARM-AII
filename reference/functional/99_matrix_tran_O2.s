	.arch armv8-a
	.file	"99_matrix_tran.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z4tranPfS_S_S_S_S_S_S_S_
	.type	_Z4tranPfS_S_S_S_S_S_S_S_, %function
_Z4tranPfS_S_S_S_S_S_S_S_:
.LFB0:
	.cfi_startproc
	ldr	s0, [x2, 4]
	mov	x3, x0
	ldr	x4, [sp]
	mov	w0, 0
	str	s0, [x7, 8]
	ldr	s0, [x1, 8]
	str	s0, [x4, 4]
	ldr	s0, [x1]
	str	s0, [x6, 4]
	ldr	s0, [x2]
	str	s0, [x6, 8]
	ldr	s0, [x3, 4]
	str	s0, [x7]
	ldr	s0, [x3, 8]
	str	s0, [x4]
	ldr	s0, [x1, 4]
	str	s0, [x7, 4]
	ldr	s0, [x2, 8]
	str	s0, [x4, 8]
	ldr	s0, [x3]
	str	s0, [x6]
	ret
	.cfi_endproc
.LFE0:
	.size	_Z4tranPfS_S_S_S_S_S_S_S_, .-_Z4tranPfS_S_S_S_S_S_S_S_
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	adrp	x1, :got:__stack_chk_guard
	mov	w0, 3
	mov	x2, 4575657222473777152
	movi	v0.2s, #0
	stp	x29, x30, [sp, 64]
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	add	x29, sp, 64
	ldr	x1, [x1, #:got_lo12:__stack_chk_guard]
	stp	x21, x22, [sp, 96]
	.cfi_offset 21, -16
	.cfi_offset 22, -8
	adrp	x22, .LANCHOR0
	add	x21, x22, :lo12:.LANCHOR0
	stp	x19, x20, [sp, 80]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	add	x20, sp, 36
	ldr	x3, [x1]
	str	x3, [sp, 56]
	mov	x3, 0
	mov	w19, 0
	mov	x1, 4611686019501129728
	str	w0, [x22, #:lo12:.LANCHOR0]
	stp	w0, w0, [x21, 4]
	str	x2, [sp, 4]
	str	x1, [sp, 20]
	str	xzr, [sp, 36]
	b	.L5
	.p2align 2,,3
.L12:
	ldr	s0, [x20], 4
.L5:
	fcvtzs	w0, s0
	add	w19, w19, 1
	bl	putint
	ldr	w0, [x21]
	cmp	w0, w19
	bgt	.L12
	mov	w0, 10
	bl	putch
	ldr	w0, [x21]
	cmp	w0, 0
	ble	.L6
	fmov	s0, 1.0e+0
	add	x21, x22, :lo12:.LANCHOR0
	mov	x20, sp
	mov	w19, 0
	fcvtzs	w0, s0
	add	w19, w19, 1
	add	x20, x20, 4
	bl	putint
	ldr	w0, [x21]
	cmp	w0, w19
	ble	.L6
.L13:
	ldr	s0, [x20]
	add	w19, w19, 1
	add	x20, x20, 4
	fcvtzs	w0, s0
	bl	putint
	ldr	w0, [x21]
	cmp	w0, w19
	bgt	.L13
.L6:
	mov	w0, 10
	bl	putch
	ldr	w0, [x22, #:lo12:.LANCHOR0]
	cmp	w0, 0
	ble	.L8
	fmov	s0, 2.0e+0
	add	x22, x22, :lo12:.LANCHOR0
	add	x20, sp, 16
	mov	w19, 0
	fcvtzs	w0, s0
	add	w19, w19, 1
	add	x20, x20, 4
	bl	putint
	ldr	w0, [x22]
	cmp	w0, w19
	ble	.L8
.L14:
	ldr	s0, [x20]
	add	w19, w19, 1
	add	x20, x20, 4
	fcvtzs	w0, s0
	bl	putint
	ldr	w0, [x22]
	cmp	w0, w19
	bgt	.L14
.L8:
	mov	w0, 10
	bl	putch
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 56]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L15
	mov	w0, 0
	ldp	x29, x30, [sp, 64]
	ldp	x19, x20, [sp, 80]
	ldp	x21, x22, [sp, 96]
	add	sp, sp, 112
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L15:
	.cfi_restore_state
	bl	__stack_chk_fail
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.global	N
	.global	L
	.global	M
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
