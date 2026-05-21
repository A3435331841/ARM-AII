	.arch armv8-a
	.file	"20_sort.cpp"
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
	.section	.rodata
	.align	2
	.type	_ZL4maxn, %object
	.size	_ZL4maxn, 4
_ZL4maxn:
	.word	100005
	.text
	.align	2
	.global	_Z5sortAPi
	.type	_Z5sortAPi, %function
_Z5sortAPi:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	x0, [sp, 8]
	str	wzr, [sp, 20]
	b	.L11
.L15:
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	str	w0, [sp, 24]
	b	.L12
.L14:
	ldrsw	x0, [sp, 20]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w1, [x0]
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	ldr	x2, [sp, 8]
	add	x0, x2, x0
	ldr	w0, [x0]
	cmp	w1, w0
	ble	.L13
	ldrsw	x0, [sp, 20]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w0, [x0]
	str	w0, [sp, 28]
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x1, x1, x0
	ldrsw	x0, [sp, 20]
	lsl	x0, x0, 2
	ldr	x2, [sp, 8]
	add	x0, x2, x0
	ldr	w1, [x1]
	str	w1, [x0]
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w1, [sp, 28]
	str	w1, [x0]
.L13:
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L12:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 24]
	cmp	w1, w0
	blt	.L14
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	str	w0, [sp, 20]
.L11:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 20]
	cmp	w1, w0
	blt	.L15
	nop
	nop
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z5sortAPi, .-_Z5sortAPi
	.global	cnt
	.bss
	.align	3
	.type	cnt, %object
	.size	cnt, 1600080
cnt:
	.zero	1600080
	.text
	.align	2
	.global	_Z5sortBPi
	.type	_Z5sortBPi, %function
_Z5sortBPi:
.LFB2:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	x0, [sp, 8]
	str	wzr, [sp, 16]
	mov	w0, -100
	str	w0, [sp, 20]
	b	.L17
.L19:
	ldrsw	x0, [sp, 16]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w1, [x0]
	adrp	x0, cnt
	add	x0, x0, :lo12:cnt
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	ldrsw	x1, [sp, 16]
	lsl	x1, x1, 2
	ldr	x2, [sp, 8]
	add	x1, x2, x1
	ldr	w1, [x1]
	add	w2, w0, 1
	adrp	x0, cnt
	add	x0, x0, :lo12:cnt
	sxtw	x1, w1
	str	w2, [x0, x1, lsl 2]
	ldrsw	x0, [sp, 16]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w0, [x0]
	ldr	w1, [sp, 20]
	cmp	w1, w0
	bge	.L18
	ldrsw	x0, [sp, 16]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w0, [x0]
	str	w0, [sp, 20]
.L18:
	ldr	w0, [sp, 16]
	add	w0, w0, 1
	str	w0, [sp, 16]
.L17:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 16]
	cmp	w1, w0
	blt	.L19
	str	wzr, [sp, 16]
	str	wzr, [sp, 24]
	b	.L20
.L23:
	adrp	x0, cnt
	add	x0, x0, :lo12:cnt
	ldrsw	x1, [sp, 16]
	ldr	w0, [x0, x1, lsl 2]
	str	w0, [sp, 28]
	b	.L21
.L22:
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w1, [sp, 16]
	str	w1, [x0]
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
	ldr	w0, [sp, 28]
	sub	w0, w0, #1
	str	w0, [sp, 28]
.L21:
	ldr	w0, [sp, 28]
	cmp	w0, 0
	bne	.L22
	ldr	w0, [sp, 16]
	add	w0, w0, 1
	str	w0, [sp, 16]
.L20:
	ldr	w1, [sp, 16]
	ldr	w0, [sp, 20]
	cmp	w1, w0
	ble	.L23
	nop
	nop
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z5sortBPi, .-_Z5sortBPi
	.align	2
	.global	_Z5sortCPi
	.type	_Z5sortCPi, %function
_Z5sortCPi:
.LFB3:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	x0, [sp, 8]
	str	wzr, [sp, 16]
	b	.L25
.L29:
	ldr	w0, [sp, 16]
	str	w0, [sp, 20]
	ldr	w0, [sp, 16]
	add	w0, w0, 1
	str	w0, [sp, 24]
	b	.L26
.L28:
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w1, [x0]
	ldrsw	x0, [sp, 20]
	lsl	x0, x0, 2
	ldr	x2, [sp, 8]
	add	x0, x2, x0
	ldr	w0, [x0]
	cmp	w1, w0
	bge	.L27
	ldr	w0, [sp, 24]
	str	w0, [sp, 20]
