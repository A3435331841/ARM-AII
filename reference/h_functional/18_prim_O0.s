	.arch armv8-a
	.file	"18_prim.cpp"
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
	.section	.rodata
	.align	2
	.type	_ZL4maxm, %object
	.size	_ZL4maxm, 4
_ZL4maxm:
	.word	1005
	.align	2
	.type	_ZL4maxn, %object
	.size	_ZL4maxn, 4
_ZL4maxn:
	.word	105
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
	.global	u
	.align	3
	.type	u, %object
	.size	u, 4020
u:
	.zero	4020
	.global	v
	.align	3
	.type	v, %object
	.size	v, 4020
v:
	.zero	4020
	.global	c
	.align	3
	.type	c, %object
	.size	c, 4020
c:
	.zero	4020
	.global	fa
	.align	3
	.type	fa, %object
	.size	fa, 4020
fa:
	.zero	4020
	.text
	.align	2
	.global	_Z4findi
	.type	_Z4findi, %function
_Z4findi:
.LFB1:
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
	bne	.L11
	ldr	w0, [sp, 28]
	b	.L12
.L11:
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
.L12:
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z4findi, .-_Z4findi
	.align	2
	.global	_Z4sameii
	.type	_Z4sameii, %function
_Z4sameii:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	w0, [sp, 28]
	str	w1, [sp, 24]
	ldr	w0, [sp, 28]
	bl	_Z4findi
	str	w0, [sp, 28]
	ldr	w0, [sp, 24]
	bl	_Z4findi
	str	w0, [sp, 24]
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 24]
	cmp	w1, w0
	bne	.L14
	mov	w0, 1
	b	.L15
.L14:
	mov	w0, 0
.L15:
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z4sameii, .-_Z4sameii
	.align	2
	.global	_Z4primv
	.type	_Z4primv, %function
_Z4primv:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	x19, [sp, 16]
	.cfi_offset 19, -32
	str	wzr, [sp, 32]
	b	.L17
.L21:
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 36]
	b	.L18
.L20:
	adrp	x0, c
	add	x0, x0, :lo12:c
	ldrsw	x1, [sp, 32]
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, c
	add	x0, x0, :lo12:c
	ldrsw	x2, [sp, 36]
	ldr	w0, [x0, x2, lsl 2]
	cmp	w1, w0
	ble	.L19
	adrp	x0, u
	add	x0, x0, :lo12:u
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	str	w0, [sp, 44]
	adrp	x0, u
	add	x0, x0, :lo12:u
	ldrsw	x1, [sp, 36]
	ldr	w2, [x0, x1, lsl 2]
	adrp	x0, u
	add	x0, x0, :lo12:u
	ldrsw	x1, [sp, 32]
	str	w2, [x0, x1, lsl 2]
	adrp	x0, u
	add	x0, x0, :lo12:u
	ldrsw	x1, [sp, 36]
	ldr	w2, [sp, 44]
	str	w2, [x0, x1, lsl 2]
	adrp	x0, v
	add	x0, x0, :lo12:v
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	str	w0, [sp, 44]
	adrp	x0, v
	add	x0, x0, :lo12:v
	ldrsw	x1, [sp, 36]
	ldr	w2, [x0, x1, lsl 2]
	adrp	x0, v
	add	x0, x0, :lo12:v
	ldrsw	x1, [sp, 32]
	str	w2, [x0, x1, lsl 2]
	adrp	x0, v
	add	x0, x0, :lo12:v
	ldrsw	x1, [sp, 36]
	ldr	w2, [sp, 44]
	str	w2, [x0, x1, lsl 2]
	adrp	x0, c
	add	x0, x0, :lo12:c
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	str	w0, [sp, 44]
	adrp	x0, c
	add	x0, x0, :lo12:c
	ldrsw	x1, [sp, 36]
	ldr	w2, [x0, x1, lsl 2]
	adrp	x0, c
	add	x0, x0, :lo12:c
	ldrsw	x1, [sp, 32]
	str	w2, [x0, x1, lsl 2]
	adrp	x0, c
	add	x0, x0, :lo12:c
	ldrsw	x1, [sp, 36]
	ldr	w2, [sp, 44]
	str	w2, [x0, x1, lsl 2]
.L19:
	ldr	w0, [sp, 36]
	add	w0, w0, 1
	str	w0, [sp, 36]
.L18:
	adrp	x0, m
	add	x0, x0, :lo12:m
	ldr	w0, [x0]
	ldr	w1, [sp, 36]
	cmp	w1, w0
	blt	.L20
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L17:
	adrp	x0, m
	add	x0, x0, :lo12:m
	ldr	w0, [x0]
	ldr	w1, [sp, 32]
	cmp	w1, w0
	blt	.L21
	mov	w0, 1
	str	w0, [sp, 32]
	b	.L22
.L23:
	adrp	x0, fa
	add	x0, x0, :lo12:fa
	ldrsw	x1, [sp, 32]
	ldr	w2, [sp, 32]
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L22:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 32]
	cmp	w1, w0
	ble	.L23
	str	wzr, [sp, 32]
	str	wzr, [sp, 40]
	b	.L24
.L26:
	adrp	x0, u
	add	x0, x0, :lo12:u
	ldrsw	x1, [sp, 32]
	ldr	w2, [x0, x1, lsl 2]
	adrp	x0, v
	add	x0, x0, :lo12:v
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	mov	w1, w0
	mov	w0, w2
	bl	_Z4sameii
	cmp	w0, 0
	cset	w0, ne
	and	w0, w0, 255
	cmp	w0, 0
	beq	.L25
	b	.L24
.L25:
	adrp	x0, c
	add	x0, x0, :lo12:c
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 40]
	add	w0, w1, w0
	str	w0, [sp, 40]
	adrp	x0, v
	add	x0, x0, :lo12:v
	ldrsw	x1, [sp, 32]
	ldr	w19, [x0, x1, lsl 2]
	adrp	x0, u
	add	x0, x0, :lo12:u
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	bl	_Z4findi
	mov	w1, w0
	adrp	x0, fa
	add	x0, x0, :lo12:fa
	sxtw	x1, w1
	str	w19, [x0, x1, lsl 2]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L24:
	adrp	x0, m
	add	x0, x0, :lo12:m
	ldr	w0, [x0]
	ldr	w1, [sp, 32]
	cmp	w1, w0
	blt	.L26
	ldr	w0, [sp, 40]
	ldr	x19, [sp, 16]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	_Z4primv, .-_Z4primv
	.align	2
	.global	main
	.type	main, %function
main:
.LFB4:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	bl	_Z10quick_readv
	str	w0, [sp, 24]
	bl	_Z10quick_readv
	str	w0, [sp, 28]
	str	wzr, [sp, 20]
	b	.L29
.L30:
	bl	_Z10quick_readv
	mov	w2, w0
	adrp	x0, u
	add	x0, x0, :lo12:u
	ldrsw	x1, [sp, 20]
	str	w2, [x0, x1, lsl 2]
	bl	_Z10quick_readv
	mov	w2, w0
	adrp	x0, v
	add	x0, x0, :lo12:v
	ldrsw	x1, [sp, 20]
	str	w2, [x0, x1, lsl 2]
	bl	_Z10quick_readv
	mov	w2, w0
	adrp	x0, c
	add	x0, x0, :lo12:c
	ldrsw	x1, [sp, 20]
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	str	w0, [sp, 20]
.L29:
	ldr	w1, [sp, 20]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	blt	.L30
	bl	_Z4primv
	nop
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
