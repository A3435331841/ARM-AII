	.arch armv8-a
	.file	"08_const_array_defn.cpp"
	.text
	.section	.rodata
	.align	3
	.type	_ZL1a, %object
	.size	_ZL1a, 20
_ZL1a:
	.word	0
	.word	1
	.word	2
	.word	3
	.word	4
	.text
	.align	2
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	mov	w0, 4
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
