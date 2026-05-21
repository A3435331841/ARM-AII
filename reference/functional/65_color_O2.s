	.arch armv8-a
	.file	"65_color.cpp"
	.text
	.align	2
	.p2align 4,,11
	.type	_Z3dfsiiiiii.part.0, %function
_Z3dfsiiiiii.part.0:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -128]!
	.cfi_def_cfa_offset 128
	.cfi_offset 29, -128
	.cfi_offset 30, -120
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -112
	.cfi_offset 20, -104
	mov	w20, w4
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -96
	.cfi_offset 22, -88
	mov	w21, w3
	stp	x23, x24, [sp, 48]
	.cfi_offset 23, -80
	.cfi_offset 24, -72
	mov	w23, w5
	mov	w24, w2
	stp	x25, x26, [sp, 64]
	.cfi_offset 25, -64
	.cfi_offset 26, -56
	mov	w25, w0
	mov	w26, w1
	stp	x27, x28, [sp, 80]
	.cfi_offset 27, -48
	.cfi_offset 28, -40
	cbz	w0, .L17
	sub	w0, w0, #1
	mov	x6, 55744
	movk	x6, 0x2c, lsl 16
	sxtw	x22, w2
	sxtw	x11, w0
	add	x5, x22, w2, sxtw 3
	sxtw	x27, w4
	sbfiz	x8, x4, 3, 32
	lsl	x9, x5, 6
	sub	x8, x8, x27
	mul	x11, x11, x6
	sub	x9, x9, x5
	sxtw	x7, w3
	sbfiz	x5, x3, 6, 32
	sub	x5, x5, x7
	sxtw	x6, w1
	add	x8, x11, x8, lsl 2
	mov	x10, 32224
	add	x8, x8, x9, lsl 4
	movk	x10, 0x2, lsl 16
	add	x5, x8, x5, lsl 3
	adrp	x28, dp
	add	x9, x28, :lo12:dp
	cmp	w23, 2
	cset	w8, eq
	madd	x5, x6, x10, x5
	sub	w8, w25, w8
	add	x5, x9, x5
	ldr	w5, [x5, 4]
	cmn	w5, #1
	beq	.L3
	mul	w8, w8, w5
.L4:
	mov	w19, 12185
	mov	w0, 51719
	movk	w19, 0x44b8, lsl 16
	movk	w0, 0x3b9a, lsl 16
	smull	x19, w8, w19
	asr	x19, x19, 60
	sub	w19, w19, w8, asr 31
	msub	w19, w19, w0, w8
.L2:
	cbz	w26, .L5
	add	w0, w25, 1
	mov	x4, 55744
	movk	x4, 0x2c, lsl 16
	add	x1, x22, x22, lsl 3
	sxtw	x8, w0
	lsl	x3, x27, 3
	lsl	x5, x1, 6
	sub	x3, x3, x27
	sub	x5, x5, x1
	lsl	x2, x7, 6
	mul	x8, x8, x4
	sub	x2, x2, x7
	sub	w1, w26, #1
	mov	x10, 32224
	movk	x10, 0x2, lsl 16
	add	x4, x28, :lo12:dp
	add	x3, x8, x3, lsl 2
	sxtw	x9, w1
	add	x3, x3, x5, lsl 4
	cmp	w23, 3
	add	x2, x3, x2, lsl 3
	cset	w8, eq
	sub	w8, w26, w8
	madd	x3, x9, x10, x2
	add	x2, x4, x3
	ldr	w2, [x2, 8]
	cmn	w2, #1
	beq	.L6
	mul	w8, w8, w2
.L7:
	add	w0, w19, w8
	mov	w19, 12185
	movk	w19, 0x44b8, lsl 16
	mov	w1, 51719
	movk	w1, 0x3b9a, lsl 16
	smull	x19, w0, w19
	asr	x19, x19, 60
	sub	w19, w19, w0, asr 31
	msub	w19, w19, w1, w0
