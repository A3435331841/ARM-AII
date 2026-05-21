	.arch armv8-a
	.file	"09_func_defn.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z4funci
	.type	_Z4funci, %function
_Z4funci:
.LFB0:
	.cfi_startproc
	sub	w0, w0, #1
	ret
	.cfi_endproc
.LFE0:
	.size	_Z4funci, .-_Z4funci
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	adrp	x1, .LANCHOR0
	mov	w2, 10
	mov	w0, 9
	str	w2, [x1, #:lo12:.LANCHOR0]
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.global	a
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	a, %object
	.size	a, 4
a:
	.zero	4
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
