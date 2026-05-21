	.arch armv8-a
	.file	"13_LCA.cpp"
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
	.type	_ZL4maxn, %object
	.size	_ZL4maxn, 4
_ZL4maxn:
	.word	10005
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
	.global	f
	.align	3
	.type	f, %object
	.size	f, 800400
f:
	.zero	800400
	.global	dep
	.align	3
	.type	dep, %object
	.size	dep, 40020
dep:
	.zero	40020
	.global	to
	.align	3
	.type	to, %object
	.size	to, 40020
to:
	.zero	40020
	.global	next
	.align	3
	.type	next, %object
	.size	next, 40020
next:
	.zero	40020
	.global	head
	.align	3
	.type	head, %object
	.size	head, 40020
head:
	.zero	40020
	.global	cnt
	.align	2
	.type	cnt, %object
	.size	cnt, 4
cnt:
	.zero	4
	.text
	.align	2
	.global	_Z8add_edgeii
	.type	_Z8add_edgeii, %function
_Z8add_edgeii:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	str	w1, [sp, 8]
	adrp	x0, cnt
	add	x0, x0, :lo12:cnt
	ldr	w1, [x0]
	adrp	x0, to
	add	x0, x0, :lo12:to
	sxtw	x1, w1
	ldr	w2, [sp, 8]
	str	w2, [x0, x1, lsl 2]
	adrp	x0, cnt
	add	x0, x0, :lo12:cnt
	ldr	w3, [x0]
	adrp	x0, head
	add	x0, x0, :lo12:head
	ldrsw	x1, [sp, 12]
	ldr	w2, [x0, x1, lsl 2]
	adrp	x0, next
	add	x0, x0, :lo12:next
	sxtw	x1, w3
	str	w2, [x0, x1, lsl 2]
	adrp	x0, cnt
	add	x0, x0, :lo12:cnt
	ldr	w2, [x0]
	adrp	x0, head
	add	x0, x0, :lo12:head
	ldrsw	x1, [sp, 12]
	str	w2, [x0, x1, lsl 2]
	adrp	x0, cnt
	add	x0, x0, :lo12:cnt
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, cnt
	add	x0, x0, :lo12:cnt
	str	w1, [x0]
	adrp	x0, f
	add	x2, x0, :lo12:f
	ldrsw	x1, [sp, 8]
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 4
	add	x0, x2, x0
	ldr	w1, [sp, 12]
	str	w1, [x0]
	nop
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z8add_edgeii, .-_Z8add_edgeii
	.align	2
	.global	_Z4initv
	.type	_Z4initv, %function
_Z4initv:
.LFB2:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	adrp	x0, dep
	add	x0, x0, :lo12:dep
	mov	w1, 1061109567
	str	w1, [x0]
	mov	w0, 1
	str	w0, [sp, 12]
	b	.L12
.L13:
	adrp	x0, head
	add	x0, x0, :lo12:head
	ldrsw	x1, [sp, 12]
	mov	w2, -1
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 12]
	add	w0, w0, 1
	str	w0, [sp, 12]
.L12:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 12]
	cmp	w1, w0
	ble	.L13
	nop
	nop
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z4initv, .-_Z4initv
	.align	2
	.global	_Z4treeii
	.type	_Z4treeii, %function
_Z4treeii:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	w0, [sp, 28]
	str	w1, [sp, 24]
	adrp	x0, dep
	add	x0, x0, :lo12:dep
	ldrsw	x1, [sp, 28]
	ldr	w2, [sp, 24]
	str	w2, [x0, x1, lsl 2]
	str	wzr, [sp, 40]
	b	.L15
.L16:
	adrp	x0, f
	add	x2, x0, :lo12:f
	ldrsw	x3, [sp, 40]
	ldrsw	x1, [sp, 28]
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x3
	ldr	w1, [x2, x0, lsl 2]
	ldr	w0, [sp, 40]
	add	w4, w0, 1
	adrp	x0, f
	add	x2, x0, :lo12:f
	ldrsw	x3, [sp, 40]
	sxtw	x1, w1
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x3
	ldr	w3, [x2, x0, lsl 2]
	adrp	x0, f
	add	x2, x0, :lo12:f
	sxtw	x4, w4
	ldrsw	x1, [sp, 28]
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x4
	str	w3, [x2, x0, lsl 2]
	ldr	w0, [sp, 40]
	add	w0, w0, 1
	str	w0, [sp, 40]
.L15:
	adrp	x0, f
	add	x2, x0, :lo12:f
	ldrsw	x3, [sp, 40]
	ldrsw	x1, [sp, 28]
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x3
	ldr	w0, [x2, x0, lsl 2]
	cmp	w0, 0
	bne	.L16
	adrp	x0, head
	add	x0, x0, :lo12:head
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	str	w0, [sp, 40]
	b	.L17
.L18:
	adrp	x0, to
	add	x0, x0, :lo12:to
	ldrsw	x1, [sp, 40]
	ldr	w0, [x0, x1, lsl 2]
	str	w0, [sp, 44]
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	mov	w1, w0
	ldr	w0, [sp, 44]
	bl	_Z4treeii
	adrp	x0, next
	add	x0, x0, :lo12:next
	ldrsw	x1, [sp, 40]
	ldr	w0, [x0, x1, lsl 2]
	str	w0, [sp, 40]
.L17:
	ldr	w0, [sp, 40]
	cmn	w0, #1
	bne	.L18
	nop
	nop
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	_Z4treeii, .-_Z4treeii
	.align	2
	.global	_Z3LCAii
	.type	_Z3LCAii, %function
