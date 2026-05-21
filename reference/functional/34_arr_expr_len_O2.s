	.arch armv8-a
	.file	"34_arr_expr_len.cpp"
	.text
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	adrp	x3, .LANCHOR0
	add	x3, x3, :lo12:.LANCHOR0
	mov	x1, 0
	mov	w0, 0
	.p2align 3,,7
.L2:
	ldr	w2, [x3, x1, lsl 2]
	add	x1, x1, 1
	add	w0, w0, w2
	cmp	x1, 6
	bne	.L2
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.global	arr
	.data
	.align	3
	.set	.LANCHOR0,. + 0
	.type	arr, %object
	.size	arr, 24
arr:
	.word	1
	.word	2
	.word	33
	.word	4
	.word	5
	.word	6
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
