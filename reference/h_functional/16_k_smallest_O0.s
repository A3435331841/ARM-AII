	.arch armv8-a
	.file	"16_k_smallest.cpp"
	.text
	.section	.rodata
	.align	2
	.type	_ZL4maxN, %object
	.size	_ZL4maxN, 4
_ZL4maxN:
	.word	1000
	.align	2
	.type	_ZL5space, %object
	.size	_ZL5space, 4
_ZL5space:
	.word	32
	.global	array
	.bss
	.align	3
	.type	array, %object
	.size	array, 4000
array:
	.zero	4000
	.text
	.align	2
	.global	_Z4swapii
	.type	_Z4swapii, %function
_Z4swapii:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	w0, [sp, 12]
	str	w1, [sp, 8]
	adrp	x0, array
	add	x0, x0, :lo12:array
	ldrsw	x1, [sp, 12]
	ldr	w0, [x0, x1, lsl 2]
	str	w0, [sp, 28]
	adrp	x0, array
	add	x0, x0, :lo12:array
	ldrsw	x1, [sp, 8]
	ldr	w2, [x0, x1, lsl 2]
	adrp	x0, array
	add	x0, x0, :lo12:array
	ldrsw	x1, [sp, 12]
	str	w2, [x0, x1, lsl 2]
	adrp	x0, array
	add	x0, x0, :lo12:array
	ldrsw	x1, [sp, 8]
	ldr	w2, [sp, 28]
	str	w2, [x0, x1, lsl 2]
	nop
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z4swapii, .-_Z4swapii
	.align	2
	.global	_Z9findPivotii
	.type	_Z9findPivotii, %function
_Z9findPivotii:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	w0, [sp, 28]
	str	w1, [sp, 24]
	adrp	x0, array
	add	x0, x0, :lo12:array
	ldrsw	x1, [sp, 24]
	ldr	w0, [x0, x1, lsl 2]
	str	w0, [sp, 44]
	ldr	w0, [sp, 28]
	str	w0, [sp, 36]
	ldr	w0, [sp, 28]
	str	w0, [sp, 40]
	b	.L3
.L5:
	adrp	x0, array
	add	x0, x0, :lo12:array
	ldrsw	x1, [sp, 40]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 44]
	cmp	w1, w0
	blt	.L4
	ldr	w1, [sp, 36]
	ldr	w0, [sp, 40]
	bl	_Z4swapii
	ldr	w0, [sp, 36]
	add	w0, w0, 1
	str	w0, [sp, 36]
.L4:
	ldr	w0, [sp, 40]
	add	w0, w0, 1
	str	w0, [sp, 40]
.L3:
	ldr	w1, [sp, 40]
	ldr	w0, [sp, 24]
	cmp	w1, w0
	blt	.L5
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 36]
	bl	_Z4swapii
	ldr	w0, [sp, 36]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z9findPivotii, .-_Z9findPivotii
	.align	2
	.global	_Z12findSmallestiiii
	.type	_Z12findSmallestiiii, %function
_Z12findSmallestiiii:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	w0, [sp, 28]
	str	w1, [sp, 24]
	str	w2, [sp, 20]
	str	w3, [sp, 16]
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 24]
	cmp	w1, w0
	beq	.L14
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 28]
	bl	_Z9findPivotii
	str	w0, [sp, 44]
	ldr	w1, [sp, 20]
	ldr	w0, [sp, 44]
	cmp	w1, w0
	bne	.L10
	str	wzr, [sp, 40]
	b	.L11
.L12:
	adrp	x0, array
	add	x0, x0, :lo12:array
	ldrsw	x1, [sp, 40]
	ldr	w0, [x0, x1, lsl 2]
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	w0, [sp, 40]
	add	w0, w0, 1
	str	w0, [sp, 40]
.L11:
	ldr	w1, [sp, 40]
	ldr	w0, [sp, 44]
	cmp	w1, w0
	blt	.L12
	b	.L7
.L10:
	ldr	w1, [sp, 20]
	ldr	w0, [sp, 44]
	cmp	w1, w0
	bge	.L13
	ldr	w0, [sp, 44]
	sub	w0, w0, #1
	ldr	w3, [sp, 16]
	ldr	w2, [sp, 20]
	mov	w1, w0
	ldr	w0, [sp, 28]
	bl	_Z12findSmallestiiii
	b	.L7
.L13:
	ldr	w0, [sp, 44]
	add	w0, w0, 1
	ldr	w3, [sp, 16]
	ldr	w2, [sp, 20]
	ldr	w1, [sp, 24]
	bl	_Z12findSmallestiiii
	b	.L7
.L14:
	nop
.L7:
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z12findSmallestiiii, .-_Z12findSmallestiiii
	.align	2
	.global	main
	.type	main, %function
main:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	bl	getint
	str	w0, [sp, 32]
	bl	getint
	str	w0, [sp, 36]
	str	wzr, [sp, 28]
	b	.L16
.L17:
	bl	getint
	mov	w2, w0
	adrp	x0, array
	add	x0, x0, :lo12:array
	ldrsw	x1, [sp, 28]
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L16:
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 32]
	cmp	w1, w0
	blt	.L17
	str	wzr, [sp, 40]
	ldr	w0, [sp, 32]
	sub	w0, w0, #1
	str	w0, [sp, 44]
	ldr	w3, [sp, 32]
	ldr	w2, [sp, 36]
	ldr	w1, [sp, 44]
	ldr	w0, [sp, 40]
	bl	_Z12findSmallestiiii
	mov	w0, 0
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
