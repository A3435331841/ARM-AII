	.arch armv8-a
	.file	"70_dijkstra.cpp"
	.text
	.section	.rodata
	.align	2
	.type	_ZL3INF, %object
	.size	_ZL3INF, 4
_ZL3INF:
	.word	65535
	.global	e
	.bss
	.align	3
	.type	e, %object
	.size	e, 1024
e:
	.zero	1024
	.global	book
	.align	3
	.type	book, %object
	.size	book, 64
book:
	.zero	64
	.global	dis
	.align	3
	.type	dis, %object
	.size	dis, 64
dis:
	.zero	64
	.global	n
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
	.global	v1
	.align	2
	.type	v1, %object
	.size	v1, 4
v1:
	.zero	4
	.global	v2
	.align	2
	.type	v2, %object
	.size	v2, 4
v2:
	.zero	4
	.global	w
	.align	2
	.type	w, %object
	.size	w, 4
w:
	.zero	4
	.text
	.align	2
	.global	_Z8Dijkstrav
	.type	_Z8Dijkstrav, %function
_Z8Dijkstrav:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	mov	w0, 1
	str	w0, [sp, 12]
	b	.L2
.L3:
	adrp	x0, e
	add	x0, x0, :lo12:e
	ldrsw	x1, [sp, 12]
	add	x1, x1, 16
	ldr	w2, [x0, x1, lsl 2]
	adrp	x0, dis
	add	x0, x0, :lo12:dis
	ldrsw	x1, [sp, 12]
	str	w2, [x0, x1, lsl 2]
	adrp	x0, book
	add	x0, x0, :lo12:book
	ldrsw	x1, [sp, 12]
	str	wzr, [x0, x1, lsl 2]
	ldr	w0, [sp, 12]
	add	w0, w0, 1
	str	w0, [sp, 12]
.L2:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 12]
	cmp	w1, w0
	ble	.L3
	adrp	x0, book
	add	x0, x0, :lo12:book
	mov	w1, 1
	str	w1, [x0, 4]
	mov	w0, 1
	str	w0, [sp, 12]
	b	.L4
.L11:
	mov	w0, 65535
	str	w0, [sp, 16]
	str	wzr, [sp, 20]
	mov	w0, 1
	str	w0, [sp, 24]
	b	.L5
.L7:
	adrp	x0, dis
	add	x0, x0, :lo12:dis
	ldrsw	x1, [sp, 24]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 16]
	cmp	w1, w0
	ble	.L6
	adrp	x0, book
	add	x0, x0, :lo12:book
	ldrsw	x1, [sp, 24]
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 0
	bne	.L6
	adrp	x0, dis
	add	x0, x0, :lo12:dis
	ldrsw	x1, [sp, 24]
	ldr	w0, [x0, x1, lsl 2]
	str	w0, [sp, 16]
	ldr	w0, [sp, 24]
	str	w0, [sp, 20]
.L6:
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L5:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 24]
	cmp	w1, w0
	ble	.L7
	adrp	x0, book
	add	x0, x0, :lo12:book
	ldrsw	x1, [sp, 20]
	mov	w2, 1
	str	w2, [x0, x1, lsl 2]
	mov	w0, 1
	str	w0, [sp, 28]
	b	.L8
