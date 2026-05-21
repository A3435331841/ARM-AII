	.arch armv8-a
	.file	"25_while_if.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z7get_onei
	.type	_Z7get_onei, %function
_Z7get_onei:
.LFB0:
	.cfi_startproc
	mov	w0, 1
	ret
	.cfi_endproc
.LFE0:
	.size	_Z7get_onei, .-_Z7get_onei
	.align	2
	.p2align 4,,11
	.global	_Z11deepWhileBrii
	.type	_Z11deepWhileBrii, %function
_Z11deepWhileBrii:
.LFB1:
	.cfi_startproc
	add	w0, w0, w1
	b	.L4
	.p2align 2,,3
.L6:
	add	w0, w0, 42
	cmp	w0, 99
	bgt	.L7
.L4:
	cmp	w0, 74
	ble	.L6
	ret
	.p2align 2,,3
.L7:
	mov	w0, 168
	ret
	.cfi_endproc
.LFE1:
	.size	_Z11deepWhileBrii, .-_Z11deepWhileBrii
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	w0, 88
	mov	x29, sp
	bl	putint
	mov	w0, 0
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
