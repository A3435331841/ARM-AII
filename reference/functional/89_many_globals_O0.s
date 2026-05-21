	.arch armv8-a
	.file	"89_many_globals.cpp"
	.text
	.global	a0
	.bss
	.align	2
	.type	a0, %object
	.size	a0, 4
a0:
	.zero	4
	.global	a1
	.align	2
	.type	a1, %object
	.size	a1, 4
a1:
	.zero	4
	.global	a2
	.align	2
	.type	a2, %object
	.size	a2, 4
a2:
	.zero	4
	.global	a3
	.align	2
	.type	a3, %object
	.size	a3, 4
a3:
	.zero	4
	.global	a4
	.align	2
	.type	a4, %object
	.size	a4, 4
a4:
	.zero	4
	.global	a5
	.align	2
	.type	a5, %object
	.size	a5, 4
a5:
	.zero	4
	.global	a6
	.align	2
	.type	a6, %object
	.size	a6, 4
a6:
	.zero	4
	.global	a7
	.align	2
	.type	a7, %object
	.size	a7, 4
a7:
	.zero	4
	.global	a8
	.align	2
	.type	a8, %object
	.size	a8, 4
a8:
	.zero	4
	.global	a9
	.align	2
	.type	a9, %object
	.size	a9, 4
a9:
	.zero	4
	.global	a10
	.align	2
	.type	a10, %object
	.size	a10, 4
a10:
	.zero	4
	.global	a11
	.align	2
	.type	a11, %object
	.size	a11, 4
a11:
	.zero	4
	.global	a12
	.align	2
	.type	a12, %object
	.size	a12, 4
a12:
	.zero	4
	.global	a13
	.align	2
	.type	a13, %object
	.size	a13, 4
a13:
	.zero	4
	.global	a14
	.align	2
	.type	a14, %object
	.size	a14, 4
a14:
	.zero	4
	.global	a15
	.align	2
	.type	a15, %object
	.size	a15, 4
a15:
	.zero	4
	.global	a16
	.align	2
	.type	a16, %object
	.size	a16, 4
a16:
	.zero	4
	.global	a17
	.align	2
	.type	a17, %object
	.size	a17, 4
a17:
	.zero	4
	.global	a18
	.align	2
	.type	a18, %object
	.size	a18, 4
a18:
	.zero	4
	.global	a19
	.align	2
	.type	a19, %object
	.size	a19, 4
a19:
	.zero	4
	.global	a20
	.align	2
	.type	a20, %object
	.size	a20, 4
a20:
	.zero	4
	.global	a21
	.align	2
	.type	a21, %object
	.size	a21, 4
a21:
	.zero	4
	.global	a22
	.align	2
	.type	a22, %object
	.size	a22, 4
a22:
	.zero	4
	.global	a23
	.align	2
	.type	a23, %object
	.size	a23, 4
a23:
	.zero	4
	.global	a24
	.align	2
	.type	a24, %object
	.size	a24, 4
a24:
	.zero	4
	.global	a25
	.align	2
	.type	a25, %object
	.size	a25, 4
a25:
	.zero	4
	.global	a26
	.align	2
	.type	a26, %object
	.size	a26, 4
a26:
	.zero	4
	.global	a27
	.align	2
	.type	a27, %object
	.size	a27, 4
a27:
	.zero	4
	.global	a28
	.align	2
	.type	a28, %object
	.size	a28, 4
a28:
	.zero	4
	.global	a29
	.align	2
	.type	a29, %object
	.size	a29, 4
a29:
	.zero	4
	.global	a30
	.align	2
	.type	a30, %object
	.size	a30, 4
a30:
	.zero	4
	.global	a31
	.align	2
	.type	a31, %object
	.size	a31, 4
a31:
	.zero	4
	.global	a32
	.align	2
	.type	a32, %object
	.size	a32, 4
a32:
	.zero	4
	.global	a33
	.align	2
	.type	a33, %object
	.size	a33, 4
a33:
	.zero	4
	.global	a34
	.align	2
	.type	a34, %object
	.size	a34, 4
