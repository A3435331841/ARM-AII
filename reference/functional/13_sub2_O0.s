	.arch armv8-a
	.file	"13_sub2.cpp"
	.text
	.section	.rodata
	.align	2
	.type	_ZL1a, %object
	.size	_ZL1a, 4
_ZL1a:
	.word	10
	.text
	.align	2
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	mov	w0, 2
	str	w0, [sp, 12]
	ldr	w0, [sp, 12]
	sub	w0, w0, #10
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
