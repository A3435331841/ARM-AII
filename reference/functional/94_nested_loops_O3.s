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
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	cmp	w0, w1
	mov	w17, w0
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -16
	.cfi_offset 20, -8
	csel	w20, w0, w1, le
	cmp	w20, 0
	ble	.L1
	adrp	x16, arr1
	add	w12, w1, 1
	add	x16, x16, :lo12:arr1
	mov	w18, 0
	mov	x19, 5760
.L3:
	add	w13, w18, 3
	mov	x30, 0
.L8:
	add	w11, w17, w13
	add	x15, x16, x30
	add	w11, w12, w11
	sub	w14, w13, #3
.L7:
	sub	w5, w11, #4
	mov	x0, x15
.L4:
	add	w3, w5, 6
	add	w2, w5, 5
	add	w6, w5, 7
	add	w4, w5, 4
	add	w8, w5, 8
	add	w7, w5, 3
	add	w9, w5, 2
	add	w10, w5, 9
	add	w1, w5, 10
	str	w5, [x0]
	add	w5, w5, 1
	stp	w5, w5, [x0, 4]
	stp	w9, w9, [x0, 12]
	stp	w7, w7, [x0, 20]
	stp	w4, w4, [x0, 28]
	stp	w2, w2, [x0, 36]
	str	w3, [x0, 44]
	str	w5, [x0, 48]
	stp	w9, w9, [x0, 52]
	stp	w7, w7, [x0, 60]
	stp	w4, w4, [x0, 68]
	stp	w2, w2, [x0, 76]
	stp	w3, w3, [x0, 84]
	stp	w6, w9, [x0, 92]
	stp	w7, w7, [x0, 100]
	stp	w4, w4, [x0, 108]
	stp	w2, w2, [x0, 116]
	str	w3, [x0, 124]
	stp	w3, w6, [x0, 128]
	stp	w6, w8, [x0, 136]
	stp	w7, w4, [x0, 144]
	stp	w4, w2, [x0, 152]
	stp	w2, w3, [x0, 160]
	stp	w3, w6, [x0, 168]
	stp	w6, w8, [x0, 176]
	stp	w8, w10, [x0, 184]
	stp	w4, w2, [x0, 192]
	stp	w2, w3, [x0, 200]
	stp	w3, w6, [x0, 208]
	stp	w6, w8, [x0, 216]
	stp	w8, w10, [x0, 224]
	stp	w10, w1, [x0, 232]
	add	x0, x0, 240
	cmp	w11, w5
	bne	.L4
	add	w14, w14, 1
	add	x15, x15, 960
	add	w11, w11, 1
	cmp	w13, w14
	bne	.L7
	add	x30, x30, 2880
	add	w13, w13, 1
	cmp	x30, x19
	bne	.L8
	add	w18, w18, 1
	add	x16, x16, x19
	cmp	w20, w18
	bne	.L3
.L1:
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
	.size	_Z5loop1ii, .-_Z5loop1ii
	.align	2
	.p2align 4,,11
	.global	_Z5loop2v
	.type	_Z5loop2v, %function
_Z5loop2v:
.LFB1:
	.cfi_startproc
	adrp	x6, arr2
	add	x6, x6, :lo12:arr2
	mov	x7, 0
	mov	w4, 0
	mov	x12, 5376
	mov	x11, 10752
.L13:
	add	w5, w4, 2
	mov	x9, x7
	mov	w8, 0
.L19:
	add	x3, x9, x6
	add	w10, w8, w4
	mov	w2, 0
.L17:
	mov	x0, x3
	fmov	s7, w10
