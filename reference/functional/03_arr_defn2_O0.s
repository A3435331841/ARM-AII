	.arch armv8-a
	.file	"03_arr_defn2.cpp"
	.text
	.global	a
	.bss
	.align	3
	.type	a, %object
	.size	a, 400
a:
	.zero	400
	.text
	.align	2
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	mov	w0, 0
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
