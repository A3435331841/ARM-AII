	.arch armv8-a
	.file	"86_long_code2.cpp"
	.text
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	adrp	x1, a+399996
	mov	w2, 1
	mov	w0, 4000
	str	w2, [x1, #:lo12:a+399996]
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.global	a
	.bss
	.align	4
	.type	a, %object
	.size	a, 400000
a:
	.zero	400000
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