.L5:
	sxtw	x8, w25
	cbz	w24, .L8
	sub	w2, w24, #1
	mov	x9, 55744
	movk	x9, 0x2c, lsl 16
	lsl	x3, x27, 3
	sbfiz	x5, x2, 3, 32
	sub	x3, x3, x27
	add	x5, x5, w2, sxtw
	mul	x9, x8, x9
	lsl	x0, x7, 6
	add	w1, w26, 1
	lsl	x4, x5, 6
	sub	x0, x0, x7
	sub	x4, x4, x5
	add	x3, x9, x3, lsl 2
	sxtw	x5, w1
	mov	x10, 32224
	add	x4, x3, x4, lsl 4
	movk	x10, 0x2, lsl 16
	add	x0, x4, x0, lsl 3
	add	x3, x28, :lo12:dp
	cmp	w23, 4
	cset	w9, eq
	madd	x4, x5, x10, x0
	sub	w9, w24, w9
	add	x0, x3, x4
	ldr	w0, [x0, 12]
	cmn	w0, #1
	beq	.L9
	mul	w9, w9, w0
.L10:
	add	w0, w19, w9
	mov	w19, 12185
	movk	w19, 0x44b8, lsl 16
	mov	w1, 51719
	movk	w1, 0x3b9a, lsl 16
	smull	x19, w0, w19
	asr	x19, x19, 60
	sub	w19, w19, w0, asr 31
	msub	w19, w19, w1, w0
.L8:
	cbz	w21, .L11
	add	w2, w24, 1
	mov	x9, 55744
	movk	x9, 0x2c, lsl 16
	sub	w3, w21, #1
	sbfiz	x1, x2, 3, 32
	lsl	x0, x27, 3
	add	x1, x1, w2, sxtw
	mul	x9, x8, x9
	sub	x0, x0, x27
	sbfiz	x4, x3, 6, 32
	lsl	x5, x1, 6
	sub	x4, x4, w3, sxtw
	sub	x5, x5, x1
	add	x0, x9, x0, lsl 2
	mov	x10, 32224
	cmp	w23, 5
	add	x5, x0, x5, lsl 4
	movk	x10, 0x2, lsl 16
	add	x4, x5, x4, lsl 3
	cset	w0, eq
	add	x1, x28, :lo12:dp
	sub	w9, w21, w0
	madd	x4, x6, x10, x4
	add	x0, x1, x4
	ldr	w0, [x0, 16]
	cmn	w0, #1
	beq	.L12
	mul	w9, w9, w0
.L13:
	add	w0, w19, w9
	mov	w19, 12185
	movk	w19, 0x44b8, lsl 16
	mov	w1, 51719
	movk	w1, 0x3b9a, lsl 16
	smull	x19, w0, w19
	asr	x19, x19, 60
	sub	w19, w19, w0, asr 31
	msub	w19, w19, w1, w0
.L11:
	cbnz	w20, .L46
.L14:
	mov	x2, 13936
	lsl	x1, x7, 6
	movk	x2, 0xb, lsl 16
	add	x0, x22, x22, lsl 3
	sub	x1, x1, x7
	mov	x3, 40824
	mul	x8, x8, x2
	lsl	x2, x0, 6
	sub	x2, x2, x0
	add	x28, x28, :lo12:dp
	mov	w0, w19
	add	x1, x8, x1, lsl 1
	add	x1, x1, x27, lsl 3
	sub	x1, x1, x27
	add	x1, x1, x2, lsl 2
	ldp	x21, x22, [sp, 32]
	madd	x6, x6, x3, x1
	ldp	x25, x26, [sp, 64]
	add	x23, x6, w23, sxtw
	str	w19, [x28, x23, lsl 2]
	ldp	x19, x20, [sp, 16]
	ldp	x23, x24, [sp, 48]
	ldp	x27, x28, [sp, 80]
	ldp	x29, x30, [sp], 128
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
.L17:
	.cfi_restore_state
	sxtw	x27, w4
	sxtw	x7, w3
	sxtw	x22, w2
	sxtw	x6, w1
	mov	w19, 0
	adrp	x28, dp
	b	.L2
	.p2align 2,,3
.L12:
	add	w0, w25, w26
	add	w0, w0, w2
	add	w0, w0, w3
	cmn	w0, w20
	beq	.L13
	mov	w4, w20
	mov	w1, w26
	mov	w0, w25
	mov	w5, 4
	str	w9, [sp, 96]
	stp	x8, x6, [sp, 104]
	str	x7, [sp, 120]
	bl	_Z3dfsiiiiii.part.0
	ldr	w9, [sp, 96]
	ldp	x8, x6, [sp, 104]
	ldr	x7, [sp, 120]
	mul	w9, w9, w0
	b	.L13
	.p2align 2,,3
