	.arch armv8-a
	.file	"92_register_alloc.cpp"
	.text
	.global	a1
	.data
	.align	2
	.type	a1, %object
	.size	a1, 4
a1:
	.word	1
	.global	a2
	.align	2
	.type	a2, %object
	.size	a2, 4
a2:
	.word	2
	.global	a3
	.align	2
	.type	a3, %object
	.size	a3, 4
a3:
	.word	3
	.global	a4
	.align	2
	.type	a4, %object
	.size	a4, 4
a4:
	.word	4
	.global	a5
	.align	2
	.type	a5, %object
	.size	a5, 4
a5:
	.word	5
	.global	a6
	.align	2
	.type	a6, %object
	.size	a6, 4
a6:
	.word	6
	.global	a7
	.align	2
	.type	a7, %object
	.size	a7, 4
a7:
	.word	7
	.global	a8
	.align	2
	.type	a8, %object
	.size	a8, 4
a8:
	.word	8
	.global	a9
	.align	2
	.type	a9, %object
	.size	a9, 4
a9:
	.word	9
	.global	a10
	.align	2
	.type	a10, %object
	.size	a10, 4
a10:
	.word	10
	.global	a11
	.align	2
	.type	a11, %object
	.size	a11, 4
a11:
	.word	11
	.global	a12
	.align	2
	.type	a12, %object
	.size	a12, 4
a12:
	.word	12
	.global	a13
	.align	2
	.type	a13, %object
	.size	a13, 4
a13:
	.word	13
	.global	a14
	.align	2
	.type	a14, %object
	.size	a14, 4
a14:
	.word	14
	.global	a15
	.align	2
	.type	a15, %object
	.size	a15, 4
a15:
	.word	15
	.global	a16
	.align	2
	.type	a16, %object
	.size	a16, 4
a16:
	.word	16
	.global	a17
	.align	2
	.type	a17, %object
	.size	a17, 4
a17:
	.word	1
	.global	a18
	.align	2
	.type	a18, %object
	.size	a18, 4
a18:
	.word	2
	.global	a19
	.align	2
	.type	a19, %object
	.size	a19, 4
a19:
	.word	3
	.global	a20
	.align	2
	.type	a20, %object
	.size	a20, 4
a20:
	.word	4
	.global	a21
	.align	2
	.type	a21, %object
	.size	a21, 4
a21:
	.word	5
	.global	a22
	.align	2
	.type	a22, %object
	.size	a22, 4
a22:
	.word	6
	.global	a23
	.align	2
	.type	a23, %object
	.size	a23, 4
a23:
	.word	7
	.global	a24
	.align	2
	.type	a24, %object
	.size	a24, 4
a24:
	.word	8
	.global	a25
	.align	2
	.type	a25, %object
	.size	a25, 4
a25:
	.word	9
	.global	a26
	.align	2
	.type	a26, %object
	.size	a26, 4
a26:
	.word	10
	.global	a27
	.align	2
	.type	a27, %object
	.size	a27, 4
a27:
	.word	11
	.global	a28
	.align	2
	.type	a28, %object
	.size	a28, 4
a28:
	.word	12
	.global	a29
	.align	2
	.type	a29, %object
	.size	a29, 4
a29:
	.word	13
	.global	a30
	.align	2
	.type	a30, %object
	.size	a30, 4
a30:
	.word	14
	.global	a31
	.align	2
	.type	a31, %object
	.size	a31, 4
a31:
	.word	15
	.global	a32
	.align	2
	.type	a32, %object
	.size	a32, 4
a32:
	.word	16
	.text
	.align	2
	.global	_Z4funcii
	.type	_Z4funcii, %function
