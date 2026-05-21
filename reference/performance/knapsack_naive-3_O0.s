	.arch armv8-a
	.file	"knapsack_naive-3.cpp"
	.text
	.global	N
	.bss
	.align	2
	.type	N, %object
	.size	N, 4
N:
	.zero	4
	.global	W
	.align	2
	.type	W, %object
	.size	W, 4
W:
	.zero	4
	.global	weight
	.align	3
	.type	weight, %object
	.size	weight, 200
weight:
	.zero	200
	.global	value
	.align	3
	.type	value, %object
	.size	value, 200
value:
	.zero	200
	.text
	.align	2
	.global	_Z14knapsack_naiveii
	.type	_Z14knapsack_naiveii, %function
_Z14knapsack_naiveii:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp
	str	x19, [sp, 16]
	.cfi_offset 19, -48
	str	w0, [sp, 44]
	str	w1, [sp, 40]
	ldr	w0, [sp, 44]
	cmp	w0, 0
	beq	.L2
	ldr	w0, [sp, 40]
	cmp	w0, 0
	bne	.L3
.L2:
	mov	w0, 0
	b	.L4
.L3:
	ldr	w0, [sp, 44]
	sub	w1, w0, #1
	adrp	x0, weight
	add	x0, x0, :lo12:weight
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 40]
	cmp	w1, w0
	bge	.L5
	ldr	w0, [sp, 44]
	sub	w0, w0, #1
	ldr	w1, [sp, 40]
	bl	_Z14knapsack_naiveii
	b	.L4
.L5:
	ldr	w0, [sp, 44]
	sub	w0, w0, #1
	ldr	w1, [sp, 40]
	bl	_Z14knapsack_naiveii
	str	w0, [sp, 56]
	ldr	w0, [sp, 44]
	sub	w1, w0, #1
	adrp	x0, value
	add	x0, x0, :lo12:value
	sxtw	x1, w1
	ldr	w19, [x0, x1, lsl 2]
	ldr	w0, [sp, 44]
	sub	w2, w0, #1
	ldr	w0, [sp, 44]
	sub	w1, w0, #1
	adrp	x0, weight
	add	x0, x0, :lo12:weight
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 40]
	sub	w0, w1, w0
	mov	w1, w0
	mov	w0, w2
	bl	_Z14knapsack_naiveii
	add	w0, w19, w0
	str	w0, [sp, 60]
	ldr	w1, [sp, 60]
	ldr	w0, [sp, 56]
	cmp	w1, w0
	ble	.L6
	ldr	w0, [sp, 60]
	b	.L4
.L6:
	ldr	w0, [sp, 56]
.L4:
	ldr	x19, [sp, 16]
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z14knapsack_naiveii, .-_Z14knapsack_naiveii
	.align	2
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	bl	getint
	mov	w1, w0
	adrp	x0, N
	add	x0, x0, :lo12:N
	str	w1, [x0]
	bl	getint
	mov	w1, w0
	adrp	x0, W
	add	x0, x0, :lo12:W
	str	w1, [x0]
	adrp	x0, weight
	add	x0, x0, :lo12:weight
	bl	getarray
	adrp	x0, value
	add	x0, x0, :lo12:value
	bl	getarray
	bl	starttime
	adrp	x0, N
	add	x0, x0, :lo12:N
	ldr	w2, [x0]
	adrp	x0, W
	add	x0, x0, :lo12:W
	ldr	w0, [x0]
	mov	w1, w0
	mov	w0, w2
	bl	_Z14knapsack_naiveii
	str	w0, [sp, 28]
	bl	stoptime
	ldr	w0, [sp, 28]
	bl	putint
	mov	w0, 10
	bl	putch
	mov	w0, 0
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
