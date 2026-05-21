	.arch armv8-a
	.file	"21_if_test2.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z8ifElseIfv
	.type	_Z8ifElseIfv, %function
_Z8ifElseIfv:
.LFB0:
	.cfi_startproc
	mov	w0, -5
	ret
	.cfi_endproc
.LFE0:
	.size	_Z8ifElseIfv, .-_Z8ifElseIfv
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	w0, -5
	mov	x29, sp
	bl	putint
	mov	w0, 0
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
