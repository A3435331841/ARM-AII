	.arch armv8-a
	.file	"96_matrix_add.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z3addPfS_S_S_S_S_S_S_S_
	.type	_Z3addPfS_S_S_S_S_S_S_S_, %function
_Z3addPfS_S_S_S_S_S_S_S_:
.LFB0:
	.cfi_startproc
	adrp	x8, .LANCHOR0
	ldr	x10, [sp]
	ldr	w9, [x8, #:lo12:.LANCHOR0]
	cmp	w9, 0
	ble	.L2
	mov	x8, 0
	.p2align 3,,7
.L3:
	ldr	s1, [x3, x8, lsl 2]
	ldr	s0, [x0, x8, lsl 2]
	fadd	s0, s0, s1
	str	s0, [x6, x8, lsl 2]
	ldr	s1, [x4, x8, lsl 2]
	ldr	s0, [x1, x8, lsl 2]
	fadd	s0, s0, s1
	str	s0, [x7, x8, lsl 2]
	ldr	s0, [x2, x8, lsl 2]
	ldr	s1, [x5, x8, lsl 2]
	fadd	s0, s0, s1
	str	s0, [x10, x8, lsl 2]
	add	x8, x8, 1
	cmp	w9, w8
	bgt	.L3
.L2:
	mov	w0, 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z3addPfS_S_S_S_S_S_S_S_, .-_Z3addPfS_S_S_S_S_S_S_S_
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #240
	.cfi_def_cfa_offset 240
	adrp	x0, :got:__stack_chk_guard
	adrp	x1, .LC0
	fmov	s0, 2.0e+0
	mov	w8, 3
	add	x5, sp, 96
	stp	x29, x30, [sp, 176]
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	add	x29, sp, 176
	add	x4, sp, 80
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	stp	x19, x20, [sp, 192]
	ldr	d1, [x1, #:lo12:.LC0]
	stp	x21, x22, [sp, 208]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	adrp	x20, .LANCHOR0
	add	x21, sp, 128
	stp	x23, x24, [sp, 224]
	.cfi_offset 23, -16
	.cfi_offset 24, -8
	add	x24, x20, :lo12:.LANCHOR0
	add	x22, sp, 112
	ldr	x1, [x0]
	str	x1, [sp, 168]
	mov	x1, 0
	str	x21, [sp]
	add	x23, sp, 144
	mov	x7, x22
	mov	x6, x23
	add	x3, sp, 64
	add	x2, sp, 48
	add	x1, sp, 32
	add	x0, sp, 16
	str	w8, [x20, #:lo12:.LANCHOR0]
	stp	w8, w8, [x24, 4]
	str	d1, [sp, 16]
	str	s0, [sp, 24]
	str	d1, [sp, 32]
	str	s0, [sp, 40]
	str	d1, [sp, 48]
	str	s0, [sp, 56]
	str	d1, [sp, 64]
	str	s0, [sp, 72]
	str	d1, [sp, 80]
	str	s0, [sp, 88]
	str	d1, [sp, 96]
	str	s0, [sp, 104]
	bl	_Z3addPfS_S_S_S_S_S_S_S_
	cmp	w0, 2
	bgt	.L7
	add	w0, w0, 1
	sxtw	x19, w0
	.p2align 3,,7
.L8:
	add	x0, x23, x19, lsl 2
	add	x19, x19, 1
	ldr	s0, [x0, -4]
	fcvtzs	w0, s0
	bl	putint
	ldr	w1, [x24, 4]
	sub	w0, w19, #1
	cmp	w1, w0
	bgt	.L8
.L7:
	add	x23, x20, :lo12:.LANCHOR0
	mov	w0, 10
	bl	putch
	ldr	w0, [x23, 4]
	cmp	w0, 0
	ble	.L9
	mov	w19, 0
.L10:
	ldr	s0, [x22], 4
	add	w19, w19, 1
	fcvtzs	w0, s0
	bl	putint
	ldr	w0, [x23, 4]
	cmp	w0, w19
	bgt	.L10
.L9:
	add	x20, x20, :lo12:.LANCHOR0
	mov	w0, 10
	bl	putch
	ldr	w0, [x20, 4]
	cmp	w0, 0
	ble	.L11
	mov	w19, 0
.L12:
	ldr	s0, [x21], 4
	add	w19, w19, 1
	fcvtzs	w0, s0
	bl	putint
	ldr	w0, [x20, 4]
	cmp	w0, w19
	bgt	.L12
.L11:
	mov	w0, 10
	bl	putch
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 168]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L18
	mov	w0, 0
	ldp	x29, x30, [sp, 176]
	ldp	x19, x20, [sp, 192]
	ldp	x21, x22, [sp, 208]
	ldp	x23, x24, [sp, 224]
	add	sp, sp, 240
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L18:
	.cfi_restore_state
	bl	__stack_chk_fail
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.global	N
	.global	L
	.global	M
	.section	.rodata.cst8,"aM",@progbits,8
	.align	3
.LC0:
	.word	0
	.word	1065353216
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	M, %object
	.size	M, 4
M:
	.zero	4
	.type	N, %object
	.size	N, 4
N:
	.zero	4
	.type	L, %object
	.size	L, 4
L:
	.zero	4
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
