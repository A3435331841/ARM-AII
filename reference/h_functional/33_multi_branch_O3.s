	.arch armv8-a
	.file	"33_multi_branch.cpp"
	.text
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	bl	getint
	cmp	w0, 0
	ble	.L2
	stp	x19, x20, [sp, 16]
	.cfi_offset 20, -8
	.cfi_offset 19, -16
	mov	w20, w0
	mov	w19, 0
	.p2align 3,,7
.L5:
	bl	getint
	sub	w1, w0, #1
	cmp	w1, 98
	bhi	.L3
	bl	putint
	add	w19, w19, 1
	mov	w0, 10
	bl	putch
	cmp	w19, w20
	bne	.L5
.L7:
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
.L2:
	mov	w0, 0
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L3:
	.cfi_def_cfa_offset 32
	.cfi_offset 19, -16
	.cfi_offset 20, -8
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	w0, 100
	bl	putint
	add	w19, w19, 1
	mov	w0, 10
	bl	putch
	cmp	w20, w19
	bne	.L5
	b	.L7
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