_Z3LCAii:
.LFB4:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	w0, [sp, 12]
	str	w1, [sp, 8]
	adrp	x0, dep
	add	x0, x0, :lo12:dep
	ldrsw	x1, [sp, 12]
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, dep
	add	x0, x0, :lo12:dep
	ldrsw	x2, [sp, 8]
	ldr	w0, [x0, x2, lsl 2]
	cmp	w1, w0
	bge	.L20
	ldr	w0, [sp, 12]
	str	w0, [sp, 28]
	ldr	w0, [sp, 8]
	str	w0, [sp, 12]
	ldr	w0, [sp, 28]
	str	w0, [sp, 8]
.L20:
	mov	w0, 19
	str	w0, [sp, 24]
	b	.L21
.L23:
	adrp	x0, f
	add	x2, x0, :lo12:f
	ldrsw	x3, [sp, 24]
	ldrsw	x1, [sp, 12]
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x3
	ldr	w0, [x2, x0, lsl 2]
	cmp	w0, 0
	beq	.L22
	adrp	x0, f
	add	x2, x0, :lo12:f
	ldrsw	x3, [sp, 24]
	ldrsw	x1, [sp, 12]
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x3
	ldr	w1, [x2, x0, lsl 2]
	adrp	x0, dep
	add	x0, x0, :lo12:dep
	sxtw	x1, w1
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, dep
	add	x0, x0, :lo12:dep
	ldrsw	x2, [sp, 8]
	ldr	w0, [x0, x2, lsl 2]
	cmp	w1, w0
	blt	.L22
	adrp	x0, f
	add	x2, x0, :lo12:f
	ldrsw	x3, [sp, 24]
	ldrsw	x1, [sp, 12]
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x3
	ldr	w0, [x2, x0, lsl 2]
	str	w0, [sp, 12]
.L22:
	ldr	w0, [sp, 24]
	sub	w0, w0, #1
	str	w0, [sp, 24]
.L21:
	adrp	x0, dep
	add	x0, x0, :lo12:dep
	ldrsw	x1, [sp, 12]
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, dep
	add	x0, x0, :lo12:dep
	ldrsw	x2, [sp, 8]
	ldr	w0, [x0, x2, lsl 2]
	cmp	w1, w0
	bgt	.L23
	ldr	w1, [sp, 12]
	ldr	w0, [sp, 8]
	cmp	w1, w0
	bne	.L24
	ldr	w0, [sp, 12]
	b	.L25
.L24:
	mov	w0, 19
	str	w0, [sp, 24]
	b	.L26
.L28:
	adrp	x0, f
	add	x2, x0, :lo12:f
	ldrsw	x3, [sp, 24]
	ldrsw	x1, [sp, 12]
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x3
	ldr	w2, [x2, x0, lsl 2]
	adrp	x0, f
	add	x3, x0, :lo12:f
	ldrsw	x4, [sp, 24]
	ldrsw	x1, [sp, 8]
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x4
	ldr	w0, [x3, x0, lsl 2]
	cmp	w2, w0
	beq	.L27
	adrp	x0, f
	add	x2, x0, :lo12:f
	ldrsw	x3, [sp, 24]
	ldrsw	x1, [sp, 12]
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x3
	ldr	w0, [x2, x0, lsl 2]
	str	w0, [sp, 12]
	adrp	x0, f
	add	x2, x0, :lo12:f
	ldrsw	x3, [sp, 24]
	ldrsw	x1, [sp, 8]
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x3
	ldr	w0, [x2, x0, lsl 2]
	str	w0, [sp, 8]
.L27:
	ldr	w0, [sp, 24]
	sub	w0, w0, #1
	str	w0, [sp, 24]
.L26:
	ldr	w0, [sp, 24]
	cmp	w0, 0
	bge	.L28
	adrp	x0, f
	add	x2, x0, :lo12:f
	ldrsw	x1, [sp, 12]
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 4
	add	x0, x2, x0
	ldr	w0, [x0]
.L25:
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE4:
	.size	_Z3LCAii, .-_Z3LCAii
	.align	2
	.global	main
	.type	main, %function
main:
.LFB5:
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
	mov	w0, 1
	str	w0, [sp, 28]
	b	.L30
.L31:
	bl	_Z10quick_readv
	str	w0, [sp, 40]
	bl	_Z10quick_readv
	str	w0, [sp, 44]
	ldr	w1, [sp, 44]
	ldr	w0, [sp, 40]
	bl	_Z8add_edgeii
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L30:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 28]
	cmp	w1, w0
	bne	.L31
	mov	w1, 1
	mov	w0, 1
	bl	_Z4treeii
	b	.L32
.L33:
	bl	_Z10quick_readv
	str	w0, [sp, 32]
	bl	_Z10quick_readv
	str	w0, [sp, 36]
	ldr	w1, [sp, 36]
	ldr	w0, [sp, 32]
	bl	_Z3LCAii
	bl	putint
	mov	w0, 10
	bl	putch
	adrp	x0, m
	add	x0, x0, :lo12:m
	ldr	w0, [x0]
	sub	w1, w0, #1
	adrp	x0, m
	add	x0, x0, :lo12:m
	str	w1, [x0]
.L32:
	adrp	x0, m
	add	x0, x0, :lo12:m
	ldr	w0, [x0]
	cmp	w0, 0
	bne	.L33
	mov	w0, 0
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE5:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
