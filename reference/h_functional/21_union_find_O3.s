	.arch armv8-a
	.file	"21_union_find.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z4findi
	.type	_Z4findi, %function
_Z4findi:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	adrp	x19, .LANCHOR0
	add	x20, x19, :lo12:.LANCHOR0
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	sxtw	x21, w0
	ldr	w1, [x20, x21, lsl 2]
	cmp	w1, w0
	bne	.L8
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 64
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L8:
	.cfi_restore_state
	sxtw	x22, w1
	ldr	w2, [x20, x22, lsl 2]
	cmp	w1, w2
	beq	.L3
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -8
	.cfi_offset 23, -16
	sxtw	x23, w2
	ldr	w1, [x20, x23, lsl 2]
	cmp	w2, w1
	bne	.L9
.L4:
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
	add	x0, x19, :lo12:.LANCHOR0
	mov	w2, w1
	str	w1, [x0, x22, lsl 2]
.L3:
	add	x19, x19, :lo12:.LANCHOR0
	mov	w0, w2
	str	w2, [x19, x21, lsl 2]
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L9:
	.cfi_def_cfa_offset 64
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	.cfi_offset 23, -16
	.cfi_offset 24, -8
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	sxtw	x24, w1
	ldr	w0, [x20, x24, lsl 2]
	cmp	w1, w0
	beq	.L5
	bl	_Z4findi
	str	w0, [x20, x24, lsl 2]
.L5:
	add	x2, x19, :lo12:.LANCHOR0
	mov	w1, w0
	str	w0, [x2, x23, lsl 2]
	b	.L4
	.cfi_endproc
.LFE0:
	.size	_Z4findi, .-_Z4findi
	.align	2
	.p2align 4,,11
	.global	_Z5mergeii
	.type	_Z5mergeii, %function
_Z5mergeii:
.LFB1:
	.cfi_startproc
	sxtw	x6, w0
	adrp	x3, .LANCHOR0
	add	x5, x3, :lo12:.LANCHOR0
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	ldr	w4, [x5, x6, lsl 2]
	cmp	w0, w4
	bne	.L29
	add	x5, x3, :lo12:.LANCHOR0
	sxtw	x6, w1
	ldr	w0, [x5, x6, lsl 2]
	cmp	w1, w0
	bne	.L30
.L19:
	cmp	w0, w4
	beq	.L10
	add	x3, x3, :lo12:.LANCHOR0
	str	w4, [x3, w0, sxtw 2]
.L10:
	ldp	x29, x30, [sp], 32
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L29:
	.cfi_restore_state
	sxtw	x7, w4
	ldr	w0, [x5, x7, lsl 2]
	cmp	w4, w0
	beq	.L12
	sxtw	x4, w0
	ldr	w2, [x5, x4, lsl 2]
	cmp	w0, w2
	bne	.L31
.L13:
	add	x4, x3, :lo12:.LANCHOR0
	mov	w0, w2
	str	w2, [x4, x7, lsl 2]
.L12:
	add	x2, x3, :lo12:.LANCHOR0
	add	x5, x3, :lo12:.LANCHOR0
	mov	w4, w0
	str	w0, [x2, x6, lsl 2]
	sxtw	x6, w1
	ldr	w0, [x5, x6, lsl 2]
	cmp	w1, w0
	beq	.L19
.L30:
	sxtw	x7, w0
	ldr	w1, [x5, x7, lsl 2]
	cmp	w0, w1
	beq	.L20
	sxtw	x8, w1
	ldr	w0, [x5, x8, lsl 2]
	cmp	w1, w0
	bne	.L32
.L21:
	add	x2, x3, :lo12:.LANCHOR0
	mov	w1, w0
	str	w0, [x2, x7, lsl 2]
.L20:
	add	x2, x3, :lo12:.LANCHOR0
	mov	w0, w1
	str	w1, [x2, x6, lsl 2]
	b	.L19
	.p2align 2,,3
.L32:
	sxtw	x9, w0
	ldr	w1, [x5, x9, lsl 2]
	cmp	w0, w1
	beq	.L22
	sxtw	x10, w1
	ldr	w0, [x5, x10, lsl 2]
	cmp	w1, w0
	bne	.L33
