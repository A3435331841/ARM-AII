	.arch armv8-a
	.file	"31_while_if_test1.cpp"
	.text
	.align	2
	.global	_Z7whileIfv
	.type	_Z7whileIfv, %function
_Z7whileIfv:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	wzr, [sp, 8]
	str	wzr, [sp, 12]
	b	.L2
.L6:
	ldr	w0, [sp, 8]
	cmp	w0, 5
	bne	.L3
	mov	w0, 25
	str	w0, [sp, 12]
	b	.L4
.L3:
	ldr	w0, [sp, 8]
	cmp	w0, 10
	bne	.L5
	mov	w0, 42
	str	w0, [sp, 12]
	b	.L4
.L5:
	ldr	w0, [sp, 8]
	lsl	w0, w0, 1
	str	w0, [sp, 12]
.L4:
	ldr	w0, [sp, 8]
	add	w0, w0, 1
	str	w0, [sp, 8]
.L2:
	ldr	w0, [sp, 8]
	cmp	w0, 99
	ble	.L6
	ldr	w0, [sp, 12]
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z7whileIfv, .-_Z7whileIfv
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
	bl	_Z7whileIfv
	nop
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
