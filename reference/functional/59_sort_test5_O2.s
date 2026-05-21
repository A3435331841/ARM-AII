	.arch armv8-a
	.file	"59_sort_test5.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z4swapPiii
	.type	_Z4swapPiii, %function
_Z4swapPiii:
.LFB0:
	.cfi_startproc
	mov	x3, x0
	sxtw	x2, w2
	sxtw	x1, w1
	mov	w0, 0
	ldr	w5, [x3, x2, lsl 2]
	ldr	w4, [x3, x1, lsl 2]
	str	w5, [x3, x1, lsl 2]
	str	w4, [x3, x2, lsl 2]
	ret
	.cfi_endproc
.LFE0:
	.size	_Z4swapPiii, .-_Z4swapPiii
	.align	2
	.p2align 4,,11
	.global	_Z10heap_ajustPiii
	.type	_Z10heap_ajustPiii, %function
_Z10heap_ajustPiii:
.LFB1:
	.cfi_startproc
	lsl	w3, w1, 1
	add	w3, w3, 1
	cmp	w3, w2
	bgt	.L11
	sxtw	x6, w1
	ldr	w8, [x0, x6, lsl 2]
	b	.L7
	.p2align 2,,3
.L12:
	str	w5, [x0, x6, lsl 2]
	add	w3, w3, 1
	str	w8, [x1]
	sxtw	x6, w4
	cmp	w2, w3
	blt	.L11
.L7:
	sbfiz	x1, x3, 2, 32
	ldr	w5, [x0, w3, sxtw 2]
	add	x7, x1, 4
	mov	w4, w3
	add	x1, x0, x1
	add	x9, x0, x7
	cmp	w2, w3
	ble	.L5
	ldr	w3, [x0, x7]
	cmp	w3, w5
	ble	.L5
	add	w4, w4, 1
	mov	w5, w3
	mov	x1, x9
.L5:
	lsl	w3, w4, 1
	cmp	w8, w5
	ble	.L12
.L11:
	mov	w0, 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z10heap_ajustPiii, .-_Z10heap_ajustPiii
	.align	2
	.p2align 4,,11
	.global	_Z9heap_sortPii
	.type	_Z9heap_sortPii, %function
_Z9heap_sortPii:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	sub	w2, w1, #1
	add	w1, w1, w1, lsr 31
	mov	x29, sp
	asr	w11, w1, 1
	mov	x10, x0
	subs	w11, w11, #1
	bmi	.L17
	.p2align 3,,7
.L14:
	mov	w1, w11
	mov	x0, x10
	sub	w11, w11, #1
	bl	_Z10heap_ajustPiii
	cmn	w11, #1
	bne	.L14
.L17:
	sxtw	x11, w2
	cmp	w2, 0
	ble	.L23
	.p2align 3,,7
.L18:
	ldr	w0, [x10, x11, lsl 2]
	sub	w2, w11, #1
	ldr	w3, [x10]
	mov	w1, 0
	str	w0, [x10]
	mov	x0, x10
	str	w3, [x10, x11, lsl 2]
	sub	x11, x11, #1
	bl	_Z10heap_ajustPiii
	cmp	w11, 0
	bgt	.L18
.L23:
	mov	w0, 0
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z9heap_sortPii, .-_Z9heap_sortPii
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB3:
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
	mov	x21, sp
	mov	w1, 10
	mov	x0, x21
	ldr	x3, [x2]
	str	x3, [sp, 40]
	mov	x3, 0
	mov	x2, 7
	mov	x3, 6
	movk	x2, 0x8, lsl 32
	movk	x3, 0x5, lsl 32
	str	w1, [x20, #:lo12:.LANCHOR0]
	stp	x6, x5, [sp]
	stp	x4, x3, [sp, 16]
	str	x2, [sp, 32]
	bl	_Z9heap_sortPii
	ldr	w1, [x20, #:lo12:.LANCHOR0]
	cmp	w0, w1
	bge	.L26
	add	w0, w0, 1
	add	x20, x20, :lo12:.LANCHOR0
	sxtw	x19, w0
	.p2align 3,,7
.L27:
	add	x0, x21, x19, lsl 2
	add	x19, x19, 1
	ldr	w0, [x0, -4]
	bl	putint
	mov	w0, 10
	bl	putch
	ldr	w1, [x20]
	sub	w0, w19, #1
	cmp	w1, w0
	bgt	.L27
.L26:
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 40]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L31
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
.L31:
	.cfi_restore_state
	bl	__stack_chk_fail
	.cfi_endproc
.LFE3:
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
