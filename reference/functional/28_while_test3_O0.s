	.arch armv8-a
	.file	"28_while_test3.cpp"
	.text
	.global	g
	.bss
	.align	2
	.type	g, %object
	.size	g, 4
g:
	.zero	4
	.global	h
	.align	2
	.type	h, %object
	.size	h, 4
h:
	.zero	4
	.global	f
	.align	2
	.type	f, %object
	.size	f, 4
f:
	.zero	4
	.global	e
	.align	2
	.type	e, %object
	.size	e, 4
e:
	.zero	4
	.text
	.align	2
	.global	_Z10EightWhilev
	.type	_Z10EightWhilev, %function
_Z10EightWhilev:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	mov	w0, 5
	str	w0, [sp]
	mov	w0, 6
	str	w0, [sp, 4]
	mov	w0, 7
	str	w0, [sp, 8]
	mov	w0, 10
	str	w0, [sp, 12]
	b	.L2
.L17:
	ldr	w0, [sp]
	add	w0, w0, 3
	str	w0, [sp]
	b	.L3
.L16:
	ldr	w0, [sp, 4]
	add	w0, w0, 1
	str	w0, [sp, 4]
	b	.L4
.L15:
	ldr	w0, [sp, 8]
	sub	w0, w0, #1
	str	w0, [sp, 8]
	b	.L5
.L14:
	ldr	w0, [sp, 12]
	add	w0, w0, 3
	str	w0, [sp, 12]
	b	.L6
.L13:
	adrp	x0, e
	add	x0, x0, :lo12:e
	ldr	w0, [x0]
	sub	w1, w0, #1
	adrp	x0, e
	add	x0, x0, :lo12:e
	str	w1, [x0]
	b	.L7
.L12:
	adrp	x0, f
	add	x0, x0, :lo12:f
	ldr	w0, [x0]
	sub	w1, w0, #2
	adrp	x0, f
	add	x0, x0, :lo12:f
	str	w1, [x0]
	b	.L8
.L11:
	adrp	x0, g
	add	x0, x0, :lo12:g
	ldr	w0, [x0]
	add	w1, w0, 10
	adrp	x0, g
	add	x0, x0, :lo12:g
	str	w1, [x0]
	b	.L9
.L10:
	adrp	x0, h
	add	x0, x0, :lo12:h
	ldr	w0, [x0]
	add	w1, w0, 8
	adrp	x0, h
	add	x0, x0, :lo12:h
	str	w1, [x0]
.L9:
	adrp	x0, h
	add	x0, x0, :lo12:h
	ldr	w0, [x0]
	cmp	w0, 9
	ble	.L10
	adrp	x0, h
	add	x0, x0, :lo12:h
	ldr	w0, [x0]
	sub	w1, w0, #1
	adrp	x0, h
	add	x0, x0, :lo12:h
	str	w1, [x0]
.L8:
	adrp	x0, g
	add	x0, x0, :lo12:g
	ldr	w0, [x0]
	cmp	w0, 2
	ble	.L11
	adrp	x0, g
	add	x0, x0, :lo12:g
	ldr	w0, [x0]
	sub	w1, w0, #8
	adrp	x0, g
	add	x0, x0, :lo12:g
	str	w1, [x0]
.L7:
	adrp	x0, f
	add	x0, x0, :lo12:f
	ldr	w0, [x0]
	cmp	w0, 2
	bgt	.L12
	adrp	x0, f
	add	x0, x0, :lo12:f
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, f
	add	x0, x0, :lo12:f
	str	w1, [x0]
.L6:
	adrp	x0, e
	add	x0, x0, :lo12:e
	ldr	w0, [x0]
	cmp	w0, 1
	bgt	.L13
	adrp	x0, e
	add	x0, x0, :lo12:e
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, e
	add	x0, x0, :lo12:e
	str	w1, [x0]
.L5:
	ldr	w0, [sp, 12]
	cmp	w0, 19
	ble	.L14
	ldr	w0, [sp, 12]
	sub	w0, w0, #1
	str	w0, [sp, 12]
.L4:
	ldr	w0, [sp, 8]
	cmp	w0, 7
	beq	.L15
	ldr	w0, [sp, 8]
	add	w0, w0, 1
	str	w0, [sp, 8]
.L3:
	ldr	w0, [sp, 4]
	cmp	w0, 9
	ble	.L16
	ldr	w0, [sp, 4]
	sub	w0, w0, #2
	str	w0, [sp, 4]
.L2:
	ldr	w0, [sp]
	cmp	w0, 19
	ble	.L17
	ldr	w1, [sp, 4]
	ldr	w0, [sp, 12]
	add	w1, w1, w0
	ldr	w0, [sp]
	add	w1, w1, w0
	ldr	w0, [sp, 8]
	add	w1, w1, w0
	adrp	x0, e
	add	x0, x0, :lo12:e
	ldr	w2, [x0]
	ldr	w0, [sp, 12]
	add	w2, w2, w0
	adrp	x0, g
	add	x0, x0, :lo12:g
	ldr	w0, [x0]
	sub	w2, w2, w0
	adrp	x0, h
	add	x0, x0, :lo12:h
	ldr	w0, [x0]
	add	w0, w2, w0
	sub	w0, w1, w0
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z10EightWhilev, .-_Z10EightWhilev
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
	adrp	x0, g
	add	x0, x0, :lo12:g
	mov	w1, 1
	str	w1, [x0]
	adrp	x0, h
	add	x0, x0, :lo12:h
	mov	w1, 2
	str	w1, [x0]
	adrp	x0, e
	add	x0, x0, :lo12:e
	mov	w1, 4
	str	w1, [x0]
	adrp	x0, f
	add	x0, x0, :lo12:f
	mov	w1, 6
	str	w1, [x0]
	bl	_Z10EightWhilev
	nop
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