.L3:
	add	w5, w0, w1
	add	w5, w5, w2
	add	w5, w5, w3
	cmn	w5, w4
	beq	.L4
	mov	w5, 1
	str	w8, [sp, 96]
	stp	x6, x7, [sp, 104]
	bl	_Z3dfsiiiiii.part.0
	ldr	w8, [sp, 96]
	ldp	x6, x7, [sp, 104]
	mul	w8, w8, w0
	b	.L4
	.p2align 2,,3
.L9:
	add	w0, w25, w1
	add	w0, w0, w2
	add	w0, w0, w21
	cmn	w0, w20
	beq	.L10
	mov	w4, w20
	mov	w3, w21
	mov	w0, w25
	mov	w5, 3
	str	w9, [sp, 96]
	stp	x8, x6, [sp, 104]
	str	x7, [sp, 120]
	bl	_Z3dfsiiiiii.part.0
	ldr	w9, [sp, 96]
	ldp	x8, x6, [sp, 104]
	ldr	x7, [sp, 120]
	mul	w9, w9, w0
	b	.L10
	.p2align 2,,3
.L6:
	add	w2, w0, w1
	add	w2, w2, w24
	add	w2, w2, w21
	cmn	w2, w20
	beq	.L7
	mov	w4, w20
	mov	w3, w21
	mov	w2, w24
	mov	w5, 2
	str	w8, [sp, 96]
	stp	x6, x7, [sp, 104]
	bl	_Z3dfsiiiiii.part.0
	ldr	w8, [sp, 96]
	ldp	x6, x7, [sp, 104]
	mul	w8, w8, w0
	b	.L7
	.p2align 2,,3
.L46:
	mov	x5, 55744
	sub	w4, w20, #1
	movk	x5, 0x2c, lsl 16
	add	x1, x22, x22, lsl 3
	add	w3, w21, 1
	sbfiz	x2, x4, 3, 32
	mul	x5, x8, x5
	lsl	x0, x1, 6
	sub	x2, x2, w4, sxtw
	sub	x0, x0, x1
	sbfiz	x1, x3, 6, 32
	add	x2, x5, x2, lsl 2
	sub	x1, x1, w3, sxtw
	add	x0, x2, x0, lsl 4
	mov	x2, 32224
	add	x1, x0, x1, lsl 3
	movk	x2, 0x2, lsl 16
	add	x0, x28, :lo12:dp
	madd	x1, x6, x2, x1
	add	x0, x0, x1
	ldr	w0, [x0, 20]
	cmn	w0, #1
	bne	.L47
	add	w0, w25, w26
	add	w0, w0, w24
	add	w0, w0, w3
	cmn	w0, w4
	beq	.L16
	mov	w2, w24
	mov	w1, w26
	mov	w0, w25
	mov	w5, 5
	stp	x8, x6, [sp, 96]
	str	x7, [sp, 112]
	bl	_Z3dfsiiiiii.part.0
	ldp	x8, x6, [sp, 96]
	mul	w20, w20, w0
	ldr	x7, [sp, 112]
.L16:
	add	w20, w19, w20
	mov	w19, 12185
	mov	w0, 51719
	movk	w19, 0x44b8, lsl 16
	movk	w0, 0x3b9a, lsl 16
	smull	x19, w20, w19
	asr	x19, x19, 60
	sub	w19, w19, w20, asr 31
	msub	w19, w19, w0, w20
	b	.L14
	.p2align 2,,3
.L47:
	mul	w20, w20, w0
	b	.L16
	.cfi_endproc
.LFE3:
	.size	_Z3dfsiiiiii.part.0, .-_Z3dfsiiiiii.part.0
	.align	2
	.p2align 4,,11
	.global	_Z5equalii
	.type	_Z5equalii, %function
_Z5equalii:
.LFB0:
	.cfi_startproc
	cmp	w0, w1
	cset	w0, eq
	ret
	.cfi_endproc
.LFE0:
	.size	_Z5equalii, .-_Z5equalii
	.align	2
	.p2align 4,,11
	.global	_Z3dfsiiiiii
	.type	_Z3dfsiiiiii, %function
