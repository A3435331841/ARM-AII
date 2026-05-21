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
	add	w2, w1, w1, lsr 31
	sub	w8, w1, #1
	asr	w2, w2, 1
	sub	w2, w2, #1
	lsl	w11, w2, 1
	sxtw	x12, w2
	add	w11, w11, 1
	tbnz	w2, #31, .L19
	.p2align 3,,7
.L18:
	mov	w7, w12
	mov	w4, w11
	cmp	w11, w8
	bgt	.L21
	ldr	w9, [x0, x12, lsl 2]
	b	.L22
	.p2align 2,,3
.L40:
	str	w5, [x0, x10, lsl 2]
	str	w9, [x3]
	cmp	w4, w8
	bgt	.L21
.L22:
	sbfiz	x3, x4, 2, 32
	sxtw	x10, w7
	add	x6, x3, 4
	ldr	w5, [x0, w4, sxtw 2]
	mov	w2, w4
	add	x3, x0, x3
	add	x7, x0, x6
	cmp	w4, w8
	bge	.L20
	ldr	w4, [x0, x6]
	cmp	w4, w5
	ble	.L20
	add	w2, w2, 1
	mov	w5, w4
	mov	x3, x7
.L20:
	mov	w7, w2
	lsl	w2, w2, 1
	add	w4, w2, 1
	cmp	w9, w5
	ble	.L40
.L21:
	sub	w11, w11, #2
	sub	x12, x12, #1
	cmn	w11, #1
	bne	.L18
.L19:
	cmp	w8, 0
	ble	.L34
	sxtw	x2, w8
	ldr	w3, [x0]
	ldr	w4, [x0, x2, lsl 2]
	str	w4, [x0]
	str	w3, [x0, x2, lsl 2]
	cmp	w8, 1
	beq	.L34
	sub	w1, w1, #2
	sxtw	x5, w1
	.p2align 3,,7
.L26:
	ldr	w8, [x0]
	mov	w7, 0
	mov	w3, 1
	b	.L25
	.p2align 2,,3
.L41:
	str	w4, [x0, x10, lsl 2]
	str	w8, [x2]
	cmp	w3, w9
	bgt	.L24
.L25:
	sbfiz	x2, x3, 2, 32
	sxtw	x10, w7
	add	x6, x2, 4
	ldr	w4, [x0, w3, sxtw 2]
	mov	w1, w3
	add	x2, x0, x2
	mov	w9, w5
	add	x7, x0, x6
	cmp	w3, w5
	bge	.L23
	ldr	w3, [x0, x6]
	cmp	w3, w4
	ble	.L23
	add	w1, w1, 1
	mov	w4, w3
	mov	x2, x7
.L23:
	mov	w7, w1
	lsl	w1, w1, 1
	add	w3, w1, 1
	cmp	w8, w4
	ble	.L41
.L24:
	ldr	w2, [x0, x5, lsl 2]
	ldr	w1, [x0]
	str	w2, [x0]
	str	w1, [x0, x5, lsl 2]
	sub	x5, x5, #1
	cmp	w5, 0
	bgt	.L26
.L34:
	mov	w0, 0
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
	bl	_Z9heap_sortPii
	ldr	w1, [x20, #:lo12:.LANCHOR0]
	cmp	w0, w1
	bge	.L43
	add	w0, w0, 1
	add	x20, x20, :lo12:.LANCHOR0
	sxtw	x19, w0
	.p2align 3,,7
.L44:
	add	x0, x21, x19, lsl 2
	add	x19, x19, 1
	ldr	w0, [x0, -4]
	bl	putint
	mov	w0, 10
	bl	putch
	ldr	w1, [x20]
	sub	w0, w19, #1
	cmp	w1, w0
	bgt	.L44
.L43:
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 40]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L48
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
.L48:
	.cfi_restore_state
	bl	__stack_chk_fail
	.cfi_endproc
.LFE3:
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
