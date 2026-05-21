	.arch armv8-a
	.file	"55_sort_test1.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z10bubblesortPi
	.type	_Z10bubblesortPi, %function
_Z10bubblesortPi:
.LFB0:
	.cfi_startproc
	adrp	x1, .LANCHOR0
	add	x5, x0, 4
	add	x9, x1, :lo12:.LANCHOR0
	mov	w8, 0
	ldr	w7, [x1, #:lo12:.LANCHOR0]
	cmp	w7, 1
	ble	.L3
	.p2align 3,,7
.L2:
	sub	w4, w7, w8
	mov	x1, 0
	cmp	w4, 1
	ble	.L6
	.p2align 3,,7
.L7:
	ldr	w3, [x0, x1, lsl 2]
	sub	w6, w4, #1
	ldr	w2, [x5, x1, lsl 2]
	cmp	w3, w2
	ble	.L4
	str	w3, [x5, x1, lsl 2]
	str	w2, [x0, x1, lsl 2]
	add	x1, x1, 1
	ldr	w7, [x9]
	sub	w4, w7, w8
	sub	w2, w4, #1
	cmp	w2, w1
	bgt	.L7
.L6:
	add	w8, w8, 1
	sub	w1, w7, #1
	cmp	w1, w8
	bgt	.L2
.L3:
	mov	w0, 0
	ret
	.p2align 2,,3
.L4:
	add	x1, x1, 1
	cmp	w6, w1
	bgt	.L7
	add	w8, w8, 1
	sub	w1, w7, #1
	cmp	w1, w8
	bgt	.L2
	b	.L3
	.cfi_endproc
.LFE0:
	.size	_Z10bubblesortPi, .-_Z10bubblesortPi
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
	mov	w2, 10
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
	ldr	x1, [x1, #:got_lo12:__stack_chk_guard]
	str	x21, [sp, 80]
	.cfi_offset 21, -16
	ldr	q1, [x0, #:lo12:.LC2]
	ldr	x3, [x1]
	str	x3, [sp, 40]
	mov	x3, 0
	mov	x21, sp
	str	w2, [x20, #:lo12:.LANCHOR0]
	mov	x0, x21
	str	d0, [sp, 32]
	stp	q2, q1, [sp]
	bl	_Z10bubblesortPi
	ldr	w1, [x20, #:lo12:.LANCHOR0]
	cmp	w0, w1
	bge	.L14
	add	w0, w0, 1
	add	x20, x20, :lo12:.LANCHOR0
	sxtw	x19, w0
	.p2align 3,,7
.L15:
	add	x0, x21, x19, lsl 2
	add	x19, x19, 1
	ldr	w0, [x0, -4]
	bl	putint
	mov	w0, 10
	bl	putch
	ldr	w1, [x20]
	sub	w0, w19, #1
	cmp	w1, w0
	bgt	.L15
.L14:
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 40]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L19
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
.L19:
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
