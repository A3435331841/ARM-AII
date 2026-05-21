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
	adrp	x1, .LANCHOR0
	add	x0, x1, :lo12:.LANCHOR0
	ldr	q0, [x1, #:lo12:.LANCHOR0]
	ldp	w2, w1, [x0, 16]
	addv	s0, v0.4s
	fmov	w0, s0
	add	w0, w0, w2
	add	w0, w0, w1
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.global	arr
	.data
	.align	4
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
