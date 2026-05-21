	.arch armv8-a
	.file	"56_sort_test2.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z10insertsortPi
	.type	_Z10insertsortPi, %function
_Z10insertsortPi:
.LFB0:
	.cfi_startproc
	adrp	x1, .LANCHOR0
	add	x7, x1, :lo12:.LANCHOR0
	add	x5, x0, 4
	mov	x6, 1
	ldr	w1, [x1, #:lo12:.LANCHOR0]
	cmp	w1, 1
	ble	.L11
	.p2align 3,,7
.L2:
	ldr	w4, [x0, x6, lsl 2]
	sub	x1, x6, #1
	.p2align 3,,7
.L3:
	ldr	w2, [x0, x1, lsl 2]
	cmp	w2, w4
	ble	.L13
	str	w2, [x5, x1, lsl 2]
	sub	x1, x1, #1
	cmn	w1, #1
	bne	.L3
	mov	x3, x0
.L4:
	str	w4, [x3]
	add	x6, x6, 1
	ldr	w1, [x7]
	cmp	w1, w6
	bgt	.L2
.L11:
	mov	w0, 0
	ret
	.p2align 2,,3
.L13:
	add	w3, w1, 1
	add	x3, x0, w3, sxtw 2
	b	.L4
	.cfi_endproc
.LFE0:
	.size	_Z10insertsortPi, .-_Z10insertsortPi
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
	adrp	x1, :got:__stack_chk_guard
	mov	w2, 10
	mov	x5, 4
	mov	x4, 9
	movk	x5, 0x3, lsl 32
	stp	x29, x30, [sp, 48]
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	add	x29, sp, 48
	movk	x4, 0x2, lsl 32
	ldr	x1, [x1, #:got_lo12:__stack_chk_guard]
	stp	x19, x20, [sp, 64]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	adrp	x20, .LANCHOR0
	str	x21, [sp, 80]
	.cfi_offset 21, -16
	mov	x21, sp
	mov	x0, x21
	ldr	x3, [x1]
	str	x3, [sp, 40]
	mov	x3, 0
	str	w2, [x20, #:lo12:.LANCHOR0]
	mov	x1, 7
	mov	x2, 6
	movk	x1, 0x8, lsl 32
	mov	x3, 4294967296
	movk	x2, 0x5, lsl 32
	stp	x5, x4, [sp]
	stp	x3, x2, [sp, 16]
	str	x1, [sp, 32]
	bl	_Z10insertsortPi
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
	ldr	x2, [sp, 40]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L20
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
