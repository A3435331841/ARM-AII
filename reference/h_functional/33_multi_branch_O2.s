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
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	bl	getint
	cmp	w0, 0
	ble	.L2
	stp	x19, x20, [sp, 16]
	.cfi_offset 20, -24
	.cfi_offset 19, -32
	mov	w20, w0
	mov	w19, 0
	str	x21, [sp, 32]
	.cfi_offset 21, -16
	mov	w21, 100
	.p2align 3,,7
.L4:
	bl	getint
	sub	w1, w0, #1
	cmp	w1, 99
	add	w19, w19, 1
	csel	w0, w0, w21, cc
	bl	putint
	mov	w0, 10
	bl	putch
	cmp	w20, w19
	bne	.L4
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
	ldr	x21, [sp, 32]
	.cfi_restore 21
.L2:
	mov	w0, 0
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
