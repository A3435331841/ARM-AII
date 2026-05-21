	.arch armv8-a
	.file	"34_arr_expr_len.cpp"
	.text
	.global	arr
	.data
	.align	3
	.type	arr, %object
	.size	arr, 24
arr:
	.word	1
	.word	2
	.word	33
	.word	4
	.word	5
	.word	6
	.text
	.align	2
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	wzr, [sp, 8]
	str	wzr, [sp, 12]
	b	.L2
.L3:
	adrp	x0, arr
	add	x0, x0, :lo12:arr
	ldrsw	x1, [sp, 8]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 12]
	add	w0, w1, w0
	str	w0, [sp, 12]
	ldr	w0, [sp, 8]
	add	w0, w0, 1
	str	w0, [sp, 8]
.L2:
	ldr	w0, [sp, 8]
	cmp	w0, 5
	ble	.L3
	ldr	w0, [sp, 12]
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
