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
	mov	x8, x0
	ldr	s1, [x3]
	ldr	x9, [sp]
	mov	w0, 0
	ldr	s0, [x8]
	fsub	s0, s0, s1
	str	s0, [x6]
	ldr	s1, [x4]
	ldr	s0, [x1]
	fsub	s0, s0, s1
	str	s0, [x7]
	ldr	s1, [x5]
	ldr	s0, [x2]
	fsub	s0, s0, s1
	str	s0, [x9]
	ldr	s1, [x3, 4]
	ldr	s0, [x8, 4]
	fsub	s0, s0, s1
	str	s0, [x6, 4]
	ldr	s1, [x4, 4]
	ldr	s0, [x1, 4]
	fsub	s0, s0, s1
	str	s0, [x7, 4]
	ldr	s1, [x5, 4]
	ldr	s0, [x2, 4]
	fsub	s0, s0, s1
	str	s0, [x9, 4]
	ldr	s1, [x3, 8]
	ldr	s0, [x8, 8]
	fsub	s0, s0, s1
	str	s0, [x6, 8]
	ldr	s1, [x4, 8]
	ldr	s0, [x1, 8]
	fsub	s0, s0, s1
	str	s0, [x7, 8]
	ldr	s0, [x2, 8]
	ldr	s1, [x5, 8]
	fsub	s0, s0, s1
	str	s0, [x9, 8]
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
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	adrp	x3, .LANCHOR0
	add	x2, x3, :lo12:.LANCHOR0
	mov	w1, 3
	mov	x29, sp
	mov	w0, 0
	str	w1, [x3, #:lo12:.LANCHOR0]
	stp	w1, w1, [x2, 4]
	bl	putint
	mov	w0, 0
	bl	putint
	mov	w0, 0
	bl	putint
	mov	w0, 10
	bl	putch
	mov	w0, 0
	bl	putint
	mov	w0, 0
	bl	putint
	mov	w0, 0
	bl	putint
	mov	w0, 10
	bl	putch
	mov	w0, 0
	bl	putint
	mov	w0, 0
	bl	putint
	mov	w0, 0
	bl	putint
	mov	w0, 10
	bl	putch
	mov	w0, 0
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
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
