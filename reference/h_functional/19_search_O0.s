	.arch armv8-a
	.file	"19_search.cpp"
	.text
	.section	.rodata
	.align	2
	.type	_ZL3INF, %object
	.size	_ZL3INF, 4
_ZL3INF:
	.word	1073741824
	.global	a
	.bss
	.align	3
	.type	a, %object
	.size	a, 3600
a:
	.zero	3600
	.global	step
	.data
	.align	3
	.type	step, %object
	.size	step, 32
step:
	.word	1
	.word	0
	.word	-1
	.word	0
	.word	0
	.word	1
	.word	0
	.word	-1
	.global	w
	.bss
	.align	2
	.type	w, %object
	.size	w, 4
w:
	.zero	4
	.global	h
	.align	2
	.type	h, %object
	.size	h, 4
h:
	.zero	4
	.global	x_0
	.align	2
	.type	x_0, %object
	.size	x_0, 4
x_0:
	.zero	4
	.global	y_0
	.align	2
	.type	y_0, %object
	.size	y_0, 4
y_0:
	.zero	4
	.global	x_1
	.align	2
	.type	x_1, %object
	.size	x_1, 4
x_1:
	.zero	4
	.global	y_1
	.align	2
	.type	y_1, %object
	.size	y_1, 4
y_1:
	.zero	4
	.text
	.align	2
	.global	_Z6searchiii
	.type	_Z6searchiii, %function
_Z6searchiii:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp
	str	w0, [sp, 28]
	str	w1, [sp, 24]
	str	w2, [sp, 20]
	ldr	w0, [sp, 20]
	cmp	w0, 10
	ble	.L2
	mov	w0, 1073741824
	b	.L3
.L2:
	mov	w0, 1073741824
	str	w0, [sp, 40]
	str	wzr, [sp, 44]
	b	.L4
.L14:
	str	wzr, [sp, 48]
	ldr	w0, [sp, 28]
	str	w0, [sp, 52]
	ldr	w0, [sp, 24]
	str	w0, [sp, 56]
	b	.L5
.L8:
	adrp	x0, x_1
	add	x0, x0, :lo12:x_1
	ldr	w0, [x0]
	ldr	w1, [sp, 52]
	cmp	w1, w0
	bne	.L6
	adrp	x0, y_1
	add	x0, x0, :lo12:y_1
	ldr	w0, [x0]
	ldr	w1, [sp, 56]
	cmp	w1, w0
	beq	.L16
.L6:
	adrp	x0, step
	add	x1, x0, :lo12:step
	ldrsw	x0, [sp, 44]
	lsl	x0, x0, 3
	add	x0, x1, x0
	ldr	w0, [x0]
	ldr	w1, [sp, 52]
	add	w0, w1, w0
	str	w0, [sp, 52]
	adrp	x0, step
	add	x1, x0, :lo12:step
	ldrsw	x0, [sp, 44]
	lsl	x0, x0, 3
	add	x0, x1, x0
	ldr	w0, [x0, 4]
	ldr	w1, [sp, 56]
	add	w0, w1, w0
	str	w0, [sp, 56]
	ldr	w0, [sp, 48]
	add	w0, w0, 1
	str	w0, [sp, 48]
.L5:
	adrp	x0, a
	add	x2, x0, :lo12:a
	ldrsw	x3, [sp, 56]
	ldrsw	x1, [sp, 52]
	mov	x0, x1
	lsl	x0, x0, 4
	sub	x0, x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x3
	ldr	w0, [x2, x0, lsl 2]
	cmp	w0, 1
	bne	.L8
	b	.L7
.L16:
	nop
.L7:
	adrp	x0, x_1
	add	x0, x0, :lo12:x_1
	ldr	w0, [x0]
	ldr	w1, [sp, 52]
	cmp	w1, w0
	bne	.L9
	adrp	x0, y_1
	add	x0, x0, :lo12:y_1
	ldr	w0, [x0]
	ldr	w1, [sp, 56]
	cmp	w1, w0
	bne	.L9
	mov	w0, 1
	b	.L3
.L9:
	ldr	w0, [sp, 48]
	cmp	w0, 1
	bgt	.L10
	ldr	w0, [sp, 44]
	add	w0, w0, 1
	str	w0, [sp, 44]
	b	.L4
.L10:
	ldr	w0, [sp, 52]
	cmp	w0, 0
	beq	.L11
	adrp	x0, h
	add	x0, x0, :lo12:h
	ldr	w0, [x0]
	add	w0, w0, 1
	ldr	w1, [sp, 52]
	cmp	w1, w0
	beq	.L11
	ldr	w0, [sp, 56]
	cmp	w0, 0
	beq	.L11
	adrp	x0, w
	add	x0, x0, :lo12:w
	ldr	w0, [x0]
	add	w0, w0, 1
	ldr	w1, [sp, 56]
	cmp	w1, w0
	bne	.L12
.L11:
	ldr	w0, [sp, 44]
	add	w0, w0, 1
	str	w0, [sp, 44]
	b	.L4
.L12:
	adrp	x0, a
	add	x2, x0, :lo12:a
	ldrsw	x3, [sp, 56]
	ldrsw	x1, [sp, 52]
	mov	x0, x1
	lsl	x0, x0, 4
	sub	x0, x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x3
	str	wzr, [x2, x0, lsl 2]
	adrp	x0, step
	add	x1, x0, :lo12:step
	ldrsw	x0, [sp, 44]
	lsl	x0, x0, 3
	add	x0, x1, x0
	ldr	w0, [x0]
	ldr	w1, [sp, 52]
	sub	w3, w1, w0
	adrp	x0, step
	add	x1, x0, :lo12:step
	ldrsw	x0, [sp, 44]
	lsl	x0, x0, 3
	add	x0, x1, x0
	ldr	w0, [x0, 4]
	ldr	w1, [sp, 56]
	sub	w1, w1, w0
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	mov	w2, w0
	mov	w0, w3
	bl	_Z6searchiii
	add	w0, w0, 1
	str	w0, [sp, 60]
	ldr	w1, [sp, 60]
	ldr	w0, [sp, 40]
	cmp	w1, w0
	bge	.L13
	ldr	w0, [sp, 60]
	str	w0, [sp, 40]
