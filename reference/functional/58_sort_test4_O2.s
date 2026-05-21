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
	sub	w8, w1, #1
	cmp	w8, 0
	ble	.L2
	mov	x7, 1
	mov	x6, 0
	.p2align 3,,7
.L6:
	mov	w3, w6
	cmp	w1, w7
	ble	.L3
	mov	x2, x7
	.p2align 3,,7
.L5:
	ldr	w5, [x0, w3, sxtw 2]
	ldr	w4, [x0, x2, lsl 2]
	cmp	w5, w4
	csel	w3, w3, w2, le
	add	x2, x2, 1
	cmp	w1, w2
	bgt	.L5
	cmp	w3, w6
	beq	.L3
	sxtw	x3, w3
	ldr	w4, [x0, x6, lsl 2]
	ldr	w2, [x0, x3, lsl 2]
	str	w4, [x0, x3, lsl 2]
	str	w2, [x0, x6, lsl 2]
.L3:
	add	x6, x6, 1
	add	x7, x7, 1
	cmp	w8, w6
	bgt	.L6
.L2:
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
	adrp	x2, :got:__stack_chk_guard
	mov	x6, 4
	mov	x5, 9
	movk	x6, 0x3, lsl 32
	movk	x5, 0x2, lsl 32
	stp	x29, x30, [sp, 48]
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	add	x29, sp, 48
	mov	x4, 4294967296
	ldr	x2, [x2, #:got_lo12:__stack_chk_guard]
	stp	x19, x20, [sp, 64]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	adrp	x20, .LANCHOR0
	str	x21, [sp, 80]
	.cfi_offset 21, -16
	mov	w1, 10
	mov	x21, sp
	ldr	x3, [x2]
	str	x3, [sp, 40]
	mov	x3, 0
	mov	x2, 7
	mov	x3, 6
	movk	x2, 0x8, lsl 32
	movk	x3, 0x5, lsl 32
	str	w1, [x20, #:lo12:.LANCHOR0]
	mov	x0, x21
	stp	x6, x5, [sp]
	stp	x4, x3, [sp, 16]
	str	x2, [sp, 32]
	bl	_Z11select_sortPii
	ldr	w1, [x20, #:lo12:.LANCHOR0]
	cmp	w0, w1
	bge	.L11
	add	w0, w0, 1
	add	x20, x20, :lo12:.LANCHOR0
	sxtw	x19, w0
	.p2align 3,,7
.L12:
	add	x0, x21, x19, lsl 2
	add	x19, x19, 1
	ldr	w0, [x0, -4]
	bl	putint
	mov	w0, 10
	bl	putch
	ldr	w1, [x20]
	sub	w0, w19, #1
	cmp	w1, w0
	bgt	.L12
.L11:
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 40]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L16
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
.L16:
	.cfi_restore_state
	bl	__stack_chk_fail
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.global	n
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	n, %object
	.size	n, 4
n:
	.zero	4
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
