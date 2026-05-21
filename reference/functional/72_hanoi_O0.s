	.arch armv8-a
	.file	"72_hanoi.cpp"
	.text
	.align	2
	.global	_Z4moveii
	.type	_Z4moveii, %function
_Z4moveii:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	w0, [sp, 28]
	str	w1, [sp, 24]
	ldr	w0, [sp, 28]
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	w0, [sp, 24]
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	nop
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z4moveii, .-_Z4moveii
	.align	2
	.global	_Z5hanoiiiii
	.type	_Z5hanoiiiii, %function
_Z5hanoiiiii:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	w0, [sp, 28]
	str	w1, [sp, 24]
	str	w2, [sp, 20]
	str	w3, [sp, 16]
	ldr	w0, [sp, 28]
	cmp	w0, 1
	bne	.L3
	ldr	w1, [sp, 16]
	ldr	w0, [sp, 24]
	bl	_Z4moveii
	b	.L5
.L3:
	ldr	w0, [sp, 28]
	sub	w0, w0, #1
	ldr	w3, [sp, 20]
	ldr	w2, [sp, 16]
	ldr	w1, [sp, 24]
	bl	_Z5hanoiiiii
	ldr	w1, [sp, 16]
	ldr	w0, [sp, 24]
	bl	_Z4moveii
	ldr	w0, [sp, 28]
	sub	w0, w0, #1
	ldr	w3, [sp, 16]
	ldr	w2, [sp, 24]
	ldr	w1, [sp, 20]
	bl	_Z5hanoiiiii
.L5:
	nop
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z5hanoiiiii, .-_Z5hanoiiiii
	.align	2
	.global	main
	.type	main, %function
main:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	bl	getint
	str	w0, [sp, 28]
	b	.L7
.L8:
	bl	getint
	mov	w3, 3
	mov	w2, 2
	mov	w1, 1
	bl	_Z5hanoiiiii
	mov	w0, 10
	bl	putch
	ldr	w0, [sp, 28]
	sub	w0, w0, #1
	str	w0, [sp, 28]
.L7:
	ldr	w0, [sp, 28]
	cmp	w0, 0
	bgt	.L8
	mov	w0, 0
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
