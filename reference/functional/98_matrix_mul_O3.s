	.arch armv8-a
	.file	"98_matrix_mul.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z3mulPfS_S_S_S_S_S_S_S_
	.type	_Z3mulPfS_S_S_S_S_S_S_S_, %function
_Z3mulPfS_S_S_S_S_S_S_S_:
.LFB0:
	.cfi_startproc
	mov	x8, x0
	ldr	s1, [x4]
	ldr	s3, [x3]
	mov	w0, 0
	ldr	x9, [sp]
	ldp	s4, s0, [x8]
	ldr	s2, [x8, 8]
	fmul	s0, s0, s1
	ldr	s1, [x5]
	fmadd	s0, s4, s3, s0
	fmadd	s0, s2, s1, s0
	str	s0, [x6]
	ldp	s4, s0, [x8]
	ldr	s1, [x4, 4]
	ldr	s3, [x3, 4]
	ldr	s2, [x8, 8]
	fmul	s0, s0, s1
	ldr	s1, [x5, 4]
	fmadd	s0, s4, s3, s0
	fmadd	s0, s2, s1, s0
	str	s0, [x6, 4]
	ldp	s4, s0, [x8]
	ldr	s1, [x4, 8]
	ldr	s3, [x3, 8]
	ldr	s2, [x8, 8]
	fmul	s0, s0, s1
	ldr	s1, [x5, 8]
	fmadd	s0, s4, s3, s0
	fmadd	s0, s2, s1, s0
	str	s0, [x6, 8]
	ldp	s4, s0, [x1]
	ldr	s1, [x4]
	ldr	s3, [x3]
	ldr	s2, [x1, 8]
	fmul	s0, s0, s1
	ldr	s1, [x5]
	fmadd	s0, s4, s3, s0
	fmadd	s0, s2, s1, s0
	str	s0, [x7]
	ldp	s4, s0, [x1]
	ldr	s1, [x4, 4]
	ldr	s3, [x3, 4]
	ldr	s2, [x1, 8]
	fmul	s0, s0, s1
	ldr	s1, [x5, 4]
	fmadd	s0, s4, s3, s0
	fmadd	s0, s2, s1, s0
	str	s0, [x7, 4]
	ldp	s4, s0, [x1]
	ldr	s1, [x4, 8]
	ldr	s3, [x3, 8]
	ldr	s2, [x1, 8]
	fmul	s0, s0, s1
	ldr	s1, [x5, 8]
	fmadd	s0, s4, s3, s0
	fmadd	s0, s2, s1, s0
	str	s0, [x7, 8]
	ldp	s4, s0, [x2]
	ldr	s1, [x4]
	ldr	s3, [x3]
	ldr	s2, [x2, 8]
	fmul	s0, s0, s1
	ldr	s1, [x5]
	fmadd	s0, s4, s3, s0
	fmadd	s0, s2, s1, s0
	str	s0, [x9]
	ldp	s4, s0, [x2]
	ldr	s1, [x4, 4]
	ldr	s3, [x3, 4]
	ldr	s2, [x2, 8]
	fmul	s0, s0, s1
	ldr	s1, [x5, 4]
	fmadd	s0, s4, s3, s0
	fmadd	s0, s2, s1, s0
	str	s0, [x9, 4]
	ldp	s4, s0, [x2]
	ldr	s1, [x4, 8]
	ldr	s3, [x3, 8]
	ldr	s2, [x2, 8]
	fmul	s0, s0, s1
	ldr	s1, [x5, 8]
	fmadd	s0, s4, s3, s0
	fmadd	s0, s2, s1, s0
	str	s0, [x9, 8]
	ret
	.cfi_endproc
.LFE0:
	.size	_Z3mulPfS_S_S_S_S_S_S_S_, .-_Z3mulPfS_S_S_S_S_S_S_S_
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
	bl	_Z3mulPfS_S_S_S_S_S_S_S_
	cmp	w0, 2
	bgt	.L4
	add	w0, w0, 1
	sxtw	x19, w0
	.p2align 3,,7
.L5:
	add	x0, x23, x19, lsl 2
	add	x19, x19, 1
	ldr	s0, [x0, -4]
	fcvtzs	w0, s0
	bl	putint
	ldr	w1, [x24]
	sub	w0, w19, #1
	cmp	w1, w0
	bgt	.L5
.L4:
	mov	w0, 10
	bl	putch
	ldr	w0, [x20, #:lo12:.LANCHOR0]
	cmp	w0, 0
	ble	.L6
	add	x23, x20, :lo12:.LANCHOR0
	mov	w19, 0
.L7:
	ldr	s0, [x22], 4
	add	w19, w19, 1
	fcvtzs	w0, s0
	bl	putint
	ldr	w0, [x23]
	cmp	w0, w19
	bgt	.L7
.L6:
	mov	w0, 10
	bl	putch
	ldr	w0, [x20, #:lo12:.LANCHOR0]
	cmp	w0, 0
	ble	.L8
	add	x20, x20, :lo12:.LANCHOR0
	mov	w19, 0
.L9:
	ldr	s0, [x21], 4
	add	w19, w19, 1
	fcvtzs	w0, s0
	bl	putint
	ldr	w0, [x20]
	cmp	w0, w19
	bgt	.L9
.L8:
	mov	w0, 10
	bl	putch
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 168]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L15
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
.L15:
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
