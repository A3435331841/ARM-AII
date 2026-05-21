	.arch armv8-a
	.file	"19_search.cpp"
	.text
	.align	2
	.p2align 4,,11
	.type	_Z6searchiii.part.0, %function
_Z6searchiii.part.0:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -112]!
	.cfi_def_cfa_offset 112
	.cfi_offset 29, -112
	.cfi_offset 30, -104
	mov	w10, 1
	mov	w9, w2
	mov	x29, sp
	stp	x25, x26, [sp, 64]
	.cfi_offset 25, -48
	.cfi_offset 26, -40
	mov	w26, w0
	sbfiz	x0, x0, 4, 32
	sub	x0, x0, w26, sxtw
	stp	x23, x24, [sp, 48]
	.cfi_offset 23, -64
	.cfi_offset 24, -56
	adrp	x23, .LANCHOR1
	lsl	x0, x0, 1
	add	x23, x23, :lo12:.LANCHOR1
	add	x25, x0, w1, sxtw
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -96
	.cfi_offset 20, -88
	adrp	x19, .LANCHOR0
	add	x19, x19, :lo12:.LANCHOR0
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -80
	.cfi_offset 22, -72
	add	x22, x23, 8
	stp	x27, x28, [sp, 80]
	.cfi_offset 27, -32
	.cfi_offset 28, -24
	mov	w28, w1
	mov	w24, 1
	mov	w27, 1073741824
	movk	w10, 0x4000, lsl 16
.L2:
	ldr	w0, [x22, x25, lsl 2]
	ldr	w8, [x23, 3616]
	cmp	w0, 1
	beq	.L26
	ldr	w0, [x23]
	mov	w5, w28
	mov	w4, w26
	mov	w6, 0
	b	.L5
	.p2align 2,,3
.L3:
	ldp	w7, w3, [x19]
	add	w6, w6, 1
	add	w4, w4, w7
	add	w5, w5, w3
	sxtw	x20, w4
	sbfiz	x3, x4, 4, 32
	sub	x3, x3, x20
	sxtw	x21, w5
	add	x3, x21, x3, lsl 1
	ldr	w3, [x22, x3, lsl 2]
	cmp	w3, 1
	beq	.L27
.L5:
	cmp	w8, w4
	bne	.L3
	cmp	w0, w5
	bne	.L3
.L12:
	mov	w27, 1
	mov	w0, w27
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x25, x26, [sp, 64]
	ldp	x27, x28, [sp, 80]
	ldp	x29, x30, [sp], 112
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 27
	.cfi_restore 28
	.cfi_restore 25
	.cfi_restore 26
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L27:
	.cfi_restore_state
	cmp	w8, w4
	beq	.L28
.L6:
	cmp	w6, 1
	beq	.L7
	cbz	w4, .L7
	ldr	w0, [x23, 3608]
	cmp	w5, 0
	add	w0, w0, 1
	ccmp	w0, w4, 4, ne
	beq	.L7
	ldr	w0, [x23, 3612]
	add	w0, w0, 1
	cmp	w5, w0
	beq	.L7
	lsl	x3, x20, 4
	add	w2, w9, 1
	sub	x3, x3, x20
	ldp	w0, w1, [x19]
	add	x3, x21, x3, lsl 1
	sub	w0, w4, w0
	sub	w1, w5, w1
	str	wzr, [x22, x3, lsl 2]
	mov	w4, w10
	cmp	w9, 10
	beq	.L8
	str	w9, [sp, 108]
	bl	_Z6searchiii.part.0
	ldr	w9, [sp, 108]
	mov	w10, 1
	add	w4, w0, 1
	movk	w10, 0x4000, lsl 16
.L8:
	lsl	x0, x20, 4
	cmp	w27, w4
	sub	x0, x0, x20
	csel	w27, w27, w4, le
	mov	w1, 1
	add	x0, x21, x0, lsl 1
	str	w1, [x22, x0, lsl 2]
	.p2align 3,,7
.L7:
	add	w24, w24, 1
	add	x19, x19, 8
	cmp	w24, 5
	bne	.L2
	cmp	w27, 11
	mov	w0, 1073741824
	csel	w27, w27, w0, lt
	mov	w0, w27
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x25, x26, [sp, 64]
	ldp	x27, x28, [sp, 80]
	ldp	x29, x30, [sp], 112
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 27
	.cfi_restore 28
	.cfi_restore 25
	.cfi_restore 26
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L28:
	.cfi_restore_state
	cmp	w0, w5
	bne	.L6
	b	.L12
	.p2align 2,,3
