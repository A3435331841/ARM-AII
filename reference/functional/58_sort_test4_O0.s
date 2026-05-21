	.arch armv8-a
	.file	"58_sort_test4.cpp"
	.text
	.global	n
	.bss
	.align	2
	.type	n, %object
	.size	n, 4
n:
	.zero	4
	.text
	.align	2
	.global	_Z11select_sortPii
	.type	_Z11select_sortPii, %function
_Z11select_sortPii:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	x0, [sp, 8]
	str	w1, [sp, 4]
	str	wzr, [sp, 16]
	b	.L2
.L7:
	ldr	w0, [sp, 16]
	str	w0, [sp, 24]
	ldr	w0, [sp, 16]
	add	w0, w0, 1
	str	w0, [sp, 20]
	b	.L3
.L5:
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w1, [x0]
	ldrsw	x0, [sp, 20]
	lsl	x0, x0, 2
	ldr	x2, [sp, 8]
	add	x0, x2, x0
	ldr	w0, [x0]
	cmp	w1, w0
	ble	.L4
	ldr	w0, [sp, 20]
	str	w0, [sp, 24]
.L4:
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	str	w0, [sp, 20]
.L3:
	ldr	w1, [sp, 20]
	ldr	w0, [sp, 4]
	cmp	w1, w0
	blt	.L5
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 16]
	cmp	w1, w0
	beq	.L6
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w0, [x0]
	str	w0, [sp, 28]
	ldrsw	x0, [sp, 16]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x1, x1, x0
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	ldr	x2, [sp, 8]
	add	x0, x2, x0
	ldr	w1, [x1]
	str	w1, [x0]
	ldrsw	x0, [sp, 16]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w1, [sp, 28]
	str	w1, [x0]
.L6:
	ldr	w0, [sp, 16]
	add	w0, w0, 1
	str	w0, [sp, 16]
.L2:
	ldr	w0, [sp, 4]
	sub	w0, w0, #1
	ldr	w1, [sp, 16]
	cmp	w1, w0
	blt	.L7
	mov	w0, 0
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z11select_sortPii, .-_Z11select_sortPii
	.align	2
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #80
	.cfi_def_cfa_offset 80
	stp	x29, x30, [sp, 64]
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	add	x29, sp, 64
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 56]
	mov	x1, 0
	adrp	x0, n
	add	x0, x0, :lo12:n
	mov	w1, 10
	str	w1, [x0]
	mov	w0, 4
	str	w0, [sp, 16]
	mov	w0, 3
	str	w0, [sp, 20]
	mov	w0, 9
	str	w0, [sp, 24]
	mov	w0, 2
	str	w0, [sp, 28]
	str	wzr, [sp, 32]
	mov	w0, 1
	str	w0, [sp, 36]
	mov	w0, 6
	str	w0, [sp, 40]
	mov	w0, 5
	str	w0, [sp, 44]
	mov	w0, 7
	str	w0, [sp, 48]
	mov	w0, 8
	str	w0, [sp, 52]
	str	wzr, [sp, 8]
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w1, [x0]
	add	x0, sp, 16
	bl	_Z11select_sortPii
	str	w0, [sp, 8]
	b	.L10
.L11:
	ldrsw	x0, [sp, 8]
	lsl	x0, x0, 2
	add	x1, sp, 16
	ldr	w0, [x1, x0]
	str	w0, [sp, 12]
	ldr	w0, [sp, 12]
	bl	putint
	mov	w0, 10
	str	w0, [sp, 12]
	ldr	w0, [sp, 12]
	bl	putch
	ldr	w0, [sp, 8]
	add	w0, w0, 1
	str	w0, [sp, 8]
.L10:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 8]
	cmp	w1, w0
	blt	.L11
	mov	w0, 0
	mov	w1, w0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 56]
	ldr	x2, [x0]
	subs	x3, x3, x2
	mov	x2, 0
	beq	.L13
	bl	__stack_chk_fail
.L13:
	mov	w0, w1
	ldp	x29, x30, [sp, 64]
	add	sp, sp, 80
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