.L23:
	add	x2, x3, :lo12:.LANCHOR0
	mov	w1, w0
	str	w0, [x2, x9, lsl 2]
.L22:
	add	x2, x3, :lo12:.LANCHOR0
	mov	w0, w1
	str	w1, [x2, x8, lsl 2]
	b	.L21
	.p2align 2,,3
.L31:
	sxtw	x8, w2
	ldr	w0, [x5, x8, lsl 2]
	cmp	w2, w0
	beq	.L14
	sxtw	x9, w0
	ldr	w2, [x5, x9, lsl 2]
	cmp	w0, w2
	bne	.L34
.L15:
	add	x5, x3, :lo12:.LANCHOR0
	mov	w0, w2
	str	w2, [x5, x8, lsl 2]
.L14:
	add	x5, x3, :lo12:.LANCHOR0
	mov	w2, w0
	str	w0, [x5, x4, lsl 2]
	b	.L13
	.p2align 2,,3
.L34:
	sxtw	x10, w2
	ldr	w0, [x5, x10, lsl 2]
	cmp	w2, w0
	beq	.L16
	sxtw	x11, w0
	ldr	w2, [x5, x11, lsl 2]
	cmp	w0, w2
	beq	.L17
	sxtw	x12, w2
	ldr	w0, [x5, x12, lsl 2]
	cmp	w2, w0
	beq	.L18
	str	w1, [sp, 28]
	bl	_Z4findi
	ldr	w1, [sp, 28]
	str	w0, [x5, x12, lsl 2]
.L18:
	add	x5, x3, :lo12:.LANCHOR0
	mov	w2, w0
	str	w0, [x5, x11, lsl 2]
.L17:
	add	x5, x3, :lo12:.LANCHOR0
	mov	w0, w2
	str	w2, [x5, x10, lsl 2]
.L16:
	add	x5, x3, :lo12:.LANCHOR0
	mov	w2, w0
	str	w0, [x5, x9, lsl 2]
	b	.L15
	.p2align 2,,3
.L33:
	sxtw	x11, w0
	ldr	w1, [x5, x11, lsl 2]
	cmp	w0, w1
	beq	.L24
	sxtw	x12, w1
	ldr	w2, [x5, x12, lsl 2]
	cmp	w1, w2
	beq	.L25
	sxtw	x13, w2
	ldr	w0, [x5, x13, lsl 2]
	cmp	w2, w0
	beq	.L26
	bl	_Z4findi
	str	w0, [x5, x13, lsl 2]
.L26:
	add	x1, x3, :lo12:.LANCHOR0
	mov	w2, w0
	str	w0, [x1, x12, lsl 2]
.L25:
	add	x0, x3, :lo12:.LANCHOR0
	mov	w1, w2
	str	w2, [x0, x11, lsl 2]
.L24:
	add	x2, x3, :lo12:.LANCHOR0
	mov	w0, w1
	str	w1, [x2, x10, lsl 2]
	b	.L23
	.cfi_endproc
