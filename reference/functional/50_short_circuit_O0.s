	.arch armv8-a
	.file	"50_short_circuit.cpp"
	.text
	.global	g
	.bss
	.align	2
	.type	g, %object
	.size	g, 4
g:
	.zero	4
	.text
	.align	2
	.global	_Z4funci
	.type	_Z4funci, %function
_Z4funci:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	w0, [sp, 28]
	adrp	x0, g
	add	x0, x0, :lo12:g
	ldr	w1, [x0]
	ldr	w0, [sp, 28]
	add	w1, w1, w0
	adrp	x0, g
	add	x0, x0, :lo12:g
	str	w1, [x0]
	adrp	x0, g
	add	x0, x0, :lo12:g
	ldr	w0, [x0]
	bl	putint
	adrp	x0, g
	add	x0, x0, :lo12:g
	ldr	w0, [x0]
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z4funci, .-_Z4funci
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
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	cmp	w0, 10
	ble	.L4
	ldr	w0, [sp, 28]
	bl	_Z4funci
	cmp	w0, 0
	beq	.L4
	mov	w0, 1
	b	.L5
.L4:
	mov	w0, 0
.L5:
	cmp	w0, 0
	beq	.L6
	mov	w0, 1
	str	w0, [sp, 28]
	b	.L7
.L6:
	str	wzr, [sp, 28]
.L7:
	bl	getint
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	cmp	w0, 11
	ble	.L8
	ldr	w0, [sp, 28]
	bl	_Z4funci
	cmp	w0, 0
	beq	.L8
	mov	w0, 1
	b	.L9
.L8:
	mov	w0, 0
.L9:
	cmp	w0, 0
	beq	.L10
	mov	w0, 1
	str	w0, [sp, 28]
	b	.L11
.L10:
	str	wzr, [sp, 28]
.L11:
	bl	getint
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	cmp	w0, 99
	ble	.L12
	ldr	w0, [sp, 28]
	bl	_Z4funci
	cmp	w0, 0
	beq	.L13
.L12:
	mov	w0, 1
	b	.L14
.L13:
	mov	w0, 0
.L14:
	cmp	w0, 0
	beq	.L15
	mov	w0, 1
	str	w0, [sp, 28]
	b	.L16
.L15:
	str	wzr, [sp, 28]
.L16:
	bl	getint
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	cmp	w0, 100
	ble	.L17
	ldr	w0, [sp, 28]
	bl	_Z4funci
	cmp	w0, 0
	beq	.L18
.L17:
	mov	w0, 1
	b	.L19
.L18:
	mov	w0, 0
.L19:
	cmp	w0, 0
	beq	.L20
	mov	w0, 1
	str	w0, [sp, 28]
	b	.L21
.L20:
	str	wzr, [sp, 28]
.L21:
	mov	w0, 99
	bl	_Z4funci
	cmp	w0, 0
	bne	.L22
	mov	w0, 100
	bl	_Z4funci
	cmp	w0, 0
	beq	.L22
	mov	w0, 1
	b	.L23
.L22:
	mov	w0, 0
.L23:
	cmp	w0, 0
	beq	.L24
	mov	w0, 1
	str	w0, [sp, 28]
	b	.L25
.L24:
	str	wzr, [sp, 28]
.L25:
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
