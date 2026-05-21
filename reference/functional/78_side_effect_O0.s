	.arch armv8-a
	.file	"78_side_effect.cpp"
	.text
	.global	a
	.data
	.align	2
	.type	a, %object
	.size	a, 4
a:
	.word	-1
	.global	b
	.align	2
	.type	b, %object
	.size	b, 4
b:
	.word	1
	.text
	.align	2
	.global	_Z5inc_av
	.type	_Z5inc_av, %function
_Z5inc_av:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	adrp	x0, a
	add	x0, x0, :lo12:a
	ldr	w0, [x0]
	str	w0, [sp, 12]
	ldr	w0, [sp, 12]
	add	w0, w0, 1
	str	w0, [sp, 12]
	adrp	x0, a
	add	x0, x0, :lo12:a
	ldr	w1, [sp, 12]
	str	w1, [x0]
	adrp	x0, a
	add	x0, x0, :lo12:a
	ldr	w0, [x0]
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z5inc_av, .-_Z5inc_av
	.align	2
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
	str	x19, [sp, 16]
	.cfi_offset 19, -32
	mov	w0, 5
	str	w0, [sp, 44]
	b	.L4
.L13:
	bl	_Z5inc_av
	cmp	w0, 0
	beq	.L5
	bl	_Z5inc_av
	cmp	w0, 0
	beq	.L5
	bl	_Z5inc_av
	cmp	w0, 0
	beq	.L5
	mov	w0, 1
	b	.L6
.L5:
	mov	w0, 0
.L6:
	cmp	w0, 0
	beq	.L7
	adrp	x0, a
	add	x0, x0, :lo12:a
	ldr	w0, [x0]
	bl	putint
	mov	w0, 32
	bl	putch
	adrp	x0, b
	add	x0, x0, :lo12:b
	ldr	w0, [x0]
	bl	putint
	mov	w0, 10
	bl	putch
.L7:
	bl	_Z5inc_av
	cmp	w0, 13
	ble	.L8
	bl	_Z5inc_av
	cmp	w0, 0
	beq	.L9
	bl	_Z5inc_av
	mov	w19, w0
	bl	_Z5inc_av
	sub	w0, w19, w0
	cmn	w0, #1
	beq	.L9
.L8:
	mov	w0, 1
	b	.L10
.L9:
	mov	w0, 0
.L10:
	cmp	w0, 0
	beq	.L11
	adrp	x0, a
	add	x0, x0, :lo12:a
	ldr	w0, [x0]
	bl	putint
	mov	w0, 10
	bl	putch
	adrp	x0, b
	add	x0, x0, :lo12:b
	ldr	w0, [x0]
	lsl	w1, w0, 1
	adrp	x0, b
	add	x0, x0, :lo12:b
	str	w1, [x0]
	b	.L12
.L11:
	bl	_Z5inc_av
.L12:
	ldr	w0, [sp, 44]
	sub	w0, w0, #1
	str	w0, [sp, 44]
.L4:
	ldr	w0, [sp, 44]
	cmp	w0, 0
	bge	.L13
	adrp	x0, a
	add	x0, x0, :lo12:a
	ldr	w0, [x0]
	bl	putint
	mov	w0, 32
	bl	putch
	adrp	x0, b
	add	x0, x0, :lo12:b
	ldr	w0, [x0]
	bl	putint
	mov	w0, 10
	bl	putch
	adrp	x0, a
	add	x0, x0, :lo12:a
	ldr	w0, [x0]
	ldr	x19, [sp, 16]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
