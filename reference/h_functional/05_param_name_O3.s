	.arch armv8-a
	.file	"05_param_name.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z1fi
	.type	_Z1fi, %function
_Z1fi:
.LFB0:
	.cfi_startproc
	lsl	w0, w0, 1
	ret
	.cfi_endproc
.LFE0:
	.size	_Z1fi, .-_Z1fi
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	mov	w0, 20
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
