	.arch armv8-a
	.file	"75_max_flow.cpp"
	.text
	.align	2
	.p2align 4,,11
	.type	_Z3dfsiii.part.0, %function
_Z3dfsiii.part.0:
.LFB5:
	.cfi_startproc
	stp	x29, x30, [sp, -112]!
	.cfi_def_cfa_offset 112
	.cfi_offset 29, -112
	.cfi_offset 30, -104
	sxtw	x8, w0
	mov	x29, sp
	stp	x27, x28, [sp, 80]
	.cfi_offset 27, -32
	.cfi_offset 28, -24
	adrp	x28, .LANCHOR0
	add	x27, x28, :lo12:.LANCHOR0
	ldr	w7, [x27, x8, lsl 2]
	cmp	w7, 0
	ble	.L10
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -56
	.cfi_offset 23, -64
	mov	w23, w1
	mov	w1, 40
	add	x24, x27, 448
	stp	x21, x22, [sp, 32]
	.cfi_offset 22, -72
	.cfi_offset 21, -80
	smull	x0, w0, w1
	add	x21, x27, 48
	stp	x19, x20, [sp, 16]
	.cfi_offset 20, -88
	.cfi_offset 19, -96
	add	x21, x21, x0
	mov	w20, 1
	add	x24, x24, x0
	mov	w22, w20
	stp	x25, x26, [sp, 64]
	.cfi_offset 26, -40
	.cfi_offset 25, -48
	mov	w26, w2
	add	x25, x27, 848
	mov	x19, 0
	.p2align 3,,7
.L9:
	ldr	w3, [x21, x19, lsl 2]
	mov	w9, w19
	mov	w4, w20
	sxtw	x5, w3
	ldr	w0, [x25, x5, lsl 2]
	cbnz	w0, .L5
	ldr	w6, [x24, x19, lsl 2]
	mov	w1, w23
	mov	w0, w3
	cmp	w6, 0
	ble	.L5
	cmp	w6, w26
	csel	w2, w6, w26, le
	cmp	w3, w23
	beq	.L7
	str	w22, [x25, x5, lsl 2]
	str	w19, [sp, 100]
	str	x8, [sp, 104]
	bl	_Z3dfsiii.part.0
	ldr	w9, [sp, 100]
	mov	w2, w0
	ldr	x8, [sp, 104]
.L7:
	mov	w4, w20
	cmp	w2, 0
	bgt	.L14
	ldr	w7, [x27, x8, lsl 2]
.L5:
	add	x19, x19, 1
	add	w20, w20, 1
	cmp	w4, w7
	blt	.L9
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
	ldp	x21, x22, [sp, 32]
	.cfi_restore 22
	.cfi_restore 21
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
	ldp	x25, x26, [sp, 64]
	.cfi_restore 26
	.cfi_restore 25
.L10:
	mov	w2, 0
	mov	w0, w2
	ldp	x27, x28, [sp, 80]
	ldp	x29, x30, [sp], 112
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 27
	.cfi_restore 28
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L14:
	.cfi_def_cfa_offset 112
	.cfi_offset 19, -96
	.cfi_offset 20, -88
	.cfi_offset 21, -80
	.cfi_offset 22, -72
	.cfi_offset 23, -64
	.cfi_offset 24, -56
	.cfi_offset 25, -48
	.cfi_offset 26, -40
	.cfi_offset 27, -32
	.cfi_offset 28, -24
	.cfi_offset 29, -112
	.cfi_offset 30, -104
	add	x8, x8, x8, lsl 2
	add	x28, x28, :lo12:.LANCHOR0
	add	x0, x28, 48
	add	x1, x28, 896
	lsl	x8, x8, 1
	add	x28, x28, 448
	add	x9, x8, w9, sxtw
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
	ldrsw	x0, [x0, x9, lsl 2]
	ldrsw	x3, [x1, x9, lsl 2]
	ldr	w1, [x28, x9, lsl 2]
	add	x0, x0, x0, lsl 2
	sub	w1, w1, w2
	str	w1, [x28, x9, lsl 2]
	add	x0, x3, x0, lsl 1
	ldp	x21, x22, [sp, 32]
	.cfi_restore 22
	.cfi_restore 21
	ldr	w1, [x28, x0, lsl 2]
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
	add	w1, w1, w2
	str	w1, [x28, x0, lsl 2]
	mov	w0, w2
	ldp	x25, x26, [sp, 64]
	.cfi_restore 26
	.cfi_restore 25
	ldp	x27, x28, [sp, 80]
	ldp	x29, x30, [sp], 112
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 27
	.cfi_restore 28
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE5:
	.size	_Z3dfsiii.part.0, .-_Z3dfsiii.part.0
	.align	2
	.p2align 4,,11
	.global	_Z9my_memsetPiii
	.type	_Z9my_memsetPiii, %function
