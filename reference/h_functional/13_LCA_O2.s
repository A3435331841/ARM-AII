	.arch armv8-a
	.file	"13_LCA.cpp"
	.text
	.align	2
	.p2align 4,,11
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
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -16
	.cfi_offset 20, -8
	bl	getch
	sub	w1, w0, #48
	mov	w19, 0
	cmp	w1, 9
	bls	.L2
	mov	w20, 1
	.p2align 3,,7
.L4:
	cmp	w0, 45
	csel	w19, w19, w20, ne
	bl	getch
	sub	w1, w0, #48
	cmp	w1, 9
	bhi	.L4
.L2:
	mov	w1, 0
	.p2align 3,,7
.L5:
	add	w1, w1, w1, lsl 2
	add	w20, w0, w1, lsl 1
	bl	getch
	sub	w2, w0, #48
	sub	w1, w20, #48
	cmp	w2, 9
	bls	.L5
	cmp	w19, 0
	mov	w0, 48
	sub	w0, w0, w20
	csel	w0, w0, w1, ne
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z10quick_readv, .-_Z10quick_readv
	.align	2
	.p2align 4,,11
	.global	_Z8add_edgeii
	.type	_Z8add_edgeii, %function
_Z8add_edgeii:
.LFB1:
	.cfi_startproc
	adrp	x10, .LANCHOR0
	sbfiz	x2, x1, 2, 32
	add	x2, x2, w1, sxtw
	sxtw	x9, w0
	ldr	w6, [x10, #:lo12:.LANCHOR0]
	adrp	x3, head
	add	x3, x3, :lo12:head
	lsl	x2, x2, 4
	adrp	x7, to
	adrp	x5, next
	sxtw	x8, w6
	add	x7, x7, :lo12:to
	add	x5, x5, :lo12:next
	adrp	x4, f
	add	x4, x4, :lo12:f
	ldr	w11, [x3, x9, lsl 2]
	add	w12, w6, 1
	str	w12, [x10, #:lo12:.LANCHOR0]
	str	w1, [x7, x8, lsl 2]
	str	w6, [x3, x9, lsl 2]
	str	w11, [x5, x8, lsl 2]
	str	w0, [x4, x2]
	ret
	.cfi_endproc
.LFE1:
	.size	_Z8add_edgeii, .-_Z8add_edgeii
	.align	2
	.p2align 4,,11
	.global	_Z4initv
	.type	_Z4initv, %function
_Z4initv:
.LFB2:
	.cfi_startproc
	adrp	x0, .LANCHOR0+4
	adrp	x1, dep
	mov	w3, 1061109567
	ldr	w2, [x0, #:lo12:.LANCHOR0+4]
	str	w3, [x1, #:lo12:dep]
	cmp	w2, 0
	ble	.L15
	sbfiz	x2, x2, 2, 32
	adrp	x0, head+4
	mov	w1, 255
	add	x0, x0, :lo12:head+4
	b	memset
	.p2align 2,,3
.L15:
	ret
	.cfi_endproc
.LFE2:
	.size	_Z4initv, .-_Z4initv
	.align	2
	.p2align 4,,11
	.global	_Z4treeii
	.type	_Z4treeii, %function
_Z4treeii:
.LFB3:
	.cfi_startproc
	sxtw	x6, w0
	adrp	x5, f
	add	x5, x5, :lo12:f
	adrp	x3, dep
	add	x2, x6, x6, lsl 2
	add	x3, x3, :lo12:dep
	lsl	x2, x2, 4
	str	w1, [x3, x6, lsl 2]
	ldr	w2, [x5, x2]
	cbz	w2, .L22
	mov	w4, 80
	mov	x3, 0
	smaddl	x0, w0, w4, x5
	add	x4, x0, 4
	.p2align 3,,7
.L21:
	sbfiz	x0, x2, 2, 32
	add	x2, x0, w2, sxtw
	lsl	x2, x2, 2
	add	x2, x2, w3, sxtw
	ldr	w2, [x5, x2, lsl 2]
	str	w2, [x4, x3, lsl 2]
	add	x3, x3, 1
	cbnz	w2, .L21
.L22:
	adrp	x0, head
	add	x0, x0, :lo12:head
	ldr	w0, [x0, x6, lsl 2]
	cmn	w0, #1
	beq	.L29
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	add	w20, w1, 1
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -16
	.cfi_offset 22, -8
	adrp	x22, to
	adrp	x21, next
	add	x22, x22, :lo12:to
	add	x21, x21, :lo12:next
.L23:
	sxtw	x19, w0
	mov	w1, w20
	ldr	w0, [x22, x19, lsl 2]
	bl	_Z4treeii
	ldr	w0, [x21, x19, lsl 2]
	cmn	w0, #1
	bne	.L23
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L29:
	ret
	.cfi_endproc
.LFE3:
	.size	_Z4treeii, .-_Z4treeii
	.align	2
	.p2align 4,,11
	.global	_Z3LCAii
	.type	_Z3LCAii, %function
_Z3LCAii:
.LFB4:
	.cfi_startproc
	mov	w5, w0
	sxtw	x3, w1
	adrp	x9, dep
	add	x0, x9, :lo12:dep
	ldr	w8, [x0, w5, sxtw 2]
	ldr	w0, [x0, x3, lsl 2]
	cmp	w8, w0
	blt	.L31
	ble	.L39
	mov	w2, w1
	sxtw	x3, w5
	mov	x1, x3
	mov	w8, w0
	mov	w5, w2
.L31:
	adrp	x7, f
	add	x9, x9, :lo12:dep
	add	x6, x7, :lo12:f
	mov	w0, 19
	b	.L35
	.p2align 2,,3
.L33:
	ldr	w4, [x9, w2, sxtw 2]
	cmp	w4, w8
	blt	.L44
	mov	w1, w2
	sub	w0, w0, #1
	cmp	w4, w8
	ble	.L32
.L45:
	sxtw	x3, w1
.L35:
	add	x2, x3, x3, lsl 2
	lsl	x2, x2, 2
	add	x2, x2, w0, sxtw
	ldr	w2, [x6, x2, lsl 2]
	cbnz	w2, .L33
.L44:
	ldr	w4, [x9, x3, lsl 2]
	sub	w0, w0, #1
	cmp	w4, w8
	bgt	.L45
.L32:
	mov	w0, w1
	cmp	w1, w5
	beq	.L30
	adrp	x7, f
	sxtw	x3, w1
	add	x6, x7, :lo12:f
	mov	w4, 19
	.p2align 3,,7
.L38:
	sbfiz	x1, x5, 2, 32
	add	x2, x3, x3, lsl 2
	add	x1, x1, w5, sxtw
	sxtw	x0, w4
	add	x2, x0, x2, lsl 2
	sub	w4, w4, #1
	add	x1, x0, x1, lsl 2
	ldr	w0, [x6, x2, lsl 2]
	ldr	w1, [x6, x1, lsl 2]
	cmp	w0, w1
	beq	.L37
	mov	w5, w1
	sxtw	x3, w0
.L37:
	cmn	w4, #1
	bne	.L38
	add	x3, x3, x3, lsl 2
	add	x6, x7, :lo12:f
	lsl	x3, x3, 4
	ldr	w0, [x6, x3]
.L30:
	ret
.L39:
	mov	w0, w1
	mov	w1, w5
	mov	w5, w0
	b	.L32
	.cfi_endproc
.LFE4:
	.size	_Z3LCAii, .-_Z3LCAii
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB5:
	.cfi_startproc
	stp	x29, x30, [sp, -80]!
	.cfi_def_cfa_offset 80
	.cfi_offset 29, -80
	.cfi_offset 30, -72
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -64
	.cfi_offset 20, -56
	adrp	x20, .LANCHOR0
	add	x19, x20, :lo12:.LANCHOR0
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -48
	.cfi_offset 22, -40
	bl	_Z10quick_readv
	str	w0, [x19, 4]
	bl	_Z10quick_readv
	adrp	x1, dep
	ldr	w21, [x19, 4]
	mov	w2, 1061109567
	str	w0, [x19, 8]
	str	w2, [x1, #:lo12:dep]
	cmp	w21, 0
	ble	.L47
	adrp	x0, head+4
	sbfiz	x2, x21, 2, 32
	add	x0, x0, :lo12:head+4
	mov	w1, 255
	bl	memset
	cmp	w21, 1
	beq	.L48
.L47:
	adrp	x22, next
	adrp	x21, f
	add	x22, x22, :lo12:next
	add	x21, x21, :lo12:f
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -24
	.cfi_offset 23, -32
	adrp	x23, to
	add	x23, x23, :lo12:to
	stp	x25, x26, [sp, 64]
	.cfi_offset 26, -8
	.cfi_offset 25, -16
	adrp	x26, head
	add	x25, x20, :lo12:.LANCHOR0
	add	x26, x26, :lo12:head
	mov	w24, 1
	.p2align 3,,7
.L49:
	bl	_Z10quick_readv
	mov	w19, w0
	bl	_Z10quick_readv
	sbfiz	x1, x0, 2, 32
	ldp	w2, w5, [x25]
	add	x1, x1, w0, sxtw
	sxtw	x4, w19
	add	w24, w24, 1
	lsl	x1, x1, 4
	add	w6, w2, 1
	sxtw	x3, w2
	str	w6, [x25]
	ldr	w7, [x26, x4, lsl 2]
	str	w19, [x21, x1]
	str	w2, [x26, x4, lsl 2]
	str	w0, [x23, x3, lsl 2]
	str	w7, [x22, x3, lsl 2]
	cmp	w5, w24
	bne	.L49
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
	ldp	x25, x26, [sp, 64]
	.cfi_restore 26
	.cfi_restore 25
.L48:
	add	x20, x20, :lo12:.LANCHOR0
	mov	w1, 1
	mov	w0, w1
	bl	_Z4treeii
	ldr	w0, [x20, 8]
	cbz	w0, .L50
	.p2align 3,,7
.L51:
	bl	_Z10quick_readv
	mov	w19, w0
	bl	_Z10quick_readv
	mov	w1, w0
	mov	w0, w19
	bl	_Z3LCAii
	bl	putint
	mov	w0, 10
	bl	putch
	ldr	w0, [x20, 8]
	sub	w0, w0, #1
	str	w0, [x20, 8]
	cbnz	w0, .L51
.L50:
	mov	w0, 0
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 80
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE5:
	.size	main, .-main
	.global	cnt
	.global	head
	.global	next
	.global	to
	.global	dep
	.global	f
	.global	m
	.global	n
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	cnt, %object
	.size	cnt, 4
cnt:
	.zero	4
	.type	n, %object
	.size	n, 4
n:
	.zero	4
	.type	m, %object
	.size	m, 4
m:
	.zero	4
	.zero	4
	.type	head, %object
	.size	head, 40020
head:
	.zero	40020
	.zero	4
	.type	next, %object
	.size	next, 40020
next:
	.zero	40020
	.zero	4
	.type	to, %object
	.size	to, 40020
to:
	.zero	40020
	.zero	4
	.type	dep, %object
	.size	dep, 40020
dep:
	.zero	40020
	.zero	4
	.type	f, %object
	.size	f, 800400
f:
	.zero	800400
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
