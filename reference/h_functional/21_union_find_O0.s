	.arch armv8-a
	.file	"21_union_find.cpp"
	.text
	.section	.rodata
	.align	2
	.type	_ZL4maxN, %object
	.size	_ZL4maxN, 4
_ZL4maxN:
	.word	1005
	.global	parent
	.bss
	.align	3
	.type	parent, %object
	.size	parent, 4020
parent:
	.zero	4020
	.text
	.align	2
	.global	_Z4findi
	.type	_Z4findi, %function
_Z4findi:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	w0, [sp, 28]
	adrp	x0, parent
	add	x0, x0, :lo12:parent
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	cmp	w1, w0
	bne	.L2
	ldr	w0, [sp, 28]
	b	.L3
.L2:
	adrp	x0, parent
	add	x0, x0, :lo12:parent
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	bl	_Z4findi
	mov	w2, w0
	adrp	x0, parent
	add	x0, x0, :lo12:parent
	ldrsw	x1, [sp, 28]
	str	w2, [x0, x1, lsl 2]
	adrp	x0, parent
	add	x0, x0, :lo12:parent
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
.L3:
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z4findi, .-_Z4findi
	.align	2
	.global	_Z5mergeii
	.type	_Z5mergeii, %function
_Z5mergeii:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	w0, [sp, 28]
	str	w1, [sp, 24]
	ldr	w0, [sp, 28]
	bl	_Z4findi
	str	w0, [sp, 40]
	ldr	w0, [sp, 24]
	bl	_Z4findi
	str	w0, [sp, 44]
	ldr	w1, [sp, 40]
	ldr	w0, [sp, 44]
	cmp	w1, w0
	beq	.L7
	adrp	x0, parent
	add	x0, x0, :lo12:parent
	ldrsw	x1, [sp, 44]
	ldr	w2, [sp, 40]
	str	w2, [x0, x1, lsl 2]
	nop
.L7:
	nop
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z5mergeii, .-_Z5mergeii
	.align	2
	.global	main
	.type	main, %function
main:
.LFB2:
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
	str	wzr, [sp, 24]
	b	.L9
.L10:
	adrp	x0, parent
	add	x0, x0, :lo12:parent
	ldrsw	x1, [sp, 24]
	ldr	w2, [sp, 24]
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L9:
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 32]
	cmp	w1, w0
	blt	.L10
	str	wzr, [sp, 24]
	b	.L11
.L12:
	bl	getint
	str	w0, [sp, 40]
	bl	getint
	str	w0, [sp, 44]
	ldr	w1, [sp, 44]
	ldr	w0, [sp, 40]
	bl	_Z5mergeii
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L11:
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 36]
	cmp	w1, w0
	blt	.L12
	str	wzr, [sp, 28]
	str	wzr, [sp, 24]
	b	.L13
.L15:
	adrp	x0, parent
	add	x0, x0, :lo12:parent
	ldrsw	x1, [sp, 24]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 24]
	cmp	w1, w0
	bne	.L14
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L14:
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L13:
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 32]
	cmp	w1, w0
	blt	.L15
	ldr	w0, [sp, 28]
	bl	putint
	mov	w0, 0
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
