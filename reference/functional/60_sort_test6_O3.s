	.arch armv8-a
	.file	"60_sort_test6.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z13counting_sortPiS_i
	.type	_Z13counting_sortPiS_i, %function
_Z13counting_sortPiS_i:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #64
	.cfi_def_cfa_offset 64
	adrp	x3, :got:__stack_chk_guard
	mov	x4, sp
	stp	x29, x30, [sp, 48]
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	add	x29, sp, 48
	ldr	x3, [x3, #:got_lo12:__stack_chk_guard]
	ldr	x5, [x3]
	str	x5, [sp, 40]
	mov	x5, 0
	stp	xzr, xzr, [sp]
	stp	xzr, xzr, [x4, 16]
	str	xzr, [x4, 32]
	cmp	w2, 0
	ble	.L2
	mov	x3, 0
	.p2align 3,,7
.L3:
	ldrsw	x6, [x0, x3, lsl 2]
	add	x3, x3, 1
	ldr	w5, [x4, x6, lsl 2]
	add	w5, w5, 1
	str	w5, [x4, x6, lsl 2]
	cmp	w2, w3
	bgt	.L3
.L2:
	ldp	w11, w3, [sp]
	ldp	w10, w9, [sp, 8]
	add	w11, w11, w3
	ldp	w8, w7, [sp, 16]
	add	w10, w11, w10
	ldp	w6, w5, [sp, 24]
	add	w9, w10, w9
	add	w8, w9, w8
	ldr	w3, [sp, 32]
	add	w7, w8, w7
	ldr	w12, [sp, 36]
	add	w6, w7, w6
	stp	w11, w10, [sp, 4]
	add	w5, w6, w5
	stp	w9, w8, [sp, 12]
	add	w3, w5, w3
	stp	w7, w6, [sp, 20]
	add	w11, w12, w3
	stp	w5, w3, [sp, 28]
	str	w11, [sp, 36]
	cmp	w2, 0
	ble	.L4
	sxtw	x2, w2
	sub	x0, x0, #4
	.p2align 3,,7
.L5:
	ldr	w5, [x0, x2, lsl 2]
	sub	x2, x2, #1
	sxtw	x6, w5
	ldr	w3, [x4, x6, lsl 2]
	sub	w3, w3, #1
	str	w3, [x4, x6, lsl 2]
	str	w5, [x1, w3, sxtw 2]
	cmp	w2, 0
	bgt	.L5
.L4:
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 40]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L11
	mov	w0, 0
	ldp	x29, x30, [sp, 48]
	add	sp, sp, 64
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
.L11:
	.cfi_restore_state
	bl	__stack_chk_fail
	.cfi_endproc
.LFE0:
	.size	_Z13counting_sortPiS_i, .-_Z13counting_sortPiS_i
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #144
	.cfi_def_cfa_offset 144
	adrp	x1, .LC0
	adrp	x0, :got:__stack_chk_guard
	mov	w2, 10
	stp	x29, x30, [sp, 96]
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	add	x29, sp, 96
	ldr	d0, [x1, #:lo12:.LC0]
	adrp	x1, .LC1
	stp	x19, x20, [sp, 112]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	adrp	x20, .LANCHOR0
	ldr	q2, [x1, #:lo12:.LC1]
	adrp	x1, .LC2
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	str	x21, [sp, 128]
	.cfi_offset 21, -16
	ldr	q1, [x1, #:lo12:.LC2]
	ldr	x3, [x0]
	str	x3, [sp, 88]
	mov	x3, 0
	add	x21, sp, 48
	mov	x0, sp
	mov	x1, x21
	str	w2, [x20, #:lo12:.LANCHOR0]
	stp	q2, q1, [sp]
	str	d0, [sp, 32]
	bl	_Z13counting_sortPiS_i
	ldr	w1, [x20, #:lo12:.LANCHOR0]
	cmp	w0, w1
	bge	.L13
	add	w0, w0, 1
	add	x20, x20, :lo12:.LANCHOR0
	sxtw	x19, w0
	.p2align 3,,7
.L14:
	add	x0, x21, x19, lsl 2
	add	x19, x19, 1
	ldr	w0, [x0, -4]
	bl	putint
	mov	w0, 10
	bl	putch
	ldr	w1, [x20]
	sub	w0, w19, #1
	cmp	w1, w0
	bgt	.L14
.L13:
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 88]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L18
	mov	w0, 0
	ldp	x29, x30, [sp, 96]
	ldp	x19, x20, [sp, 112]
	ldr	x21, [sp, 128]
	add	sp, sp, 144
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
	.cfi_restore 21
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
