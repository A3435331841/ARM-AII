	.arch armv8-a
	.file	"09_BFS.cpp"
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
	.section	.rodata
	.align	2
	.type	_ZL4maxn, %object
	.size	_ZL4maxn, 4
_ZL4maxn:
	.word	1005
	.align	2
	.type	_ZL4maxm, %object
	.size	_ZL4maxm, 4
_ZL4maxm:
	.word	5005
	.global	to
	.bss
	.align	3
	.type	to, %object
	.size	to, 20020
to:
	.zero	20020
	.global	next
	.align	3
	.type	next, %object
	.size	next, 20020
next:
	.zero	20020
	.global	head
	.align	3
	.type	head, %object
	.size	head, 4020
head:
	.zero	4020
	.global	cnt
	.align	2
	.type	cnt, %object
	.size	cnt, 4
cnt:
	.zero	4
	.global	que
	.align	3
	.type	que, %object
	.size	que, 4020
que:
	.zero	4020
	.global	h
	.align	2
	.type	h, %object
	.size	h, 4
h:
	.zero	4
	.global	tail
	.align	2
	.type	tail, %object
	.size	tail, 4
tail:
	.zero	4
	.global	inq
	.align	3
	.type	inq, %object
	.size	inq, 4020
inq:
	.zero	4020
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
	adrp	x0, cnt
	add	x0, x0, :lo12:cnt
	ldr	w1, [x0]
	adrp	x0, to
	add	x0, x0, :lo12:to
	sxtw	x1, w1
	ldr	w2, [sp, 12]
	str	w2, [x0, x1, lsl 2]
	adrp	x0, cnt
	add	x0, x0, :lo12:cnt
	ldr	w3, [x0]
	adrp	x0, head
	add	x0, x0, :lo12:head
	ldrsw	x1, [sp, 8]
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
	ldrsw	x1, [sp, 8]
	str	w2, [x0, x1, lsl 2]
	adrp	x0, cnt
	add	x0, x0, :lo12:cnt
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, cnt
	add	x0, x0, :lo12:cnt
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
	str	wzr, [sp, 12]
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
	ldr	w0, [sp, 12]
	cmp	w0, 1004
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
	.global	_Z7inqueuei
	.type	_Z7inqueuei, %function
_Z7inqueuei:
.LFB3:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	adrp	x0, inq
	add	x0, x0, :lo12:inq
	ldrsw	x1, [sp, 12]
	mov	w2, 1
	str	w2, [x0, x1, lsl 2]
	adrp	x0, tail
	add	x0, x0, :lo12:tail
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, tail
	add	x0, x0, :lo12:tail
	str	w1, [x0]
	adrp	x0, tail
	add	x0, x0, :lo12:tail
	ldr	w1, [x0]
	adrp	x0, que
	add	x0, x0, :lo12:que
	sxtw	x1, w1
	ldr	w2, [sp, 12]
	str	w2, [x0, x1, lsl 2]
	nop
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	_Z7inqueuei, .-_Z7inqueuei
	.align	2
	.global	_Z9pop_queuev
	.type	_Z9pop_queuev, %function
_Z9pop_queuev:
.LFB4:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	adrp	x0, h
	add	x0, x0, :lo12:h
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, h
	add	x0, x0, :lo12:h
	str	w1, [x0]
	adrp	x0, h
	add	x0, x0, :lo12:h
	ldr	w1, [x0]
	adrp	x0, que
	add	x0, x0, :lo12:que
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	str	w0, [sp, 12]
	adrp	x0, h
	add	x0, x0, :lo12:h
	ldr	w1, [x0]
	adrp	x0, que
	add	x0, x0, :lo12:que
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE4:
	.size	_Z9pop_queuev, .-_Z9pop_queuev
	.align	2
	.global	_Z4sameii
	.type	_Z4sameii, %function