a34:
	.zero	4
	.global	a35
	.align	2
	.type	a35, %object
	.size	a35, 4
a35:
	.zero	4
	.global	a36
	.align	2
	.type	a36, %object
	.size	a36, 4
a36:
	.zero	4
	.global	a37
	.align	2
	.type	a37, %object
	.size	a37, 4
a37:
	.zero	4
	.global	a38
	.align	2
	.type	a38, %object
	.size	a38, 4
a38:
	.zero	4
	.global	a39
	.align	2
	.type	a39, %object
	.size	a39, 4
a39:
	.zero	4
	.text
	.align	2
	.global	_Z10testParam8iiiiiiii
	.type	_Z10testParam8iiiiiiii, %function
_Z10testParam8iiiiiiii:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	w0, [sp, 28]
	str	w1, [sp, 24]
	str	w2, [sp, 20]
	str	w3, [sp, 16]
	str	w4, [sp, 12]
	str	w5, [sp, 8]
	str	w6, [sp, 4]
	str	w7, [sp]
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 24]
	add	w1, w1, w0
	ldr	w0, [sp, 20]
	add	w1, w1, w0
	ldr	w0, [sp, 16]
	add	w1, w1, w0
	ldr	w0, [sp, 12]
	add	w1, w1, w0
	ldr	w0, [sp, 8]
	add	w1, w1, w0
	ldr	w0, [sp, 4]
	add	w1, w1, w0
	ldr	w0, [sp]
	add	w0, w1, w0
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z10testParam8iiiiiiii, .-_Z10testParam8iiiiiiii
	.align	2
	.global	_Z11testParam16iiiiiiiiiiiiiiii
	.type	_Z11testParam16iiiiiiiiiiiiiiii, %function
_Z11testParam16iiiiiiiiiiiiiiii:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	w0, [sp, 28]
	str	w1, [sp, 24]
	str	w2, [sp, 20]
	str	w3, [sp, 16]
	str	w4, [sp, 12]
	str	w5, [sp, 8]
	str	w6, [sp, 4]
	str	w7, [sp]
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 24]
	add	w1, w1, w0
	ldr	w0, [sp, 20]
	add	w1, w1, w0
	ldr	w0, [sp, 16]
	sub	w1, w1, w0
	ldr	w0, [sp, 12]
	sub	w1, w1, w0
	ldr	w0, [sp, 8]
	sub	w1, w1, w0
	ldr	w0, [sp, 4]
	sub	w1, w1, w0
	ldr	w0, [sp]
	sub	w1, w1, w0
	ldr	w0, [sp, 32]
	add	w1, w1, w0
	ldr	w0, [sp, 40]
	add	w1, w1, w0
	ldr	w0, [sp, 48]
	add	w1, w1, w0
	ldr	w0, [sp, 56]
	add	w1, w1, w0
	ldr	w0, [sp, 64]
	add	w1, w1, w0
	ldr	w0, [sp, 72]
	add	w1, w1, w0
	ldr	w0, [sp, 80]
	add	w1, w1, w0
	ldr	w0, [sp, 88]
	add	w0, w1, w0
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z11testParam16iiiiiiiiiiiiiiii, .-_Z11testParam16iiiiiiiiiiiiiiii
	.align	2
	.global	_Z11testParam32iiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii
	.type	_Z11testParam32iiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii, %function