.L14:
	fmov	w1, s7
	movi	v0.2s, 0x1
	add	w13, w1, 2
	fmov	s16, w13
	add	w13, w1, 3
	add	v7.2s, v7.2s, v0.2s
	fmov	s18, w13
	add	w13, w1, 4
	fmov	s20, w13
	add	w13, w1, 5
	mov	w14, w1
	fmov	s19, w13
	fmov	d6, x14
	add	w13, w1, 6
	fmov	s17, w13
	mov	v4.16b, v7.16b
	mov	v2.16b, v16.16b
	mov	v5.16b, v20.16b
	mov	v0.16b, v18.16b
	ins	v6.d[1], x15
	mov	v3.16b, v19.16b
	mov	v1.16b, v17.16b
	ins	v4.s[1], v16.s[0]
	ins	v2.s[1], v18.s[0]
	ins	v5.s[1], v19.s[0]
	ins	v1.s[1], w1
	ins	v0.s[1], v20.s[0]
	ins	v6.s[1], v7.s[0]
	ins	v3.s[1], v17.s[0]
	ins	v4.s[2], v18.s[0]
	ins	v2.s[2], v20.s[0]
	ins	v0.s[2], v19.s[0]
	ins	v3.s[2], w1
	ins	v6.s[2], v16.s[0]
	ins	v5.s[2], v17.s[0]
	ins	v1.s[2], v7.s[0]
	ins	v4.s[3], v20.s[0]
	ins	v2.s[3], v19.s[0]
	ins	v5.s[3], w1
	fmov	w1, s7
	ins	v6.s[3], v18.s[0]
	ins	v0.s[3], v17.s[0]
	ins	v1.s[3], v16.s[0]
	ins	v3.s[3], v7.s[0]
	stp	q5, q4, [x0, 128]
	stp	q6, q5, [x0]
	stp	q4, q3, [x0, 32]
	stp	q2, q1, [x0, 64]
	stp	q0, q6, [x0, 96]
	stp	q3, q2, [x0, 160]
	stp	q1, q0, [x0, 192]
	stp	q6, q5, [x0, 224]
	stp	q4, q3, [x0, 256]
	stp	q2, q1, [x0, 288]
	stp	q0, q6, [x0, 320]
	stp	q5, q4, [x0, 352]
	stp	q3, q2, [x0, 384]
	stp	q1, q0, [x0, 416]
	stp	q6, q5, [x0, 448]
	stp	q4, q3, [x0, 480]
	stp	q2, q1, [x0, 512]
	stp	q0, q6, [x0, 544]
	stp	q5, q4, [x0, 576]
	stp	q3, q2, [x0, 608]
	stp	q1, q0, [x0, 640]
	stp	q6, q5, [x0, 672]
	stp	q4, q3, [x0, 704]
	stp	q2, q1, [x0, 736]
	stp	q0, q6, [x0, 768]
	stp	q5, q4, [x0, 800]
	stp	q3, q2, [x0, 832]
	stp	q1, q0, [x0, 864]
	add	x0, x0, 896
	cmp	w5, w1
	bne	.L14
	add	w2, w2, 1
	add	x3, x3, 1792
	cmp	w2, 3
	bne	.L17
	add	w5, w5, 1
	add	x9, x9, x12
	cbnz	w8, .L16
	mov	w8, 1
	b	.L19
.L16:
	add	w4, w4, 1
	add	x7, x7, x11
	cmp	w4, 10
	bne	.L13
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
	stp	x29, x30, [sp, -96]!
	.cfi_def_cfa_offset 96
	.cfi_offset 29, -96
	.cfi_offset 30, -88
	mov	w7, w5
	adrp	x18, arr1
	mov	x29, sp
	adrp	x17, arr2
	mov	w5, 19413
	mov	w30, w2
	mov	w14, w3
	mov	w8, w6
	add	x18, x18, :lo12:arr1
	add	x17, x17, :lo12:arr2
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -80
	.cfi_offset 20, -72
	mov	w19, w1
	mov	w20, w0
	mov	w9, w4
	mov	x16, 0
	mov	x15, 0
	mov	w0, 0
	mov	w13, 0
	movk	w5, 0xa06e, lsl 16
	mov	w4, 817
	stp	x21, x22, [sp, 32]
	stp	x23, x24, [sp, 48]
	stp	x25, x26, [sp, 64]
	stp	x27, x28, [sp, 80]
	.cfi_offset 21, -64
	.cfi_offset 22, -56
	.cfi_offset 23, -48
	.cfi_offset 24, -40
	.cfi_offset 25, -32
	.cfi_offset 26, -24
	.cfi_offset 27, -16
	.cfi_offset 28, -8
.L22:
	mov	x23, x16
	mov	x22, x15
	mov	w21, 0
.L36:
	add	x28, x22, x18
	add	x27, x23, x17
	mov	x26, 0
	mov	x25, 0
	mov	w24, 0
.L34:
	add	x12, x28, x25
	add	x11, x27, x26
	mov	w10, 0
.L32:
	mov	x3, x11
	mov	x2, x12
	mov	w6, 0
	b	.L30
	.p2align 2,,3
