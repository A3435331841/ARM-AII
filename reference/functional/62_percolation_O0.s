	.arch armv8-a
	.file	"62_percolation.cpp"
	.text
	.global	array
	.bss
	.align	3
	.type	array, %object
	.size	array, 440
array:
	.zero	440
	.global	n
	.align	2
	.type	n, %object
	.size	n, 4
n:
	.zero	4
	.text
	.align	2
	.global	_Z4initi
	.type	_Z4initi, %function
_Z4initi:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	w0, [sp, 12]
	mov	w0, 1
	str	w0, [sp, 28]
	b	.L2
.L3:
	adrp	x0, array
	add	x0, x0, :lo12:array
	ldrsw	x1, [sp, 28]
	mov	w2, -1
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L2:
	ldr	w0, [sp, 12]
	mul	w0, w0, w0
	add	w0, w0, 1
	ldr	w1, [sp, 28]
	cmp	w1, w0
	ble	.L3
	nop
	nop
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z4initi, .-_Z4initi
	.align	2
	.global	_Z6findfai
	.type	_Z6findfai, %function
_Z6findfai:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	w0, [sp, 28]
	adrp	x0, array
	add	x0, x0, :lo12:array
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	cmp	w1, w0
	bne	.L5
	ldr	w0, [sp, 28]
	b	.L6
.L5:
	adrp	x0, array
	add	x0, x0, :lo12:array
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	bl	_Z6findfai
	mov	w2, w0
	adrp	x0, array
	add	x0, x0, :lo12:array
	ldrsw	x1, [sp, 28]
	str	w2, [x0, x1, lsl 2]
	adrp	x0, array
	add	x0, x0, :lo12:array
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
.L6:
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z6findfai, .-_Z6findfai
	.align	2
	.global	_Z6mmergeii
	.type	_Z6mmergeii, %function
_Z6mmergeii:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	w0, [sp, 28]
	str	w1, [sp, 24]
	ldr	w0, [sp, 28]
	bl	_Z6findfai
	str	w0, [sp, 40]
	ldr	w0, [sp, 24]
	bl	_Z6findfai
	str	w0, [sp, 44]
	ldr	w1, [sp, 40]
	ldr	w0, [sp, 44]
	cmp	w1, w0
	beq	.L9
	adrp	x0, array
	add	x0, x0, :lo12:array
	ldrsw	x1, [sp, 40]
	ldr	w2, [sp, 44]
	str	w2, [x0, x1, lsl 2]
.L9:
	nop
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z6mmergeii, .-_Z6mmergeii
	.align	2
	.global	main
	.type	main, %function
main:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -80]!
	.cfi_def_cfa_offset 80
	.cfi_offset 29, -80
	.cfi_offset 30, -72
	mov	x29, sp
	str	x19, [sp, 16]
	.cfi_offset 19, -64
	mov	w0, 1
	str	w0, [sp, 44]
	b	.L11
.L23:
	ldr	w0, [sp, 44]
	sub	w0, w0, #1
	str	w0, [sp, 44]
	adrp	x0, n
	add	x0, x0, :lo12:n
	mov	w1, 4
	str	w1, [x0]
	mov	w0, 10
	str	w0, [sp, 56]
	str	wzr, [sp, 48]
	str	wzr, [sp, 52]
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	bl	_Z4initi
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w1, [x0]
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	mul	w0, w1, w0
	add	w0, w0, 1
	str	w0, [sp, 60]
	b	.L12
.L22:
	bl	getint
	str	w0, [sp, 64]
	bl	getint
	str	w0, [sp, 68]
	ldr	w0, [sp, 52]
	cmp	w0, 0
	bne	.L13
	ldr	w0, [sp, 64]
	sub	w1, w0, #1
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	mul	w0, w1, w0
	ldr	w1, [sp, 68]
	add	w0, w1, w0
	str	w0, [sp, 72]
	adrp	x0, array
	add	x0, x0, :lo12:array
	ldrsw	x1, [sp, 72]
	ldr	w2, [sp, 72]
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 64]
	cmp	w0, 1
	bne	.L14
	adrp	x0, array
	add	x0, x0, :lo12:array
	str	wzr, [x0]
	mov	w1, 0
	ldr	w0, [sp, 72]
	bl	_Z6mmergeii