_Z3dfsiiiiii:
.LFB1:
	.cfi_startproc
	sxtw	x8, w0
	mov	x13, 13936
	movk	x13, 0xb, lsl 16
	sbfiz	x12, x2, 3, 32
	add	x12, x12, w2, sxtw
	sbfiz	x6, x3, 6, 32
	mul	x14, x8, x13
	sub	x6, x6, w3, sxtw
	mov	x7, x8
	sbfiz	x13, x4, 3, 32
	lsl	x8, x12, 6
	sub	x13, x13, w4, sxtw
	add	x6, x14, x6, lsl 1
	sub	x8, x8, x12
	add	x6, x6, x13
	sxtw	x13, w1
	add	x6, x6, x8, lsl 2
	mov	x14, 40824
	adrp	x8, dp
	add	x8, x8, :lo12:dp
	madd	x6, x13, x14, x6
	add	x6, x6, w5, sxtw
	ldr	w6, [x8, x6, lsl 2]
	cmn	w6, #1
	bne	.L49
	add	w7, w7, w1
	add	w7, w7, w2
	add	w7, w7, w3
	cmn	w7, w4
	beq	.L51
	b	_Z3dfsiiiiii.part.0
	.p2align 2,,3
.L51:
	mov	w6, 1
.L49:
	mov	w0, w6
	ret
	.cfi_endproc
.LFE1:
	.size	_Z3dfsiiiiii, .-_Z3dfsiiiiii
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
	stp	x19, x20, [sp, 16]
	stp	x21, x22, [sp, 32]
	str	x23, [sp, 48]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	.cfi_offset 23, -16
	bl	getint
	adrp	x7, dp
	mov	x11, 32224
	mov	x10, 55744
	mov	x9, 20352
	mov	w20, w0
	add	x7, x7, :lo12:dp
	mov	x5, 0
	mov	w1, -1
	mov	x12, 9072
	movk	x11, 0x2, lsl 16
	movk	x10, 0x2c, lsl 16
	movk	x9, 0x327, lsl 16
.L53:
	add	x13, x5, 2936832
	mov	x8, x7
	add	x13, x13, 2496
.L62:
	mov	x6, 0
.L59:
	add	x4, x6, x8
	mov	w3, 18
.L57:
	mov	x0, x4
	mov	w2, 18
	.p2align 3,,7
.L54:
	stp	w1, w1, [x0]
	subs	w2, w2, #1
	stp	w1, w1, [x0, 8]
	stp	w1, w1, [x0, 16]
	add	x0, x0, 28
	str	w1, [x0, -4]
	bne	.L54
	add	x4, x4, 504
	subs	w3, w3, #1
	bne	.L57
	add	x6, x6, x12
	cmp	x6, x11
	bne	.L59
	add	x5, x5, x6
	add	x8, x8, x6
	cmp	x5, x13
	bne	.L62
	add	x7, x7, x10
	cmp	x5, x9
	bne	.L53
	adrp	x19, .LANCHOR0
	add	x23, x19, :lo12:.LANCHOR0
	add	x22, x23, 800
	mov	x21, 0
	cmp	w20, 0
	ble	.L61
.L60:
	bl	getint
	str	w0, [x23, x21, lsl 2]
	sxtw	x0, w0
	add	x21, x21, 1
	ldr	w1, [x22, x0, lsl 2]
	add	w1, w1, 1
	str	w1, [x22, x0, lsl 2]
	cmp	w20, w21
	bgt	.L60
.L61:
	add	x4, x19, :lo12:.LANCHOR0
	mov	w5, 0
	add	x6, x4, 812
	add	x4, x4, 800
	ldp	w0, w1, [x6, -8]
	ldp	w2, w3, [x6]
	ldr	w4, [x4, 20]
	bl	_Z3dfsiiiiii
	mov	w19, w0
	bl	putint
	mov	w0, w19
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldr	x23, [sp, 48]
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 23
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	main, .-main
	.global	cns
	.global	list
	.global	dp
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	list, %object
	.size	list, 800
list:
	.zero	800
	.type	cns, %object
	.size	cns, 80
cns:
	.zero	80
	.type	dp, %object
	.size	dp, 52907904
dp:
	.zero	52907904
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
