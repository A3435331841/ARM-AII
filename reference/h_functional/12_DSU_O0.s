	.arch armv8-a
	.file	"12_DSU.cpp"
	.text
	.align	2
	.global	_Z10quick_readv
	.type	_Z10quick_readv, %function
_Z10quick_readv:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	bl	getch
	str	w0, [sp, 20]
	str	wzr, [sp, 24]
	str	wzr, [sp, 28]
	b	.L2
.L4:
	ldr	w0, [sp, 20]
	cmp	w0, 45
	bne	.L3
	mov	w0, 1
	str	w0, [sp, 28]
.L3:
	bl	getch
	str	w0, [sp, 20]
.L2:
	ldr	w0, [sp, 20]
	cmp	w0, 47
	ble	.L4
	ldr	w0, [sp, 20]
	cmp	w0, 57
	bgt	.L4
	b	.L5
.L7:
	ldr	w1, [sp, 24]
	mov	w0, w1
	lsl	w0, w0, 2
	add	w0, w0, w1
	lsl	w0, w0, 1
	mov	w1, w0
	ldr	w0, [sp, 20]
	add	w0, w1, w0
	sub	w0, w0, #48
	str	w0, [sp, 24]
	bl	getch
	str	w0, [sp, 20]
.L5:
	ldr	w0, [sp, 20]
	cmp	w0, 47
	ble	.L6
	ldr	w0, [sp, 20]
	cmp	w0, 57
	ble	.L7
.L6:
	ldr	w0, [sp, 28]
	cmp	w0, 0
	beq	.L8
	ldr	w0, [sp, 24]
	neg	w0, w0
	b	.L9
.L8:
	ldr	w0, [sp, 24]
.L9:
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z10quick_readv, .-_Z10quick_readv
	.global	n
	.bss
	.align	2
	.type	n, %object
	.size	n, 4
n:
	.zero	4
	.global	m
	.align	2
	.type	m, %object
	.size	m, 4
m:
	.zero	4
	.global	fa
	.align	3
	.type	fa, %object
	.size	fa, 400020
fa:
	.zero	400020
	.text
	.align	2
	.global	_Z4initv
	.type	_Z4initv, %function
_Z4initv:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	mov	w0, 1
	str	w0, [sp, 12]
	b	.L11
.L12:
	adrp	x0, fa
	add	x0, x0, :lo12:fa
	ldrsw	x1, [sp, 12]
	ldr	w2, [sp, 12]
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 12]
	add	w0, w0, 1
	str	w0, [sp, 12]
.L11:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 12]
	cmp	w1, w0
	ble	.L12
	nop
	nop
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z4initv, .-_Z4initv
	.align	2
	.global	_Z4findi
	.type	_Z4findi, %function
_Z4findi:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	w0, [sp, 28]
	adrp	x0, fa
	add	x0, x0, :lo12:fa
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	cmp	w1, w0
	bne	.L14
	ldr	w0, [sp, 28]
	b	.L15
.L14:
	adrp	x0, fa
	add	x0, x0, :lo12:fa
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	bl	_Z4findi
	str	w0, [sp, 44]
	adrp	x0, fa
	add	x0, x0, :lo12:fa
	ldrsw	x1, [sp, 28]
	ldr	w2, [sp, 44]
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 44]
.L15:
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z4findi, .-_Z4findi
	.align	2
	.global	_Z4sameii
	.type	_Z4sameii, %function
_Z4sameii:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	x19, [sp, 16]
	.cfi_offset 19, -32
	str	w0, [sp, 44]
	str	w1, [sp, 40]
	ldr	w0, [sp, 44]
	bl	_Z4findi
	mov	w19, w0
	ldr	w0, [sp, 40]
	bl	_Z4findi
	cmp	w19, w0
	cset	w0, eq
	and	w0, w0, 255
	cmp	w0, 0
	beq	.L17
	mov	w0, 1
	b	.L18
.L17:
	mov	w0, 0
.L18:
	ldr	x19, [sp, 16]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	_Z4sameii, .-_Z4sameii
	.align	2
	.global	main
	.type	main, %function
main:
.LFB4:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	bl	_Z10quick_readv
	mov	w1, w0
	adrp	x0, n
	add	x0, x0, :lo12:n
	str	w1, [x0]
	bl	_Z10quick_readv
	mov	w1, w0
	adrp	x0, m
	add	x0, x0, :lo12:m
	str	w1, [x0]
	bl	_Z4initv
	b	.L20
.L26:
	bl	getch
	str	w0, [sp, 28]
	b	.L21
.L23:
	bl	getch
	str	w0, [sp, 28]
.L21:
	ldr	w0, [sp, 28]
	cmp	w0, 81
	beq	.L22
	ldr	w0, [sp, 28]
	cmp	w0, 85
	bne	.L23
.L22:
	ldr	w0, [sp, 28]
	cmp	w0, 81
	bne	.L24
	bl	_Z10quick_readv
	str	w0, [sp, 40]
	bl	_Z10quick_readv
	str	w0, [sp, 44]
	ldr	w1, [sp, 44]
	ldr	w0, [sp, 40]
	bl	_Z4sameii
	bl	putint
	mov	w0, 10
	bl	putch
	b	.L25
.L24:
	bl	_Z10quick_readv
	bl	_Z4findi
	str	w0, [sp, 32]
	bl	_Z10quick_readv
	bl	_Z4findi
	str	w0, [sp, 36]
	adrp	x0, fa
	add	x0, x0, :lo12:fa
	ldrsw	x1, [sp, 32]
	ldr	w2, [sp, 36]
	str	w2, [x0, x1, lsl 2]
.L25:
	adrp	x0, m
	add	x0, x0, :lo12:m
	ldr	w0, [x0]
	sub	w1, w0, #1
	adrp	x0, m
	add	x0, x0, :lo12:m
	str	w1, [x0]
.L20:
	adrp	x0, m
	add	x0, x0, :lo12:m
	ldr	w0, [x0]
	cmp	w0, 0
	bne	.L26
	mov	w0, 0
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
