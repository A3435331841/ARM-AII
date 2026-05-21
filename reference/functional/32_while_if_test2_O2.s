	.arch armv8-a
	.file	"32_while_if_test2.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z7ifWhilev
	.type	_Z7ifWhilev, %function
_Z7ifWhilev:
.LFB0:
	.cfi_startproc
	mov	w0, 96
	ret
	.cfi_endproc
.LFE0:
	.size	_Z7ifWhilev, .-_Z7ifWhilev
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB3:
	.cfi_startproc
	mov	w0, 96
	ret
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
