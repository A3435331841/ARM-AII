	.arch armv8-a
	.file	"44_stmt_expr.cpp"
	.text
	.global	k
	.bss
	.align	2
	.type	k, %object
	.size	k, 4
k:
	.zero	4
	.section	.rodata
	.align	2
	.type	_ZL1n, %object
	.size	_ZL1n, 4
_ZL1n:
	.word	10
	.text
	.align	2
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	wzr, [sp, 28]
	adrp	x0, k
	add	x0, x0, :lo12:k
	mov	w1, 1
	str	w1, [x0]
	b	.L2
.L3:
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	lsl	w1, w0, 1
	adrp	x0, k
	add	x0, x0, :lo12:k
	str	w1, [x0]
.L2:
	ldr	w0, [sp, 28]
	cmp	w0, 9
	ble	.L3
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	bl	putint
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
