	.arch armv8-a
	.file	"57_sort_test3.cpp"
	.text
	.align	2
	.p2align 4,,11
	.type	_Z9QuickSortPiii.part.0, %function
_Z9QuickSortPiii.part.0:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	mov	x20, x0
	str	x21, [sp, 32]
	.cfi_offset 21, -16
	mov	w21, w2
.L14:
	ldr	w6, [x20, w1, sxtw 2]
	add	x0, x20, w1, sxtw 2
	mov	w3, w21
	mov	w2, w1
	cmp	w1, w21
	bge	.L26
	.p2align 3,,7
.L2:
	sxtw	x3, w3
	.p2align 3,,7
.L12:
	ldr	w4, [x20, x3, lsl 2]
	mov	w19, w3
	cmp	w6, w4
	bgt	.L27
	sub	w19, w3, #1
	sub	x3, x3, #1
	cmp	w2, w3
	blt	.L12
	cmp	w2, w19
	bge	.L7
.L28:
	add	x3, x20, w2, sxtw 2
	mov	w4, w2
	b	.L8
	.p2align 2,,3
.L10:
	add	x3, x3, 4
	cmp	w19, w4
	beq	.L9
.L8:
	ldr	w5, [x3]
	mov	w2, w4
	mov	x0, x3
	add	w4, w4, 1
	cmp	w6, w5
	bgt	.L10
	sub	w3, w19, #1
	str	w5, [x20, w19, sxtw 2]
	cmp	w3, w2
	bgt	.L2
	mov	w19, w2
	sub	w2, w2, #1
	b	.L15
	.p2align 2,,3
.L27:
	str	w4, [x20, w2, sxtw 2]
	add	w2, w2, 1
	cmp	w2, w19
	blt	.L28
.L7:
	mov	w19, w2
	sub	w2, w2, #1
	.p2align 3,,7
.L9:
	add	x0, x20, w19, sxtw 2
.L15:
	str	w6, [x0]
	cmp	w1, w2
	bge	.L13
	mov	x0, x20
	bl	_Z9QuickSortPiii.part.0
.L13:
	add	w1, w19, 1
	cmp	w1, w21
	blt	.L14
	ldp	x19, x20, [sp, 16]
	ldr	x21, [sp, 32]
	ldp	x29, x30, [sp], 48
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L26:
	.cfi_restore_state
	sub	w2, w1, #1
	mov	w19, w1
	b	.L15
	.cfi_endproc
.LFE2:
	.size	_Z9QuickSortPiii.part.0, .-_Z9QuickSortPiii.part.0
	.align	2
	.p2align 4,,11
	.global	_Z9QuickSortPiii
	.type	_Z9QuickSortPiii, %function
_Z9QuickSortPiii:
.LFB0:
	.cfi_startproc
	cmp	w1, w2
	bge	.L32
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	bl	_Z9QuickSortPiii.part.0
	mov	w0, 0
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L32:
	mov	w0, 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z9QuickSortPiii, .-_Z9QuickSortPiii
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #96
	.cfi_def_cfa_offset 96
	adrp	x0, .LC0
	adrp	x1, :got:__stack_chk_guard
	mov	w3, 10
	mov	w2, 9
	stp	x29, x30, [sp, 48]
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	add	x29, sp, 48
	ldr	d0, [x0, #:lo12:.LC0]
	adrp	x0, .LC1
	stp	x19, x20, [sp, 64]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	mov	x20, sp
	ldr	q2, [x0, #:lo12:.LC1]
	adrp	x0, .LC2
	ldr	x1, [x1, #:got_lo12:__stack_chk_guard]
	str	x21, [sp, 80]
	.cfi_offset 21, -16
	ldr	q1, [x0, #:lo12:.LC2]
	ldr	x4, [x1]
	str	x4, [sp, 40]
	mov	x4, 0
	adrp	x21, .LANCHOR0
	mov	x0, x20
	mov	w1, 0
	str	d0, [sp, 32]
	str	w3, [x21, #:lo12:.LANCHOR0]
	stp	q2, q1, [sp]
	bl	_Z9QuickSortPiii.part.0
	ldr	w0, [x21, #:lo12:.LANCHOR0]
	cmp	w0, 0
	ble	.L36
	add	x21, x21, :lo12:.LANCHOR0
	mov	w19, 0
	.p2align 3,,7
.L37:
	ldr	w0, [x20], 4
	add	w19, w19, 1
	bl	putint
	mov	w0, 10
	bl	putch
	ldr	w0, [x21]
	cmp	w0, w19
	bgt	.L37
.L36:
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 40]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L41
	mov	w0, 0
	ldp	x29, x30, [sp, 48]
	ldp	x19, x20, [sp, 64]
	ldr	x21, [sp, 80]
	add	sp, sp, 96
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
	.cfi_restore 21
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L41:
	.cfi_restore_state
	bl	__stack_chk_fail
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.global	n
	.section	.rodata.cst8,"aM",@progbits,8
	.align	3
.LC0:
	.word	7
	.word	8
	.section	.rodata.cst16,"aM",@progbits,16
	.align	4
.LC1:
	.word	4
	.word	3
	.word	9
	.word	2
	.align	4
.LC2:
	.word	0
	.word	1
	.word	6
	.word	5
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	n, %object
	.size	n, 4
n:
	.zero	4
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
