	.arch armv8-a
	.file	"75_max_flow.cpp"
	.text
	.section	.rodata
	.align	2
	.type	_ZL3INF, %object
	.size	_ZL3INF, 4
_ZL3INF:
	.word	1879048192
	.global	size
	.bss
	.align	3
	.type	size, %object
	.size	size, 40
size:
	.zero	40
	.global	to
	.align	3
	.type	to, %object
	.size	to, 400
to:
	.zero	400
	.global	cap
	.align	3
	.type	cap, %object
	.size	cap, 400
cap:
	.zero	400
	.global	rev
	.align	3
	.type	rev, %object
	.size	rev, 400
rev:
	.zero	400
	.global	used
	.align	3
	.type	used, %object
	.size	used, 40
used:
	.zero	40
	.text
	.align	2
	.global	_Z9my_memsetPiii
	.type	_Z9my_memsetPiii, %function
_Z9my_memsetPiii:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	x0, [sp, 8]
	str	w1, [sp, 4]
	str	w2, [sp]
	str	wzr, [sp, 28]
	b	.L2
.L3:
	ldrsw	x0, [sp, 28]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w1, [sp, 4]
	str	w1, [x0]
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L2:
	ldr	w1, [sp, 28]
	ldr	w0, [sp]
	cmp	w1, w0
	blt	.L3
	nop
	nop
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z9my_memsetPiii, .-_Z9my_memsetPiii
	.align	2
	.global	_Z8add_nodeiii
	.type	_Z8add_nodeiii, %function
_Z8add_nodeiii:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	str	w1, [sp, 8]
	str	w2, [sp, 4]
	adrp	x0, size
	add	x0, x0, :lo12:size
	ldrsw	x1, [sp, 12]
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, to
	add	x2, x0, :lo12:to
	sxtw	x3, w1
	ldrsw	x1, [sp, 12]
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x3
	ldr	w1, [sp, 8]
	str	w1, [x2, x0, lsl 2]
	adrp	x0, size
	add	x0, x0, :lo12:size
	ldrsw	x1, [sp, 12]
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, cap
	add	x2, x0, :lo12:cap
	sxtw	x3, w1
	ldrsw	x1, [sp, 12]
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x3
	ldr	w1, [sp, 4]
	str	w1, [x2, x0, lsl 2]
	adrp	x0, size
	add	x0, x0, :lo12:size
	ldrsw	x1, [sp, 12]
	ldr	w4, [x0, x1, lsl 2]
	adrp	x0, size
	add	x0, x0, :lo12:size
	ldrsw	x1, [sp, 8]
	ldr	w3, [x0, x1, lsl 2]
	adrp	x0, rev
	add	x2, x0, :lo12:rev
	sxtw	x4, w4
	ldrsw	x1, [sp, 12]
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x4
	str	w3, [x2, x0, lsl 2]
	adrp	x0, size
	add	x0, x0, :lo12:size
	ldrsw	x1, [sp, 8]
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, to
	add	x2, x0, :lo12:to
	sxtw	x3, w1
	ldrsw	x1, [sp, 8]
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x3
	ldr	w1, [sp, 12]
	str	w1, [x2, x0, lsl 2]
	adrp	x0, size
	add	x0, x0, :lo12:size
	ldrsw	x1, [sp, 8]
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, cap
	add	x2, x0, :lo12:cap
	sxtw	x3, w1
	ldrsw	x1, [sp, 8]
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x3
	str	wzr, [x2, x0, lsl 2]
	adrp	x0, size
	add	x0, x0, :lo12:size
	ldrsw	x1, [sp, 8]
	ldr	w4, [x0, x1, lsl 2]
	adrp	x0, size
	add	x0, x0, :lo12:size
	ldrsw	x1, [sp, 12]
	ldr	w3, [x0, x1, lsl 2]
	adrp	x0, rev
	add	x2, x0, :lo12:rev
	sxtw	x4, w4
	ldrsw	x1, [sp, 8]
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x4
	str	w3, [x2, x0, lsl 2]
	adrp	x0, size
	add	x0, x0, :lo12:size
	ldrsw	x1, [sp, 12]
	ldr	w0, [x0, x1, lsl 2]
	add	w2, w0, 1
	adrp	x0, size
	add	x0, x0, :lo12:size
	ldrsw	x1, [sp, 12]
	str	w2, [x0, x1, lsl 2]
	adrp	x0, size
	add	x0, x0, :lo12:size
	ldrsw	x1, [sp, 8]
	ldr	w0, [x0, x1, lsl 2]
	add	w2, w0, 1
	adrp	x0, size
	add	x0, x0, :lo12:size
	ldrsw	x1, [sp, 8]
	str	w2, [x0, x1, lsl 2]
	nop
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z8add_nodeiii, .-_Z8add_nodeiii
	.align	2
	.global	_Z3dfsiii
	.type	_Z3dfsiii, %function