_Z4sameii:
.LFB5:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	w0, [sp, 28]
	str	w1, [sp, 24]
	adrp	x0, h
	add	x0, x0, :lo12:h
	str	wzr, [x0]
	adrp	x0, tail
	add	x0, x0, :lo12:tail
	str	wzr, [x0]
	ldr	w0, [sp, 28]
	bl	_Z7inqueuei
	str	wzr, [sp, 32]
	b	.L18
.L23:
	bl	_Z9pop_queuev
	str	w0, [sp, 44]
	ldr	w1, [sp, 44]
	ldr	w0, [sp, 24]
	cmp	w1, w0
	bne	.L19
	mov	w0, 1
	str	w0, [sp, 32]
.L19:
	adrp	x0, head
	add	x0, x0, :lo12:head
	ldrsw	x1, [sp, 44]
	ldr	w0, [x0, x1, lsl 2]
	str	w0, [sp, 36]
	b	.L20
.L22:
	adrp	x0, to
	add	x0, x0, :lo12:to
	ldrsw	x1, [sp, 36]
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, inq
	add	x0, x0, :lo12:inq
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 0
	bne	.L21
	adrp	x0, to
	add	x0, x0, :lo12:to
	ldrsw	x1, [sp, 36]
	ldr	w0, [x0, x1, lsl 2]
	bl	_Z7inqueuei
.L21:
	adrp	x0, next
	add	x0, x0, :lo12:next
	ldrsw	x1, [sp, 36]
	ldr	w0, [x0, x1, lsl 2]
	str	w0, [sp, 36]
.L20:
	ldr	w0, [sp, 36]
	cmn	w0, #1
	bne	.L22
.L18:
	adrp	x0, h
	add	x0, x0, :lo12:h
	ldr	w1, [x0]
	adrp	x0, tail
	add	x0, x0, :lo12:tail
	ldr	w0, [x0]
	cmp	w1, w0
	blt	.L23
	str	wzr, [sp, 40]
	b	.L24
.L25:
	adrp	x0, que
	add	x0, x0, :lo12:que
	ldrsw	x1, [sp, 40]
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, inq
	add	x0, x0, :lo12:inq
	sxtw	x1, w1
	str	wzr, [x0, x1, lsl 2]
	ldr	w0, [sp, 40]
	add	w0, w0, 1
	str	w0, [sp, 40]
.L24:
	adrp	x0, tail
	add	x0, x0, :lo12:tail
	ldr	w0, [x0]
	ldr	w1, [sp, 40]
	cmp	w1, w0
	ble	.L25
	ldr	w0, [sp, 32]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE5:
	.size	_Z4sameii, .-_Z4sameii
	.align	2
	.global	main
	.type	main, %function
main:
.LFB6:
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
	b	.L28
.L34:
	bl	getch
	str	w0, [sp, 28]
	b	.L29
.L31:
	bl	getch
	str	w0, [sp, 28]
.L29:
	ldr	w0, [sp, 28]
	cmp	w0, 81
	beq	.L30
	ldr	w0, [sp, 28]
	cmp	w0, 85
	bne	.L31
.L30:
	ldr	w0, [sp, 28]
	cmp	w0, 81
	bne	.L32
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
	b	.L33
.L32:
	bl	_Z10quick_readv
	str	w0, [sp, 32]
	bl	_Z10quick_readv
	str	w0, [sp, 36]
	ldr	w1, [sp, 36]
	ldr	w0, [sp, 32]
	bl	_Z8add_edgeii
.L33:
	adrp	x0, m
	add	x0, x0, :lo12:m
	ldr	w0, [x0]
	sub	w1, w0, #1
	adrp	x0, m
	add	x0, x0, :lo12:m
	str	w1, [x0]
.L28:
	adrp	x0, m
	add	x0, x0, :lo12:m
	ldr	w0, [x0]
	cmp	w0, 0
	bne	.L34
	mov	w0, 0
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE6:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
