	.arch armv8-a
	.file	"03_arr_defn2.cpp"
	.text
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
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
	.global	a
	.bss
	.align	4
	.type	a, %object
	.size	a, 400
a:
	.zero	400
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