.L10:
	adrp	x0, e
	add	x0, x0, :lo12:e
	ldrsw	x1, [sp, 28]
	ldrsw	x2, [sp, 20]
	lsl	x2, x2, 4
	add	x1, x2, x1
	ldr	w1, [x0, x1, lsl 2]
	mov	w0, 65534
	cmp	w1, w0
	bgt	.L9
	adrp	x0, dis
	add	x0, x0, :lo12:dis
	ldrsw	x1, [sp, 28]
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, dis
	add	x0, x0, :lo12:dis
	ldrsw	x2, [sp, 20]
	ldr	w2, [x0, x2, lsl 2]
	adrp	x0, e
	add	x0, x0, :lo12:e
	ldrsw	x3, [sp, 28]
	ldrsw	x4, [sp, 20]
	lsl	x4, x4, 4
	add	x3, x4, x3
	ldr	w0, [x0, x3, lsl 2]
	add	w0, w2, w0
	cmp	w1, w0
	ble	.L9
	adrp	x0, dis
	add	x0, x0, :lo12:dis
	ldrsw	x1, [sp, 20]
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, e
	add	x0, x0, :lo12:e
	ldrsw	x2, [sp, 28]
	ldrsw	x3, [sp, 20]
	lsl	x3, x3, 4
	add	x2, x3, x2
	ldr	w0, [x0, x2, lsl 2]
	add	w2, w1, w0
	adrp	x0, dis
	add	x0, x0, :lo12:dis
	ldrsw	x1, [sp, 28]
	str	w2, [x0, x1, lsl 2]
.L9:
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L8:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 28]
	cmp	w1, w0
	ble	.L10
	ldr	w0, [sp, 12]
	add	w0, w0, 1
	str	w0, [sp, 12]
.L4:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 12]
	cmp	w1, w0
	blt	.L11
	nop
	nop
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z8Dijkstrav, .-_Z8Dijkstrav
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
	adrp	x0, n
	add	x0, x0, :lo12:n
	str	w1, [x0]
	bl	getint
	mov	w1, w0
	adrp	x0, m
	add	x0, x0, :lo12:m
	str	w1, [x0]
	mov	w0, 1
	str	w0, [sp, 16]
	b	.L13
.L18:
	mov	w0, 1
	str	w0, [sp, 20]
	b	.L14
.L17:
	ldr	w1, [sp, 16]
	ldr	w0, [sp, 20]
	cmp	w1, w0
	bne	.L15
	adrp	x0, e
	add	x0, x0, :lo12:e
	ldrsw	x1, [sp, 20]
	ldrsw	x2, [sp, 16]
	lsl	x2, x2, 4
	add	x1, x2, x1
	str	wzr, [x0, x1, lsl 2]
	b	.L16
.L15:
	adrp	x0, e
	add	x0, x0, :lo12:e
	ldrsw	x1, [sp, 20]
	ldrsw	x2, [sp, 16]
	lsl	x2, x2, 4
	add	x1, x2, x1
	mov	w2, 65535
	str	w2, [x0, x1, lsl 2]
.L16:
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	str	w0, [sp, 20]
.L14:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 20]
	cmp	w1, w0
	ble	.L17
	ldr	w0, [sp, 16]
	add	w0, w0, 1
	str	w0, [sp, 16]
.L13:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 16]
	cmp	w1, w0
	ble	.L18
	mov	w0, 1
	str	w0, [sp, 16]
	b	.L19
.L20:
	bl	getint
	str	w0, [sp, 24]
	bl	getint
	str	w0, [sp, 28]
	bl	getint
	mov	w3, w0
	adrp	x0, e
	add	x0, x0, :lo12:e
	ldrsw	x1, [sp, 28]
	ldrsw	x2, [sp, 24]
	lsl	x2, x2, 4
	add	x1, x2, x1
	str	w3, [x0, x1, lsl 2]
	ldr	w0, [sp, 16]
	add	w0, w0, 1
	str	w0, [sp, 16]
.L19:
	adrp	x0, m
	add	x0, x0, :lo12:m
	ldr	w0, [x0]
	ldr	w1, [sp, 16]
	cmp	w1, w0
	ble	.L20
	bl	_Z8Dijkstrav
	mov	w0, 1
	str	w0, [sp, 16]
	b	.L21
.L22:
	adrp	x0, dis
	add	x0, x0, :lo12:dis
	ldrsw	x1, [sp, 16]
	ldr	w0, [x0, x1, lsl 2]
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	w0, [sp, 16]
	add	w0, w0, 1
	str	w0, [sp, 16]
.L21:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 16]
	cmp	w1, w0
	ble	.L22
	mov	w0, 10
	bl	putch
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
