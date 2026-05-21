	.arch armv8-a
	.file	"94_nested_loops.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z5loop1ii
	.type	_Z5loop1ii, %function
_Z5loop1ii:
.LFB0:
	.cfi_startproc
	cmp	w0, w1
	csel	w18, w0, w1, le
	cmp	w18, 0
	ble	.L19
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	adrp	x16, arr1
	mov	w8, w0
	mov	x29, sp
	add	w7, w1, 1
	add	x16, x16, :lo12:arr1
	mov	x15, 0
	mov	w12, 0
	mov	x17, 5760
	str	x19, [sp, 16]
	.cfi_offset 19, -16
.L2:
	add	w14, w12, 5
	add	x30, x15, x16
	mov	x13, 0
.L12:
	mov	w10, w14
	mov	x11, x13
	add	w19, w14, 3
.L11:
	mov	w5, w10
	add	x9, x30, x11
	mov	x6, 0
.L9:
	add	w2, w8, w5
	add	x4, x9, x6
	add	w2, w2, w7
	sub	w3, w5, #5
.L7:
	sub	w0, w2, #6
	mov	x1, x4
	.p2align 3,,7
.L4:
	str	w0, [x1]
	add	w0, w0, 1
	str	w0, [x1, 4]
	add	x1, x1, 8
	cmp	w0, w2
	bne	.L4
	add	w3, w3, 1
	add	x4, x4, 48
	add	w2, w0, 1
	cmp	w3, w5
	bne	.L7
	add	x6, x6, 240
	add	w5, w3, 1
	cmp	x6, 960
	bne	.L9
	add	w10, w10, 1
	add	x11, x11, 960
	cmp	w10, w19
	bne	.L11
	add	x13, x13, 2880
	add	w14, w14, 1
	cmp	x13, x17
	bne	.L12
	add	w12, w12, 1
	add	x15, x15, x17
	cmp	w18, w12
	bne	.L2
	ldr	x19, [sp, 16]
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret
.L19:
	ret
	.cfi_endproc
.LFE0:
	.size	_Z5loop1ii, .-_Z5loop1ii
	.align	2
	.p2align 4,,11
	.global	_Z5loop2v
	.type	_Z5loop2v, %function
_Z5loop2v:
.LFB1:
	.cfi_startproc
	adrp	x14, arr2
	mov	x16, 41984
	add	x14, x14, :lo12:arr2
	mov	x11, 0
	mov	w13, 0
	mov	x18, 5376
	mov	x17, 10752
	movk	x16, 0x1, lsl 16
.L21:
	mov	w12, w13
	add	x15, x11, x14
	mov	x10, 0
.L33:
	mov	x9, x10
	mov	w8, 3
.L31:
	mov	w3, w12
	add	x7, x15, x9
	mov	x5, 0
.L29:
	add	x6, x5, 896
.L27:
	add	x2, x7, x5
	mov	w4, 8
	.p2align 3,,7
.L25:
	mov	x0, 0
	.p2align 3,,7
.L22:
	add	w1, w3, w0
	str	w1, [x2, x0, lsl 2]
	add	x0, x0, 1
	cmp	x0, 7
	bne	.L22
	add	x2, x2, 28
	subs	w4, w4, #1
	bne	.L25
	add	x5, x5, 224
	cmp	x5, x6
	bne	.L27
	add	w3, w3, 1
	cmp	x5, 1792
	bne	.L29
	add	x9, x9, 1792
	subs	w8, w8, #1
	bne	.L31
	add	x10, x10, x18
	add	w12, w12, 1
	cmp	x10, x17
	bne	.L33
	add	x11, x11, x10
	add	w13, w13, 1
	cmp	x11, x16
	bne	.L21
	ret
	.cfi_endproc
.LFE1:
	.size	_Z5loop2v, .-_Z5loop2v
	.align	2
	.p2align 4,,11
	.global	_Z5loop3iiiiiii
	.type	_Z5loop3iiiiiii, %function
_Z5loop3iiiiiii:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -112]!
	.cfi_def_cfa_offset 112
	.cfi_offset 29, -112
	.cfi_offset 30, -104
	mov	w7, w6
	adrp	x17, arr1
	mov	x29, sp
	adrp	x16, arr2
	mov	w6, 19413
	mov	w30, w3
	mov	w12, w4
	add	x17, x17, :lo12:arr1
	add	x16, x16, :lo12:arr2
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -96
	.cfi_offset 20, -88
	mov	w19, w1
	mov	w20, w0
	mov	w8, w5
	mov	w0, 0
	mov	w18, 0
	movk	w6, 0xa06e, lsl 16
	mov	w5, 817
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
	str	w2, [sp, 108]