.L26:
	cmp	w8, w26
	bne	.L7
	ldr	w1, [x23]
	cmp	w28, w1
	bne	.L7
	b	.L12
	.cfi_endproc
.LFE2:
	.size	_Z6searchiii.part.0, .-_Z6searchiii.part.0
	.align	2
	.p2align 4,,11
	.global	_Z6searchiii
	.type	_Z6searchiii, %function
_Z6searchiii:
.LFB0:
	.cfi_startproc
	cmp	w2, 10
	bgt	.L30
	b	_Z6searchiii.part.0
.L30:
	mov	w0, 1073741824
	ret
	.cfi_endproc
.LFE0:
	.size	_Z6searchiii, .-_Z6searchiii
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	adrp	x20, .LANCHOR1
	add	x20, x20, :lo12:.LANCHOR1
	bl	getint
	str	w0, [x20, 3612]
	bl	getint
	ldr	w1, [x20, 3612]
	str	w0, [x20, 3608]
	cbz	w1, .L51
	mov	w3, w0
	stp	x21, x22, [sp, 32]
	.cfi_offset 22, -24
	.cfi_offset 21, -32
	add	x22, x20, 128
	add	x21, x20, 3728
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -8
	.cfi_offset 23, -16
.L32:
	mov	x1, x22
	mov	w2, 1
	.p2align 3,,7
.L34:
	sub	x0, x1, #120
	.p2align 3,,7
.L33:
	str	w2, [x0], 4
	cmp	x0, x1
	bne	.L33
	add	x1, x0, 120
	cmp	x1, x21
	bne	.L34
	cmp	w3, 0
	ble	.L35
	add	x23, x20, 128
	mov	w24, 1
.L36:
	ldr	w0, [x20, 3612]
	mov	x19, 1
	cmp	w0, 0
	bgt	.L39
	b	.L40
	.p2align 2,,3
.L37:
	cmp	w0, 3
	bne	.L38
	str	w19, [x20]
	str	w24, [x20, 3616]
.L38:
	ldr	w0, [x20, 3612]
	add	x19, x19, 1
	cmp	w0, w19
	blt	.L40
.L39:
	bl	getint
	str	w0, [x23, x19, lsl 2]
	cmp	w0, 2
	bne	.L37
	ldr	w0, [x20, 3612]
	str	w24, [x20, 3620]
	str	w19, [x20, 3624]
	add	x19, x19, 1
	cmp	w0, w19
	bge	.L39
.L40:
	ldr	w0, [x20, 3608]
	add	w24, w24, 1
	add	x23, x23, 120
	cmp	w0, w24
	bge	.L36
.L35:
	ldr	w0, [x20, 3620]
	mov	w2, 1
	ldr	w1, [x20, 3624]
	bl	_Z6searchiii.part.0
	cmp	w0, 10
	ble	.L54
	mov	w0, -1
.L54:
	bl	putint
	mov	w0, 10
	bl	putch
	bl	getint
	str	w0, [x20, 3612]
	bl	getint
	str	w0, [x20, 3608]
	ldr	w1, [x20, 3612]
	mov	w3, w0
	cbnz	w1, .L32
	ldp	x21, x22, [sp, 32]
	.cfi_restore 22
	.cfi_restore 21
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
.L51:
	mov	w0, 0
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.global	y_1
	.global	x_1
	.global	y_0
	.global	x_0
	.global	h
	.global	w
	.global	step
	.global	a
	.data
	.align	3
	.set	.LANCHOR0,. + 0
	.type	step, %object
	.size	step, 32
step:
	.word	1
	.word	0
	.word	-1
	.word	0
	.word	0
	.word	1
	.word	0
	.word	-1
	.bss
	.align	3
	.set	.LANCHOR1,. + 0
	.type	y_1, %object
	.size	y_1, 4
y_1:
	.zero	4
	.zero	4
	.type	a, %object
	.size	a, 3600
a:
	.zero	3600
	.type	h, %object
	.size	h, 4
h:
	.zero	4
	.type	w, %object
	.size	w, 4
w:
	.zero	4
	.type	x_1, %object
	.size	x_1, 4
x_1:
	.zero	4
	.type	x_0, %object
	.size	x_0, 4
x_0:
	.zero	4
	.type	y_0, %object
	.size	y_0, 4
y_0:
	.zero	4
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
