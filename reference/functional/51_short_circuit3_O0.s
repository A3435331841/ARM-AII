	.arch armv8-a
	.file	"51_short_circuit3.cpp"
	.text
	.global	a
	.bss
	.align	2
	.type	a, %object
	.size	a, 4
a:
	.zero	4
	.global	b
	.align	2
	.type	b, %object
	.size	b, 4
b:
	.zero	4
	.global	d
	.align	2
	.type	d, %object
	.size	d, 4
d:
	.zero	4
	.text
	.align	2
	.global	_Z5set_ai
	.type	_Z5set_ai, %function
_Z5set_ai:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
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
	.size	_Z5set_ai, .-_Z5set_ai
	.align	2
	.global	_Z5set_bi
	.type	_Z5set_bi, %function
_Z5set_bi:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	adrp	x0, b
	add	x0, x0, :lo12:b
	ldr	w1, [sp, 12]
	str	w1, [x0]
	adrp	x0, b
	add	x0, x0, :lo12:b
	ldr	w0, [x0]
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z5set_bi, .-_Z5set_bi
	.align	2
	.global	_Z5set_di
	.type	_Z5set_di, %function
_Z5set_di:
.LFB2:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	adrp	x0, d
	add	x0, x0, :lo12:d
	ldr	w1, [sp, 12]
	str	w1, [x0]
	adrp	x0, d
	add	x0, x0, :lo12:d
	ldr	w0, [x0]
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z5set_di, .-_Z5set_di
	.align	2
	.global	main
	.type	main, %function
main:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	adrp	x0, a
	add	x0, x0, :lo12:a
	mov	w1, 2
	str	w1, [x0]
	adrp	x0, b
	add	x0, x0, :lo12:b
	mov	w1, 3
	str	w1, [x0]
	mov	w0, 0
	bl	_Z5set_ai
	cmp	w0, 0
	beq	.L9
	mov	w0, 1
	bl	_Z5set_bi
	cmp	w0, 0
.L9:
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
	mov	w0, 32
	bl	putch
	adrp	x0, a
	add	x0, x0, :lo12:a
	mov	w1, 2
	str	w1, [x0]
	adrp	x0, b
	add	x0, x0, :lo12:b
	mov	w1, 3
	str	w1, [x0]
	mov	w0, 0
	bl	_Z5set_ai
	cmp	w0, 0
	beq	.L11
	mov	w0, 1
	bl	_Z5set_bi
	cmp	w0, 0
.L11:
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
	mov	w0, 1
	str	w0, [sp, 24]
	adrp	x0, d
	add	x0, x0, :lo12:d
	mov	w1, 2
	str	w1, [x0]
	mov	w0, 3
	bl	_Z5set_di
	cmp	w0, 0
	adrp	x0, d
	add	x0, x0, :lo12:d
	ldr	w0, [x0]
	bl	putint
	mov	w0, 32
	bl	putch
	adrp	x0, d
	add	x0, x0, :lo12:d
	ldr	w0, [x0]
	bl	putint
	mov	w0, 10
	bl	putch
	mov	w0, 65
	bl	putch
	mov	w0, 68
	bl	putch
	mov	w0, 70
	bl	putch
	mov	w0, 10
	bl	putch
	str	wzr, [sp, 28]
	mov	w0, 1
	str	w0, [sp, 32]
	mov	w0, 2
	str	w0, [sp, 36]
	mov	w0, 3
	str	w0, [sp, 40]
	mov	w0, 4
	str	w0, [sp, 44]
	b	.L12
.L14:
	mov	w0, 32
	bl	putch
.L12:
	ldr	w0, [sp, 28]
	cmp	w0, 0
	beq	.L13
	ldr	w0, [sp, 32]
	cmp	w0, 0
	bne	.L14
.L13:
	ldr	w0, [sp, 28]
	cmp	w0, 0
	bne	.L15
	ldr	w0, [sp, 32]
	cmp	w0, 0
	beq	.L16
.L15:
	mov	w0, 67
	bl	putch
.L16:
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 32]
	cmp	w1, w0
	bge	.L17
	ldr	w1, [sp, 32]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	bgt	.L18
.L17:
	mov	w0, 72
	bl	putch
.L18:
	ldr	w1, [sp, 36]
	ldr	w0, [sp, 32]
	cmp	w1, w0
	blt	.L19
	ldr	w1, [sp, 44]
	ldr	w0, [sp, 40]
	cmp	w1, w0
	beq	.L19
	mov	w0, 73
	bl	putch
.L19:
	mov	w0, 74
	bl	putch
	ldr	w0, [sp, 32]
	cmp	w0, 0
	cset	w0, eq
	and	w0, w0, 255
	mov	w1, w0
	ldr	w0, [sp, 28]
	cmp	w0, w1
	bne	.L20
	mov	w0, 75
	bl	putch
.L20:
	mov	w0, 10
	bl	putch
	mov	w0, 0
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