.L27:
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L26:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 24]
	cmp	w1, w0
	blt	.L28
	ldrsw	x0, [sp, 16]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w0, [x0]
	str	w0, [sp, 28]
	ldrsw	x0, [sp, 20]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x1, x1, x0
	ldrsw	x0, [sp, 16]
	lsl	x0, x0, 2
	ldr	x2, [sp, 8]
	add	x0, x2, x0
	ldr	w1, [x1]
	str	w1, [x0]
	ldrsw	x0, [sp, 20]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w1, [sp, 28]
	str	w1, [x0]
	ldr	w0, [sp, 16]
	add	w0, w0, 1
	str	w0, [sp, 16]
.L25:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 16]
	cmp	w1, w0
	blt	.L29
	nop
	nop
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	_Z5sortCPi, .-_Z5sortCPi
	.global	x
	.bss
	.align	3
	.type	x, %object
	.size	x, 400020
x:
	.zero	400020
	.global	a
	.align	3
	.type	a, %object
	.size	a, 400020
a:
	.zero	400020
	.global	b
	.align	3
	.type	b, %object
	.size	b, 400020
b:
	.zero	400020
	.global	c
	.align	3
	.type	c, %object
	.size	c, 400020
c:
	.zero	400020
	.text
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
	mov	w1, w0
	adrp	x0, n
	add	x0, x0, :lo12:n
	str	w1, [x0]
	str	wzr, [sp, 28]
	b	.L31
.L32:
	bl	_Z10quick_readv
	mov	w2, w0
	adrp	x0, a
	add	x0, x0, :lo12:a
	ldrsw	x1, [sp, 28]
	str	w2, [x0, x1, lsl 2]
	adrp	x0, a
	add	x0, x0, :lo12:a
	ldrsw	x1, [sp, 28]
	ldr	w2, [x0, x1, lsl 2]
	adrp	x0, b
	add	x0, x0, :lo12:b
	ldrsw	x1, [sp, 28]
	str	w2, [x0, x1, lsl 2]
	adrp	x0, b
	add	x0, x0, :lo12:b
	ldrsw	x1, [sp, 28]
	ldr	w2, [x0, x1, lsl 2]
	adrp	x0, c
	add	x0, x0, :lo12:c
	ldrsw	x1, [sp, 28]
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L31:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 28]
	cmp	w1, w0
	bne	.L32
	adrp	x0, a
	add	x0, x0, :lo12:a
	bl	_Z5sortAPi
	adrp	x0, b
	add	x0, x0, :lo12:b
	bl	_Z5sortBPi
	adrp	x0, c
	add	x0, x0, :lo12:c
	bl	_Z5sortCPi
	str	wzr, [sp, 28]
	b	.L33
.L34:
	adrp	x0, b
	add	x0, x0, :lo12:b
	ldrsw	x1, [sp, 28]
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, a
	add	x0, x0, :lo12:a
	ldrsw	x2, [sp, 28]
	ldr	w0, [x0, x2, lsl 2]
	sub	w2, w1, w0
	adrp	x0, b
	add	x0, x0, :lo12:b
	ldrsw	x1, [sp, 28]
	str	w2, [x0, x1, lsl 2]
	adrp	x0, c
	add	x0, x0, :lo12:c
	ldrsw	x1, [sp, 28]
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, b
	add	x0, x0, :lo12:b
	ldrsw	x2, [sp, 28]
	ldr	w0, [x0, x2, lsl 2]
	sub	w1, w1, w0
	adrp	x0, a
	add	x0, x0, :lo12:a
	ldrsw	x2, [sp, 28]
	ldr	w0, [x0, x2, lsl 2]
	sub	w2, w1, w0
	adrp	x0, c
	add	x0, x0, :lo12:c
	ldrsw	x1, [sp, 28]
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L33:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 28]
	cmp	w1, w0
	bne	.L34
	str	wzr, [sp, 28]
	b	.L35
.L39:
	adrp	x0, b
	add	x0, x0, :lo12:b
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 0
	beq	.L36
	mov	w0, 1
	b	.L37
.L36:
	adrp	x0, c
	add	x0, x0, :lo12:c
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 0
	beq	.L38
	mov	w0, 2
	b	.L37
.L38:
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L35:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 28]
	cmp	w1, w0
	bne	.L39
	mov	w0, -123
.L37:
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