.LFE1:
	.size	_Z5mergeii, .-_Z5mergeii
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp
	stp	x21, x22, [sp, 32]
	stp	x23, x24, [sp, 48]
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	.cfi_offset 23, -16
	.cfi_offset 24, -8
	bl	getint
	mov	w21, w0
	bl	getint
	mov	w22, w0
	cmp	w21, 0
	ble	.L36
	sub	w0, w21, #1
	cmp	w0, 2
	bls	.L75
	lsr	w1, w21, 2
	adrp	x0, .LC0
	movi	v2.4s, 0x4
	adrp	x23, .LANCHOR0
	lsl	x1, x1, 4
	add	x2, x23, :lo12:.LANCHOR0
	ldr	q0, [x0, #:lo12:.LC0]
	mov	x0, 0
	.p2align 3,,7
.L38:
	mov	v1.16b, v0.16b
	add	v0.4s, v0.4s, v2.4s
	str	q1, [x0, x2]
	add	x0, x0, 16
	cmp	x0, x1
	bne	.L38
	and	w0, w21, -4
	tst	x21, 3
	beq	.L39
.L37:
	add	x2, x23, :lo12:.LANCHOR0
	add	w1, w0, 1
	str	w0, [x2, w0, sxtw 2]
	cmp	w21, w1
	ble	.L39
	add	w0, w0, 2
	str	w1, [x2, w1, sxtw 2]
	cmp	w21, w0
	ble	.L39
	str	w0, [x2, w0, sxtw 2]
.L39:
	cmp	w22, 0
	ble	.L74
.L73:
	stp	x19, x20, [sp, 16]
	.cfi_offset 20, -40
	.cfi_offset 19, -48
	add	x19, x23, :lo12:.LANCHOR0
	mov	w24, 0
	.p2align 3,,7
.L61:
	bl	getint
	mov	w20, w0
	bl	getint
	mov	w4, w0
	sxtw	x5, w20
	ldr	w3, [x19, x5, lsl 2]
	cmp	w20, w3
	beq	.L40
	sxtw	x6, w3
	ldr	w0, [x19, x6, lsl 2]
	cmp	w3, w0
	beq	.L41
	sxtw	x3, w0
	ldr	w1, [x19, x3, lsl 2]
	cmp	w0, w1
	beq	.L42
	sxtw	x7, w1
	ldr	w0, [x19, x7, lsl 2]
	cmp	w1, w0
	bne	.L86
.L43:
	str	w1, [x19, x3, lsl 2]
.L42:
	mov	w0, w1
	str	w1, [x19, x6, lsl 2]
.L41:
	mov	w3, w0
	str	w0, [x19, x5, lsl 2]
.L40:
	sxtw	x5, w4
	ldr	w1, [x19, x5, lsl 2]
	cmp	w4, w1
	beq	.L50
	sxtw	x4, w1
	ldr	w2, [x19, x4, lsl 2]
	cmp	w1, w2
	beq	.L51
	sxtw	x6, w2
	ldr	w0, [x19, x6, lsl 2]
	cmp	w2, w0
	beq	.L52
	sxtw	x7, w0
	ldr	w1, [x19, x7, lsl 2]
	cmp	w0, w1
	bne	.L87
.L53:
	str	w0, [x19, x6, lsl 2]
.L52:
	mov	w2, w0
	str	w0, [x19, x4, lsl 2]
.L51:
	mov	w1, w2
	str	w2, [x19, x5, lsl 2]
.L50:
	cmp	w1, w3
	beq	.L60
	str	w3, [x19, w1, sxtw 2]
.L60:
	add	w24, w24, 1
	cmp	w22, w24
	bgt	.L61
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
	cmp	w21, 0
	ble	.L62
.L74:
	cmp	w21, 0
	csinc	w3, w21, wzr, gt
	cmp	w21, 4
	ble	.L78
	adrp	x4, .LC0
	lsr	w1, w3, 2
	movi	v0.4s, 0
	add	x2, x23, :lo12:.LANCHOR0
	ldr	q2, [x4, #:lo12:.LC0]
	lsl	x1, x1, 4
	movi	v4.4s, 0x4
	mov	x0, 0
	.p2align 3,,7
.L64:
	mov	v3.16b, v2.16b
	ldr	q1, [x0, x2]
	add	x0, x0, 16
	add	v2.4s, v2.4s, v4.4s
	cmeq	v1.4s, v1.4s, v3.4s
	sub	v0.4s, v0.4s, v1.4s
	cmp	x0, x1
	bne	.L64
	addv	s0, v0.4s
	and	w1, w3, -4
	fmov	w0, s0
	tst	x3, 3
	beq	.L66
.L63:
	add	x23, x23, :lo12:.LANCHOR0
	add	w2, w1, 1
	ldr	w3, [x23, w1, sxtw 2]
	cmp	w1, w3
	cinc	w0, w0, eq
	cmp	w2, w21
	bge	.L66
	ldr	w4, [x23, w2, sxtw 2]
	add	w3, w1, 2
	cmp	w2, w4
	cinc	w0, w0, eq
	cmp	w3, w21
	bge	.L66
	ldr	w2, [x23, w3, sxtw 2]
	add	w1, w1, 3
	cmp	w3, w2
	cinc	w0, w0, eq
	cmp	w21, w1
	ble	.L66
	ldr	w2, [x23, w1, sxtw 2]
	cmp	w1, w2
	cinc	w0, w0, eq
.L66:
	bl	putint
	mov	w0, 0
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 21
	.cfi_restore 22
	.cfi_def_cfa_offset 0
	ret
.L87:
	.cfi_def_cfa_offset 64
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	.cfi_offset 23, -16
	.cfi_offset 24, -8
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	sxtw	x8, w1
	ldr	w2, [x19, x8, lsl 2]
	cmp	w1, w2
	beq	.L54
	sxtw	x9, w2
	ldr	w0, [x19, x9, lsl 2]
	cmp	w2, w0
	bne	.L88
.L55:
	mov	w2, w0
	str	w0, [x19, x8, lsl 2]
.L54:
	mov	w0, w2
	str	w2, [x19, x7, lsl 2]
	b	.L53
.L86:
	sxtw	x8, w0
	ldr	w2, [x19, x8, lsl 2]
	cmp	w0, w2
	beq	.L44
	sxtw	x9, w2
	ldr	w0, [x19, x9, lsl 2]
	cmp	w2, w0
	bne	.L89
.L45:
	mov	w2, w0
	str	w0, [x19, x8, lsl 2]
.L44:
	mov	w1, w2
	str	w2, [x19, x7, lsl 2]
	b	.L43
.L89:
	sxtw	x10, w0
	ldr	w1, [x19, x10, lsl 2]
	cmp	w0, w1
	beq	.L46
	sxtw	x11, w1
	ldr	w0, [x19, x11, lsl 2]
	cmp	w1, w0
	bne	.L90
.L47:
	mov	w1, w0
	str	w0, [x19, x10, lsl 2]
.L46:
	mov	w0, w1
	str	w1, [x19, x9, lsl 2]
	b	.L45
.L88:
	sxtw	x10, w0
	ldr	w1, [x19, x10, lsl 2]
	cmp	w0, w1
	beq	.L56
	sxtw	x11, w1
	ldr	w0, [x19, x11, lsl 2]
	cmp	w1, w0
	bne	.L91
.L57:
	mov	w1, w0
	str	w0, [x19, x10, lsl 2]
.L56:
	mov	w0, w1
	str	w1, [x19, x9, lsl 2]
	b	.L55
.L36:
	.cfi_restore 19
	.cfi_restore 20
	adrp	x23, .LANCHOR0
	cmp	w0, 0
	bgt	.L73
.L62:
	mov	w0, 0
	b	.L66
.L75:
	mov	w0, 0
	adrp	x23, .LANCHOR0
	b	.L37
.L78:
	mov	w0, 0
	mov	w1, 0
	b	.L63
.L91:
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	sxtw	x12, w0
	ldr	w1, [x19, x12, lsl 2]
	cmp	w0, w1
	beq	.L58
	sxtw	x13, w1
	ldr	w0, [x19, x13, lsl 2]
	cmp	w1, w0
	beq	.L59
	bl	_Z4findi
	str	w0, [x19, x13, lsl 2]
.L59:
	mov	w1, w0
	str	w0, [x19, x12, lsl 2]
.L58:
	mov	w0, w1
	str	w1, [x19, x11, lsl 2]
	b	.L57
.L90:
	sxtw	x12, w0
	ldr	w1, [x19, x12, lsl 2]
	cmp	w0, w1
	beq	.L48
	sxtw	x13, w1
	ldr	w0, [x19, x13, lsl 2]
	cmp	w1, w0
	beq	.L49
	bl	_Z4findi
	str	w0, [x19, x13, lsl 2]
.L49:
	mov	w1, w0
	str	w0, [x19, x12, lsl 2]
.L48:
	mov	w0, w1
	str	w1, [x19, x11, lsl 2]
	b	.L47
	.cfi_endproc
.LFE2:
	.size	main, .-main
	.global	parent
	.section	.rodata.cst16,"aM",@progbits,16
	.align	4
.LC0:
	.word	0
	.word	1
	.word	2
	.word	3
	.bss
	.align	4
	.set	.LANCHOR0,. + 0
	.type	parent, %object
	.size	parent, 4020
parent:
	.zero	4020
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