_Z4funcii:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -192]!
	.cfi_def_cfa_offset 192
	.cfi_offset 29, -192
	.cfi_offset 30, -184
	mov	x29, sp
	str	w0, [sp, 28]
	str	w1, [sp, 24]
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 24]
	add	w0, w1, w0
	str	w0, [sp, 44]
	bl	getint
	str	w0, [sp, 48]
	bl	getint
	str	w0, [sp, 52]
	bl	getint
	str	w0, [sp, 56]
	bl	getint
	str	w0, [sp, 60]
	ldr	w0, [sp, 48]
	add	w1, w0, 1
	adrp	x0, a1
	add	x0, x0, :lo12:a1
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 64]
	ldr	w0, [sp, 52]
	add	w1, w0, 2
	adrp	x0, a2
	add	x0, x0, :lo12:a2
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 68]
	ldr	w0, [sp, 56]
	add	w1, w0, 3
	adrp	x0, a3
	add	x0, x0, :lo12:a3
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 72]
	ldr	w0, [sp, 60]
	add	w1, w0, 4
	adrp	x0, a4
	add	x0, x0, :lo12:a4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	w0, [sp, 64]
	add	w1, w0, 1
	adrp	x0, a5
	add	x0, x0, :lo12:a5
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 80]
	ldr	w0, [sp, 68]
	add	w1, w0, 2
	adrp	x0, a6
	add	x0, x0, :lo12:a6
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 84]
	ldr	w0, [sp, 72]
	add	w1, w0, 3
	adrp	x0, a7
	add	x0, x0, :lo12:a7
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 88]
	ldr	w0, [sp, 76]
	add	w1, w0, 4
	adrp	x0, a8
	add	x0, x0, :lo12:a8
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 92]
	ldr	w0, [sp, 80]
	add	w1, w0, 1
	adrp	x0, a9
	add	x0, x0, :lo12:a9
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 96]
	ldr	w0, [sp, 84]
	add	w1, w0, 2
	adrp	x0, a10
	add	x0, x0, :lo12:a10
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 100]
	ldr	w0, [sp, 88]
	add	w1, w0, 3
	adrp	x0, a11
	add	x0, x0, :lo12:a11
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 104]
	ldr	w0, [sp, 92]
	add	w1, w0, 4
	adrp	x0, a12
	add	x0, x0, :lo12:a12
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 108]
	ldr	w0, [sp, 96]
	add	w1, w0, 1
	adrp	x0, a13
	add	x0, x0, :lo12:a13
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 112]
	ldr	w0, [sp, 100]
	add	w1, w0, 2
	adrp	x0, a14
	add	x0, x0, :lo12:a14
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 116]
	ldr	w0, [sp, 104]
	add	w1, w0, 3
	adrp	x0, a15
	add	x0, x0, :lo12:a15
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 120]
	ldr	w0, [sp, 108]
	add	w1, w0, 4
	adrp	x0, a16
	add	x0, x0, :lo12:a16
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 124]
	ldr	w0, [sp, 112]
	add	w1, w0, 1
	adrp	x0, a17
	add	x0, x0, :lo12:a17
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 128]
	ldr	w0, [sp, 116]
	add	w1, w0, 2
	adrp	x0, a18
	add	x0, x0, :lo12:a18
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 132]
	ldr	w0, [sp, 120]
	add	w1, w0, 3
	adrp	x0, a19
	add	x0, x0, :lo12:a19
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 136]
	ldr	w0, [sp, 124]
	add	w1, w0, 4
	adrp	x0, a20
	add	x0, x0, :lo12:a20
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 140]
	ldr	w0, [sp, 128]
	add	w1, w0, 1
	adrp	x0, a21
	add	x0, x0, :lo12:a21
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 144]
	ldr	w0, [sp, 132]
	add	w1, w0, 2
	adrp	x0, a22
	add	x0, x0, :lo12:a22
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 148]
	ldr	w0, [sp, 136]
	add	w1, w0, 3
	adrp	x0, a23
	add	x0, x0, :lo12:a23
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 152]
	ldr	w0, [sp, 140]
	add	w1, w0, 4
	adrp	x0, a24
	add	x0, x0, :lo12:a24
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 156]
	ldr	w0, [sp, 144]
	add	w1, w0, 1
	adrp	x0, a25
	add	x0, x0, :lo12:a25
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 160]
	ldr	w0, [sp, 148]
	add	w1, w0, 2
	adrp	x0, a26
	add	x0, x0, :lo12:a26
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 164]
	ldr	w0, [sp, 152]
	add	w1, w0, 3
	adrp	x0, a27
	add	x0, x0, :lo12:a27
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 168]
	ldr	w0, [sp, 156]
	add	w1, w0, 4
	adrp	x0, a28
	add	x0, x0, :lo12:a28
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 172]
	ldr	w0, [sp, 160]
	add	w1, w0, 1
	adrp	x0, a29
	add	x0, x0, :lo12:a29
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 176]
	ldr	w0, [sp, 164]
	add	w1, w0, 2
	adrp	x0, a30
	add	x0, x0, :lo12:a30
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 180]
	ldr	w0, [sp, 168]
	add	w1, w0, 3
	adrp	x0, a31
	add	x0, x0, :lo12:a31
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 184]
	ldr	w0, [sp, 172]
	add	w1, w0, 4
	adrp	x0, a32
	add	x0, x0, :lo12:a32
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 188]
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 24]
	sub	w0, w1, w0
	add	w0, w0, 10
	str	w0, [sp, 44]
	ldr	w0, [sp, 160]
	add	w1, w0, 1
	adrp	x0, a29
	add	x0, x0, :lo12:a29
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 176]
	ldr	w0, [sp, 164]
	add	w1, w0, 2
	adrp	x0, a30
	add	x0, x0, :lo12:a30
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 180]
	ldr	w0, [sp, 168]
	add	w1, w0, 3
	adrp	x0, a31
	add	x0, x0, :lo12:a31
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 184]
	ldr	w0, [sp, 172]
	add	w1, w0, 4
	adrp	x0, a32
	add	x0, x0, :lo12:a32
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 188]
	ldr	w0, [sp, 144]
	add	w1, w0, 1
	adrp	x0, a25
	add	x0, x0, :lo12:a25
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 160]
	ldr	w0, [sp, 148]
	add	w1, w0, 2
	adrp	x0, a26
	add	x0, x0, :lo12:a26
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 164]
	ldr	w0, [sp, 152]
	add	w1, w0, 3
	adrp	x0, a27
	add	x0, x0, :lo12:a27
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 168]
	ldr	w0, [sp, 156]
	add	w1, w0, 4
	adrp	x0, a28
	add	x0, x0, :lo12:a28
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 172]
	ldr	w0, [sp, 128]
	add	w1, w0, 1
	adrp	x0, a21
	add	x0, x0, :lo12:a21
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 144]
	ldr	w0, [sp, 132]
	add	w1, w0, 2
	adrp	x0, a22
	add	x0, x0, :lo12:a22
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 148]
	ldr	w0, [sp, 136]
	add	w1, w0, 3
	adrp	x0, a23
	add	x0, x0, :lo12:a23
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 152]
	ldr	w0, [sp, 140]
	add	w1, w0, 4
	adrp	x0, a24
	add	x0, x0, :lo12:a24
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 156]
	ldr	w0, [sp, 112]
	add	w1, w0, 1
	adrp	x0, a17
	add	x0, x0, :lo12:a17
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 128]
	ldr	w0, [sp, 116]
	add	w1, w0, 2
	adrp	x0, a18
	add	x0, x0, :lo12:a18
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 132]
	ldr	w0, [sp, 120]
	add	w1, w0, 3
	adrp	x0, a19
	add	x0, x0, :lo12:a19
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 136]
	ldr	w0, [sp, 124]
	add	w1, w0, 4
	adrp	x0, a20
	add	x0, x0, :lo12:a20
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 140]
	ldr	w0, [sp, 96]
	add	w1, w0, 1
	adrp	x0, a13
	add	x0, x0, :lo12:a13
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 112]
	ldr	w0, [sp, 100]
	add	w1, w0, 2
	adrp	x0, a14
	add	x0, x0, :lo12:a14
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 116]
	ldr	w0, [sp, 104]
	add	w1, w0, 3
	adrp	x0, a15
	add	x0, x0, :lo12:a15
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 120]
	ldr	w0, [sp, 108]
	add	w1, w0, 4
	adrp	x0, a16
	add	x0, x0, :lo12:a16
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 124]
	ldr	w0, [sp, 80]
	add	w1, w0, 1
	adrp	x0, a9
	add	x0, x0, :lo12:a9
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 96]
	ldr	w0, [sp, 84]
	add	w1, w0, 2
	adrp	x0, a10
	add	x0, x0, :lo12:a10
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 100]
	ldr	w0, [sp, 88]
	add	w1, w0, 3
	adrp	x0, a11
	add	x0, x0, :lo12:a11
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 104]
	ldr	w0, [sp, 92]
	add	w1, w0, 4
	adrp	x0, a12
	add	x0, x0, :lo12:a12
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 108]
	ldr	w0, [sp, 64]
	add	w1, w0, 1
	adrp	x0, a5
	add	x0, x0, :lo12:a5
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 80]
	ldr	w0, [sp, 68]
	add	w1, w0, 2
	adrp	x0, a6
	add	x0, x0, :lo12:a6
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 84]
	ldr	w0, [sp, 72]
	add	w1, w0, 3
	adrp	x0, a7
	add	x0, x0, :lo12:a7
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 88]
	ldr	w0, [sp, 76]
	add	w1, w0, 4
	adrp	x0, a8
	add	x0, x0, :lo12:a8
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 92]
	ldr	w0, [sp, 48]
	add	w1, w0, 1
	adrp	x0, a1
	add	x0, x0, :lo12:a1
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 64]
	ldr	w0, [sp, 52]
	add	w1, w0, 2
	adrp	x0, a2
	add	x0, x0, :lo12:a2
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 68]
	ldr	w0, [sp, 56]
	add	w1, w0, 3
	adrp	x0, a3
	add	x0, x0, :lo12:a3
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 72]
	ldr	w0, [sp, 60]
	add	w1, w0, 4
	adrp	x0, a4
	add	x0, x0, :lo12:a4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	w0, [sp, 48]
	add	w1, w0, 1
	adrp	x0, a1
	add	x0, x0, :lo12:a1
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 64]
	ldr	w0, [sp, 52]
	add	w1, w0, 2
	adrp	x0, a2
	add	x0, x0, :lo12:a2
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 68]
	ldr	w0, [sp, 56]
	add	w1, w0, 3
	adrp	x0, a3
	add	x0, x0, :lo12:a3
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 72]
	ldr	w0, [sp, 60]
	add	w1, w0, 4
	adrp	x0, a4
	add	x0, x0, :lo12:a4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	w1, [sp, 44]
	ldr	w0, [sp, 48]
	add	w1, w1, w0
	ldr	w0, [sp, 52]
	add	w1, w1, w0
	ldr	w0, [sp, 56]
	add	w1, w1, w0
	ldr	w0, [sp, 60]
	add	w1, w1, w0
	ldr	w0, [sp, 64]
	sub	w1, w1, w0
	ldr	w0, [sp, 68]
	sub	w1, w1, w0
	ldr	w0, [sp, 72]
	sub	w1, w1, w0
	ldr	w0, [sp, 76]
	sub	w1, w1, w0
	ldr	w0, [sp, 80]
	add	w1, w1, w0
	ldr	w0, [sp, 84]
	add	w1, w1, w0
	ldr	w0, [sp, 88]
	add	w1, w1, w0
	ldr	w0, [sp, 92]
	add	w1, w1, w0
	ldr	w0, [sp, 96]
	sub	w1, w1, w0
	ldr	w0, [sp, 100]
	sub	w1, w1, w0
	ldr	w0, [sp, 104]
	sub	w1, w1, w0
	ldr	w0, [sp, 108]
	sub	w1, w1, w0
	ldr	w0, [sp, 112]
	add	w1, w1, w0
	ldr	w0, [sp, 116]
	add	w1, w1, w0
	ldr	w0, [sp, 120]
	add	w1, w1, w0
	ldr	w0, [sp, 124]
	add	w1, w1, w0
	ldr	w0, [sp, 128]
	sub	w1, w1, w0
	ldr	w0, [sp, 132]
	sub	w1, w1, w0
	ldr	w0, [sp, 136]
	sub	w1, w1, w0
	ldr	w0, [sp, 140]
	sub	w1, w1, w0
	ldr	w0, [sp, 144]
	add	w1, w1, w0
	ldr	w0, [sp, 148]
	add	w1, w1, w0
	ldr	w0, [sp, 152]
	add	w1, w1, w0
	ldr	w0, [sp, 156]
	add	w1, w1, w0
	ldr	w0, [sp, 160]
	sub	w1, w1, w0
	ldr	w0, [sp, 164]
	sub	w1, w1, w0
	ldr	w0, [sp, 168]
	sub	w1, w1, w0
	ldr	w0, [sp, 172]
	sub	w1, w1, w0
	ldr	w0, [sp, 176]
	add	w1, w1, w0
	ldr	w0, [sp, 180]
	add	w1, w1, w0
	ldr	w0, [sp, 184]
	add	w1, w1, w0
	ldr	w0, [sp, 188]
	add	w1, w1, w0
	adrp	x0, a1
	add	x0, x0, :lo12:a1
	ldr	w0, [x0]
	add	w1, w1, w0
	adrp	x0, a2
	add	x0, x0, :lo12:a2
	ldr	w0, [x0]
	sub	w1, w1, w0
	adrp	x0, a3
	add	x0, x0, :lo12:a3
	ldr	w0, [x0]
	add	w1, w1, w0
	adrp	x0, a4
	add	x0, x0, :lo12:a4
	ldr	w0, [x0]
	sub	w1, w1, w0
	adrp	x0, a5
	add	x0, x0, :lo12:a5
	ldr	w0, [x0]
	add	w1, w1, w0
	adrp	x0, a6
	add	x0, x0, :lo12:a6
	ldr	w0, [x0]
	sub	w1, w1, w0
	adrp	x0, a7
	add	x0, x0, :lo12:a7
	ldr	w0, [x0]
	add	w1, w1, w0
	adrp	x0, a8
	add	x0, x0, :lo12:a8
	ldr	w0, [x0]
	sub	w1, w1, w0
	adrp	x0, a9
	add	x0, x0, :lo12:a9
	ldr	w0, [x0]
	add	w1, w1, w0
	adrp	x0, a10
	add	x0, x0, :lo12:a10
	ldr	w0, [x0]
	sub	w1, w1, w0
	adrp	x0, a11
	add	x0, x0, :lo12:a11
	ldr	w0, [x0]
	add	w1, w1, w0
	adrp	x0, a12
	add	x0, x0, :lo12:a12
	ldr	w0, [x0]
	sub	w1, w1, w0
	adrp	x0, a13
	add	x0, x0, :lo12:a13
	ldr	w0, [x0]
	add	w1, w1, w0
	adrp	x0, a14
	add	x0, x0, :lo12:a14
	ldr	w0, [x0]
	sub	w1, w1, w0
	adrp	x0, a15
	add	x0, x0, :lo12:a15
	ldr	w0, [x0]
	add	w1, w1, w0
	adrp	x0, a16
	add	x0, x0, :lo12:a16
	ldr	w0, [x0]
	sub	w1, w1, w0
	adrp	x0, a17
	add	x0, x0, :lo12:a17
	ldr	w0, [x0]
	add	w1, w1, w0
	adrp	x0, a18
	add	x0, x0, :lo12:a18
	ldr	w0, [x0]
	sub	w1, w1, w0
	adrp	x0, a19
	add	x0, x0, :lo12:a19
	ldr	w0, [x0]
	add	w1, w1, w0
	adrp	x0, a20
	add	x0, x0, :lo12:a20
	ldr	w0, [x0]
	sub	w1, w1, w0
	adrp	x0, a21
	add	x0, x0, :lo12:a21
	ldr	w0, [x0]
	add	w1, w1, w0
	adrp	x0, a22
	add	x0, x0, :lo12:a22
	ldr	w0, [x0]
	sub	w1, w1, w0
	adrp	x0, a23
	add	x0, x0, :lo12:a23
	ldr	w0, [x0]
	add	w1, w1, w0
	adrp	x0, a24
	add	x0, x0, :lo12:a24
	ldr	w0, [x0]
	sub	w1, w1, w0
	adrp	x0, a25
	add	x0, x0, :lo12:a25
	ldr	w0, [x0]
	add	w1, w1, w0
	adrp	x0, a26
	add	x0, x0, :lo12:a26
	ldr	w0, [x0]
	sub	w1, w1, w0
	adrp	x0, a27
	add	x0, x0, :lo12:a27
	ldr	w0, [x0]
	add	w1, w1, w0
	adrp	x0, a28
	add	x0, x0, :lo12:a28
	ldr	w0, [x0]
	sub	w1, w1, w0
	adrp	x0, a29
	add	x0, x0, :lo12:a29
	ldr	w0, [x0]
	add	w1, w1, w0
	adrp	x0, a30
	add	x0, x0, :lo12:a30
	ldr	w0, [x0]
	sub	w1, w1, w0
	adrp	x0, a31
	add	x0, x0, :lo12:a31
	ldr	w0, [x0]
	add	w1, w1, w0
	adrp	x0, a32
	add	x0, x0, :lo12:a32
	ldr	w0, [x0]
	sub	w0, w1, w0
	ldp	x29, x30, [sp], 192
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z4funcii, .-_Z4funcii
	.align	2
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
	bl	getint
	str	w0, [sp, 24]
	ldr	w0, [sp, 24]
	add	w0, w0, 18
	str	w0, [sp, 28]
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 24]
	bl	_Z4funcii
	str	w0, [sp, 24]
	ldr	w0, [sp, 24]
	bl	putint
	ldr	w0, [sp, 24]
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
