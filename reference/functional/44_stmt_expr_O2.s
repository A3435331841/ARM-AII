	.arch armv8-a
	.file	"44_stmt_expr.cpp"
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
	mov	w1, 10
	mov	w0, 1
	mov	x29, sp
	str	x19, [sp, 16]
	.cfi_offset 19, -16
	.p2align 3,,7
.L2:
	lsl	w0, w0, 1
	subs	w1, w1, #1
	bne	.L2
	adrp	x19, .LANCHOR0
	str	w0, [x19, #:lo12:.LANCHOR0]
	bl	putint
	ldr	w0, [x19, #:lo12:.LANCHOR0]
	ldr	x19, [sp, 16]
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.global	k
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	k, %object
	.size	k, 4
k:
	.zero	4
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
