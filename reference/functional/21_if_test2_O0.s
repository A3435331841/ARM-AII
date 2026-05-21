	.arch armv8-a
	.file	"21_if_test2.cpp"
	.text
	.align	2
	.global	_Z8ifElseIfv
	.type	_Z8ifElseIfv, %function
_Z8ifElseIfv:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	mov	w0, 5
	str	w0, [sp, 8]
	mov	w0, 10
	str	w0, [sp, 12]
	ldr	w0, [sp, 8]
	cmp	w0, 6
	beq	.L2
	ldr	w0, [sp, 12]
	cmp	w0, 11
	bne	.L3
.L2:
	ldr	w0, [sp, 8]
	b	.L4
.L3:
	ldr	w0, [sp, 12]
	cmp	w0, 10
	bne	.L5
	ldr	w0, [sp, 8]
	cmp	w0, 1
	bne	.L5
	mov	w0, 25
	str	w0, [sp, 8]
	b	.L6
.L5:
	ldr	w0, [sp, 12]
	cmp	w0, 10
	bne	.L7
	ldr	w0, [sp, 8]
	cmn	w0, #5
	bne	.L7
	ldr	w0, [sp, 8]
	add	w0, w0, 15
	str	w0, [sp, 8]
	b	.L6
.L7:
	ldr	w0, [sp, 8]
	neg	w0, w0
	str	w0, [sp, 8]
.L6:
	ldr	w0, [sp, 8]
.L4:
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z8ifElseIfv, .-_Z8ifElseIfv
	.align	2
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	bl	_Z8ifElseIfv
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
