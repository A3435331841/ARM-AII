	.arch armv8-a
	.file	"89_many_globals.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z10testParam8iiiiiiii
	.type	_Z10testParam8iiiiiiii, %function
_Z10testParam8iiiiiiii:
.LFB0:
	.cfi_startproc
	add	w0, w0, w1
	add	w0, w0, w2
	add	w0, w0, w3
	add	w0, w0, w4
	add	w0, w0, w5
	add	w0, w0, w6
	add	w0, w0, w7
	ret
	.cfi_endproc
.LFE0:
	.size	_Z10testParam8iiiiiiii, .-_Z10testParam8iiiiiiii
	.align	2
	.p2align 4,,11
	.global	_Z11testParam16iiiiiiiiiiiiiiii
	.type	_Z11testParam16iiiiiiiiiiiiiiii, %function
_Z11testParam16iiiiiiiiiiiiiiii:
.LFB1:
	.cfi_startproc
	add	w0, w0, w1
	ldr	w1, [sp, 8]
	add	w0, w0, w2
	ldr	w2, [sp]
	sub	w0, w0, w3
	sub	w0, w0, w4
	sub	w0, w0, w5
	sub	w0, w0, w6
	sub	w0, w0, w7
	add	w0, w0, w2
	ldr	w2, [sp, 16]
	add	w0, w0, w1
	ldr	w1, [sp, 24]
	add	w0, w0, w2
	ldr	w2, [sp, 32]
	add	w0, w0, w1
	ldr	w1, [sp, 40]
	add	w0, w0, w2
	ldr	w2, [sp, 48]
	add	w0, w0, w1
	ldr	w1, [sp, 56]
	add	w0, w0, w2
	add	w0, w0, w1
	ret
	.cfi_endproc
.LFE1:
	.size	_Z11testParam16iiiiiiiiiiiiiiii, .-_Z11testParam16iiiiiiiiiiiiiiii
	.align	2
	.p2align 4,,11
	.global	_Z11testParam32iiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii
	.type	_Z11testParam32iiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii, %function
_Z11testParam32iiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii:
.LFB2:
	.cfi_startproc
	add	w0, w0, w1
	ldr	w1, [sp, 8]
	add	w0, w0, w2
	ldr	w2, [sp]
	add	w0, w0, w3
	add	w0, w0, w4
	add	w0, w0, w5
	add	w0, w0, w6
	add	w0, w0, w7
	add	w0, w0, w2
	ldr	w2, [sp, 16]
	add	w0, w0, w1
	ldr	w1, [sp, 24]
	add	w0, w0, w2
	ldr	w2, [sp, 32]
	add	w0, w0, w1
	ldr	w1, [sp, 40]
	add	w0, w0, w2
	ldr	w2, [sp, 48]
	add	w0, w0, w1
	ldr	w1, [sp, 56]
	add	w0, w0, w2
	ldr	w2, [sp, 64]
	add	w0, w0, w1
	ldr	w1, [sp, 72]
	add	w0, w0, w2
	ldr	w2, [sp, 80]
	add	w0, w0, w1
	ldr	w1, [sp, 88]
	sub	w0, w0, w2
	ldr	w2, [sp, 96]
	sub	w0, w0, w1
	ldr	w1, [sp, 104]
	sub	w0, w0, w2
	ldr	w2, [sp, 112]
	sub	w0, w0, w1
	ldr	w1, [sp, 120]
	sub	w0, w0, w2
	ldr	w2, [sp, 128]
	add	w0, w0, w1
	ldr	w1, [sp, 136]
	add	w0, w0, w2
	ldr	w2, [sp, 144]
	add	w0, w0, w1
	ldr	w1, [sp, 152]
	add	w0, w0, w2
	ldr	w2, [sp, 160]
	add	w0, w0, w1
	ldr	w1, [sp, 168]
	add	w0, w0, w2
	ldr	w2, [sp, 176]
	add	w0, w0, w1
	ldr	w1, [sp, 184]
	add	w0, w0, w2
	add	w0, w0, w1
	ret
	.cfi_endproc
