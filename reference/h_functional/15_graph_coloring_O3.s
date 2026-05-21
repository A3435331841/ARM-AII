	.arch armv8-a
	.file	"15_graph_coloring.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z13printSolutionPi
	.type	_Z13printSolutionPi, %function
_Z13printSolutionPi:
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
	mov	x20, x0
	mov	x19, 0
.L2:
	ldr	w0, [x20, x19, lsl 2]
	add	x19, x19, 1
	bl	putint
	mov	w0, 32
	bl	putch
	cmp	x19, 4
	bne	.L2
	ldp	x19, x20, [sp, 16]
	mov	w0, 10
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	b	putch
	.cfi_endproc
.LFE0:
	.size	_Z13printSolutionPi, .-_Z13printSolutionPi
	.align	2
	.p2align 4,,11
	.global	_Z12printMessagev
	.type	_Z12printMessagev, %function
_Z12printMessagev:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	w0, 78
	mov	x29, sp
	bl	putch
	mov	w0, 111
	bl	putch
	mov	w0, 116
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w0, 101
	bl	putch
	mov	w0, 120
	bl	putch
	mov	w0, 105
	bl	putch
	mov	w0, 115
	bl	putch
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	mov	w0, 116
	b	putch
	.cfi_endproc
.LFE1:
	.size	_Z12printMessagev, .-_Z12printMessagev
	.align	2
	.p2align 4,,11
	.global	_Z6isSafePA4_iPi
	.type	_Z6isSafePA4_iPi, %function
_Z6isSafePA4_iPi:
.LFB2:
	.cfi_startproc
	ldr	w2, [x0, 4]
	cbz	w2, .L9
	ldp	w2, w3, [x1]
	cmp	w3, w2
	beq	.L20
.L9:
	ldr	w2, [x0, 8]
	cbz	w2, .L13
	ldr	w2, [x1]
	ldr	w3, [x1, 8]
	cmp	w3, w2
	beq	.L20
.L13:
	ldr	w2, [x0, 12]
	cbnz	w2, .L36
.L12:
	ldr	w2, [x0, 24]
	cbz	w2, .L14
	ldp	w2, w3, [x1, 4]
	cmp	w3, w2
	beq	.L20
.L14:
	ldr	w2, [x0, 28]
	cbz	w2, .L15
	ldr	w2, [x1, 4]
	ldr	w3, [x1, 12]
	cmp	w3, w2
	beq	.L20
.L15:
	ldr	w2, [x0, 44]
	mov	w0, 1
	cbz	w2, .L8
	ldp	w2, w0, [x1, 8]
	cmp	w2, w0
	cset	w0, ne
.L8:
	ret
	.p2align 2,,3
.L36:
	ldr	w2, [x1]
	ldr	w3, [x1, 12]
	cmp	w3, w2
	bne	.L12
.L20:
	mov	w0, 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z6isSafePA4_iPi, .-_Z6isSafePA4_iPi
	.align	2
	.p2align 4,,11
	.global	_Z13graphColoringPA4_iiiPi
	.type	_Z13graphColoringPA4_iiiPi, %function
_Z13graphColoringPA4_iiiPi:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	mov	x21, x3
	stp	x23, x24, [sp, 48]
	.cfi_offset 23, -16
	.cfi_offset 24, -8
	mov	x24, x0
	cmp	w2, 4
	beq	.L38
	stp	x19, x20, [sp, 16]
	.cfi_offset 20, -40
	.cfi_offset 19, -48
	mov	w19, w1
	cmp	w1, 0
	ble	.L68
	add	x23, x3, w2, sxtw 2
	add	w20, w2, 1
	mov	w22, 1
.L50:
	str	w22, [x23]
	mov	x3, x21
	mov	w2, w20
	mov	w1, w19
	mov	x0, x24
	add	w22, w22, 1
	bl	_Z13graphColoringPA4_iiiPi
	cbnz	w0, .L52
	str	wzr, [x23]
	cmp	w19, w22
	bge	.L50
.L68:
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
.L42:
	mov	w0, 0
.L37:
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x29, x30, [sp], 64
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 21
	.cfi_restore 22
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L38:
	.cfi_restore_state
	ldr	w0, [x0, 4]
	cbz	w0, .L41
	ldp	w0, w1, [x3]
	cmp	w1, w0
	beq	.L42
.L41:
	ldr	w0, [x24, 8]
	cbz	w0, .L45
	ldr	w0, [x21]
	ldr	w1, [x21, 8]
	cmp	w1, w0
	beq	.L42
.L45:
	ldr	w0, [x24, 12]
	cbz	w0, .L44
	ldr	w0, [x21]
	ldr	w1, [x21, 12]
	cmp	w1, w0
	beq	.L42
.L44:
	ldr	w0, [x24, 24]
	cbz	w0, .L46
	ldp	w0, w1, [x21, 4]
	cmp	w1, w0
	beq	.L42
.L46:
	ldr	w0, [x24, 28]
	cbnz	w0, .L69
.L47:
	ldr	w0, [x24, 44]
	stp	x19, x20, [sp, 16]
	.cfi_offset 20, -40
	.cfi_offset 19, -48
	cbz	w0, .L51
	ldp	w0, w1, [x21, 8]
	cmp	w1, w0
	beq	.L68
.L51:
	mov	x19, 0
.L49:
	ldr	w0, [x21, x19, lsl 2]
	add	x19, x19, 1
	bl	putint
	mov	w0, 32
	bl	putch
	cmp	x19, 4
	bne	.L49
	mov	w0, 10
	bl	putch
	mov	w0, 1
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 21
	.cfi_restore 22
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L69:
	.cfi_def_cfa_offset 64
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	.cfi_offset 23, -16
	.cfi_offset 24, -8
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	ldr	w0, [x21, 4]
	ldr	w1, [x21, 12]
	cmp	w1, w0
	bne	.L47
	b	.L42
	.p2align 2,,3
.L52:
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	mov	w0, 1
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
	b	.L37
	.cfi_endproc
.LFE3:
	.size	_Z13graphColoringPA4_iiiPi, .-_Z13graphColoringPA4_iiiPi
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB4:
	.cfi_startproc
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	adrp	x4, :got:__stack_chk_guard
	adrp	x1, .LANCHOR0
	add	x1, x1, :lo12:.LANCHOR0
	add	x0, sp, 24
	mov	x3, sp
	stp	x29, x30, [sp, 96]
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	add	x29, sp, 96
	mov	w2, 0
	ldr	x4, [x4, #:got_lo12:__stack_chk_guard]
	ldp	q2, q3, [x1]
	ldr	x5, [x4]
	str	x5, [sp, 88]
	mov	x5, 0
	ldp	q0, q1, [x1, 32]
	mov	w1, 3
	stp	xzr, xzr, [sp]
	stp	q2, q3, [x0]
	stp	q0, q1, [x0, 32]
	bl	_Z13graphColoringPA4_iiiPi
	cbz	w0, .L74
.L71:
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 88]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L75
	mov	w0, 0
	ldp	x29, x30, [sp, 96]
	add	sp, sp, 112
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
.L74:
	.cfi_restore_state
	bl	_Z12printMessagev
	b	.L71
.L75:
	bl	__stack_chk_fail
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.section	.rodata
	.align	3
	.set	.LANCHOR0,. + 0
.LC0:
	.word	0
	.word	1
	.word	1
	.word	1
	.word	1
	.word	0
	.word	1
	.word	0
	.word	1
	.word	1
	.word	0
	.word	1
	.word	1
	.word	0
	.word	1
	.word	0
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