.L67:
	smull	x1, w0, w5
	lsr	x1, x1, 32
	add	w1, w0, w1
	asr	w1, w1, 9
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w4, w0
	ldr	w0, [x2, 4]
	add	w1, w1, w0
	ldr	w0, [x3, 4]
	add	w0, w1, w0
	cmp	w7, 1
	ble	.L25
	smull	x1, w0, w5
	lsr	x1, x1, 32
	add	w1, w0, w1
	asr	w1, w1, 9
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w4, w0
	ldr	w0, [x2, 8]
	add	w1, w1, w0
	ldr	w0, [x3, 28]
	add	w1, w1, w0
	smull	x0, w1, w5
	lsr	x0, x0, 32
	add	w0, w1, w0
	asr	w0, w0, 9
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w4, w1
	ldr	w1, [x2, 12]
	add	w0, w0, w1
	ldr	w1, [x3, 32]
	add	w0, w0, w1
	cmp	w7, 2
	ble	.L25
	smull	x1, w0, w5
	lsr	x1, x1, 32
	add	w1, w0, w1
	asr	w1, w1, 9
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w4, w0
	ldr	w0, [x2, 16]
	add	w1, w1, w0
	ldr	w0, [x3, 56]
	add	w1, w1, w0
	smull	x0, w1, w5
	lsr	x0, x0, 32
	add	w0, w1, w0
	asr	w0, w0, 9
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w4, w1
	ldr	w1, [x2, 20]
	add	w0, w0, w1
	ldr	w1, [x3, 60]
	add	w0, w0, w1
	cmp	w7, 3
	ble	.L25
	smull	x1, w0, w5
	lsr	x1, x1, 32
	add	w1, w0, w1
	asr	w1, w1, 9
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w4, w0
	ldr	w0, [x2, 24]
	add	w1, w1, w0
	ldr	w0, [x3, 84]
	add	w1, w1, w0
	smull	x0, w1, w5
	lsr	x0, x0, 32
	add	w0, w1, w0
	asr	w0, w0, 9
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w4, w1
	ldr	w1, [x2, 28]
	add	w0, w0, w1
	ldr	w1, [x3, 88]
	add	w0, w0, w1
	cmp	w7, 4
	beq	.L25
	smull	x1, w0, w5
	lsr	x1, x1, 32
	add	w1, w0, w1
	asr	w1, w1, 9
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w4, w0
	ldr	w0, [x2, 32]
	add	w1, w1, w0
	ldr	w0, [x3, 112]
	add	w1, w1, w0
	smull	x0, w1, w5
	lsr	x0, x0, 32
	add	w0, w1, w0
	asr	w0, w0, 9
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w4, w1
	ldr	w1, [x2, 36]
	add	w0, w0, w1
	ldr	w1, [x3, 116]
	add	w0, w0, w1
	cmp	w7, 5
	ble	.L25
	smull	x1, w0, w5
	lsr	x1, x1, 32
	add	w1, w0, w1
	asr	w1, w1, 9
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w4, w0
	ldr	w0, [x2, 40]
	add	w1, w1, w0
	ldr	w0, [x3, 140]
	add	w1, w1, w0
	smull	x0, w1, w5
	lsr	x0, x0, 32
	add	w0, w1, w0
	asr	w0, w0, 9
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w4, w1
	ldr	w1, [x2, 44]
	add	w0, w0, w1
	ldr	w1, [x3, 144]
	add	w0, w0, w1
.L25:
	add	w6, w6, 1
	add	x2, x2, 48
	add	x3, x3, 224
	cmp	w6, w9
	bge	.L23
.L30:
	smull	x1, w0, w5
	lsr	x1, x1, 32
	add	w1, w0, w1
	asr	w1, w1, 9
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w4, w0
	ldr	w0, [x2]
	add	w1, w1, w0
	ldr	w0, [x3]
	add	w0, w1, w0
	cmp	w8, 1
	bgt	.L67
	cmp	w7, 1
	ble	.L25
	smull	x1, w0, w5
	lsr	x1, x1, 32
	add	w1, w0, w1
	asr	w1, w1, 9
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w4, w0
	ldr	w0, [x2, 8]
	add	w1, w1, w0
	ldr	w0, [x3, 28]
	add	w0, w1, w0
	cmp	w7, 2
	beq	.L25
	smull	x1, w0, w5
	lsr	x1, x1, 32
	add	w1, w0, w1
	asr	w1, w1, 9
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w4, w0
	ldr	w0, [x2, 16]
	add	w1, w1, w0
	ldr	w0, [x3, 56]
	add	w0, w1, w0
	cmp	w7, 3
	beq	.L25
	smull	x1, w0, w5
	lsr	x1, x1, 32
	add	w1, w0, w1
	asr	w1, w1, 9
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w4, w0
	ldr	w0, [x2, 24]
	add	w1, w1, w0
	ldr	w0, [x3, 84]
	add	w0, w1, w0
	cmp	w7, 4
	beq	.L25
	smull	x1, w0, w5
	lsr	x1, x1, 32
	add	w1, w0, w1
	asr	w1, w1, 9
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w4, w0
	ldr	w0, [x2, 32]
	add	w1, w1, w0
	ldr	w0, [x3, 112]
	add	w0, w1, w0
	cmp	w7, 5
	beq	.L25
	smull	x1, w0, w5
	add	w6, w6, 1
	add	x2, x2, 48
	add	x3, x3, 224
	lsr	x1, x1, 32
	add	w1, w0, w1
	asr	w1, w1, 9
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w4, w0
	ldr	w0, [x2, -8]
	add	w1, w1, w0
	ldr	w0, [x3, -84]
	add	w0, w1, w0
	cmp	w6, w9
	blt	.L30
.L23:
	add	w10, w10, 1
	add	x12, x12, 240
	add	x11, x11, 896
	cmp	w10, w14
	blt	.L32
	add	w24, w24, 1
	add	x25, x25, 960
	add	x26, x26, 1792
	cmp	w24, w30
	blt	.L34
	add	w21, w21, 1
	mov	x3, 5376
	add	x22, x22, 2880
	add	x23, x23, x3
	cmp	w21, w19
	blt	.L36
	add	w13, w13, 1
	mov	x1, 5760
	cmp	w13, w20
	mov	x2, 10752
	add	x15, x15, x1
	add	x16, x16, x2
	ccmp	w13, 10, 4, lt
	bne	.L22
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x25, x26, [sp, 64]
	ldp	x27, x28, [sp, 80]
	ldp	x29, x30, [sp], 96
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
	.align	4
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
