	.arch armv8-a
	.file	"06_const_var_defn2.cpp"
	.text
	.section	.rodata
	.align	2
	.type	_ZL1a, %object
	.size	_ZL1a, 4
_ZL1a:
	.word	10
	.align	2
	.type	_ZL1b, %object
	.size	_ZL1b, 4
_ZL1b:
	.word	5
	.text
	.align	2
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	mov	w0, 5
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
