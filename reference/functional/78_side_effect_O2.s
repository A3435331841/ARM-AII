	.arch armv8-a
	.file	"78_side_effect.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z5inc_av
	.type	_Z5inc_av, %function
_Z5inc_av:
.LFB0:
	.cfi_startproc
	adrp	x1, .LANCHOR0
	ldr	w0, [x1, #:lo12:.LANCHOR0]
	add	w0, w0, 1
	str	w0, [x1, #:lo12:.LANCHOR0]
	ret
	.cfi_endproc
.LFE0:
	.size	_Z5inc_av, .-_Z5inc_av
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -16
	.cfi_offset 22, -8
	adrp	x21, .LANCHOR0
	mov	w22, 1
	ldr	w1, [x21, #:lo12:.LANCHOR0]
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	add	x19, x21, :lo12:.LANCHOR0
	mov	w20, 6
	b	.L7
	.p2align 2,,3
.L4:
	mov	w0, 1
	str	w22, [x19]
.L8:
	bl	putint
	mov	w0, 10
	bl	putch
	ldp	w1, w0, [x19]
	subs	w20, w20, #1
	lsl	w0, w0, 1
	str	w0, [x19, 4]
	beq	.L22
.L7:
	cmn	w1, #1
	beq	.L4
	add	w0, w1, 3
	cmn	w1, #2
	beq	.L4
	str	w0, [x19]
	cbz	w0, .L4
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	w0, [x19, 4]
	bl	putint
	mov	w0, 10
	bl	putch
	ldr	w1, [x19]
	add	w0, w1, 1
	add	w1, w1, 5
	cmp	w0, 13
	ble	.L5
	str	w1, [x19]
	subs	w20, w20, #1
	bne	.L7
.L22:
	mov	w0, w1
	bl	putint
	mov	w0, 32
	bl	putch
	add	x0, x21, :lo12:.LANCHOR0
	ldr	w0, [x0, 4]
	bl	putint
	mov	w0, 10
	bl	putch
	ldr	w0, [x21, #:lo12:.LANCHOR0]
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 48
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L5:
	.cfi_restore_state
	str	w0, [x19]
	b	.L8
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.global	b
	.global	a
	.data
	.align	2
	.set	.LANCHOR0,. + 0
	.type	a, %object
	.size	a, 4
a:
	.word	-1
	.type	b, %object
	.size	b, 4
b:
	.word	1
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
