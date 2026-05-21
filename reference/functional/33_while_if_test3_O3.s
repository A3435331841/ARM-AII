	.arch armv8-a
	.file	"33_while_if_test3.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z11deepWhileBrii
	.type	_Z11deepWhileBrii, %function
_Z11deepWhileBrii:
.LFB0:
	.cfi_startproc
	add	w0, w0, w1
	b	.L2
	.p2align 2,,3
.L4:
	add	w0, w0, 42
	cmp	w0, 99
	bgt	.L5
.L2:
	cmp	w0, 74
	ble	.L4
	ret
	.p2align 2,,3
.L5:
	mov	w0, 168
	ret
	.cfi_endproc
.LFE0:
	.size	_Z11deepWhileBrii, .-_Z11deepWhileBrii
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	mov	w0, 88
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
