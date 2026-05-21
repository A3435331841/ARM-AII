	.arch armv8-a
	.file	"58_sort_test4.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z11select_sortPii
	.type	_Z11select_sortPii, %function
_Z11select_sortPii:
.LFB0:
	.cfi_startproc
	sub	w12, w1, #1
	add	x9, x0, 4
	mov	w8, 0
	cmp	w12, 0
	ble	.L12
	.p2align 3,,7
.L6:
	mov	w10, w8
	add	w8, w8, 1
	cmp	w1, w8
	ble	.L3
	ldr	w11, [x9, -4]
	mov	x2, x9
	mov	w7, w10
	mov	w3, w8
	mov	w5, w11
	b	.L5
	.p2align 2,,3
.L15:
	add	w3, w3, 1
	add	x6, x0, w7, sxtw 2
	add	x2, x2, 4
	cmp	w3, w1
	beq	.L14
.L5:
	ldr	w4, [x2]
	mov	x6, x2
	cmp	w4, w5
	bge	.L15
	mov	w7, w3
	add	w3, w3, 1
	mov	w5, w4
	add	x2, x2, 4
	cmp	w3, w1
	bne	.L5
.L14:
	cmp	w7, w10
	beq	.L3
	str	w11, [x6]
	str	w5, [x9, -4]
.L3:
	add	x9, x9, 4
	cmp	w8, w12
	bne	.L6
.L12:
	mov	w0, 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z11select_sortPii, .-_Z11select_sortPii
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
	adrp	x2, :got:__stack_chk_guard
	mov	w1, 10
	stp	x29, x30, [sp, 48]
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	add	x29, sp, 48
	ldr	d0, [x0, #:lo12:.LC0]
	adrp	x0, .LC1
	stp	x19, x20, [sp, 64]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	adrp	x20, .LANCHOR0
	ldr	q2, [x0, #:lo12:.LC1]
	adrp	x0, .LC2
	ldr	x2, [x2, #:got_lo12:__stack_chk_guard]
	str	x21, [sp, 80]
	.cfi_offset 21, -16
	ldr	q1, [x0, #:lo12:.LC2]
	ldr	x3, [x2]
	str	x3, [sp, 40]
	mov	x3, 0
	mov	x21, sp
	str	w1, [x20, #:lo12:.LANCHOR0]
	mov	x0, x21
	str	d0, [sp, 32]
	stp	q2, q1, [sp]
	bl	_Z11select_sortPii
	ldr	w1, [x20, #:lo12:.LANCHOR0]
	cmp	w0, w1
	bge	.L17
	add	w0, w0, 1
	add	x20, x20, :lo12:.LANCHOR0
	sxtw	x19, w0
	.p2align 3,,7
.L18:
	add	x0, x21, x19, lsl 2
	add	x19, x19, 1
	ldr	w0, [x0, -4]
	bl	putint
	mov	w0, 10
	bl	putch
	ldr	w1, [x20]
	sub	w0, w19, #1
	cmp	w1, w0
	bgt	.L18
.L17:
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 40]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L22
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
.L22:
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
