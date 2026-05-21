	.arch armv8-a
	.file	"01_var_defn2.cpp"
	.text
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	adrp	x0, .LANCHOR0
	ldr	w0, [x0, #:lo12:.LANCHOR0]
	add	w0, w0, 5
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.global	b
	.global	a
	.data
	.align	2
	.set	.LANCHOR0,. + 0
	.type	b, %object
	.size	b, 4
b:
	.word	5
	.type	a, %object
	.size	a, 4
a:
	.word	3
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
