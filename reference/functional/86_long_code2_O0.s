	.arch armv8-a
	.file	"86_long_code2.cpp"
	.text
	.global	a
	.bss
	.align	3
	.type	a, %object
	.size	a, 400000
a:
	.zero	400000
	.text
	.align	2
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	adrp	x0, a
	add	x0, x0, :lo12:a
	add	x0, x0, 393216
	mov	w1, 1
	str	w1, [x0, 6780]
	adrp	x0, a
	add	x0, x0, :lo12:a
	add	x0, x0, 393216
	ldr	w1, [x0, 6780]
	mov	w0, 4000
	mul	w0, w1, w0
	str	w0, [sp, 12]
	ldr	w0, [sp, 12]
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
