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
	bne	.L21
	add	x5, x3, :lo12:.LANCHOR0
	sxtw	x6, w1
	ldr	w0, [x5, x6, lsl 2]
	cmp	w1, w0
	bne	.L22
.L15:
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
.L21:
	.cfi_restore_state
	sxtw	x7, w4
	ldr	w0, [x5, x7, lsl 2]
	cmp	w4, w0
	beq	.L12
	sxtw	x4, w0
	ldr	w2, [x5, x4, lsl 2]
	cmp	w0, w2
	bne	.L23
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
	beq	.L15
.L22:
	sxtw	x7, w0
	ldr	w1, [x5, x7, lsl 2]
	cmp	w0, w1
	beq	.L16
	sxtw	x8, w1
	ldr	w2, [x5, x8, lsl 2]
	cmp	w1, w2
	bne	.L24
.L17:
	add	x0, x3, :lo12:.LANCHOR0
	mov	w1, w2
	str	w2, [x0, x7, lsl 2]
.L16:
	add	x2, x3, :lo12:.LANCHOR0
	mov	w0, w1
	str	w1, [x2, x6, lsl 2]
	b	.L15
	.p2align 2,,3
.L24:
	sxtw	x9, w2
	ldr	w0, [x5, x9, lsl 2]
	cmp	w2, w0
	beq	.L18
	bl	_Z4findi
	str	w0, [x5, x9, lsl 2]
.L18:
	add	x1, x3, :lo12:.LANCHOR0
	mov	w2, w0
	str	w0, [x1, x8, lsl 2]
	b	.L17
	.p2align 2,,3
.L23:
	sxtw	x8, w2
	ldr	w0, [x5, x8, lsl 2]
	cmp	w2, w0
	beq	.L14
	str	w1, [sp, 28]
	bl	_Z4findi
	ldr	w1, [sp, 28]
	str	w0, [x5, x8, lsl 2]
.L14:
	add	x5, x3, :lo12:.LANCHOR0
	mov	w2, w0
	str	w0, [x5, x4, lsl 2]
	b	.L13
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
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	adrp	x21, .LANCHOR0
	stp	x23, x24, [sp, 48]
	.cfi_offset 23, -16
	.cfi_offset 24, -8
	bl	getint
	mov	w24, w0
	bl	getint
	mov	w22, w0
	cmp	w24, 0
	ble	.L26
	add	x0, x21, :lo12:.LANCHOR0
	mov	x1, 0
	.p2align 3,,7
.L27:
	str	w1, [x0, x1, lsl 2]
	add	x1, x1, 1
	cmp	w24, w1
	bgt	.L27
	cmp	w22, 0
	ble	.L48
.L47:
	stp	x19, x20, [sp, 16]
	.cfi_offset 20, -40
	.cfi_offset 19, -48
	add	x19, x21, :lo12:.LANCHOR0
	mov	w23, 0
	.p2align 3,,7
.L42:
	bl	getint
	mov	w20, w0
	bl	getint
	mov	w4, w0
	sxtw	x5, w20
	ldr	w3, [x19, x5, lsl 2]
	cmp	w20, w3
	beq	.L29
	sxtw	x6, w3
	ldr	w1, [x19, x6, lsl 2]
	cmp	w3, w1
	beq	.L30
	sxtw	x3, w1
	ldr	w0, [x19, x3, lsl 2]
	cmp	w1, w0
	beq	.L31
	sxtw	x7, w0
	ldr	w1, [x19, x7, lsl 2]
	cmp	w0, w1
	bne	.L59
.L32:
	str	w0, [x19, x3, lsl 2]
.L31:
	mov	w1, w0
	str	w0, [x19, x6, lsl 2]
.L30:
	mov	w3, w1
	str	w1, [x19, x5, lsl 2]
.L29:
	sxtw	x5, w4
	ldr	w1, [x19, x5, lsl 2]
	cmp	w4, w1
	beq	.L35
	sxtw	x4, w1
	ldr	w2, [x19, x4, lsl 2]
	cmp	w1, w2
	beq	.L36
	sxtw	x6, w2
	ldr	w0, [x19, x6, lsl 2]
	cmp	w2, w0
	beq	.L37
	sxtw	x7, w0
	ldr	w1, [x19, x7, lsl 2]
	cmp	w0, w1
	bne	.L60
.L38:
	str	w0, [x19, x6, lsl 2]
.L37:
	mov	w2, w0
	str	w0, [x19, x4, lsl 2]
.L36:
	mov	w1, w2
	str	w2, [x19, x5, lsl 2]
.L35:
	cmp	w1, w3
	beq	.L41
	str	w3, [x19, w1, sxtw 2]
.L41:
	add	w23, w23, 1
	cmp	w22, w23
	bgt	.L42
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
	cmp	w24, 0
	ble	.L43
.L48:
	add	x21, x21, :lo12:.LANCHOR0
	mov	x1, 0
	mov	w0, 0
	.p2align 3,,7
.L45:
	ldr	w2, [x21, x1, lsl 2]
	cmp	w2, w1
	add	x1, x1, 1
	cinc	w0, w0, eq
	cmp	w24, w1
	bgt	.L45
.L46:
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
.L60:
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
	beq	.L39
	sxtw	x9, w2
	ldr	w0, [x19, x9, lsl 2]
	cmp	w2, w0
	bne	.L61
.L40:
	mov	w2, w0
	str	w0, [x19, x8, lsl 2]
.L39:
	mov	w0, w2
	str	w2, [x19, x7, lsl 2]
	b	.L38
.L59:
	sxtw	x8, w1
	ldr	w2, [x19, x8, lsl 2]
	cmp	w1, w2
	beq	.L33
	sxtw	x9, w2
	ldr	w0, [x19, x9, lsl 2]
	cmp	w2, w0
	bne	.L62
.L34:
	mov	w2, w0
	str	w0, [x19, x8, lsl 2]
.L33:
	mov	w0, w2
	str	w2, [x19, x7, lsl 2]
	b	.L32
.L62:
	bl	_Z4findi
	str	w0, [x19, x9, lsl 2]
	b	.L34
.L61:
	bl	_Z4findi
	str	w0, [x19, x9, lsl 2]
	b	.L40
.L26:
	.cfi_restore 19
	.cfi_restore 20
	cmp	w0, 0
	bgt	.L47
.L43:
	mov	w0, 0
	b	.L46
	.cfi_endproc
.LFE2:
	.size	main, .-main
	.global	parent
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	parent, %object
	.size	parent, 4020
parent:
	.zero	4020
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