_Z3dfsiii:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	w0, [sp, 28]
	str	w1, [sp, 24]
	str	w2, [sp, 20]
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 24]
	cmp	w1, w0
	bne	.L6
	ldr	w0, [sp, 20]
	b	.L7
.L6:
	adrp	x0, used
	add	x0, x0, :lo12:used
	ldrsw	x1, [sp, 28]
	mov	w2, 1
	str	w2, [x0, x1, lsl 2]
	str	wzr, [sp, 36]
	b	.L8
.L14:
	adrp	x0, to
	add	x2, x0, :lo12:to
	ldrsw	x3, [sp, 36]
	ldrsw	x1, [sp, 28]
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x3
	ldr	w1, [x2, x0, lsl 2]
	adrp	x0, used
	add	x0, x0, :lo12:used
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 0
	beq	.L9
	ldr	w0, [sp, 36]
	add	w0, w0, 1
	str	w0, [sp, 36]
	b	.L8
.L9:
	adrp	x0, cap
	add	x2, x0, :lo12:cap
	ldrsw	x3, [sp, 36]
	ldrsw	x1, [sp, 28]
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x3
	ldr	w0, [x2, x0, lsl 2]
	cmp	w0, 0
	bgt	.L10
	ldr	w0, [sp, 36]
	add	w0, w0, 1
	str	w0, [sp, 36]
	b	.L8
.L10:
	adrp	x0, cap
	add	x2, x0, :lo12:cap
	ldrsw	x3, [sp, 36]
	ldrsw	x1, [sp, 28]
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x3
	ldr	w0, [x2, x0, lsl 2]
	ldr	w1, [sp, 20]
	cmp	w1, w0
	bge	.L11
	ldr	w0, [sp, 20]
	str	w0, [sp, 40]
	b	.L12
.L11:
	adrp	x0, cap
	add	x2, x0, :lo12:cap
	ldrsw	x3, [sp, 36]
	ldrsw	x1, [sp, 28]
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x3
	ldr	w0, [x2, x0, lsl 2]
	str	w0, [sp, 40]
