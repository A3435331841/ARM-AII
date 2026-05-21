	.arch armv8-a
	.file	"33_while_if_test3.cpp"
	.text
	.align	2
	.global	_Z11deepWhileBrii
	.type	_Z11deepWhileBrii, %function
_Z11deepWhileBrii:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	w0, [sp, 12]
	str	w1, [sp, 8]
	ldr	w1, [sp, 12]
	ldr	w0, [sp, 8]
	add	w0, w1, w0
	str	w0, [sp, 20]
	b	.L2
.L3:
	mov	w0, 42
	str	w0, [sp, 24]
	ldr	w0, [sp, 20]
	cmp	w0, 99
	bgt	.L2
	ldr	w1, [sp, 20]
	ldr	w0, [sp, 24]
	add	w0, w1, w0
	str	w0, [sp, 20]
	ldr	w0, [sp, 20]
	cmp	w0, 99
	ble	.L2
	ldr	w0, [sp, 24]
	lsl	w0, w0, 1
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	lsl	w0, w0, 1
	str	w0, [sp, 20]
.L2:
	ldr	w0, [sp, 20]
	cmp	w0, 74
	ble	.L3
	ldr	w0, [sp, 20]
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z11deepWhileBrii, .-_Z11deepWhileBrii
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
	mov	w0, 2
	str	w0, [sp, 28]
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 28]
	bl	_Z11deepWhileBrii
	nop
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