.L36:
	mov	x23, 0
	mov	x22, 0
	mov	w21, 0
.L49:
	mov	x26, x23
	mov	x25, x22
	mov	w24, 0
.L47:
	add	x28, x25, x17
	add	x27, x26, x16
	mov	x15, 0
	mov	x14, 0
	mov	w13, 0
.L45:
	add	x11, x28, x14
	add	x10, x27, x15
	mov	w9, 0
	.p2align 3,,7
.L43:
	mov	x3, x10
	mov	x2, x11
	mov	w4, 0
	.p2align 3,,7
.L41:
	smull	x1, w0, w6
	lsr	x1, x1, 32
	add	w1, w0, w1
	asr	w1, w1, 9
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w5, w0
	ldr	w0, [x2]
	add	w1, w1, w0
	ldr	w0, [x3]
	add	w0, w1, w0
	cmp	w7, 1
	ble	.L38
	smull	x1, w0, w6
	lsr	x1, x1, 32
	add	w1, w0, w1
	asr	w1, w1, 9
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w5, w0
	ldr	w0, [x2, 4]
	add	w1, w1, w0
	ldr	w0, [x3, 4]
	add	w0, w1, w0
.L38:
	add	w4, w4, 1
	add	x2, x2, 8
	add	x3, x3, 28
	cmp	w4, w8
	blt	.L41
	add	w9, w9, 1
	add	x11, x11, 48
	add	x10, x10, 224
	cmp	w9, w12
	blt	.L43
	add	w13, w13, 1
	add	x14, x14, 240
	add	x15, x15, 896
	cmp	w13, w30
	blt	.L45
	ldr	w1, [sp, 108]
	add	w24, w24, 1
	add	x25, x25, 960
	add	x26, x26, 1792
	cmp	w24, w1
	blt	.L47
	add	w21, w21, 1
	mov	x3, 5376
	add	x22, x22, 2880
	add	x23, x23, x3
	cmp	w21, w19
	blt	.L49
	add	w18, w18, 1
	mov	x1, 5760
	cmp	w18, w20
	mov	x2, 10752
	add	x17, x17, x1
	add	x16, x16, x2
	ccmp	w18, 10, 4, lt
	bne	.L36
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x25, x26, [sp, 64]
	ldp	x27, x28, [sp, 80]
	ldp	x29, x30, [sp], 112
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
	.cfi_endproc
.LFE2:
	.size	_Z5loop3iiiiiii, .-_Z5loop3iiiiiii
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -96]!
	.cfi_def_cfa_offset 96
	.cfi_offset 29, -96
	.cfi_offset 30, -88
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	stp	x21, x22, [sp, 32]
	stp	x23, x24, [sp, 48]
	stp	x25, x26, [sp, 64]
	str	x27, [sp, 80]
	.cfi_offset 19, -80
	.cfi_offset 20, -72
	.cfi_offset 21, -64
	.cfi_offset 22, -56
	.cfi_offset 23, -48
	.cfi_offset 24, -40
	.cfi_offset 25, -32
	.cfi_offset 26, -24
	.cfi_offset 27, -16
	bl	getint
	mov	w26, w0
	bl	getint
	mov	w27, w0
	bl	getint
	mov	w19, w0
	bl	getint
	mov	w20, w0
	bl	getint
	mov	w21, w0
	bl	getint
	mov	w22, w0
	bl	getint
	mov	w23, w0
	bl	getint
	mov	w24, w0
	bl	getint
	mov	w1, w27
	mov	w25, w0
	mov	w0, w26
	bl	_Z5loop1ii
	bl	_Z5loop2v
	mov	w6, w25
	mov	w5, w24
	mov	w4, w23
	mov	w3, w22
	mov	w2, w21
	mov	w1, w20
	mov	w0, w19
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x25, x26, [sp, 64]
	ldr	x27, [sp, 80]
	ldp	x29, x30, [sp], 96
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 27
	.cfi_restore 25
	.cfi_restore 26
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	b	_Z5loop3iiiiiii
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.global	arr2
	.global	arr1
	.bss
	.align	3
	.type	arr2, %object
	.size	arr2, 107520
arr2:
	.zero	107520
	.type	arr1, %object
	.size	arr1, 57600
arr1:
	.zero	57600
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
