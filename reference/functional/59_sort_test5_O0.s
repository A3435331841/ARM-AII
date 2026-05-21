	.arch armv8-a
	.file	"59_sort_test5.cpp"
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
	.global	_Z4swapPiii
	.type	_Z4swapPiii, %function
_Z4swapPiii:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	x0, [sp, 8]
	str	w1, [sp, 4]
	str	w2, [sp]
	ldrsw	x0, [sp, 4]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w0, [x0]
	str	w0, [sp, 28]
	ldrsw	x0, [sp]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x1, x1, x0
	ldrsw	x0, [sp, 4]
	lsl	x0, x0, 2
	ldr	x2, [sp, 8]
	add	x0, x2, x0
	ldr	w1, [x1]
	str	w1, [x0]
	ldrsw	x0, [sp]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w1, [sp, 28]
	str	w1, [x0]
	mov	w0, 0
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z4swapPiii, .-_Z4swapPiii
	.align	2
	.global	_Z10heap_ajustPiii
	.type	_Z10heap_ajustPiii, %function
_Z10heap_ajustPiii:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	x0, [sp, 24]
	str	w1, [sp, 20]
	str	w2, [sp, 16]
	ldr	w0, [sp, 20]
	str	w0, [sp, 40]
	ldr	w0, [sp, 40]
	lsl	w0, w0, 1
	add	w0, w0, 1
	str	w0, [sp, 44]
	b	.L4
.L8:
	ldr	w1, [sp, 44]
	ldr	w0, [sp, 16]
	cmp	w1, w0
	bge	.L5
	ldrsw	x0, [sp, 44]
	lsl	x0, x0, 2
	ldr	x1, [sp, 24]
	add	x0, x1, x0
	ldr	w1, [x0]
	ldrsw	x0, [sp, 44]
	add	x0, x0, 1
	lsl	x0, x0, 2
	ldr	x2, [sp, 24]
	add	x0, x2, x0
	ldr	w0, [x0]
	cmp	w1, w0
	bge	.L5
	ldr	w0, [sp, 44]
	add	w0, w0, 1
	str	w0, [sp, 44]
.L5:
	ldrsw	x0, [sp, 40]
	lsl	x0, x0, 2
	ldr	x1, [sp, 24]
	add	x0, x1, x0
	ldr	w1, [x0]
	ldrsw	x0, [sp, 44]
	lsl	x0, x0, 2
	ldr	x2, [sp, 24]
	add	x0, x2, x0
	ldr	w0, [x0]
	cmp	w1, w0
	ble	.L6
	mov	w0, 0
	b	.L7
.L6:
	ldr	w2, [sp, 44]
	ldr	w1, [sp, 40]
	ldr	x0, [sp, 24]
	bl	_Z4swapPiii
	str	w0, [sp, 40]
	ldr	w0, [sp, 44]
	str	w0, [sp, 40]
	ldr	w0, [sp, 40]
	lsl	w0, w0, 1
	add	w0, w0, 1
	str	w0, [sp, 44]
.L4:
	ldr	w1, [sp, 16]
	ldr	w0, [sp, 44]
	cmp	w1, w0
	bge	.L8
	mov	w0, 0
.L7:
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z10heap_ajustPiii, .-_Z10heap_ajustPiii
	.align	2
	.global	_Z9heap_sortPii
	.type	_Z9heap_sortPii, %function
_Z9heap_sortPii:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	x0, [sp, 24]
	str	w1, [sp, 20]
	ldr	w0, [sp, 20]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	sub	w0, w0, #1
	str	w0, [sp, 36]
	b	.L10
.L11:
	ldr	w0, [sp, 20]
	sub	w0, w0, #1
	str	w0, [sp, 44]
	ldr	w2, [sp, 44]
	ldr	w1, [sp, 36]
	ldr	x0, [sp, 24]
	bl	_Z10heap_ajustPiii
	str	w0, [sp, 44]
	ldr	w0, [sp, 36]
	sub	w0, w0, #1
	str	w0, [sp, 36]
.L10:
	ldr	w0, [sp, 36]
	cmp	w0, 0
	bge	.L11
	ldr	w0, [sp, 20]
	sub	w0, w0, #1
	str	w0, [sp, 36]
	b	.L12
.L13:
	str	wzr, [sp, 40]
	ldr	w2, [sp, 36]
	ldr	w1, [sp, 40]
	ldr	x0, [sp, 24]
	bl	_Z4swapPiii
	str	w0, [sp, 44]
	ldr	w0, [sp, 36]
	sub	w0, w0, #1
	str	w0, [sp, 44]
	ldr	w2, [sp, 44]
	ldr	w1, [sp, 40]
	ldr	x0, [sp, 24]
	bl	_Z10heap_ajustPiii
	str	w0, [sp, 44]
	ldr	w0, [sp, 36]
	sub	w0, w0, #1
	str	w0, [sp, 36]
.L12:
	ldr	w0, [sp, 36]
	cmp	w0, 0
	bgt	.L13
	mov	w0, 0
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z9heap_sortPii, .-_Z9heap_sortPii
	.align	2
	.global	main
	.type	main, %function
main:
.LFB3:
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
	bl	_Z9heap_sortPii
	str	w0, [sp, 8]
	b	.L16
.L17:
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
.L16:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 8]
	cmp	w1, w0
	blt	.L17
	mov	w0, 0
	mov	w1, w0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 56]
	ldr	x2, [x0]
	subs	x3, x3, x2
	mov	x2, 0
	beq	.L19
	bl	__stack_chk_fail
.L19:
	mov	w0, w1
	ldp	x29, x30, [sp, 64]
	add	sp, sp, 80
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
