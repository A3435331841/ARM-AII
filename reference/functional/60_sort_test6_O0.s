	.arch armv8-a
	.file	"60_sort_test6.cpp"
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
	.global	_Z13counting_sortPiS_i
	.type	_Z13counting_sortPiS_i, %function
_Z13counting_sortPiS_i:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	stp	x29, x30, [sp, 96]
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	add	x29, sp, 96
	str	x0, [sp, 24]
	str	x1, [sp, 16]
	str	w2, [sp, 12]
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 88]
	mov	x1, 0
	str	wzr, [sp, 44]
	str	wzr, [sp, 36]
	str	wzr, [sp, 40]
	b	.L2
.L3:
	ldrsw	x0, [sp, 44]
	lsl	x0, x0, 2
	add	x1, sp, 48
	str	wzr, [x1, x0]
	ldr	w0, [sp, 44]
	add	w0, w0, 1
	str	w0, [sp, 44]
.L2:
	ldr	w0, [sp, 44]
	cmp	w0, 9
	ble	.L3
	b	.L4
.L5:
	ldrsw	x0, [sp, 36]
	lsl	x0, x0, 2
	ldr	x1, [sp, 24]
	add	x0, x1, x0
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x1, sp, 48
	ldr	w0, [x1, x0]
	ldrsw	x1, [sp, 36]
	lsl	x1, x1, 2
	ldr	x2, [sp, 24]
	add	x1, x2, x1
	ldr	w1, [x1]
	add	w2, w0, 1
	sxtw	x0, w1
	lsl	x0, x0, 2
	add	x1, sp, 48
	str	w2, [x1, x0]
	ldr	w0, [sp, 36]
	add	w0, w0, 1
	str	w0, [sp, 36]
.L4:
	ldr	w1, [sp, 36]
	ldr	w0, [sp, 12]
	cmp	w1, w0
	blt	.L5
	mov	w0, 1
	str	w0, [sp, 44]
	b	.L6
.L7:
	ldrsw	x0, [sp, 44]
	lsl	x0, x0, 2
	add	x1, sp, 48
	ldr	w1, [x1, x0]
	ldr	w0, [sp, 44]
	sub	w0, w0, #1
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x2, sp, 48
	ldr	w0, [x2, x0]
	add	w2, w1, w0
	ldrsw	x0, [sp, 44]
	lsl	x0, x0, 2
	add	x1, sp, 48
	str	w2, [x1, x0]
	ldr	w0, [sp, 44]
	add	w0, w0, 1
	str	w0, [sp, 44]
.L6:
	ldr	w0, [sp, 44]
	cmp	w0, 9
	ble	.L7
	ldr	w0, [sp, 12]
	str	w0, [sp, 40]
	b	.L8
.L9:
	ldrsw	x0, [sp, 40]
	lsl	x0, x0, 2
	sub	x0, x0, #4
	ldr	x1, [sp, 24]
	add	x0, x1, x0
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x1, sp, 48
	ldr	w0, [x1, x0]
	ldrsw	x1, [sp, 40]
	lsl	x1, x1, 2
	sub	x1, x1, #4
	ldr	x2, [sp, 24]
	add	x1, x2, x1
	ldr	w1, [x1]
	sub	w2, w0, #1
	sxtw	x0, w1
	lsl	x0, x0, 2
	add	x1, sp, 48
	str	w2, [x1, x0]
	ldrsw	x0, [sp, 40]
	lsl	x0, x0, 2
	sub	x0, x0, #4
	ldr	x1, [sp, 24]
	add	x1, x1, x0
	ldrsw	x0, [sp, 40]
	lsl	x0, x0, 2
	sub	x0, x0, #4
	ldr	x2, [sp, 24]
	add	x0, x2, x0
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x2, sp, 48
	ldr	w0, [x2, x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x2, [sp, 16]
	add	x0, x2, x0
	ldr	w1, [x1]
	str	w1, [x0]
	ldr	w0, [sp, 40]
	sub	w0, w0, #1
	str	w0, [sp, 40]
.L8:
	ldr	w0, [sp, 40]
	cmp	w0, 0
	bgt	.L9
	mov	w0, 0
	mov	w1, w0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 88]
	ldr	x2, [x0]
	subs	x3, x3, x2
	mov	x2, 0
	beq	.L11
	bl	__stack_chk_fail
.L11:
	mov	w0, w1
	ldp	x29, x30, [sp, 96]
	add	sp, sp, 112
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z13counting_sortPiS_i, .-_Z13counting_sortPiS_i
	.align	2
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	stp	x29, x30, [sp, 96]
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	add	x29, sp, 96
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 88]
	mov	x1, 0
	adrp	x0, n
	add	x0, x0, :lo12:n
	mov	w1, 10
	str	w1, [x0]
	mov	w0, 4
	str	w0, [sp, 8]
	mov	w0, 3
	str	w0, [sp, 12]
	mov	w0, 9
	str	w0, [sp, 16]
	mov	w0, 2
	str	w0, [sp, 20]
	str	wzr, [sp, 24]
	mov	w0, 1
	str	w0, [sp, 28]
	mov	w0, 6
	str	w0, [sp, 32]
	mov	w0, 5
	str	w0, [sp, 36]
	mov	w0, 7
	str	w0, [sp, 40]
	mov	w0, 8
	str	w0, [sp, 44]
	str	wzr, [sp]
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w2, [x0]
	add	x1, sp, 48
	add	x0, sp, 8
	bl	_Z13counting_sortPiS_i
	str	w0, [sp]
	b	.L13
.L14:
	ldrsw	x0, [sp]
	lsl	x0, x0, 2
	add	x1, sp, 48
	ldr	w0, [x1, x0]
	str	w0, [sp, 4]
	ldr	w0, [sp, 4]
	bl	putint
	mov	w0, 10
	str	w0, [sp, 4]
	ldr	w0, [sp, 4]
	bl	putch
	ldr	w0, [sp]
	add	w0, w0, 1
	str	w0, [sp]
.L13:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp]
	cmp	w1, w0
	blt	.L14
	mov	w0, 0
	mov	w1, w0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 88]
	ldr	x2, [x0]
	subs	x3, x3, x2
	mov	x2, 0
	beq	.L16
	bl	__stack_chk_fail
.L16:
	mov	w0, w1
	ldp	x29, x30, [sp, 96]
	add	sp, sp, 112
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
