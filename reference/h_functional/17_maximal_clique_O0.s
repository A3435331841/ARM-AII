	.arch armv8-a
	.file	"17_maximal_clique.cpp"
	.text
	.section	.rodata
	.align	2
	.type	_ZL4maxN, %object
	.size	_ZL4maxN, 4
_ZL4maxN:
	.word	30
	.align	2
	.type	_ZL4maxM, %object
	.size	_ZL4maxM, 4
_ZL4maxM:
	.word	600
	.global	store
	.bss
	.align	3
	.type	store, %object
	.size	store, 120
store:
	.zero	120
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
	.global	graph
	.align	3
	.type	graph, %object
	.size	graph, 3600
graph:
	.zero	3600
	.text
	.align	2
	.global	_Z9is_cliquei
	.type	_Z9is_cliquei, %function
_Z9is_cliquei:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	w0, [sp, 12]
	mov	w0, 1
	str	w0, [sp, 24]
	b	.L2
.L7:
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 28]
	b	.L3
.L6:
	adrp	x0, store
	add	x0, x0, :lo12:store
	ldrsw	x1, [sp, 24]
	ldr	w4, [x0, x1, lsl 2]
	adrp	x0, store
	add	x0, x0, :lo12:store
	ldrsw	x1, [sp, 28]
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, graph
	add	x2, x0, :lo12:graph
	sxtw	x3, w1
	sxtw	x1, w4
	mov	x0, x1
	lsl	x0, x0, 4
	sub	x0, x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x3
	ldr	w0, [x2, x0, lsl 2]
	cmp	w0, 0
	bne	.L4
	mov	w0, 0
	b	.L5
.L4:
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L3:
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 12]
	cmp	w1, w0
	blt	.L6
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L2:
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 12]
	cmp	w1, w0
	blt	.L7
	mov	w0, 1
.L5:
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z9is_cliquei, .-_Z9is_cliquei
	.align	2
	.global	_Z10maxCliquesii
	.type	_Z10maxCliquesii, %function
_Z10maxCliquesii:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	w0, [sp, 28]
	str	w1, [sp, 24]
	str	wzr, [sp, 36]
	mov	w0, 1
	str	w0, [sp, 40]
	mov	w0, 1
	str	w0, [sp, 28]
	b	.L9
.L12:
	adrp	x0, store
	add	x0, x0, :lo12:store
	ldrsw	x1, [sp, 24]
	ldr	w2, [sp, 40]
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	bl	_Z9is_cliquei
	cmp	w0, 0
	cset	w0, ne
	and	w0, w0, 255
	cmp	w0, 0
	beq	.L10
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 36]
	cmp	w1, w0
	ble	.L11
	ldr	w0, [sp, 24]
	str	w0, [sp, 36]
.L11:
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	mov	w1, w0
	ldr	w0, [sp, 40]
	bl	_Z10maxCliquesii
	str	w0, [sp, 44]
	ldr	w1, [sp, 44]
	ldr	w0, [sp, 36]
	cmp	w1, w0
	ble	.L10
	ldr	w0, [sp, 44]
	str	w0, [sp, 36]
.L10:
	ldr	w0, [sp, 40]
	add	w0, w0, 1
	str	w0, [sp, 40]
.L9:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 40]
	cmp	w1, w0
	ble	.L12
	ldr	w0, [sp, 36]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z10maxCliquesii, .-_Z10maxCliquesii
	.align	2
	.global	main
	.type	main, %function
main:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	mov	x13, 4816
	sub	sp, sp, x13
	.cfi_def_cfa_offset 4832
	str	xzr, [sp, 1024]
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 4808]
	mov	x1, 0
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
	str	wzr, [sp, 4]
	b	.L15
.L16:
	bl	getint
	mov	w2, w0
	ldrsw	x0, [sp, 4]
	lsl	x0, x0, 3
	add	x1, sp, 8
	str	w2, [x1, x0]
	bl	getint
	mov	w2, w0
	ldrsw	x0, [sp, 4]
	lsl	x0, x0, 3
	add	x1, sp, 12
	str	w2, [x1, x0]
	ldr	w0, [sp, 4]
	add	w0, w0, 1
	str	w0, [sp, 4]
.L15:
	adrp	x0, m
	add	x0, x0, :lo12:m
	ldr	w0, [x0]
	ldr	w1, [sp, 4]
	cmp	w1, w0
	blt	.L16
	str	wzr, [sp, 4]
	b	.L17
.L18:
	ldrsw	x0, [sp, 4]
	lsl	x0, x0, 3
	add	x1, sp, 8
	ldr	w4, [x1, x0]
	ldrsw	x0, [sp, 4]
	lsl	x0, x0, 3
	add	x1, sp, 12
	ldr	w1, [x1, x0]
	adrp	x0, graph
	add	x2, x0, :lo12:graph
	sxtw	x3, w1
	sxtw	x1, w4
	mov	x0, x1
	lsl	x0, x0, 4
	sub	x0, x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x3
	mov	w1, 1
	str	w1, [x2, x0, lsl 2]
	ldrsw	x0, [sp, 4]
	lsl	x0, x0, 3
	add	x1, sp, 12
	ldr	w4, [x1, x0]
	ldrsw	x0, [sp, 4]
	lsl	x0, x0, 3
	add	x1, sp, 8
	ldr	w1, [x1, x0]
	adrp	x0, graph
	add	x2, x0, :lo12:graph
	sxtw	x3, w1
	sxtw	x1, w4
	mov	x0, x1
	lsl	x0, x0, 4
	sub	x0, x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x3
	mov	w1, 1
	str	w1, [x2, x0, lsl 2]
	ldr	w0, [sp, 4]
	add	w0, w0, 1
	str	w0, [sp, 4]
.L17:
	adrp	x0, m
	add	x0, x0, :lo12:m
	ldr	w0, [x0]
	ldr	w1, [sp, 4]
	cmp	w1, w0
	blt	.L18
	mov	w1, 1
	mov	w0, 0
	bl	_Z10maxCliquesii
	bl	putint
	mov	w0, 0
	mov	w1, w0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 4808]
	ldr	x2, [x0]
	subs	x3, x3, x2
	mov	x2, 0
	beq	.L20
	bl	__stack_chk_fail
.L20:
	mov	w0, w1
	mov	x13, 4816
	add	sp, sp, x13
	.cfi_def_cfa_offset 16
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
