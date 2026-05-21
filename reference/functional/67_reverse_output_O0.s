	.arch armv8-a
	.file	"67_reverse_output.cpp"
	.text
	.align	2
	.global	_Z7reversei
	.type	_Z7reversei, %function
_Z7reversei:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	cmp	w0, 1
	bgt	.L2
	bl	getint
	str	w0, [sp, 44]
	ldr	w0, [sp, 44]
	bl	putint
	b	.L4
.L2:
	bl	getint
	str	w0, [sp, 44]
	ldr	w0, [sp, 28]
	sub	w0, w0, #1
	bl	_Z7reversei
	ldr	w0, [sp, 44]
	bl	putint
.L4:
	nop
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z7reversei, .-_Z7reversei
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
	mov	w0, 200
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	bl	_Z7reversei
	mov	w0, 0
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