.L12:
	adrp	x0, to
	add	x2, x0, :lo12:to
	ldrsw	x3, [sp, 36]
	ldrsw	x1, [sp, 28]
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x3
	ldr	w0, [x2, x0, lsl 2]
	ldr	w2, [sp, 40]
	ldr	w1, [sp, 24]
	bl	_Z3dfsiii
	str	w0, [sp, 44]
	ldr	w0, [sp, 44]
	cmp	w0, 0
	ble	.L13
	adrp	x0, cap
	add	x2, x0, :lo12:cap
	ldrsw	x3, [sp, 36]
	ldrsw	x1, [sp, 28]
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x3
	ldr	w1, [x2, x0, lsl 2]
	ldr	w0, [sp, 44]
	sub	w3, w1, w0
	adrp	x0, cap
	add	x2, x0, :lo12:cap
	ldrsw	x4, [sp, 36]
	ldrsw	x1, [sp, 28]
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x4
	str	w3, [x2, x0, lsl 2]
	adrp	x0, to
	add	x2, x0, :lo12:to
	ldrsw	x3, [sp, 36]
	ldrsw	x1, [sp, 28]
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x3
	ldr	w4, [x2, x0, lsl 2]
	adrp	x0, rev
	add	x2, x0, :lo12:rev
	ldrsw	x3, [sp, 36]
	ldrsw	x1, [sp, 28]
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x3
	ldr	w1, [x2, x0, lsl 2]
	adrp	x0, cap
	add	x2, x0, :lo12:cap
	sxtw	x3, w1
	sxtw	x1, w4
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x3
	ldr	w2, [x2, x0, lsl 2]
	adrp	x0, to
	add	x3, x0, :lo12:to
	ldrsw	x4, [sp, 36]
	ldrsw	x1, [sp, 28]
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x4
	ldr	w5, [x3, x0, lsl 2]
	adrp	x0, rev
	add	x3, x0, :lo12:rev
	ldrsw	x4, [sp, 36]
	ldrsw	x1, [sp, 28]
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x4
	ldr	w1, [x3, x0, lsl 2]
	ldr	w0, [sp, 44]
	add	w3, w2, w0
	adrp	x0, cap
	add	x2, x0, :lo12:cap
	sxtw	x4, w1
	sxtw	x1, w5
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x4
	str	w3, [x2, x0, lsl 2]
	ldr	w0, [sp, 44]
	b	.L7
.L13:
	ldr	w0, [sp, 36]
	add	w0, w0, 1
	str	w0, [sp, 36]
.L8:
	adrp	x0, size
	add	x0, x0, :lo12:size
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 36]
	cmp	w1, w0
	blt	.L14
	mov	w0, 0
.L7:
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z3dfsiii, .-_Z3dfsiii
	.align	2
	.global	_Z8max_flowii
	.type	_Z8max_flowii, %function
_Z8max_flowii:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	w0, [sp, 28]
	str	w1, [sp, 24]
	str	wzr, [sp, 40]
.L18:
	mov	w2, 10
	mov	w1, 0
	adrp	x0, used
	add	x0, x0, :lo12:used
	bl	_Z9my_memsetPiii
	mov	w2, 1879048192
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 28]
	bl	_Z3dfsiii
	str	w0, [sp, 44]
	ldr	w0, [sp, 44]
	cmp	w0, 0
	bne	.L16
	ldr	w0, [sp, 40]
	b	.L19
.L16:
	ldr	w1, [sp, 40]
	ldr	w0, [sp, 44]
	add	w0, w1, w0
	str	w0, [sp, 40]
	b	.L18
.L19:
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	_Z8max_flowii, .-_Z8max_flowii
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
	bl	getint
	str	w0, [sp, 32]
	bl	getint
	str	w0, [sp, 28]
	mov	w2, 10
	mov	w1, 0
	adrp	x0, size
	add	x0, x0, :lo12:size
	bl	_Z9my_memsetPiii
	b	.L21
.L22:
	bl	getint
	str	w0, [sp, 36]
	bl	getint
	str	w0, [sp, 40]
	bl	getint
	str	w0, [sp, 44]
	ldr	w2, [sp, 44]
	ldr	w1, [sp, 40]
	ldr	w0, [sp, 36]
	bl	_Z8add_nodeiii
	ldr	w0, [sp, 28]
	sub	w0, w0, #1
	str	w0, [sp, 28]
.L21:
	ldr	w0, [sp, 28]
	cmp	w0, 0
	bgt	.L22
	ldr	w1, [sp, 32]
	mov	w0, 1
	bl	_Z8max_flowii
	bl	putint
	mov	w0, 10
	bl	putch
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
