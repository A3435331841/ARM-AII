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
	mov	x3, x4
	add	x7, sp, 36
	.p2align 3,,7
.L4:
	ldp	w6, w5, [x3]
	add	w5, w5, w6
	str	w5, [x3, 4]!
	cmp	x7, x3
	bne	.L4
	cmp	w2, 0
	ble	.L5
	sxtw	x2, w2
	sub	x6, x0, #4
	.p2align 3,,7
.L6:
	ldr	w3, [x6, x2, lsl 2]
	sub	x2, x2, #1
	sxtw	x5, w3
	ldr	w0, [x4, x5, lsl 2]
	sub	w0, w0, #1
	str	w0, [x4, x5, lsl 2]
	str	w3, [x1, w0, sxtw 2]
	cmp	w2, 0
	bgt	.L6
.L5:
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 40]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L13
	mov	w0, 0
	ldp	x29, x30, [sp, 48]
	add	sp, sp, 64
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
.L13:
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
	adrp	x0, :got:__stack_chk_guard
	mov	x7, 4
	mov	x6, 9
	mov	x4, 6
	movk	x7, 0x3, lsl 32
	stp	x29, x30, [sp, 96]
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	add	x29, sp, 96
	movk	x6, 0x2, lsl 32
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	stp	x19, x20, [sp, 112]
	mov	x5, 4294967296
	str	x21, [sp, 128]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	.cfi_offset 21, -16
	adrp	x20, .LANCHOR0
	movk	x4, 0x5, lsl 32
	add	x21, sp, 48
	ldr	x3, [x0]
	str	x3, [sp, 88]
	mov	x3, 0
	mov	x1, x21
	mov	x3, 7
	mov	w2, 10
	movk	x3, 0x8, lsl 32
	add	x0, sp, 8
	str	w2, [x20, #:lo12:.LANCHOR0]
	stp	x7, x6, [sp, 8]
	stp	x5, x4, [sp, 24]
	str	x3, [sp, 40]
	bl	_Z13counting_sortPiS_i
	ldr	w1, [x20, #:lo12:.LANCHOR0]
	cmp	w0, w1
	bge	.L15
	add	w0, w0, 1
	add	x20, x20, :lo12:.LANCHOR0
	sxtw	x19, w0
	.p2align 3,,7
.L16:
	add	x0, x21, x19, lsl 2
	add	x19, x19, 1
	ldr	w0, [x0, -4]
	bl	putint
	mov	w0, 10
	bl	putch
	ldr	w1, [x20]
	sub	w0, w19, #1
	cmp	w1, w0
	bgt	.L16
.L15:
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 88]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L20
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
.L20:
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
