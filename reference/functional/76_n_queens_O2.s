	.arch armv8-a
	.file	"76_n_queens.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z8printansv
	.type	_Z8printansv, %function
_Z8printansv:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	adrp	x0, .LANCHOR0
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	add	x20, x0, :lo12:.LANCHOR0
	ldr	w1, [x0, #:lo12:.LANCHOR0]
	ldr	w2, [x20, 4]
	add	w1, w1, 1
	str	w1, [x0, #:lo12:.LANCHOR0]
	cmp	w2, 0
	ble	.L1
	mov	x19, 1
	str	x21, [sp, 32]
	.cfi_offset 21, -16
	add	x21, x20, 8
	b	.L4
	.p2align 2,,3
.L3:
	bl	putch
	add	x19, x19, 1
	ldr	w0, [x20, 4]
	cmp	w0, w19
	blt	.L8
.L4:
	ldr	w0, [x21, x19, lsl 2]
	bl	putint
	ldr	w1, [x20, 4]
	mov	w0, 32
	cmp	w1, w19
	bne	.L3
	ldp	x19, x20, [sp, 16]
	mov	w0, 10
	ldr	x21, [sp, 32]
	.cfi_remember_state
	.cfi_restore 21
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	b	putch
	.p2align 2,,3
.L8:
	.cfi_restore_state
	ldr	x21, [sp, 32]
	.cfi_restore 21
.L1:
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z8printansv, .-_Z8printansv
	.align	2
	.p2align 4,,11
	.global	_Z1fi
	.type	_Z1fi, %function
_Z1fi:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -96]!
	.cfi_def_cfa_offset 96
	.cfi_offset 29, -96
	.cfi_offset 30, -88
	mov	x29, sp
	stp	x23, x24, [sp, 48]
	.cfi_offset 23, -48
	.cfi_offset 24, -40
	adrp	x23, .LANCHOR0
	add	x23, x23, :lo12:.LANCHOR0
	ldr	w2, [x23, 4]
	cmp	w2, 0
	ble	.L9
	sxtw	x24, w0
	stp	x21, x22, [sp, 32]
	.cfi_offset 22, -56
	.cfi_offset 21, -64
	add	x21, x23, 212
	mov	w22, w0
	stp	x25, x26, [sp, 64]
	.cfi_offset 26, -24
	.cfi_offset 25, -32
	add	x26, x23, 408
	add	x25, x23, 8
	str	x27, [sp, 80]
	.cfi_offset 27, -16
	add	x27, x23, 608
	stp	x19, x20, [sp, 16]
	.cfi_offset 20, -72
	.cfi_offset 19, -80
	mov	w20, 1
.L15:
	add	w1, w22, w20
	ldr	w0, [x21]
	sxtw	x19, w1
	cmp	w0, 1
	beq	.L13
	ldr	w1, [x26, x19, lsl 2]
	add	w0, w22, w2
	sub	w0, w0, w20
	cbnz	w1, .L13
	ldr	w0, [x27, w0, sxtw 2]
	cbnz	w0, .L13
	str	w20, [x25, x24, lsl 2]
	cmp	w22, w2
	beq	.L20
.L14:
	ldr	w1, [x23, 4]
	mov	w2, 1
	str	w2, [x26, x19, lsl 2]
	add	w0, w22, w2
	add	w1, w22, w1
	str	w2, [x21]
	sub	w1, w1, w20
	str	w2, [x27, w1, sxtw 2]
	bl	_Z1fi
	str	wzr, [x26, x19, lsl 2]
	ldr	w2, [x23, 4]
	str	wzr, [x21]
	add	w0, w2, w22
	sub	w0, w0, w20
	str	wzr, [x27, w0, sxtw 2]
	.p2align 3,,7
.L12:
	add	w20, w20, 1
	add	x21, x21, 4
	cmp	w20, w2
	ble	.L15
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
	ldp	x21, x22, [sp, 32]
	.cfi_restore 22
	.cfi_restore 21
	ldp	x25, x26, [sp, 64]
	.cfi_restore 26
	.cfi_restore 25
	ldr	x27, [sp, 80]
	.cfi_restore 27
.L9:
	ldp	x23, x24, [sp, 48]
	ldp	x29, x30, [sp], 96
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 23
	.cfi_restore 24
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L13:
	.cfi_def_cfa_offset 96
	.cfi_offset 19, -80
	.cfi_offset 20, -72
	.cfi_offset 21, -64
	.cfi_offset 22, -56
	.cfi_offset 23, -48
	.cfi_offset 24, -40
	.cfi_offset 25, -32
	.cfi_offset 26, -24
	.cfi_offset 27, -16
	.cfi_offset 29, -96
	.cfi_offset 30, -88
	ldr	w2, [x23, 4]
	b	.L12
	.p2align 2,,3
.L20:
	bl	_Z8printansv
	b	.L14
	.cfi_endproc
.LFE1:
	.size	_Z1fi, .-_Z1fi
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	x21, [sp, 32]
	.cfi_offset 21, -16
	adrp	x21, .LANCHOR0
	bl	getint
	cmp	w0, 0
	ble	.L22
	adrp	x21, .LANCHOR0
	stp	x19, x20, [sp, 16]
	.cfi_offset 20, -24
	.cfi_offset 19, -32
	mov	w19, w0
	add	x20, x21, :lo12:.LANCHOR0
	.p2align 3,,7
.L23:
	bl	getint
	mov	w1, w0
	mov	w0, 1
	str	w1, [x20, 4]
	bl	_Z1fi
	subs	w19, w19, #1
	bne	.L23
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
.L22:
	ldr	w0, [x21, #:lo12:.LANCHOR0]
	ldr	x21, [sp, 32]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	main, .-main
	.global	line2
	.global	line1
	.global	row
	.global	n
	.global	sum
	.global	ans
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	sum, %object
	.size	sum, 4
sum:
	.zero	4
	.type	n, %object
	.size	n, 4
n:
	.zero	4
	.type	ans, %object
	.size	ans, 200
ans:
	.zero	200
	.type	row, %object
	.size	row, 200
row:
	.zero	200
	.type	line1, %object
	.size	line1, 200
line1:
	.zero	200
	.type	line2, %object
	.size	line2, 400
line2:
	.zero	400
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