_Z11testParam32iiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii:
.LFB2:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	w0, [sp, 28]
	str	w1, [sp, 24]
	str	w2, [sp, 20]
	str	w3, [sp, 16]
	str	w4, [sp, 12]
	str	w5, [sp, 8]
	str	w6, [sp, 4]
	str	w7, [sp]
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 24]
	add	w1, w1, w0
	ldr	w0, [sp, 20]
	add	w1, w1, w0
	ldr	w0, [sp, 16]
	add	w1, w1, w0
	ldr	w0, [sp, 12]
	add	w1, w1, w0
	ldr	w0, [sp, 8]
	add	w1, w1, w0
	ldr	w0, [sp, 4]
	add	w1, w1, w0
	ldr	w0, [sp]
	add	w1, w1, w0
	ldr	w0, [sp, 32]
	add	w1, w1, w0
	ldr	w0, [sp, 40]
	add	w1, w1, w0
	ldr	w0, [sp, 48]
	add	w1, w1, w0
	ldr	w0, [sp, 56]
	add	w1, w1, w0
	ldr	w0, [sp, 64]
	add	w1, w1, w0
	ldr	w0, [sp, 72]
	add	w1, w1, w0
	ldr	w0, [sp, 80]
	add	w1, w1, w0
	ldr	w0, [sp, 88]
	add	w1, w1, w0
	ldr	w0, [sp, 96]
	add	w1, w1, w0
	ldr	w0, [sp, 104]
	add	w1, w1, w0
	ldr	w0, [sp, 112]
	sub	w1, w1, w0
	ldr	w0, [sp, 120]
	sub	w1, w1, w0
	ldr	w0, [sp, 128]
	sub	w1, w1, w0
	ldr	w0, [sp, 136]
	sub	w1, w1, w0
	ldr	w0, [sp, 144]
	sub	w1, w1, w0
	ldr	w0, [sp, 152]
	add	w1, w1, w0
	ldr	w0, [sp, 160]
	add	w1, w1, w0
	ldr	w0, [sp, 168]
	add	w1, w1, w0
	ldr	w0, [sp, 176]
	add	w1, w1, w0
	ldr	w0, [sp, 184]
	add	w1, w1, w0
	ldr	w0, [sp, 192]
	add	w1, w1, w0
	ldr	w0, [sp, 200]
	add	w1, w1, w0
	ldr	w0, [sp, 208]
	add	w1, w1, w0
	ldr	w0, [sp, 216]
	add	w0, w1, w0
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z11testParam32iiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii, .-_Z11testParam32iiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii
	.align	2
	.global	main
	.type	main, %function
