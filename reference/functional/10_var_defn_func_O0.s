	.arch armv8-a
	.file	"10_var_defn_func.cpp"
	.text
	.align	2
	.global	_Z4defnv
	.type	_Z4defnv, %function
_Z4defnv:
.LFB0:
	.cfi_startproc
	mov	w0, 4
	ret
	.cfi_endproc
.LFE0:
	.size	_Z4defnv, .-_Z4defnv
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
	bl	_Z4defnv
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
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
