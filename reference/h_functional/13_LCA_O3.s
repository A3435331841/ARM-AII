	.arch armv8-a
	.file	"13_LCA.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z10quick_readv
	.type	_Z10quick_readv, %function
_Z10quick_readv:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -16
	.cfi_offset 20, -8
	bl	getch
	sub	w1, w0, #48
	mov	w19, 0
	cmp	w1, 9
	bls	.L2
	mov	w20, 1
	.p2align 3,,7
.L4:
	cmp	w0, 45
	csel	w19, w19, w20, ne
	bl	getch
	sub	w1, w0, #48
	cmp	w1, 9
	bhi	.L4
.L2:
	mov	w1, 0
	.p2align 3,,7
.L5:
	add	w1, w1, w1, lsl 2
	add	w20, w0, w1, lsl 1
	bl	getch
	sub	w2, w0, #48
	sub	w1, w20, #48
	cmp	w2, 9
	bls	.L5
	cmp	w19, 0
	mov	w0, 48
	sub	w0, w0, w20
	csel	w0, w0, w1, ne
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z10quick_readv, .-_Z10quick_readv
	.align	2
	.p2align 4,,11
	.global	_Z8add_edgeii
	.type	_Z8add_edgeii, %function
_Z8add_edgeii:
.LFB1:
	.cfi_startproc
	adrp	x10, .LANCHOR0
	sbfiz	x2, x1, 2, 32
	add	x2, x2, w1, sxtw
	sxtw	x9, w0
	ldr	w6, [x10, #:lo12:.LANCHOR0]
	adrp	x3, head
	add	x3, x3, :lo12:head
	lsl	x2, x2, 4
	adrp	x7, to
	adrp	x5, next
	sxtw	x8, w6
	add	x7, x7, :lo12:to
	add	x5, x5, :lo12:next
	adrp	x4, f
	add	x4, x4, :lo12:f
	ldr	w11, [x3, x9, lsl 2]
	add	w12, w6, 1
	str	w12, [x10, #:lo12:.LANCHOR0]
	str	w1, [x7, x8, lsl 2]
	str	w6, [x3, x9, lsl 2]
	str	w11, [x5, x8, lsl 2]
	str	w0, [x4, x2]
	ret
	.cfi_endproc
.LFE1:
	.size	_Z8add_edgeii, .-_Z8add_edgeii
	.align	2
	.p2align 4,,11
	.global	_Z4initv
	.type	_Z4initv, %function
_Z4initv:
.LFB2:
	.cfi_startproc
	adrp	x0, .LANCHOR0+4
	adrp	x1, dep
	mov	w3, 1061109567
	ldr	w2, [x0, #:lo12:.LANCHOR0+4]
	str	w3, [x1, #:lo12:dep]
	cmp	w2, 0
	ble	.L15
	sbfiz	x2, x2, 2, 32
	adrp	x0, head+4
	mov	w1, 255
	add	x0, x0, :lo12:head+4
	b	memset
	.p2align 2,,3
.L15:
	ret
	.cfi_endproc
.LFE2:
	.size	_Z4initv, .-_Z4initv
	.align	2
	.p2align 4,,11
	.global	_Z4treeii
	.type	_Z4treeii, %function
_Z4treeii:
.LFB3:
	.cfi_startproc
	sxtw	x3, w0
	stp	x29, x30, [sp, -208]!
	.cfi_def_cfa_offset 208
	.cfi_offset 29, -208
	.cfi_offset 30, -200
	adrp	x15, f
	add	x0, x3, x3, lsl 2
	add	x5, x15, :lo12:f
	mov	x29, sp
	lsl	x0, x0, 4
	stp	x25, x26, [sp, 64]
	.cfi_offset 25, -144
	.cfi_offset 26, -136
	adrp	x25, dep
	add	x4, x25, :lo12:dep
	stp	x21, x22, [sp, 32]
	ldr	w0, [x5, x0]
	.cfi_offset 21, -176
	.cfi_offset 22, -168
	mov	w21, w1
	str	w1, [x4, x3, lsl 2]
	cbz	w0, .L22
	mov	w1, 80
	mov	x4, 0
	smaddl	x2, w3, w1, x5
	add	x2, x2, 4
.L21:
	sbfiz	x1, x0, 2, 32
	add	x0, x1, w0, sxtw
	lsl	x0, x0, 2
	add	x0, x0, w4, sxtw
	ldr	w0, [x5, x0, lsl 2]
	str	w0, [x2, x4, lsl 2]
	add	x4, x4, 1
	cbnz	w0, .L21
.L22:
	adrp	x22, head
	add	x0, x22, :lo12:head
	ldr	w4, [x0, x3, lsl 2]
	cmn	w4, #1
	beq	.L17
	add	w0, w21, 1
	adrp	x14, to
	mov	w26, 80
	stp	x27, x28, [sp, 80]
	.cfi_offset 28, -120
	.cfi_offset 27, -128
	adrp	x27, next
	str	w0, [sp, 104]
.L28:
	sxtw	x13, w4
	add	x0, x14, :lo12:to
	add	x5, x15, :lo12:f
	add	x2, x25, :lo12:dep
	ldr	w4, [sp, 104]
	ldr	w1, [x0, x13, lsl 2]
	sxtw	x3, w1
	add	x0, x3, x3, lsl 2
	str	w4, [x2, x3, lsl 2]
	lsl	x0, x0, 4
	ldr	w0, [x5, x0]
	cbz	w0, .L27
	smaddl	x1, w1, w26, x5
	mov	x4, 0
	add	x2, x1, 4
.L26:
	sbfiz	x1, x0, 2, 32
	add	x0, x1, w0, sxtw
	lsl	x0, x0, 2
	add	x0, x0, w4, sxtw
	ldr	w0, [x5, x0, lsl 2]
	str	w0, [x2, x4, lsl 2]
	add	x4, x4, 1
	cbnz	w0, .L26
.L27:
	add	x0, x22, :lo12:head
	add	w1, w21, 2
	str	w1, [sp, 100]
	ldr	w4, [x0, x3, lsl 2]
	cmn	w4, #1
	beq	.L25
.L34:
	sxtw	x6, w4
	add	x0, x14, :lo12:to
	add	x5, x15, :lo12:f
	add	x2, x25, :lo12:dep
	ldr	w4, [sp, 100]
	ldr	w1, [x0, x6, lsl 2]
	sxtw	x3, w1
	add	x0, x3, x3, lsl 2
	str	w4, [x2, x3, lsl 2]
	lsl	x0, x0, 4
	ldr	w0, [x5, x0]
	cbz	w0, .L33
	smaddl	x1, w1, w26, x5
	mov	x4, 0
	add	x2, x1, 4
.L32:
	sbfiz	x1, x0, 2, 32
	add	x0, x1, w0, sxtw
	lsl	x0, x0, 2
	add	x0, x0, w4, sxtw
	ldr	w0, [x5, x0, lsl 2]
	str	w0, [x2, x4, lsl 2]
	add	x4, x4, 1
	cbnz	w0, .L32
.L33:
	add	x0, x22, :lo12:head
	add	w1, w21, 3
	str	w1, [sp, 108]
	ldr	w4, [x0, x3, lsl 2]
	cmn	w4, #1
	beq	.L31
	stp	x19, x20, [sp, 16]
	.cfi_offset 20, -184
	.cfi_offset 19, -192
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -152
	.cfi_offset 23, -160
.L40:
	sxtw	x24, w4
	add	x0, x14, :lo12:to
	add	x5, x15, :lo12:f
	add	x2, x25, :lo12:dep
	ldr	w4, [sp, 108]
	ldr	w1, [x0, x24, lsl 2]
	sxtw	x3, w1
	add	x0, x3, x3, lsl 2
	str	w4, [x2, x3, lsl 2]
	lsl	x0, x0, 4
	ldr	w0, [x5, x0]
	cbz	w0, .L39
	smaddl	x1, w1, w26, x5
	mov	x4, 0
	add	x2, x1, 4
.L38:
	sbfiz	x1, x0, 2, 32
	add	x0, x1, w0, sxtw
	lsl	x0, x0, 2
	add	x0, x0, w4, sxtw
	ldr	w0, [x5, x0, lsl 2]
	str	w0, [x2, x4, lsl 2]
	add	x4, x4, 1
	cbnz	w0, .L38
.L39:
	add	x0, x22, :lo12:head
	add	w2, w21, 4
	ldr	w23, [x0, x3, lsl 2]
	cmn	w23, #1
	beq	.L37
	mov	x0, x24
	mov	w24, w2
	mov	x2, x0
.L46:
	add	x0, x14, :lo12:to
	sxtw	x23, w23
	add	x7, x15, :lo12:f
	add	x3, x25, :lo12:dep
	ldr	w1, [x0, x23, lsl 2]
	sxtw	x4, w1
	add	x0, x4, x4, lsl 2
	str	w24, [x3, x4, lsl 2]
	lsl	x0, x0, 4
	ldr	w0, [x7, x0]
	cbz	w0, .L45
	smaddl	x1, w1, w26, x7
	mov	x5, 0
	add	x3, x1, 4
.L44:
	sbfiz	x1, x0, 2, 32
	add	x0, x1, w0, sxtw
	lsl	x0, x0, 2
	add	x0, x0, w5, sxtw
	ldr	w0, [x7, x0, lsl 2]
	str	w0, [x3, x5, lsl 2]
	add	x5, x5, 1
	cbnz	w0, .L44
.L45:
	add	x0, x22, :lo12:head
	add	w28, w21, 5
	add	x20, x14, :lo12:to
	ldr	w19, [x0, x4, lsl 2]
	cmn	w19, #1
	beq	.L43
	mov	x3, x23
	mov	x23, x13
.L52:
	sxtw	x19, w19
	add	x7, x15, :lo12:f
	add	x4, x25, :lo12:dep
	ldr	w1, [x20, x19, lsl 2]
	sxtw	x8, w1
	add	x0, x8, x8, lsl 2
	str	w28, [x4, x8, lsl 2]
	lsl	x0, x0, 4
	ldr	w0, [x7, x0]
	cbz	w0, .L51
	smaddl	x1, w1, w26, x7
	mov	x4, 0
	add	x5, x1, 4
	.p2align 3,,7
.L50:
	sbfiz	x1, x0, 2, 32
	add	x0, x1, w0, sxtw
	lsl	x0, x0, 2
	add	x0, x0, w4, sxtw
	ldr	w0, [x7, x0, lsl 2]
	str	w0, [x5, x4, lsl 2]
	add	x4, x4, 1
	cbnz	w0, .L50
.L51:
	add	x0, x22, :lo12:head
	add	w7, w21, 6
	add	x4, x15, :lo12:f
	ldr	w5, [x0, x8, lsl 2]
	cmn	w5, #1
	beq	.L49
	mov	x8, x19
	mov	x19, x4
	mov	w4, w28
	mov	w28, w24
	mov	w24, w7
	mov	x7, x23
	mov	w23, w21
	mov	x21, x20
.L58:
	sxtw	x20, w5
	add	x5, x25, :lo12:dep
	ldr	w1, [x21, x20, lsl 2]
	sxtw	x10, w1
	add	x0, x10, x10, lsl 2
	str	w24, [x5, x10, lsl 2]
	lsl	x0, x0, 4
	ldr	w0, [x19, x0]
	cbz	w0, .L57
	smaddl	x1, w1, w26, x19
	mov	x9, 0
	add	x5, x1, 4
	.p2align 3,,7
.L56:
	sbfiz	x1, x0, 2, 32
	add	x0, x1, w0, sxtw
	lsl	x0, x0, 2
	add	x0, x0, w9, sxtw
	ldr	w0, [x19, x0, lsl 2]
	str	w0, [x5, x9, lsl 2]
	add	x9, x9, 1
	cbnz	w0, .L56
.L57:
	add	x0, x22, :lo12:head
	add	w9, w23, 7
	ldr	w5, [x0, x10, lsl 2]
	cmn	w5, #1
	beq	.L55
	mov	w0, w24
	mov	x10, x20
	mov	w24, w9
	mov	w9, w0
.L64:
	sxtw	x20, w5
	add	x1, x25, :lo12:dep
	ldr	w11, [x21, x20, lsl 2]
	sxtw	x16, w11
	add	x0, x16, x16, lsl 2
	str	w24, [x1, x16, lsl 2]
	lsl	x0, x0, 4
	ldr	w0, [x19, x0]
	cbz	w0, .L63
	smaddl	x11, w11, w26, x19
	mov	x5, 0
	add	x11, x11, 4
	.p2align 3,,7
.L62:
	sbfiz	x1, x0, 2, 32
	add	x0, x1, w0, sxtw
	lsl	x0, x0, 2
	add	x0, x0, w5, sxtw
	ldr	w0, [x19, x0, lsl 2]
	str	w0, [x11, x5, lsl 2]
	add	x5, x5, 1
	cbnz	w0, .L62
.L63:
	add	x0, x22, :lo12:head
	add	w13, w23, 8
	add	x12, x25, :lo12:dep
	add	x11, x27, :lo12:next
	ldr	w5, [x0, x16, lsl 2]
	cmn	w5, #1
	beq	.L61
	mov	x18, x20
	mov	x20, x19
.L70:
	sxtw	x19, w5
	ldr	w1, [x21, x19, lsl 2]
	sxtw	x5, w1
	add	x0, x5, x5, lsl 2
	str	w13, [x12, x5, lsl 2]
	lsl	x0, x0, 4
	ldr	w0, [x20, x0]
	cbz	w0, .L69
	smaddl	x16, w1, w26, x20
	mov	x1, 0
	add	x16, x16, 4
	.p2align 3,,7
.L68:
	sbfiz	x17, x0, 2, 32
	add	x0, x17, w0, sxtw
	lsl	x0, x0, 2
	add	x0, x0, w1, sxtw
	ldr	w0, [x20, x0, lsl 2]
	str	w0, [x16, x1, lsl 2]
	add	x1, x1, 1
	cbnz	w0, .L68
.L69:
	add	x0, x22, :lo12:head
	add	w1, w23, 9
	ldr	w5, [x0, x5, lsl 2]
	cmn	w5, #1
	beq	.L67
	mov	x0, x19
	mov	w19, w5
	mov	x5, x0
.L71:
	sxtw	x19, w19
	stp	w1, w4, [sp, 112]
	stp	w9, w13, [sp, 120]
	stp	x12, x18, [sp, 128]
	ldr	w0, [x21, x19, lsl 2]
	stp	x5, x7, [sp, 144]
	stp	x6, x2, [sp, 160]
	stp	x3, x8, [sp, 176]
	stp	x10, x11, [sp, 192]
	bl	_Z4treeii
	adrp	x15, f
	ldp	x10, x11, [sp, 192]
	adrp	x14, to
	ldp	w1, w4, [sp, 112]
	ldp	w9, w13, [sp, 120]
	ldr	w19, [x11, x19, lsl 2]
	ldp	x12, x18, [sp, 128]
	ldp	x5, x7, [sp, 144]
	ldp	x6, x2, [sp, 160]
	ldp	x3, x8, [sp, 176]
	cmn	w19, #1
	bne	.L71
	mov	x19, x5
.L67:
	ldr	w5, [x11, x19, lsl 2]
	cmn	w5, #1
	bne	.L70
	mov	x19, x20
	mov	x20, x18
.L61:
	add	x0, x27, :lo12:next
	ldr	w5, [x0, x20, lsl 2]
	cmn	w5, #1
	bne	.L64
	mov	w24, w9
	mov	x20, x10
.L55:
	add	x0, x27, :lo12:next
	ldr	w5, [x0, x20, lsl 2]
	cmn	w5, #1
	bne	.L58
	mov	w24, w28
	mov	x20, x21
	mov	w28, w4
	mov	w21, w23
	mov	x19, x8
	mov	x23, x7
.L49:
	add	x0, x27, :lo12:next
	ldr	w19, [x0, x19, lsl 2]
	cmn	w19, #1
	bne	.L52
	mov	x13, x23
	mov	x23, x3
.L43:
	add	x0, x27, :lo12:next
	ldr	w23, [x0, x23, lsl 2]
	cmn	w23, #1
	bne	.L46
	mov	x24, x2
.L37:
	add	x0, x27, :lo12:next
	ldr	w4, [x0, x24, lsl 2]
	cmn	w4, #1
	bne	.L40
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
.L31:
	add	x0, x27, :lo12:next
	ldr	w4, [x0, x6, lsl 2]
	cmn	w4, #1
	bne	.L34
.L25:
	add	x0, x27, :lo12:next
	ldr	w4, [x0, x13, lsl 2]
	cmn	w4, #1
	bne	.L28
	ldp	x27, x28, [sp, 80]
	.cfi_restore 28
	.cfi_restore 27
.L17:
	ldp	x21, x22, [sp, 32]
	ldp	x25, x26, [sp, 64]
	ldp	x29, x30, [sp], 208
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 25
	.cfi_restore 26
	.cfi_restore 21
	.cfi_restore 22
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	_Z4treeii, .-_Z4treeii
	.align	2
	.p2align 4,,11
	.global	_Z3LCAii
	.type	_Z3LCAii, %function
_Z3LCAii:
.LFB4:
	.cfi_startproc
	sxtw	x5, w0
	sxtw	x3, w1
	adrp	x9, dep
	add	x0, x9, :lo12:dep
	ldr	w7, [x0, w5, sxtw 2]
	ldr	w0, [x0, x3, lsl 2]
	cmp	w7, w0
	blt	.L109
	ble	.L119
	mov	w2, w1
	sxtw	x3, w5
	mov	x1, x3
	mov	w7, w0
	sxtw	x5, w2
.L109:
	adrp	x8, f
	add	x9, x9, :lo12:dep
	add	x6, x8, :lo12:f
	mov	w2, 19
	b	.L113
	.p2align 2,,3
.L111:
	ldr	w4, [x9, w0, sxtw 2]
	cmp	w4, w7
	blt	.L126
	mov	w1, w0
	sub	w2, w2, #1
	cmp	w4, w7
	ble	.L110
.L127:
	sxtw	x3, w1
.L113:
	add	x0, x3, x3, lsl 2
	lsl	x0, x0, 2
	add	x0, x0, w2, sxtw
	ldr	w0, [x6, x0, lsl 2]
	cbnz	w0, .L111
.L126:
	ldr	w4, [x9, x3, lsl 2]
	sub	w2, w2, #1
	cmp	w4, w7
	bgt	.L127
.L110:
	mov	w0, w1
	cmp	w1, w5
	beq	.L108
	adrp	x8, f
	sxtw	x3, w1
	add	x7, x8, :lo12:f
	mov	w4, 19
	.p2align 3,,7
.L118:
	add	x2, x3, x3, lsl 2
	add	x0, x5, x5, lsl 2
	sxtw	x6, w4
	add	x2, x6, x2, lsl 2
	add	x0, x6, x0, lsl 2
	ldr	w2, [x7, x2, lsl 2]
	ldr	w0, [x7, x0, lsl 2]
	cmp	w2, w0
	beq	.L128
	sub	w4, w4, #1
	mov	w1, w2
	cmn	w4, #1
	beq	.L117
	sxtw	x3, w2
	sxtw	x5, w0
	b	.L118
	.p2align 2,,3
.L128:
	sub	w4, w4, #1
	cmn	w4, #1
	bne	.L118
	mov	w2, w1
.L117:
	sbfiz	x0, x2, 2, 32
	add	x6, x8, :lo12:f
	add	x2, x0, w2, sxtw
	lsl	x2, x2, 4
	ldr	w0, [x6, x2]
.L108:
	ret
.L119:
	mov	w0, w1
	mov	w1, w5
	sxtw	x5, w0
	b	.L110
	.cfi_endproc
.LFE4:
	.size	_Z3LCAii, .-_Z3LCAii
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB5:
	.cfi_startproc
	stp	x29, x30, [sp, -112]!
	.cfi_def_cfa_offset 112
	.cfi_offset 29, -112
	.cfi_offset 30, -104
	adrp	x0, .LANCHOR0
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -96
	.cfi_offset 20, -88
	add	x19, x0, :lo12:.LANCHOR0
	stp	x21, x22, [sp, 32]
	stp	x23, x24, [sp, 48]
	stp	x25, x26, [sp, 64]
	stp	x27, x28, [sp, 80]
	.cfi_offset 21, -80
	.cfi_offset 22, -72
	.cfi_offset 23, -64
	.cfi_offset 24, -56
	.cfi_offset 25, -48
	.cfi_offset 26, -40
	.cfi_offset 27, -32
	.cfi_offset 28, -24
	bl	_Z10quick_readv
	str	w0, [x19, 4]
	bl	_Z10quick_readv
	adrp	x2, dep
	ldr	w20, [x19, 4]
	mov	w1, 1061109567
	str	w0, [x19, 8]
	str	w1, [x2, #:lo12:dep]
	cmp	w20, 0
	ble	.L130
	sbfiz	x2, x20, 2, 32
	adrp	x0, head+4
	mov	w1, 255
	add	x0, x0, :lo12:head+4
	bl	memset
	adrp	x28, head
	adrp	x24, f
	cmp	w20, 1
	beq	.L131
.L130:
	adrp	x20, to
	add	x0, x20, :lo12:to
	mov	w22, 1
	mov	w21, w22
	str	x0, [sp, 104]
	adrp	x0, .LANCHOR0
	add	x23, x0, :lo12:.LANCHOR0
	adrp	x26, next
	adrp	x28, head
	adrp	x24, f
	mov	w27, 48
	.p2align 3,,7
.L143:
	bl	getch
	sub	w1, w0, #48
	mov	w20, 0
	cmp	w1, 9
	bls	.L132
	.p2align 3,,7
.L134:
	cmp	w0, 45
	csel	w20, w20, w21, ne
	bl	getch
	sub	w1, w0, #48
	cmp	w1, 9
	bhi	.L134
.L132:
	mov	w19, 0
	.p2align 3,,7
.L135:
	add	w1, w19, w19, lsl 2
	add	w25, w0, w1, lsl 1
	bl	getch
	sub	w2, w0, #48
	sub	w19, w25, #48
	cmp	w2, 9
	bls	.L135
	cmp	w20, 0
	sub	w1, w27, w25
	csel	w19, w1, w19, ne
	mov	w20, 0
	bl	getch
	sub	w1, w0, #48
	cmp	w1, 9
	bls	.L137
	.p2align 3,,7
.L139:
	cmp	w0, 45
	csel	w20, w20, w21, ne
	bl	getch
	sub	w1, w0, #48
	cmp	w1, 9
	bhi	.L139
.L137:
	mov	w1, 0
	.p2align 3,,7
.L140:
	add	w1, w1, w1, lsl 2
	add	w25, w0, w1, lsl 1
	bl	getch
	sub	w3, w0, #48
	sub	w1, w25, #48
	cmp	w3, 9
	bls	.L140
	cbz	w20, .L141
	sub	w2, w27, w25
	sxtw	x7, w19
	ldp	w4, w8, [x23]
	sbfiz	x0, x2, 2, 32
	add	x0, x0, w2, sxtw
	add	x1, x28, :lo12:head
	ldr	x11, [sp, 104]
	sxtw	x6, w4
	add	x5, x24, :lo12:f
	add	x3, x26, :lo12:next
	lsl	x0, x0, 4
	ldr	w9, [x1, x7, lsl 2]
	add	w10, w4, 1
	add	w22, w22, 1
	str	w4, [x1, x7, lsl 2]
	str	w2, [x11, x6, lsl 2]
	str	w19, [x5, x0]
	str	w9, [x3, x6, lsl 2]
	str	w10, [x23]
	cmp	w22, w8
	bne	.L143
.L131:
	add	x24, x24, :lo12:f
	adrp	x0, dep
	add	x1, x0, :lo12:dep
	mov	w2, 1
	ldr	w0, [x24, 80]
	str	w2, [x1, 4]
	cbz	w0, .L144
	adrp	x3, f+84
	add	x3, x3, :lo12:f+84
	mov	x1, 0
	.p2align 3,,7
.L145:
	sbfiz	x2, x0, 2, 32
	add	x0, x2, w0, sxtw
	lsl	x0, x0, 2
	add	x0, x0, w1, sxtw
	ldr	w0, [x24, x0, lsl 2]
	str	w0, [x3, x1, lsl 2]
	add	x1, x1, 1
	cbnz	w0, .L145
.L144:
	add	x28, x28, :lo12:head
	ldr	w0, [x28, 4]
	cmn	w0, #1
	beq	.L146
	adrp	x20, to
	adrp	x26, next
	add	x20, x20, :lo12:to
	add	x26, x26, :lo12:next
.L147:
	sxtw	x19, w0
	mov	w1, 2
	ldr	w0, [x20, x19, lsl 2]
	bl	_Z4treeii
	ldr	w0, [x26, x19, lsl 2]
	cmn	w0, #1
	bne	.L147
.L146:
	adrp	x0, .LANCHOR0
	add	x20, x0, :lo12:.LANCHOR0
	ldr	w0, [x20, 8]
	cbz	w0, .L148
	mov	w19, 1
	mov	w21, 48
	.p2align 3,,7
.L160:
	bl	getch
	sub	w1, w0, #48
	mov	w24, 0
	cmp	w1, 9
	bls	.L149
	.p2align 3,,7
.L151:
	cmp	w0, 45
	csel	w24, w24, w19, ne
	bl	getch
	sub	w1, w0, #48
	cmp	w1, 9
	bhi	.L151
.L149:
	mov	w22, 0
	.p2align 3,,7
.L152:
	add	w23, w22, w22, lsl 2
	add	w23, w0, w23, lsl 1
	bl	getch
	sub	w1, w0, #48
	sub	w22, w23, #48
	cmp	w1, 9
	bls	.L152
	cmp	w24, 0
	sub	w23, w21, w23
	csel	w22, w23, w22, ne
	mov	w23, 0
	bl	getch
	sub	w1, w0, #48
	cmp	w1, 9
	bls	.L154
	.p2align 3,,7
.L156:
	cmp	w0, 45
	csel	w23, w23, w19, ne
	bl	getch
	sub	w1, w0, #48
	cmp	w1, 9
	bhi	.L156
.L154:
	mov	w1, 0
	.p2align 3,,7
.L157:
	add	w1, w1, w1, lsl 2
	add	w24, w0, w1, lsl 1
	bl	getch
	sub	w2, w0, #48
	sub	w1, w24, #48
	cmp	w2, 9
	bls	.L157
	cbz	w23, .L158
	sub	w1, w21, w24
.L158:
	mov	w0, w22
	bl	_Z3LCAii
	bl	putint
	mov	w0, 10
	bl	putch
	ldr	w0, [x20, 8]
	sub	w0, w0, #1
	str	w0, [x20, 8]
	cbnz	w0, .L160
.L148:
	mov	w0, 0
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
.L141:
	.cfi_restore_state
	sbfiz	x0, x1, 2, 32
	add	x5, x24, :lo12:f
	add	x0, x0, w1, sxtw
	sxtw	x7, w19
	ldp	w4, w8, [x23]
	lsl	x0, x0, 4
	add	x2, x28, :lo12:head
	add	x3, x26, :lo12:next
	add	w10, w4, 1
	add	w22, w22, 1
	str	w19, [x5, x0]
	sxtw	x6, w4
	ldr	x0, [sp, 104]
	str	w10, [x23]
	ldr	w9, [x2, x7, lsl 2]
	str	w9, [x3, x6, lsl 2]
	str	w4, [x2, x7, lsl 2]
	str	w1, [x0, x6, lsl 2]
	cmp	w8, w22
	bne	.L143
	b	.L131
	.cfi_endproc
.LFE5:
	.size	main, .-main
	.global	cnt
	.global	head
	.global	next
	.global	to
	.global	dep
	.global	f
	.global	m
	.global	n
	.bss
	.align	4
	.set	.LANCHOR0,. + 0
	.type	cnt, %object
	.size	cnt, 4
cnt:
	.zero	4
	.type	n, %object
	.size	n, 4
n:
	.zero	4
	.type	m, %object
	.size	m, 4
m:
	.zero	4
	.zero	4
	.type	head, %object
	.size	head, 40020
head:
	.zero	40020
	.zero	12
	.type	next, %object
	.size	next, 40020
next:
	.zero	40020
	.zero	12
	.type	to, %object
	.size	to, 40020
to:
	.zero	40020
	.zero	12
	.type	dep, %object
	.size	dep, 40020
dep:
	.zero	40020
	.zero	12
	.type	f, %object
	.size	f, 800400
f:
	.zero	800400
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