.L14:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 64]
	cmp	w1, w0
	bne	.L15
	adrp	x0, array
	add	x0, x0, :lo12:array
	ldrsw	x1, [sp, 60]
	ldr	w2, [sp, 60]
	str	w2, [x0, x1, lsl 2]
	ldr	w1, [sp, 60]
	ldr	w0, [sp, 72]
	bl	_Z6mmergeii
.L15:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 68]
	cmp	w1, w0
	bge	.L16
	ldr	w0, [sp, 72]
	add	w1, w0, 1
	adrp	x0, array
	add	x0, x0, :lo12:array
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmn	w0, #1
	beq	.L16
	ldr	w0, [sp, 72]
	add	w0, w0, 1
	mov	w1, w0
	ldr	w0, [sp, 72]
	bl	_Z6mmergeii
.L16:
	ldr	w0, [sp, 68]
	cmp	w0, 1
	ble	.L17
	ldr	w0, [sp, 72]
	sub	w1, w0, #1
	adrp	x0, array
	add	x0, x0, :lo12:array
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmn	w0, #1
	beq	.L17
	ldr	w0, [sp, 72]
	sub	w0, w0, #1
	mov	w1, w0
	ldr	w0, [sp, 72]
	bl	_Z6mmergeii
.L17:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 64]
	cmp	w1, w0
	bge	.L18
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w1, [x0]
	ldr	w0, [sp, 72]
	add	w1, w1, w0
	adrp	x0, array
	add	x0, x0, :lo12:array
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmn	w0, #1
	beq	.L18
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w1, [x0]
	ldr	w0, [sp, 72]
	add	w0, w1, w0
	mov	w1, w0
	ldr	w0, [sp, 72]
	bl	_Z6mmergeii
.L18:
	ldr	w0, [sp, 64]
	cmp	w0, 1
	ble	.L19
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 72]
	sub	w1, w1, w0
	adrp	x0, array
	add	x0, x0, :lo12:array
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmn	w0, #1
	beq	.L19
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 72]
	sub	w0, w1, w0
	mov	w1, w0
	ldr	w0, [sp, 72]
	bl	_Z6mmergeii
.L19:
	adrp	x0, array
	add	x0, x0, :lo12:array
	ldr	w0, [x0]
	cmn	w0, #1
	beq	.L20
	adrp	x0, array
	add	x0, x0, :lo12:array
	ldrsw	x1, [sp, 60]
	ldr	w0, [x0, x1, lsl 2]
	cmn	w0, #1
	beq	.L20
	mov	w0, 0
	bl	_Z6findfai
	mov	w19, w0
	ldr	w0, [sp, 60]
	bl	_Z6findfai
	cmp	w19, w0
	bne	.L20
	mov	w0, 1
	b	.L21
.L20:
	mov	w0, 0
.L21:
	cmp	w0, 0
	beq	.L13
	mov	w0, 1
	str	w0, [sp, 52]
	ldr	w0, [sp, 48]
	add	w0, w0, 1
	str	w0, [sp, 76]
	ldr	w0, [sp, 76]
	bl	putint
	mov	w0, 10
	bl	putch
.L13:
	ldr	w0, [sp, 48]
	add	w0, w0, 1
	str	w0, [sp, 48]
.L12:
	ldr	w1, [sp, 48]
	ldr	w0, [sp, 56]
	cmp	w1, w0
	blt	.L22
	ldr	w0, [sp, 52]
	cmp	w0, 0
	bne	.L11
	mov	w0, -1
	bl	putint
	mov	w0, 10
	bl	putch
.L11:
	ldr	w0, [sp, 44]
	cmp	w0, 0
	bne	.L23
	mov	w0, 0
	ldr	x19, [sp, 16]
	ldp	x29, x30, [sp], 80
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
