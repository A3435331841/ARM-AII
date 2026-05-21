	.arch armv8-a
	.file	"h-5-02.cpp"
	.text
	.global	n
	.data
	.align	2
	.type	n, %object
	.size	n, 4
n:
	.word	1400
	.global	A
	.bss
	.align	3
	.type	A, %object
	.size	A, 7840000
A:
	.zero	7840000
	.global	b
	.align	3
	.type	b, %object
	.size	b, 5600
b:
	.zero	5600
	.global	x
	.align	3
	.type	x, %object
	.size	x, 5600
x:
	.zero	5600
	.global	y
	.align	3
	.type	y, %object
	.size	y, 5600
y:
	.zero	5600
	.text
	.align	2
	.global	_Z13kernel_ludcmpiPA1400_iPiS1_S1_
	.type	_Z13kernel_ludcmpiPA1400_iPiS1_S1_, %function
_Z13kernel_ludcmpiPA1400_iPiS1_S1_:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #64
	.cfi_def_cfa_offset 64
	str	w0, [sp, 44]
	str	x1, [sp, 32]
	str	x2, [sp, 24]
	str	x3, [sp, 16]
	str	x4, [sp, 8]
	str	wzr, [sp, 48]
	b	.L2
.L11:
	str	wzr, [sp, 52]
	b	.L3
.L6:
	ldrsw	x1, [sp, 48]
	mov	x0, 5600
	mul	x0, x1, x0
	ldr	x1, [sp, 32]
	add	x0, x1, x0
	ldrsw	x1, [sp, 52]
	ldr	w0, [x0, x1, lsl 2]
	str	w0, [sp, 60]
	str	wzr, [sp, 56]
	b	.L4
.L5:
	ldrsw	x1, [sp, 48]
	mov	x0, 5600
	mul	x0, x1, x0
	ldr	x1, [sp, 32]
	add	x0, x1, x0
	ldrsw	x1, [sp, 56]
	ldr	w1, [x0, x1, lsl 2]
	ldrsw	x2, [sp, 56]
	mov	x0, 5600
	mul	x0, x2, x0
	ldr	x2, [sp, 32]
	add	x0, x2, x0
	ldr	w2, [sp, 52]
	sub	w2, w2, #1
	sxtw	x2, w2
	ldr	w0, [x0, x2, lsl 2]
	mul	w0, w1, w0
	ldr	w1, [sp, 60]
	sub	w0, w1, w0
	str	w0, [sp, 60]
	ldr	w0, [sp, 56]
	add	w0, w0, 1
	str	w0, [sp, 56]
.L4:
	ldr	w1, [sp, 56]
	ldr	w0, [sp, 52]
	cmp	w1, w0
	blt	.L5
	ldrsw	x1, [sp, 52]
	mov	x0, 5600
	mul	x0, x1, x0
	ldr	x1, [sp, 32]
	add	x0, x1, x0
	ldrsw	x1, [sp, 52]
	ldr	w1, [x0, x1, lsl 2]
	ldrsw	x2, [sp, 48]
	mov	x0, 5600
	mul	x0, x2, x0
	ldr	x2, [sp, 32]
	add	x0, x2, x0
	ldr	w2, [sp, 60]
	sdiv	w2, w2, w1
	ldrsw	x1, [sp, 52]
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 52]
	add	w0, w0, 1
	str	w0, [sp, 52]
.L3:
	ldr	w1, [sp, 52]
	ldr	w0, [sp, 48]
	cmp	w1, w0
	blt	.L6
	ldr	w0, [sp, 48]
	str	w0, [sp, 52]
	b	.L7
.L10:
	ldrsw	x1, [sp, 48]
	mov	x0, 5600
	mul	x0, x1, x0
	ldr	x1, [sp, 32]
	add	x0, x1, x0
	ldrsw	x1, [sp, 52]
	ldr	w0, [x0, x1, lsl 2]
	str	w0, [sp, 60]
	str	wzr, [sp, 56]
	b	.L8
.L9:
	ldrsw	x1, [sp, 48]
	mov	x0, 5600
	mul	x0, x1, x0
	ldr	x1, [sp, 32]
	add	x0, x1, x0
	ldrsw	x1, [sp, 56]
	ldr	w1, [x0, x1, lsl 2]
	ldrsw	x2, [sp, 56]
	mov	x0, 5600
	mul	x0, x2, x0
	ldr	x2, [sp, 32]
	add	x0, x2, x0
	ldrsw	x2, [sp, 52]
	ldr	w0, [x0, x2, lsl 2]
	mul	w0, w1, w0
	ldr	w1, [sp, 60]
	sub	w0, w1, w0
	str	w0, [sp, 60]
	ldr	w0, [sp, 56]
	add	w0, w0, 1
	str	w0, [sp, 56]
.L8:
	ldr	w1, [sp, 56]
	ldr	w0, [sp, 48]
	cmp	w1, w0
	blt	.L9
	ldrsw	x1, [sp, 48]
	mov	x0, 5600
	mul	x0, x1, x0
	ldr	x1, [sp, 32]
	add	x0, x1, x0
	ldrsw	x1, [sp, 52]
	ldr	w2, [sp, 60]
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 52]
	add	w0, w0, 1
	str	w0, [sp, 52]