.L13:
	adrp	x0, a
	add	x2, x0, :lo12:a
	ldrsw	x3, [sp, 56]
	ldrsw	x1, [sp, 52]
	mov	x0, x1
	lsl	x0, x0, 4
	sub	x0, x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x3
	mov	w1, 1
	str	w1, [x2, x0, lsl 2]
	ldr	w0, [sp, 44]
	add	w0, w0, 1
	str	w0, [sp, 44]
.L4:
	ldr	w0, [sp, 44]
	cmp	w0, 3
	ble	.L14
	ldr	w0, [sp, 40]
	cmp	w0, 10
	ble	.L15
	mov	w0, 1073741824
	b	.L3
.L15:
	ldr	w0, [sp, 40]
.L3:
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z6searchiii, .-_Z6searchiii
	.align	2
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	bl	getint
	mov	w1, w0
	adrp	x0, w
	add	x0, x0, :lo12:w
	str	w1, [x0]
	bl	getint
	mov	w1, w0
	adrp	x0, h
	add	x0, x0, :lo12:h
	str	w1, [x0]
	b	.L18
.L31:
	str	wzr, [sp, 20]
	b	.L19
.L22:
	str	wzr, [sp, 24]
	b	.L20
.L21:
	adrp	x0, a
	add	x2, x0, :lo12:a
	ldrsw	x3, [sp, 24]
	ldrsw	x1, [sp, 20]
	mov	x0, x1
	lsl	x0, x0, 4
	sub	x0, x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x3
	mov	w1, 1
	str	w1, [x2, x0, lsl 2]
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L20:
	ldr	w0, [sp, 24]
	cmp	w0, 29
	ble	.L21
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	str	w0, [sp, 20]
.L19:
	ldr	w0, [sp, 20]
	cmp	w0, 29
	ble	.L22
	mov	w0, 1
	str	w0, [sp, 20]
	b	.L23
.L28:
	mov	w0, 1
	str	w0, [sp, 24]
	b	.L24
.L27:
	bl	getint
	mov	w4, w0
	adrp	x0, a
	add	x2, x0, :lo12:a
	ldrsw	x3, [sp, 24]
	ldrsw	x1, [sp, 20]
	mov	x0, x1
	lsl	x0, x0, 4
	sub	x0, x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x3
	str	w4, [x2, x0, lsl 2]
	adrp	x0, a
	add	x2, x0, :lo12:a
	ldrsw	x3, [sp, 24]
	ldrsw	x1, [sp, 20]
	mov	x0, x1
	lsl	x0, x0, 4
	sub	x0, x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x3
	ldr	w0, [x2, x0, lsl 2]
	cmp	w0, 2
	bne	.L25
	adrp	x0, x_0
	add	x0, x0, :lo12:x_0
	ldr	w1, [sp, 20]
	str	w1, [x0]
	adrp	x0, y_0
	add	x0, x0, :lo12:y_0
	ldr	w1, [sp, 24]
	str	w1, [x0]
	b	.L26
.L25:
	adrp	x0, a
	add	x2, x0, :lo12:a
	ldrsw	x3, [sp, 24]
	ldrsw	x1, [sp, 20]
	mov	x0, x1
	lsl	x0, x0, 4
	sub	x0, x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x3
	ldr	w0, [x2, x0, lsl 2]
	cmp	w0, 3
	bne	.L26
	adrp	x0, x_1
	add	x0, x0, :lo12:x_1
	ldr	w1, [sp, 20]
	str	w1, [x0]
	adrp	x0, y_1
	add	x0, x0, :lo12:y_1
	ldr	w1, [sp, 24]
	str	w1, [x0]
.L26:
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L24:
	adrp	x0, w
	add	x0, x0, :lo12:w
	ldr	w0, [x0]
	ldr	w1, [sp, 24]
	cmp	w1, w0
	ble	.L27
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	str	w0, [sp, 20]
.L23:
	adrp	x0, h
	add	x0, x0, :lo12:h
	ldr	w0, [x0]
	ldr	w1, [sp, 20]
	cmp	w1, w0
	ble	.L28
	adrp	x0, x_0
	add	x0, x0, :lo12:x_0
	ldr	w3, [x0]
	adrp	x0, y_0
	add	x0, x0, :lo12:y_0
	ldr	w0, [x0]
	mov	w2, 1
	mov	w1, w0
	mov	w0, w3
	bl	_Z6searchiii
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	cmp	w0, 10
	bgt	.L29
	ldr	w0, [sp, 28]
	bl	putint
	mov	w0, 10
	bl	putch
	b	.L30
.L29:
	mov	w0, -1
	bl	putint
	mov	w0, 10
	bl	putch
.L30:
	bl	getint
	mov	w1, w0
	adrp	x0, w
	add	x0, x0, :lo12:w
	str	w1, [x0]
	bl	getint
	mov	w1, w0
	adrp	x0, h
	add	x0, x0, :lo12:h
	str	w1, [x0]
.L18:
	adrp	x0, w
	add	x0, x0, :lo12:w
	ldr	w0, [x0]
	cmp	w0, 0
	bne	.L31
	mov	w0, 0
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
