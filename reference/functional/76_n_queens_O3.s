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
	add	x21, x20, 16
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
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -64
	.cfi_offset 22, -56
	adrp	x22, .LANCHOR0
	add	x22, x22, :lo12:.LANCHOR0
	ldr	w1, [x22, 4]
	cmp	w1, 0
	ble	.L9
	stp	x19, x20, [sp, 16]
	.cfi_offset 20, -72
	.cfi_offset 19, -80
	add	x20, x22, 228
	mov	w19, 1
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -40
	.cfi_offset 23, -48
	mov	w23, w0
	add	x24, x22, 640
	stp	x25, x26, [sp, 64]
	.cfi_offset 26, -24
	.cfi_offset 25, -32
	add	x25, x22, 16
	sxtw	x26, w0
	stp	x27, x28, [sp, 80]
	.cfi_offset 28, -8
	.cfi_offset 27, -16
	add	x28, x22, 432
.L15:
	ldr	w0, [x20]
	cmp	w0, 1
	beq	.L11
	add	w21, w19, w23
	sxtw	x21, w21
	ldr	w0, [x28, x21, lsl 2]
	cbnz	w0, .L11
	add	w0, w23, w1
	sub	w2, w0, w19
	ldr	w2, [x24, w2, sxtw 2]
	cbnz	w2, .L11
	str	w19, [x25, x26, lsl 2]
	cmp	w23, w1
	beq	.L24
.L12:
	sub	w1, w0, w19
	mov	w2, 1
	str	w2, [x28, x21, lsl 2]
	add	w0, w23, w2
	str	w2, [x20]
	str	w2, [x24, w1, sxtw 2]
	bl	_Z1fi
	str	wzr, [x28, x21, lsl 2]
	ldr	w1, [x22, 4]
	str	wzr, [x20]
	add	w0, w1, w23
	sub	w0, w0, w19
	str	wzr, [x24, w0, sxtw 2]
	.p2align 3,,7
.L11:
	add	w19, w19, 1
	add	x20, x20, 4
	cmp	w19, w1
	ble	.L15
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
	ldp	x25, x26, [sp, 64]
	.cfi_restore 26
	.cfi_restore 25
	ldp	x27, x28, [sp, 80]
	.cfi_restore 28
	.cfi_restore 27
.L9:
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 96
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L24:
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
	.cfi_offset 28, -8
	.cfi_offset 29, -96
	.cfi_offset 30, -88
	ldr	w1, [x22]
	add	w1, w1, 1
	str	w1, [x22]
	cmp	w23, 0
	ble	.L12
	mov	x27, 1
	b	.L14
	.p2align 2,,3
.L13:
	bl	putch
	add	x27, x27, 1
	ldr	w1, [x22, 4]
	cmp	w1, w27
	blt	.L25
.L14:
	ldr	w0, [x25, x27, lsl 2]
	bl	putint
	ldr	w1, [x22, 4]
	mov	w0, 32
	cmp	w1, w27
	bne	.L13
	mov	w0, 10
	bl	putch
	ldr	w1, [x22, 4]
	add	w0, w23, w1
	b	.L12
	.p2align 2,,3
.L25:
	add	w0, w23, w1
	b	.L12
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
	ble	.L27
	adrp	x21, .LANCHOR0
	stp	x19, x20, [sp, 16]
	.cfi_offset 20, -24
	.cfi_offset 19, -32
	mov	w19, w0
	add	x20, x21, :lo12:.LANCHOR0
	.p2align 3,,7
.L28:
	bl	getint
	mov	w1, w0
	mov	w0, 1
	str	w1, [x20, 4]
	bl	_Z1fi
	subs	w19, w19, #1
	bne	.L28
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
.L27:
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
	.align	4
	.set	.LANCHOR0,. + 0
	.type	sum, %object
	.size	sum, 4
sum:
	.zero	4
	.type	n, %object
	.size	n, 4
n:
	.zero	4
	.zero	8
	.type	ans, %object
	.size	ans, 200
ans:
	.zero	200
	.zero	8
	.type	row, %object
	.size	row, 200
row:
	.zero	200
	.zero	8
	.type	line1, %object
	.size	line1, 200
line1:
	.zero	200
	.zero	8
	.type	line2, %object
	.size	line2, 400
line2:
	.zero	400
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