main:
.LFB3:
	.cfi_startproc
	sub	sp, sp, #304
	.cfi_def_cfa_offset 304
	stp	x29, x30, [sp, 192]
	.cfi_offset 29, -112
	.cfi_offset 30, -104
	add	x29, sp, 192
	stp	x19, x20, [sp, 208]
	stp	x21, x22, [sp, 224]
	stp	x23, x24, [sp, 240]
	stp	x25, x26, [sp, 256]
	stp	x27, x28, [sp, 272]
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
	adrp	x0, a0
	add	x0, x0, :lo12:a0
	str	wzr, [x0]
	adrp	x0, a1
	add	x0, x0, :lo12:a1
	mov	w1, 1
	str	w1, [x0]
	adrp	x0, a2
	add	x0, x0, :lo12:a2
	mov	w1, 2
	str	w1, [x0]
	adrp	x0, a3
	add	x0, x0, :lo12:a3
	mov	w1, 3
	str	w1, [x0]
	adrp	x0, a4
	add	x0, x0, :lo12:a4
	mov	w1, 4
	str	w1, [x0]
	adrp	x0, a5
	add	x0, x0, :lo12:a5
	mov	w1, 5
	str	w1, [x0]
	adrp	x0, a6
	add	x0, x0, :lo12:a6
	mov	w1, 6
	str	w1, [x0]
	adrp	x0, a7
	add	x0, x0, :lo12:a7
	mov	w1, 7
	str	w1, [x0]
	adrp	x0, a8
	add	x0, x0, :lo12:a8
	mov	w1, 8
	str	w1, [x0]
	adrp	x0, a9
	add	x0, x0, :lo12:a9
	mov	w1, 9
	str	w1, [x0]
	adrp	x0, a10
	add	x0, x0, :lo12:a10
	str	wzr, [x0]
	adrp	x0, a11
	add	x0, x0, :lo12:a11
	mov	w1, 1
	str	w1, [x0]
	adrp	x0, a12
	add	x0, x0, :lo12:a12
	mov	w1, 2
	str	w1, [x0]
	adrp	x0, a13
	add	x0, x0, :lo12:a13
	mov	w1, 3
	str	w1, [x0]
	adrp	x0, a14
	add	x0, x0, :lo12:a14
	mov	w1, 4
	str	w1, [x0]
	adrp	x0, a15
	add	x0, x0, :lo12:a15
	mov	w1, 5
	str	w1, [x0]
	adrp	x0, a16
	add	x0, x0, :lo12:a16
	mov	w1, 6
	str	w1, [x0]
	adrp	x0, a17
	add	x0, x0, :lo12:a17
	mov	w1, 7
	str	w1, [x0]
	adrp	x0, a18
	add	x0, x0, :lo12:a18
	mov	w1, 8
	str	w1, [x0]
	adrp	x0, a19
	add	x0, x0, :lo12:a19
	mov	w1, 9
	str	w1, [x0]
	adrp	x0, a20
	add	x0, x0, :lo12:a20
	str	wzr, [x0]
	adrp	x0, a21
	add	x0, x0, :lo12:a21
	mov	w1, 1
	str	w1, [x0]
	adrp	x0, a22
	add	x0, x0, :lo12:a22
	mov	w1, 2
	str	w1, [x0]
	adrp	x0, a23
	add	x0, x0, :lo12:a23
	mov	w1, 3
	str	w1, [x0]
	adrp	x0, a24
	add	x0, x0, :lo12:a24
	mov	w1, 4
	str	w1, [x0]
	adrp	x0, a25
	add	x0, x0, :lo12:a25
	mov	w1, 5
	str	w1, [x0]
	adrp	x0, a26
	add	x0, x0, :lo12:a26
	mov	w1, 6
	str	w1, [x0]
	adrp	x0, a27
	add	x0, x0, :lo12:a27
	mov	w1, 7
	str	w1, [x0]
	adrp	x0, a28
	add	x0, x0, :lo12:a28
	mov	w1, 8
	str	w1, [x0]
	adrp	x0, a29
	add	x0, x0, :lo12:a29
	mov	w1, 9
	str	w1, [x0]
	adrp	x0, a30
	add	x0, x0, :lo12:a30
	str	wzr, [x0]
	adrp	x0, a31
	add	x0, x0, :lo12:a31
	mov	w1, 1
	str	w1, [x0]
	adrp	x0, a32
	add	x0, x0, :lo12:a32
	mov	w1, 4
	str	w1, [x0]
	adrp	x0, a33
	add	x0, x0, :lo12:a33
	mov	w1, 5
	str	w1, [x0]
	adrp	x0, a34
	add	x0, x0, :lo12:a34
	mov	w1, 6
	str	w1, [x0]
	adrp	x0, a35
	add	x0, x0, :lo12:a35
	mov	w1, 7
	str	w1, [x0]
	adrp	x0, a36
	add	x0, x0, :lo12:a36
	mov	w1, 8
	str	w1, [x0]
	adrp	x0, a37
	add	x0, x0, :lo12:a37
	mov	w1, 9
	str	w1, [x0]
	adrp	x0, a38
	add	x0, x0, :lo12:a38
	str	wzr, [x0]
	adrp	x0, a39
	add	x0, x0, :lo12:a39
	mov	w1, 1
	str	w1, [x0]
	adrp	x0, a0
	add	x0, x0, :lo12:a0
	ldr	w8, [x0]
	adrp	x0, a1
	add	x0, x0, :lo12:a1
	ldr	w1, [x0]
	adrp	x0, a2
	add	x0, x0, :lo12:a2
	ldr	w2, [x0]
	adrp	x0, a3
	add	x0, x0, :lo12:a3
	ldr	w3, [x0]
	adrp	x0, a4
	add	x0, x0, :lo12:a4
	ldr	w4, [x0]
	adrp	x0, a5
	add	x0, x0, :lo12:a5
	ldr	w5, [x0]
	adrp	x0, a6
	add	x0, x0, :lo12:a6
	ldr	w6, [x0]
	adrp	x0, a7
	add	x0, x0, :lo12:a7
	ldr	w0, [x0]
	mov	w7, w0
	mov	w0, w8
	bl	_Z10testParam8iiiiiiii
	mov	w1, w0
	adrp	x0, a0
	add	x0, x0, :lo12:a0
	str	w1, [x0]
	adrp	x0, a0
	add	x0, x0, :lo12:a0
	ldr	w0, [x0]
	bl	putint
	adrp	x0, a32
	add	x0, x0, :lo12:a32
	ldr	w8, [x0]
	adrp	x0, a33
	add	x0, x0, :lo12:a33
	ldr	w9, [x0]
	adrp	x0, a34
	add	x0, x0, :lo12:a34
	ldr	w10, [x0]
	adrp	x0, a35
	add	x0, x0, :lo12:a35
	ldr	w11, [x0]
	adrp	x0, a36
	add	x0, x0, :lo12:a36
	ldr	w12, [x0]
	adrp	x0, a37
	add	x0, x0, :lo12:a37
	ldr	w13, [x0]
	adrp	x0, a38
	add	x0, x0, :lo12:a38
	ldr	w14, [x0]
	adrp	x0, a39
	add	x0, x0, :lo12:a39
	ldr	w15, [x0]
	adrp	x0, a8
	add	x0, x0, :lo12:a8
	ldr	w0, [x0]
	adrp	x1, a9
	add	x1, x1, :lo12:a9
	ldr	w1, [x1]
	adrp	x2, a10
	add	x2, x2, :lo12:a10
	ldr	w2, [x2]
	adrp	x3, a11
	add	x3, x3, :lo12:a11
	ldr	w3, [x3]
	adrp	x4, a12
	add	x4, x4, :lo12:a12
	ldr	w4, [x4]
	adrp	x5, a13
	add	x5, x5, :lo12:a13
	ldr	w5, [x5]
	adrp	x6, a14
	add	x6, x6, :lo12:a14
	ldr	w6, [x6]
	adrp	x7, a15
	add	x7, x7, :lo12:a15
	ldr	w7, [x7]
	str	w7, [sp, 56]
	str	w6, [sp, 48]
	str	w5, [sp, 40]
	str	w4, [sp, 32]
	str	w3, [sp, 24]
	str	w2, [sp, 16]
	str	w1, [sp, 8]
	str	w0, [sp]
	mov	w7, w15
	mov	w6, w14
	mov	w5, w13
	mov	w4, w12
	mov	w3, w11
	mov	w2, w10
	mov	w1, w9
	mov	w0, w8
	bl	_Z11testParam16iiiiiiiiiiiiiiii
	mov	w1, w0
	adrp	x0, a0
	add	x0, x0, :lo12:a0
	str	w1, [x0]
	adrp	x0, a0
	add	x0, x0, :lo12:a0
	ldr	w0, [x0]
	bl	putint
	adrp	x0, a0
	add	x0, x0, :lo12:a0
	ldr	w24, [x0]
	adrp	x0, a1
	add	x0, x0, :lo12:a1
	ldr	w25, [x0]
	adrp	x0, a2
	add	x0, x0, :lo12:a2
	ldr	w26, [x0]
	adrp	x0, a3
	add	x0, x0, :lo12:a3
	ldr	w27, [x0]
	adrp	x0, a4
	add	x0, x0, :lo12:a4
	ldr	w28, [x0]
	adrp	x0, a5
	add	x0, x0, :lo12:a5
	ldr	w30, [x0]
	adrp	x0, a6
	add	x0, x0, :lo12:a6
	ldr	w0, [x0]
	str	w0, [sp, 296]
	adrp	x0, a7
	add	x0, x0, :lo12:a7
	ldr	w1, [x0]
	str	w1, [sp, 300]
	adrp	x0, a8
	add	x0, x0, :lo12:a8
	ldr	w2, [x0]
	adrp	x0, a9
	add	x0, x0, :lo12:a9
	ldr	w3, [x0]
	adrp	x0, a10
	add	x0, x0, :lo12:a10
	ldr	w4, [x0]
	adrp	x0, a11
	add	x0, x0, :lo12:a11
	ldr	w5, [x0]
	adrp	x0, a12
	add	x0, x0, :lo12:a12
	ldr	w6, [x0]
	adrp	x0, a13
	add	x0, x0, :lo12:a13
	ldr	w7, [x0]
	adrp	x0, a14
	add	x0, x0, :lo12:a14
	ldr	w8, [x0]
	adrp	x0, a15
	add	x0, x0, :lo12:a15
	ldr	w9, [x0]
	adrp	x0, a16
	add	x0, x0, :lo12:a16
	ldr	w10, [x0]
	adrp	x0, a17
	add	x0, x0, :lo12:a17
	ldr	w11, [x0]
	adrp	x0, a18
	add	x0, x0, :lo12:a18
	ldr	w12, [x0]
	adrp	x0, a19
	add	x0, x0, :lo12:a19
	ldr	w13, [x0]
	adrp	x0, a20
	add	x0, x0, :lo12:a20
	ldr	w14, [x0]
	adrp	x0, a21
	add	x0, x0, :lo12:a21
	ldr	w15, [x0]
	adrp	x0, a22
	add	x0, x0, :lo12:a22
	ldr	w16, [x0]
	adrp	x0, a23
	add	x0, x0, :lo12:a23
	ldr	w17, [x0]
	adrp	x0, a24
	add	x0, x0, :lo12:a24
	ldr	w18, [x0]
	adrp	x0, a25
	add	x0, x0, :lo12:a25
	ldr	w19, [x0]
	adrp	x0, a26
	add	x0, x0, :lo12:a26
	ldr	w20, [x0]
	adrp	x0, a27
	add	x0, x0, :lo12:a27
	ldr	w21, [x0]
	adrp	x0, a28
	add	x0, x0, :lo12:a28
	ldr	w22, [x0]
	adrp	x0, a29
	add	x0, x0, :lo12:a29
	ldr	w23, [x0]
	adrp	x0, a30
	add	x0, x0, :lo12:a30
	ldr	w1, [x0]
	adrp	x0, a31
	add	x0, x0, :lo12:a31
	ldr	w0, [x0]
	str	w0, [sp, 184]
	str	w1, [sp, 176]
	str	w23, [sp, 168]
	str	w22, [sp, 160]
	str	w21, [sp, 152]
	str	w20, [sp, 144]
	str	w19, [sp, 136]
	str	w18, [sp, 128]
	str	w17, [sp, 120]
	str	w16, [sp, 112]
	str	w15, [sp, 104]
	str	w14, [sp, 96]
	str	w13, [sp, 88]
	str	w12, [sp, 80]
	str	w11, [sp, 72]
	str	w10, [sp, 64]
	str	w9, [sp, 56]
	str	w8, [sp, 48]
	str	w7, [sp, 40]
	str	w6, [sp, 32]
	str	w5, [sp, 24]
	str	w4, [sp, 16]
	str	w3, [sp, 8]
	str	w2, [sp]
	ldr	w7, [sp, 300]
	ldr	w6, [sp, 296]
	mov	w5, w30
	mov	w4, w28
	mov	w3, w27
	mov	w2, w26
	mov	w1, w25
	mov	w0, w24
	bl	_Z11testParam32iiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii
	mov	w1, w0
	adrp	x0, a0
	add	x0, x0, :lo12:a0
	str	w1, [x0]
	adrp	x0, a0
	add	x0, x0, :lo12:a0
	ldr	w0, [x0]
	bl	putint
	mov	w0, 0
	ldp	x19, x20, [sp, 208]
	ldp	x21, x22, [sp, 224]
	ldp	x23, x24, [sp, 240]
	ldp	x25, x26, [sp, 256]
	ldp	x27, x28, [sp, 272]
	ldp	x29, x30, [sp, 192]
	add	sp, sp, 304
	.cfi_restore 29
	.cfi_restore 30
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
.LFE3:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