_Z9my_memsetPiii:
.LFB0:
	.cfi_startproc
	fmov	s0, w1
	cmp	w2, 0
	ble	.L15
	sub	w1, w2, #1
	cmp	w1, 2
	bls	.L20
	lsr	w3, w2, 2
	add	x4, x0, 16
	sub	w3, w3, #1
	mov	x1, x0
	dup	v1.4s, v0.s[0]
	add	x3, x4, w3, uxtw 4
	.p2align 3,,7
.L18:
	str	q1, [x1], 16
	cmp	x1, x3
	bne	.L18
	and	w1, w2, -4
	tst	x2, 3
	beq	.L15
.L17:
	add	w3, w1, 1
	str	s0, [x0, w1, sxtw 2]
	sbfiz	x4, x1, 2, 32
	cmp	w2, w3
	ble	.L15
	add	x0, x0, x4
	add	w1, w1, 2
	str	s0, [x0, 4]
	cmp	w2, w1
	ble	.L15
	str	s0, [x0, 8]
.L15:
	ret
.L20:
	mov	w1, 0
	b	.L17
	.cfi_endproc
.LFE0:
	.size	_Z9my_memsetPiii, .-_Z9my_memsetPiii
	.align	2
	.p2align 4,,11
	.global	_Z8add_nodeiii
	.type	_Z8add_nodeiii, %function
_Z8add_nodeiii:
.LFB1:
	.cfi_startproc
	sxtw	x7, w0
	adrp	x3, .LANCHOR0
	add	x3, x3, :lo12:.LANCHOR0
	sxtw	x6, w1
	add	x5, x7, x7, lsl 2
	add	x10, x3, 448
	add	x4, x6, x6, lsl 2
	add	x11, x3, 48
	ldr	w8, [x3, x7, lsl 2]
	lsl	x5, x5, 1
	ldr	w12, [x3, x6, lsl 2]
	add	x9, x3, 896
	add	w13, w8, 1
	lsl	x4, x4, 1
	add	x5, x5, w8, sxtw
	str	w13, [x3, x7, lsl 2]
	add	x4, x4, w12, sxtw
	ldr	w7, [x3, x6, lsl 2]
	str	w2, [x10, x5, lsl 2]
	str	w1, [x11, x5, lsl 2]
	add	w7, w7, 1
	str	w12, [x9, x5, lsl 2]
	str	w0, [x11, x4, lsl 2]
	str	wzr, [x10, x4, lsl 2]
	str	w8, [x9, x4, lsl 2]
	str	w7, [x3, x6, lsl 2]
	ret
	.cfi_endproc
.LFE1:
	.size	_Z8add_nodeiii, .-_Z8add_nodeiii
	.align	2
	.p2align 4,,11
	.global	_Z3dfsiii
	.type	_Z3dfsiii, %function
_Z3dfsiii:
.LFB2:
	.cfi_startproc
	cmp	w0, w1
	beq	.L24
	adrp	x4, .LANCHOR0
	add	x4, x4, :lo12:.LANCHOR0
	add	x4, x4, 848
	mov	w5, 1
	str	w5, [x4, w0, sxtw 2]
	b	_Z3dfsiii.part.0
	.p2align 2,,3
.L24:
	mov	w0, w2
	ret
	.cfi_endproc
.LFE2:
	.size	_Z3dfsiii, .-_Z3dfsiii
	.align	2
	.p2align 4,,11
	.global	_Z8max_flowii
	.type	_Z8max_flowii, %function
