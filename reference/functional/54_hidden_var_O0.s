	.arch armv8-a
	.file	"54_hidden_var.cpp"
	.text
	.global	b
	.data
	.align	2
	.type	b, %object
	.size	b, 4
b:
	.word	5
	.global	c
	.align	3
	.type	c, %object
	.size	c, 16
c:
	.word	6
	.word	7
	.word	8
	.word	9
	.text
	.align	2
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #192
	.cfi_def_cfa_offset 192
	stp	x29, x30, [sp, 176]
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	add	x29, sp, 176
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 168]
	mov	x1, 0
	mov	w0, 1
	str	w0, [sp, 8]
	mov	w0, 2
	str	w0, [sp, 12]
	mov	w0, 3
	str	w0, [sp, 12]
	ldr	w0, [sp, 12]
	bl	putint
	ldr	w0, [sp, 12]
	bl	putint
	ldr	w0, [sp, 8]
	bl	putint
	mov	w0, 10
	bl	putch
	b	.L2
.L4:
	str	wzr, [sp, 16]
	ldr	w0, [sp, 16]
	add	w0, w0, 1
	str	w0, [sp, 16]
	ldr	w0, [sp, 16]
	cmp	w0, 0
	bne	.L8
.L2:
	ldr	w0, [sp, 8]
	cmp	w0, 4
	ble	.L4
	b	.L3
.L8:
	nop
.L3:
	ldr	w0, [sp, 8]
	bl	putint
	mov	w0, 10
	bl	putch
	adrp	x0, c
	add	x0, x0, :lo12:c
	mov	w1, 1
	str	w1, [x0, 8]
	add	x0, sp, 24
	movi	v0.4s, 0
	stp	q0, q0, [x0]
	stp	q0, q0, [x0, 32]
	mov	w0, 9
	str	w0, [sp, 28]
	mov	w0, 8
	str	w0, [sp, 56]
	mov	w0, 3
	str	w0, [sp, 60]
	mov	w0, 2
	str	w0, [sp, 20]
	adrp	x0, c
	add	x0, x0, :lo12:c
	ldr	w0, [x0, 8]
	cmp	w0, 0
	beq	.L5
	add	x0, sp, 24
	movi	v0.4s, 0
	stp	q0, q0, [x0]
	stp	q0, q0, [x0, 32]
	stp	q0, q0, [x0, 64]
	stp	q0, q0, [x0, 96]
	str	q0, [x0, 124]
	mov	w0, 2
	str	w0, [sp, 64]
	mov	w0, 1
	str	w0, [sp, 68]
	mov	w0, 8
	str	w0, [sp, 72]
	ldrsw	x1, [sp, 20]
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 2
	add	x1, sp, 24
	ldr	w0, [x1, x0]
	bl	putint
	ldrsw	x1, [sp, 20]
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 2
	add	x1, sp, 28
	ldr	w0, [x1, x0]
	bl	putint
	ldrsw	x1, [sp, 20]
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 2
	add	x1, sp, 32
	ldr	w0, [x1, x0]
	bl	putint
.L5:
	mov	w0, 10
	bl	putch
	adrp	x0, b
	add	x0, x0, :lo12:b
	ldr	w0, [x0]
	bl	putint
	mov	w0, 10
	bl	putch
	adrp	x0, c
	add	x0, x0, :lo12:c
	ldr	w0, [x0]
	bl	putint
	adrp	x0, c
	add	x0, x0, :lo12:c
	ldr	w0, [x0, 4]
	bl	putint
	adrp	x0, c
	add	x0, x0, :lo12:c
	ldr	w0, [x0, 8]
	bl	putint
	adrp	x0, c
	add	x0, x0, :lo12:c
	ldr	w0, [x0, 12]
	bl	putint
	mov	w0, 10
	bl	putch
	mov	w0, 0
	mov	w1, w0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 168]
	ldr	x2, [x0]
	subs	x3, x3, x2
	mov	x2, 0
	beq	.L7
	bl	__stack_chk_fail
.L7:
	mov	w0, w1
	ldp	x29, x30, [sp, 176]
	add	sp, sp, 192
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
