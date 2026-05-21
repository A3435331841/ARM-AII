	.arch armv8-a
	.file	"52_scope.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z4funcv
	.type	_Z4funcv, %function
_Z4funcv:
.LFB0:
	.cfi_startproc
	adrp	x0, .LANCHOR0
	ldr	w0, [x0, #:lo12:.LANCHOR0]
	cmp	w0, 1
	cset	w0, eq
	ret
	.cfi_endproc
.LFE0:
	.size	_Z4funcv, .-_Z4funcv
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
	adrp	x2, .LANCHOR0
	mov	w0, 100
	mov	x29, sp
	ldr	w2, [x2, #:lo12:.LANCHOR0]
	mov	w1, 0
	.p2align 3,,7
.L5:
	cmp	w2, 1
	cinc	w1, w1, eq
	subs	w0, w0, #1
	bne	.L5
	cmp	w1, 99
	bgt	.L6
	mov	w0, 1
	bl	putint
.L7:
	mov	w0, 0
	ldp	x29, x30, [sp], 16
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
.L6:
	.cfi_restore_state
	mov	w0, 0
	bl	putint
	b	.L7
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.global	a
	.data
	.align	2
	.set	.LANCHOR0,. + 0
	.type	a, %object
	.size	a, 4
a:
	.word	7
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