_Z8max_flowii:
.LFB3:
	.cfi_startproc
	cmp	w0, w1
	beq	.L26
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	adrp	x10, .LANCHOR0
	add	x10, x10, :lo12:.LANCHOR0
	mov	x29, sp
	movi	v1.2s, 0
	movi	v0.4s, 0
	mov	w12, w0
	mov	w13, w1
	sxtw	x15, w0
	add	x10, x10, 848
	mov	w11, 0
	mov	w14, 1
	b	.L28
	.p2align 2,,3
.L34:
	add	w11, w11, w0
.L28:
	stp	q0, q0, [x10]
	mov	w1, w13
	mov	w0, w12
	str	d1, [x10, 32]
	mov	w2, 1879048192
	str	w14, [x10, x15, lsl 2]
	bl	_Z3dfsiii.part.0
	cbnz	w0, .L34
	mov	w0, w11
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
.L26:
	b	.L26
	.cfi_endproc
.LFE3:
	.size	_Z8max_flowii, .-_Z8max_flowii
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB4:
	.cfi_startproc
	stp	x29, x30, [sp, -80]!
	.cfi_def_cfa_offset 80
	.cfi_offset 29, -80
	.cfi_offset 30, -72
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -64
	.cfi_offset 20, -56
	adrp	x19, .LANCHOR0
	add	x19, x19, :lo12:.LANCHOR0
	bl	getint
	mov	w20, w0
	bl	getint
	stp	xzr, xzr, [x19]
	stp	xzr, xzr, [x19, 16]
	str	xzr, [x19, 32]
	cmp	w0, 0
	ble	.L36
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -24
	.cfi_offset 23, -32
	mov	w23, w0
	add	x24, x19, 896
	stp	x25, x26, [sp, 64]
	.cfi_offset 26, -8
	.cfi_offset 25, -16
	add	x26, x19, 48
	add	x25, x19, 448
	stp	x21, x22, [sp, 32]
	.cfi_offset 22, -40
	.cfi_offset 21, -48
	.p2align 3,,7
.L37:
	bl	getint
	mov	w21, w0
	bl	getint
	mov	w22, w0
	bl	getint
	sxtw	x1, w21
	subs	w23, w23, #1
	sxtw	x4, w22
	add	x3, x1, x1, lsl 2
	ldr	w5, [x19, x1, lsl 2]
	add	x2, x4, x4, lsl 2
	ldr	w6, [x19, x4, lsl 2]
	lsl	x3, x3, 1
	add	w7, w5, 1
	lsl	x2, x2, 1
	add	x3, x3, w5, sxtw
	str	w7, [x19, x1, lsl 2]
	add	x2, x2, w6, sxtw
	ldr	w1, [x19, x4, lsl 2]
	str	w22, [x26, x3, lsl 2]
	str	w0, [x25, x3, lsl 2]
	add	w1, w1, 1
	str	w6, [x24, x3, lsl 2]
	str	w21, [x26, x2, lsl 2]
	str	wzr, [x25, x2, lsl 2]
	str	w5, [x24, x2, lsl 2]
	str	w1, [x19, x4, lsl 2]
	bne	.L37
	ldp	x21, x22, [sp, 32]
	.cfi_restore 22
	.cfi_restore 21
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
	ldp	x25, x26, [sp, 64]
	.cfi_restore 26
	.cfi_restore 25
.L36:
	mov	w1, w20
	mov	w0, 1
	bl	_Z8max_flowii
	bl	putint
	mov	w0, 10
	bl	putch
	mov	w0, 0
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 80
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.global	used
	.global	rev
	.global	cap
	.global	to
	.global	size
	.bss
	.align	4
	.set	.LANCHOR0,. + 0
	.type	size, %object
	.size	size, 40
size:
	.zero	40
	.zero	8
	.type	to, %object
	.size	to, 400
to:
	.zero	400
	.type	cap, %object
	.size	cap, 400
cap:
	.zero	400
	.type	used, %object
	.size	used, 40
used:
	.zero	40
	.zero	8
	.type	rev, %object
	.size	rev, 400
rev:
	.zero	400
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