.LFE2:
	.size	_Z11testParam32iiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii, .-_Z11testParam32iiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	w7, 4
	mov	w6, 5
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -16
	.cfi_offset 20, -8
	adrp	x20, .LANCHOR0
	add	x19, x20, :lo12:.LANCHOR0
	mov	w5, 6
	mov	w4, 7
	mov	w3, 8
	mov	w9, 2
	mov	w8, 3
	mov	w1, 1
	mov	w2, 9
	str	w1, [x20, #:lo12:.LANCHOR0]
	stp	w9, w8, [x19, 4]
	mov	w0, 28
	stp	w7, w6, [x19, 12]
	stp	w5, w4, [x19, 20]
	stp	w3, w2, [x19, 28]
	stp	wzr, w1, [x19, 36]
	stp	w9, w8, [x19, 44]
	stp	w7, w6, [x19, 52]
	stp	w5, w4, [x19, 60]
	stp	w3, w2, [x19, 68]
	stp	wzr, w1, [x19, 76]
	stp	w9, w8, [x19, 84]
	stp	w7, w6, [x19, 92]
	stp	w5, w4, [x19, 100]
	stp	w3, w2, [x19, 108]
	stp	wzr, w1, [x19, 116]
	stp	w7, w6, [x19, 124]
	stp	w5, w4, [x19, 132]
	stp	w3, w2, [x19, 140]
	stp	wzr, w1, [x19, 148]
	str	w0, [x19, 156]
	bl	putint
	ldp	w0, w1, [x19, 124]
	ldr	w2, [x19, 132]
	add	w0, w0, w1
	add	w0, w0, w2
	ldp	w1, w2, [x19, 136]
	sub	w0, w0, w1
	sub	w0, w0, w2
	ldp	w1, w2, [x19, 144]
	sub	w0, w0, w1
	ldr	w1, [x19, 152]
	sub	w0, w0, w2
	ldr	w2, [x19, 28]
	sub	w0, w0, w1
	add	w0, w0, w2
	ldp	w1, w2, [x19, 32]
	add	w0, w0, w1
	add	w0, w0, w2
	ldp	w1, w2, [x19, 40]
	add	w0, w0, w1
	add	w0, w0, w2
	ldp	w1, w2, [x19, 48]
	add	w0, w0, w1
	ldr	w1, [x19, 56]
	add	w0, w0, w2
	add	w0, w0, w1
	str	w0, [x19, 156]
	bl	putint
	ldr	w1, [x20, #:lo12:.LANCHOR0]
	ldr	w0, [x19, 156]
	ldr	w2, [x19, 4]
	add	w0, w0, w1
	add	w0, w0, w2
	ldp	w1, w2, [x19, 8]
	add	w0, w0, w1
	add	w0, w0, w2
	ldp	w1, w2, [x19, 16]
	add	w0, w0, w1
	add	w0, w0, w2
	ldp	w1, w2, [x19, 24]
	add	w0, w0, w1
	add	w0, w0, w2
	ldp	w1, w2, [x19, 32]
	add	w0, w0, w1
	add	w0, w0, w2
	ldp	w1, w2, [x19, 40]
	add	w0, w0, w1
	add	w0, w0, w2
	ldp	w1, w2, [x19, 48]
	add	w0, w0, w1
	add	w0, w0, w2
	ldp	w1, w2, [x19, 56]
	add	w0, w0, w1
	add	w0, w0, w2
	ldp	w1, w2, [x19, 64]
	add	w0, w0, w1
	sub	w0, w0, w2
	ldp	w1, w2, [x19, 72]
	sub	w0, w0, w1
	sub	w0, w0, w2
	ldp	w1, w2, [x19, 80]
	sub	w0, w0, w1
	sub	w0, w0, w2
	ldp	w1, w2, [x19, 88]
	add	w0, w0, w1
	add	w0, w0, w2
	ldp	w1, w2, [x19, 96]
	add	w0, w0, w1
	add	w0, w0, w2
	ldp	w1, w2, [x19, 104]
	add	w0, w0, w1
	add	w0, w0, w2
	ldp	w1, w2, [x19, 112]
	add	w0, w0, w1
	ldr	w1, [x19, 120]
	add	w0, w0, w2
	add	w0, w0, w1
	str	w0, [x19, 156]
	bl	putint
	mov	w0, 0
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.global	a39
	.global	a38
	.global	a37
	.global	a36
	.global	a35
	.global	a34
	.global	a33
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
	.global	a0
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	a1, %object
	.size	a1, 4
a1:
	.zero	4
	.type	a2, %object
	.size	a2, 4
a2:
	.zero	4
	.type	a3, %object
	.size	a3, 4
a3:
	.zero	4
	.type	a4, %object
	.size	a4, 4
a4:
	.zero	4
	.type	a5, %object
	.size	a5, 4
a5:
	.zero	4
	.type	a6, %object
	.size	a6, 4
a6:
	.zero	4
	.type	a7, %object
	.size	a7, 4
a7:
	.zero	4
	.type	a8, %object
	.size	a8, 4
a8:
	.zero	4
	.type	a9, %object
	.size	a9, 4
a9:
	.zero	4
	.type	a10, %object
	.size	a10, 4
a10:
	.zero	4
	.type	a11, %object
	.size	a11, 4
a11:
	.zero	4
	.type	a12, %object
	.size	a12, 4
a12:
	.zero	4
	.type	a13, %object
	.size	a13, 4
a13:
	.zero	4
	.type	a14, %object
	.size	a14, 4
a14:
	.zero	4
	.type	a15, %object
	.size	a15, 4
a15:
	.zero	4
	.type	a16, %object
	.size	a16, 4
a16:
	.zero	4
	.type	a17, %object
	.size	a17, 4
a17:
	.zero	4
	.type	a18, %object
	.size	a18, 4
a18:
	.zero	4
	.type	a19, %object
	.size	a19, 4
a19:
	.zero	4
	.type	a20, %object
	.size	a20, 4
a20:
	.zero	4
	.type	a21, %object
	.size	a21, 4
a21:
	.zero	4
	.type	a22, %object
	.size	a22, 4
a22:
	.zero	4
	.type	a23, %object
	.size	a23, 4
a23:
	.zero	4
	.type	a24, %object
	.size	a24, 4
a24:
	.zero	4
	.type	a25, %object
	.size	a25, 4
a25:
	.zero	4
	.type	a26, %object
	.size	a26, 4
a26:
	.zero	4
	.type	a27, %object
	.size	a27, 4
a27:
	.zero	4
	.type	a28, %object
	.size	a28, 4
a28:
	.zero	4
	.type	a29, %object
	.size	a29, 4
a29:
	.zero	4
	.type	a30, %object
	.size	a30, 4
a30:
	.zero	4
	.type	a31, %object
	.size	a31, 4
a31:
	.zero	4
	.type	a32, %object
	.size	a32, 4
a32:
	.zero	4
	.type	a33, %object
	.size	a33, 4
a33:
	.zero	4
	.type	a34, %object
	.size	a34, 4
a34:
	.zero	4
	.type	a35, %object
	.size	a35, 4
a35:
	.zero	4
	.type	a36, %object
	.size	a36, 4
a36:
	.zero	4
	.type	a37, %object
	.size	a37, 4
a37:
	.zero	4
	.type	a38, %object
	.size	a38, 4
a38:
	.zero	4
	.type	a39, %object
	.size	a39, 4
a39:
	.zero	4
	.type	a0, %object
	.size	a0, 4
a0:
	.zero	4
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
