	.arch armv8-a
	.file	"92_register_alloc.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z4funcii
	.type	_Z4funcii, %function
_Z4funcii:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -128]!
	.cfi_def_cfa_offset 128
	.cfi_offset 29, -128
	.cfi_offset 30, -120
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -112
	.cfi_offset 20, -104
	mov	w19, w0
	stp	x21, x22, [sp, 32]
	stp	x23, x24, [sp, 48]
	.cfi_offset 21, -96
	.cfi_offset 22, -88
	.cfi_offset 23, -80
	.cfi_offset 24, -72
	mov	w23, w1
	stp	x25, x26, [sp, 64]
	stp	x27, x28, [sp, 80]
	.cfi_offset 25, -64
	.cfi_offset 26, -56
	.cfi_offset 27, -48
	.cfi_offset 28, -40
	bl	getint
	mov	w21, w0
	bl	getint
	mov	w20, w0
	bl	getint
	mov	w22, w0
	bl	getint
	add	w3, w0, 4
	sub	w1, w19, w23
	adrp	x2, .LANCHOR0
	add	x5, x2, :lo12:.LANCHOR0
	add	w1, w1, 10
	add	w1, w1, w21
	ldr	w28, [x2, #:lo12:.LANCHOR0]
	add	w1, w1, w20
	add	w21, w21, 1
	ldp	w27, w26, [x5, 4]
	add	w1, w1, w22
	ldp	w25, w24, [x5, 12]
	add	w2, w1, w0
	add	w21, w21, w28
	add	w20, w20, 2
	add	w1, w20, w27
	add	w4, w22, 3
	sub	w2, w2, w21
	add	w4, w4, w26
	ldp	w23, w22, [x5, 20]
	sub	w2, w2, w1
	add	w3, w3, w25
	add	w21, w21, 1
	sub	w2, w2, w4
	add	w0, w21, w24
	sub	w2, w2, w3
	add	w1, w1, 2
	ldp	w21, w20, [x5, 28]
	add	w1, w1, w23
	add	w2, w2, w0
	add	w4, w4, 3
	ldp	w19, w30, [x5, 36]
	add	w4, w4, w22
	add	w2, w2, w1
	add	w3, w3, 4
	add	w3, w3, w21
	add	w2, w2, w4
	add	w0, w0, 1
	add	w2, w2, w3
	ldp	w18, w17, [x5, 44]
	add	w0, w0, w20
	add	w1, w1, 2
	sub	w2, w2, w0
	add	w1, w1, w19
	add	w4, w4, 3
	ldp	w16, w15, [x5, 52]
	add	w4, w4, w30
	sub	w2, w2, w1
	add	w3, w3, 4
	add	w3, w3, w18
	sub	w2, w2, w4
	add	w0, w0, 1
	sub	w2, w2, w3
	ldp	w14, w13, [x5, 60]
	add	w0, w0, w17
	add	w1, w1, 2
	add	w2, w2, w0
	add	w1, w1, w16
	add	w4, w4, 3
	ldp	w12, w11, [x5, 68]
	add	w4, w4, w15
	add	w2, w2, w1
	add	w3, w3, 4
	add	w3, w3, w14
	add	w2, w2, w4
	add	w0, w0, 1
	add	w2, w2, w3
	ldp	w6, w7, [x5, 76]
	add	w0, w0, w13
	add	w1, w1, 2
	sub	w2, w2, w0
	add	w1, w1, w12
	add	w4, w4, 3
	ldp	w8, w9, [x5, 84]
	add	w4, w4, w11
	sub	w2, w2, w1
	add	w3, w3, 4
	ldr	w10, [x5, 92]
	add	w3, w3, w6
	sub	w2, w2, w4
	add	w0, w0, 1
	add	w0, w0, w7
	sub	w2, w2, w3
	add	w1, w1, 2
	add	w3, w3, 4
	add	w1, w1, w8
	add	w3, w3, w10
	add	w2, w2, w0
	add	w4, w4, 3
	stp	w6, w7, [sp, 104]
	add	w4, w4, w9
	str	w10, [sp, 120]
	add	w2, w2, w1
	ldp	w6, w10, [x5, 96]
	add	w2, w2, w4
	add	w0, w0, 1
	stp	w8, w9, [sp, 112]
	str	w6, [sp, 124]
	add	w0, w0, w6
	ldp	w9, w8, [x5, 104]
	add	w2, w2, w3
	add	w1, w1, 2
	sub	w2, w2, w0
	ldp	w7, w6, [x5, 112]
	add	w1, w1, w10
	add	w4, w4, 3
	sub	w2, w2, w1
	add	w4, w4, w9
	add	w3, w3, 4
	add	w3, w3, w8
	sub	w2, w2, w4
	add	w0, w0, 1
	sub	w2, w2, w3
	add	w0, w0, w7
	add	w1, w1, 2
	add	w2, w2, w0
	add	w1, w1, w6
	ldp	w0, w5, [x5, 120]
	add	w4, w4, 3
	add	w1, w2, w1
	add	w3, w3, 4
	add	w4, w4, w0
	add	w3, w3, w5
	add	w1, w1, w4
	ldr	w2, [sp, 104]
	add	w1, w1, w3
	add	w1, w1, w28
	sub	w1, w1, w27
	add	w1, w1, w26
	sub	w1, w1, w25
	add	w1, w1, w24
	sub	w1, w1, w23
	add	w1, w1, w22
	sub	w1, w1, w21
	add	w1, w1, w20
	sub	w1, w1, w19
	add	w1, w1, w30
	sub	w1, w1, w18
	add	w1, w1, w17
	sub	w1, w1, w16
	add	w1, w1, w15
	sub	w1, w1, w14
	add	w1, w1, w13
	sub	w1, w1, w12
	add	w1, w1, w11
	sub	w1, w1, w2
	ldr	w2, [sp, 108]
	ldp	x19, x20, [sp, 16]
	add	w1, w1, w2
	ldr	w2, [sp, 112]
	ldp	x21, x22, [sp, 32]
	sub	w1, w1, w2
	ldr	w2, [sp, 116]
	ldp	x23, x24, [sp, 48]
	add	w1, w1, w2
	ldr	w2, [sp, 120]
	ldp	x25, x26, [sp, 64]
	sub	w1, w1, w2
	ldr	w2, [sp, 124]
	ldp	x27, x28, [sp, 80]
	add	w1, w1, w2
	sub	w1, w1, w10
	add	w1, w1, w9
	sub	w1, w1, w8
	add	w1, w1, w7
	sub	w1, w1, w6
	add	w0, w1, w0
	sub	w0, w0, w5
	ldp	x29, x30, [sp], 128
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
.LFE0:
	.size	_Z4funcii, .-_Z4funcii
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	x19, [sp, 16]
	.cfi_offset 19, -16
	bl	getint
	add	w1, w0, 18
	bl	_Z4funcii
	mov	w19, w0
	bl	putint
	mov	w0, w19
	ldr	x19, [sp, 16]
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.global	a32
	.global	a31
	.global	a30
	.global	a29
	.global	a28
	.global	a27
	.global	a26
	.global	a25
	.global	a24
	.global	a23
	.global	a22
	.global	a21
	.global	a20
	.global	a19
	.global	a18
	.global	a17
	.global	a16
	.global	a15
	.global	a14
	.global	a13
	.global	a12
	.global	a11
	.global	a10
	.global	a9
	.global	a8
	.global	a7
	.global	a6
	.global	a5
	.global	a4
	.global	a3
	.global	a2
	.global	a1
	.data
	.align	2
	.set	.LANCHOR0,. + 0
	.type	a1, %object
	.size	a1, 4
a1:
	.word	1
	.type	a2, %object
	.size	a2, 4
a2:
	.word	2
	.type	a3, %object
	.size	a3, 4
a3:
	.word	3
	.type	a4, %object
	.size	a4, 4
a4:
	.word	4
	.type	a5, %object
	.size	a5, 4
a5:
	.word	5
	.type	a6, %object
	.size	a6, 4
a6:
	.word	6
	.type	a7, %object
	.size	a7, 4
a7:
	.word	7
	.type	a8, %object
	.size	a8, 4
a8:
	.word	8
	.type	a9, %object
	.size	a9, 4
a9:
	.word	9
	.type	a10, %object
	.size	a10, 4
a10:
	.word	10
	.type	a11, %object
	.size	a11, 4
a11:
	.word	11
	.type	a12, %object
	.size	a12, 4
a12:
	.word	12
	.type	a13, %object
	.size	a13, 4
a13:
	.word	13
	.type	a14, %object
	.size	a14, 4
a14:
	.word	14
	.type	a15, %object
	.size	a15, 4
a15:
	.word	15
	.type	a16, %object
	.size	a16, 4
a16:
	.word	16
	.type	a17, %object
	.size	a17, 4
a17:
	.word	1
	.type	a18, %object
	.size	a18, 4
a18:
	.word	2
	.type	a19, %object
	.size	a19, 4
a19:
	.word	3
	.type	a20, %object
	.size	a20, 4
a20:
	.word	4
	.type	a21, %object
	.size	a21, 4
a21:
	.word	5
	.type	a22, %object
	.size	a22, 4
a22:
	.word	6
	.type	a23, %object
	.size	a23, 4
a23:
	.word	7
	.type	a24, %object
	.size	a24, 4
a24:
	.word	8
	.type	a25, %object
	.size	a25, 4
a25:
	.word	9
	.type	a26, %object
	.size	a26, 4
a26:
	.word	10
	.type	a27, %object
	.size	a27, 4
a27:
	.word	11
	.type	a28, %object
	.size	a28, 4
a28:
	.word	12
	.type	a29, %object
	.size	a29, 4
a29:
	.word	13
	.type	a30, %object
	.size	a30, 4
a30:
	.word	14
	.type	a31, %object
	.size	a31, 4
a31:
	.word	15
	.type	a32, %object
	.size	a32, 4
a32:
	.word	16
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
