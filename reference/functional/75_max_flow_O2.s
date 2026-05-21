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
	adrp	x7, .LANCHOR0
	mov	x29, sp
	stp	x23, x24, [sp, 48]
	.cfi_offset 23, -64
	.cfi_offset 24, -56
	add	x23, x7, :lo12:.LANCHOR0
	mov	w24, w1
	stp	x25, x26, [sp, 64]
	.cfi_offset 25, -48
	.cfi_offset 26, -40
	sxtw	x25, w0
	ldr	w1, [x23, x25, lsl 2]
	cmp	w1, 0
	ble	.L2
	mov	w1, 40
	add	x26, x23, 440
	stp	x21, x22, [sp, 32]
	.cfi_offset 22, -72
	.cfi_offset 21, -80
	add	x22, x23, 40
	smull	x0, w0, w1
	stp	x27, x28, [sp, 80]
	.cfi_offset 28, -24
	.cfi_offset 27, -32
	mov	w28, w2
	add	x27, x23, 840
	add	x22, x22, x0
	add	x26, x26, x0
	mov	w21, 1
	stp	x19, x20, [sp, 16]
	.cfi_offset 20, -88
	.cfi_offset 19, -96
	mov	x19, 0
	.p2align 3,,7
.L9:
	ldr	w3, [x22, x19, lsl 2]
	mov	w20, w19
	mov	w8, w19
	add	w4, w19, 1
	sxtw	x5, w3
	ldr	w0, [x27, x5, lsl 2]
	cbnz	w0, .L4
	ldr	w6, [x26, x19, lsl 2]
	mov	w1, w24
	mov	w0, w3
	add	w4, w19, 1
	cmp	w6, 0
	ble	.L4
	cmp	w6, w28
	csel	w2, w6, w28, le
	cmp	w3, w24
	beq	.L6
	str	w21, [x27, x5, lsl 2]
	str	w19, [sp, 108]
	bl	_Z3dfsiii.part.0
	mov	w2, w0
	ldr	w8, [sp, 108]
	adrp	x7, .LANCHOR0
.L6:
	add	w4, w20, 1
	cmp	w2, 0
	bgt	.L13
.L4:
	ldr	w0, [x23, x25, lsl 2]
	add	x19, x19, 1
	cmp	w0, w4
	bgt	.L9
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
	ldp	x21, x22, [sp, 32]
	.cfi_restore 22
	.cfi_restore 21
	ldp	x27, x28, [sp, 80]
	.cfi_restore 28
	.cfi_restore 27
.L2:
	mov	w2, 0
	mov	w0, w2
	ldp	x23, x24, [sp, 48]
	ldp	x25, x26, [sp, 64]
	ldp	x29, x30, [sp], 112
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 25
	.cfi_restore 26
	.cfi_restore 23
	.cfi_restore 24
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L13:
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
	add	x25, x25, x25, lsl 2
	add	x7, x7, :lo12:.LANCHOR0
	add	x0, x7, 40
	add	x1, x7, 880
	lsl	x25, x25, 1
	add	x7, x7, 440
	add	x8, x25, w8, sxtw
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
	ldrsw	x0, [x0, x8, lsl 2]
	ldrsw	x3, [x1, x8, lsl 2]
	ldr	w1, [x7, x8, lsl 2]
	add	x0, x0, x0, lsl 2
	sub	w1, w1, w2
	str	w1, [x7, x8, lsl 2]
	add	x0, x3, x0, lsl 1
	ldp	x21, x22, [sp, 32]
	.cfi_restore 22
	.cfi_restore 21
	ldr	w1, [x7, x0, lsl 2]
	ldp	x23, x24, [sp, 48]
	add	w1, w1, w2
	str	w1, [x7, x0, lsl 2]
	mov	w0, w2
	ldp	x25, x26, [sp, 64]
	ldp	x27, x28, [sp, 80]
	.cfi_restore 28
	.cfi_restore 27
	ldp	x29, x30, [sp], 112
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 25
	.cfi_restore 26
	.cfi_restore 23
	.cfi_restore 24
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
	cmp	w2, 0
	ble	.L14
	mov	x3, 0
	.p2align 3,,7
.L16:
	str	w1, [x0, x3, lsl 2]
	add	x3, x3, 1
	cmp	w2, w3
	bgt	.L16
.L14:
	ret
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
	add	x10, x3, 440
	add	x4, x6, x6, lsl 2
	add	x11, x3, 40
	ldr	w8, [x3, x7, lsl 2]
	lsl	x5, x5, 1
	ldr	w12, [x3, x6, lsl 2]
	add	x9, x3, 880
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
	beq	.L20
	adrp	x4, .LANCHOR0
	add	x4, x4, :lo12:.LANCHOR0
	add	x4, x4, 840
	mov	w5, 1
	str	w5, [x4, w0, sxtw 2]
	b	_Z3dfsiii.part.0
	.p2align 2,,3
.L20:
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
	adrp	x9, .LANCHOR0
	add	x9, x9, :lo12:.LANCHOR0
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	add	x9, x9, 840
	sxtw	x14, w0
	mov	x29, sp
	mov	x10, x14
	mov	w11, w1
	stp	xzr, xzr, [x9]
	mov	w1, w11
	mov	w0, w10
	stp	xzr, xzr, [x9, 16]
	mov	w12, 0
	mov	w13, 1
	str	xzr, [x9, 32]
	mov	w2, 1879048192
	cmp	w10, w11
	beq	.L24
	.p2align 3,,7
.L28:
	str	w13, [x9, x14, lsl 2]
	bl	_Z3dfsiii.part.0
	cbz	w0, .L27
	add	w12, w12, w0
.L29:
	stp	xzr, xzr, [x9]
	mov	w1, w11
	mov	w0, w10
	stp	xzr, xzr, [x9, 16]
	mov	w2, 1879048192
	str	xzr, [x9, 32]
	cmp	w10, w11
	bne	.L28
.L24:
	mov	w0, 1879048192
	add	w12, w12, w0
	b	.L29
	.p2align 2,,3
.L27:
	mov	w0, w12
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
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
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -16
	.cfi_offset 22, -8
	bl	getint
	mov	w22, w0
	bl	getint
	adrp	x2, .LANCHOR0
	add	x2, x2, :lo12:.LANCHOR0
	stp	xzr, xzr, [x2]
	stp	xzr, xzr, [x2, 16]
	str	xzr, [x2, 32]
	cmp	w0, 0
	ble	.L31
	mov	w21, w0
	stp	x19, x20, [sp, 16]
	.cfi_offset 20, -24
	.cfi_offset 19, -32
	.p2align 3,,7
.L32:
	bl	getint
	mov	w19, w0
	bl	getint
	mov	w20, w0
	bl	getint
	mov	w1, w20
	mov	w2, w0
	mov	w0, w19
	bl	_Z8add_nodeiii
	subs	w21, w21, #1
	bne	.L32
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
.L31:
	mov	w1, w22
	mov	w0, 1
	bl	_Z8max_flowii
	bl	putint
	mov	w0, 10
	bl	putch
	mov	w0, 0
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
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
	.align	3
	.set	.LANCHOR0,. + 0
	.type	size, %object
	.size	size, 40
size:
	.zero	40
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
	.type	rev, %object
	.size	rev, 400
rev:
	.zero	400
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