.L7:
	ldr	w1, [sp, 52]
	ldr	w0, [sp, 44]
	cmp	w1, w0
	blt	.L10
	ldr	w0, [sp, 48]
	add	w0, w0, 1
	str	w0, [sp, 48]
.L2:
	ldr	w1, [sp, 48]
	ldr	w0, [sp, 44]
	cmp	w1, w0
	blt	.L11
	str	wzr, [sp, 48]
	b	.L12
.L15:
	ldrsw	x0, [sp, 48]
	lsl	x0, x0, 2
	ldr	x1, [sp, 24]
	add	x0, x1, x0
	ldr	w0, [x0]
	str	w0, [sp, 60]
	str	wzr, [sp, 52]
	b	.L13
.L14:
	ldrsw	x1, [sp, 48]
	mov	x0, 5600
	mul	x0, x1, x0
	ldr	x1, [sp, 32]
	add	x0, x1, x0
	ldrsw	x1, [sp, 52]
	ldr	w1, [x0, x1, lsl 2]
	ldrsw	x0, [sp, 52]
	lsl	x0, x0, 2
	ldr	x2, [sp, 8]
	add	x0, x2, x0
	ldr	w0, [x0]
	mul	w0, w1, w0
	ldr	w1, [sp, 60]
	sub	w0, w1, w0
	str	w0, [sp, 60]
	ldr	w0, [sp, 52]
	add	w0, w0, 1
	str	w0, [sp, 52]
.L13:
	ldr	w1, [sp, 52]
	ldr	w0, [sp, 48]
	cmp	w1, w0
	blt	.L14
	ldrsw	x0, [sp, 48]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w1, [sp, 60]
	str	w1, [x0]
	ldr	w0, [sp, 48]
	add	w0, w0, 1
	str	w0, [sp, 48]
.L12:
	ldr	w1, [sp, 48]
	ldr	w0, [sp, 44]
	cmp	w1, w0
	blt	.L15
	ldr	w0, [sp, 44]
	sub	w0, w0, #1
	str	w0, [sp, 48]
	b	.L16
.L19:
	ldrsw	x0, [sp, 48]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w0, [x0]
	str	w0, [sp, 60]
	ldr	w0, [sp, 48]
	add	w0, w0, 1
	str	w0, [sp, 52]
	b	.L17
.L18:
	ldrsw	x1, [sp, 48]
	mov	x0, 5600
	mul	x0, x1, x0
	ldr	x1, [sp, 32]
	add	x0, x1, x0
	ldrsw	x1, [sp, 52]
	ldr	w1, [x0, x1, lsl 2]
	ldrsw	x0, [sp, 52]
	lsl	x0, x0, 2
	ldr	x2, [sp, 16]
	add	x0, x2, x0
	ldr	w0, [x0]
	mul	w0, w1, w0
	ldr	w1, [sp, 60]
	sub	w0, w1, w0
	str	w0, [sp, 60]
	ldr	w0, [sp, 52]
	add	w0, w0, 1
	str	w0, [sp, 52]
.L17:
	ldr	w1, [sp, 52]
	ldr	w0, [sp, 44]
	cmp	w1, w0
	blt	.L18
	ldrsw	x1, [sp, 48]
	mov	x0, 5600
	mul	x0, x1, x0
	ldr	x1, [sp, 32]
	add	x0, x1, x0
	ldrsw	x1, [sp, 48]
	ldr	w1, [x0, x1, lsl 2]
	ldrsw	x0, [sp, 48]
	lsl	x0, x0, 2
	ldr	x2, [sp, 16]
	add	x0, x2, x0
	ldr	w2, [sp, 60]
	sdiv	w1, w2, w1
	str	w1, [x0]
	ldr	w0, [sp, 48]
	sub	w0, w0, #1
	str	w0, [sp, 48]
.L16:
	ldr	w0, [sp, 48]
	cmp	w0, 0
	bge	.L19
	nop
	nop
	add	sp, sp, 64
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z13kernel_ludcmpiPA1400_iPiS1_S1_, .-_Z13kernel_ludcmpiPA1400_iPiS1_S1_
	.align	2
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	adrp	x0, A
	add	x0, x0, :lo12:A
	bl	getarray
	adrp	x0, b
	add	x0, x0, :lo12:b
	bl	getarray
	adrp	x0, x
	add	x0, x0, :lo12:x
	bl	getarray
	adrp	x0, y
	add	x0, x0, :lo12:y
	bl	getarray
	bl	starttime
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w5, [x0]
	adrp	x0, y
	add	x4, x0, :lo12:y
	adrp	x0, x
	add	x3, x0, :lo12:x
	adrp	x0, b
	add	x2, x0, :lo12:b
	adrp	x0, A
	add	x1, x0, :lo12:A
	mov	w0, w5
	bl	_Z13kernel_ludcmpiPA1400_iPiS1_S1_
	bl	stoptime
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w2, [x0]
	adrp	x0, x
	add	x1, x0, :lo12:x
	mov	w0, w2
	bl	putarray
	mov	w0, 0
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
