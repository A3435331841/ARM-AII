	.arch armv8-a
	.file	"76_n_queens.cpp"
	.text
	.global	ans
	.bss
	.align	3
	.type	ans, %object
	.size	ans, 200
ans:
	.zero	200
	.global	sum
	.align	2
	.type	sum, %object
	.size	sum, 4
sum:
	.zero	4
	.global	n
	.align	2
	.type	n, %object
	.size	n, 4
n:
	.zero	4
	.global	row
	.align	3
	.type	row, %object
	.size	row, 200
row:
	.zero	200
	.global	line1
	.align	3
	.type	line1, %object
	.size	line1, 200
line1:
	.zero	200
	.global	line2
	.align	3
	.type	line2, %object
	.size	line2, 400
line2:
	.zero	400
	.text
	.align	2
	.global	_Z8printansv
	.type	_Z8printansv, %function
_Z8printansv:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	str	w1, [x0]
	mov	w0, 1
	str	w0, [sp, 28]
	b	.L2
.L5:
	adrp	x0, ans
	add	x0, x0, :lo12:ans
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	bl	putint
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 28]
	cmp	w1, w0
	bne	.L3
	mov	w0, 10
	bl	putch
	b	.L1
.L3:
	mov	w0, 32
	bl	putch
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L2:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 28]
	cmp	w1, w0
	ble	.L5
.L1:
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z8printansv, .-_Z8printansv
	.align	2
	.global	_Z1fi
	.type	_Z1fi, %function
_Z1fi:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	w0, [sp, 28]
	mov	w0, 1
	str	w0, [sp, 44]
	b	.L7
.L10:
	adrp	x0, row
	add	x0, x0, :lo12:row
	ldrsw	x1, [sp, 44]
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 1
	beq	.L8
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 44]
	add	w1, w1, w0
	adrp	x0, line1
	add	x0, x0, :lo12:line1
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 0
	bne	.L8
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w1, [x0]
	ldr	w0, [sp, 28]
	add	w1, w1, w0
	ldr	w0, [sp, 44]
	sub	w1, w1, w0
	adrp	x0, line2
	add	x0, x0, :lo12:line2
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 0
	bne	.L8
	adrp	x0, ans
	add	x0, x0, :lo12:ans
	ldrsw	x1, [sp, 28]
	ldr	w2, [sp, 44]
	str	w2, [x0, x1, lsl 2]
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 28]
	cmp	w1, w0
	bne	.L9
	bl	_Z8printansv
.L9:
	adrp	x0, row
	add	x0, x0, :lo12:row
	ldrsw	x1, [sp, 44]
	mov	w2, 1
	str	w2, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 44]
	add	w1, w1, w0
	adrp	x0, line1
	add	x0, x0, :lo12:line1
	sxtw	x1, w1
	mov	w2, 1
	str	w2, [x0, x1, lsl 2]
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w1, [x0]
	ldr	w0, [sp, 28]
	add	w1, w1, w0
	ldr	w0, [sp, 44]
	sub	w1, w1, w0
	adrp	x0, line2
	add	x0, x0, :lo12:line2
	sxtw	x1, w1
	mov	w2, 1
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	bl	_Z1fi
	adrp	x0, row
	add	x0, x0, :lo12:row
	ldrsw	x1, [sp, 44]
	str	wzr, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 44]
	add	w1, w1, w0
	adrp	x0, line1
	add	x0, x0, :lo12:line1
	sxtw	x1, w1
	str	wzr, [x0, x1, lsl 2]
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w1, [x0]
	ldr	w0, [sp, 28]
	add	w1, w1, w0
	ldr	w0, [sp, 44]
	sub	w1, w1, w0
	adrp	x0, line2
	add	x0, x0, :lo12:line2
	sxtw	x1, w1
	str	wzr, [x0, x1, lsl 2]
.L8:
	ldr	w0, [sp, 44]
	add	w0, w0, 1
	str	w0, [sp, 44]
.L7:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 44]
	cmp	w1, w0
	ble	.L10
	nop
	nop
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z1fi, .-_Z1fi
	.align	2
	.global	main
	.type	main, %function
main:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	bl	getint
	str	w0, [sp, 28]
	b	.L12
.L13:
	bl	getint
	mov	w1, w0
	adrp	x0, n
	add	x0, x0, :lo12:n
	str	w1, [x0]
	mov	w0, 1
	bl	_Z1fi
	ldr	w0, [sp, 28]
	sub	w0, w0, #1
	str	w0, [sp, 28]
.L12:
	ldr	w0, [sp, 28]
	cmp	w0, 0
	bgt	.L13
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	ldr	w0, [x0]
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
