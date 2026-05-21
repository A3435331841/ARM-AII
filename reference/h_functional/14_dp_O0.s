	.arch armv8-a
	.file	"14_dp.cpp"
	.text
	.global	t
	.bss
	.align	3
	.type	t, %object
	.size	t, 8040
t:
	.zero	8040
	.global	dp
	.align	3
	.type	dp, %object
	.size	dp, 140700
dp:
	.zero	140700
	.text
	.align	2
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	bl	getint
	str	w0, [sp, 36]
	bl	getint
	str	w0, [sp, 40]
	mov	w0, 1
	str	w0, [sp, 24]
	b	.L2
.L3:
	bl	getint
	str	w0, [sp, 44]
	ldr	w0, [sp, 44]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w1, w0, w0, ge
	adrp	x0, t
	add	x0, x0, :lo12:t
	sxtw	x1, w1
	ldrsw	x2, [sp, 24]
	lsl	x2, x2, 1
	add	x1, x2, x1
	mov	w2, 1
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 24]
	sub	w1, w0, #1
	adrp	x0, dp
	add	x2, x0, :lo12:dp
	sxtw	x1, w1
	mov	x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 2
	sub	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x2, x0
	ldr	w1, [x0]
	adrp	x0, t
	add	x2, x0, :lo12:t
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 3
	add	x0, x2, x0
	ldr	w0, [x0, 4]
	add	w2, w1, w0
	adrp	x0, dp
	add	x3, x0, :lo12:dp
	ldrsw	x1, [sp, 24]
	mov	x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 2
	sub	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x3, x0
	str	w2, [x0]
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L2:
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 36]
	cmp	w1, w0
	ble	.L3
	mov	w0, 1
	str	w0, [sp, 24]
	b	.L4
.L9:
	mov	w0, 1
	str	w0, [sp, 28]
	b	.L5
.L8:
	ldr	w0, [sp, 24]
	sub	w1, w0, #1
	adrp	x0, dp
	add	x2, x0, :lo12:dp
	ldrsw	x3, [sp, 28]
	sxtw	x1, w1
	mov	x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 2
	sub	x0, x0, x1
	add	x0, x0, x3
	ldr	w2, [x2, x0, lsl 2]
	ldr	w0, [sp, 24]
	sub	w1, w0, #1
	ldr	w0, [sp, 28]
	sub	w4, w0, #1
	adrp	x0, dp
	add	x3, x0, :lo12:dp
	sxtw	x4, w4
	sxtw	x1, w1
	mov	x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 2
	sub	x0, x0, x1
	add	x0, x0, x4
	ldr	w0, [x3, x0, lsl 2]
	cmp	w2, w0
	ble	.L6
	ldr	w0, [sp, 24]
	sub	w1, w0, #1
	adrp	x0, dp
	add	x2, x0, :lo12:dp
	ldrsw	x3, [sp, 28]
	sxtw	x1, w1
	mov	x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 2
	sub	x0, x0, x1
	add	x0, x0, x3
	ldr	w1, [x2, x0, lsl 2]
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w2, w0, w0, ge
	adrp	x0, t
	add	x0, x0, :lo12:t
	sxtw	x2, w2
	ldrsw	x3, [sp, 24]
	lsl	x3, x3, 1
	add	x2, x3, x2
	ldr	w0, [x0, x2, lsl 2]
	add	w3, w1, w0
	adrp	x0, dp
	add	x2, x0, :lo12:dp
	ldrsw	x4, [sp, 28]
	ldrsw	x1, [sp, 24]
	mov	x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 2
	sub	x0, x0, x1
	add	x0, x0, x4
	str	w3, [x2, x0, lsl 2]
	b	.L7
.L6:
	ldr	w0, [sp, 24]
	sub	w1, w0, #1
	ldr	w0, [sp, 28]
	sub	w3, w0, #1
	adrp	x0, dp
	add	x2, x0, :lo12:dp
	sxtw	x3, w3
	sxtw	x1, w1
	mov	x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 2
	sub	x0, x0, x1
	add	x0, x0, x3
	ldr	w1, [x2, x0, lsl 2]
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w2, w0, w0, ge
	adrp	x0, t
	add	x0, x0, :lo12:t
	sxtw	x2, w2
	ldrsw	x3, [sp, 24]
	lsl	x3, x3, 1
	add	x2, x3, x2
	ldr	w0, [x0, x2, lsl 2]
	add	w3, w1, w0
	adrp	x0, dp
	add	x2, x0, :lo12:dp
	ldrsw	x4, [sp, 28]
	ldrsw	x1, [sp, 24]
	mov	x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 2
	sub	x0, x0, x1
	add	x0, x0, x4
	str	w3, [x2, x0, lsl 2]
.L7:
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L5:
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 40]
	cmp	w1, w0
	ble	.L8
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L4:
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 36]
	cmp	w1, w0
	ble	.L9
	str	wzr, [sp, 32]
	str	wzr, [sp, 28]
	b	.L10
.L12:
	adrp	x0, dp
	add	x2, x0, :lo12:dp
	ldrsw	x3, [sp, 28]
	ldrsw	x1, [sp, 36]
	mov	x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 2
	sub	x0, x0, x1
	add	x0, x0, x3
	ldr	w0, [x2, x0, lsl 2]
	ldr	w1, [sp, 32]
	cmp	w1, w0
	bge	.L11
	adrp	x0, dp
	add	x2, x0, :lo12:dp
	ldrsw	x3, [sp, 28]
	ldrsw	x1, [sp, 36]
	mov	x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 2
	sub	x0, x0, x1
	add	x0, x0, x3
	ldr	w0, [x2, x0, lsl 2]
	str	w0, [sp, 32]
.L11:
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L10:
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 40]
	cmp	w1, w0
	ble	.L12
	ldr	w0, [sp, 32]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
