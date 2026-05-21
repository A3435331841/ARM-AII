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
	sub	x6, x1, #4
	mov	x5, 1
.L9:
	mov	x2, x5
	.p2align 3,,7
.L12:
	ldr	w3, [x0, x2, lsl 2]
	cbz	w3, .L11
	ldr	w4, [x1, x2, lsl 2]
	ldr	w3, [x6, x5, lsl 2]
	cmp	w4, w3
	beq	.L15
.L11:
	add	x2, x2, 1
	cmp	w2, 4
	bne	.L12
	add	x5, x5, 1
	add	x0, x0, 16
	cmp	x5, 4
	bne	.L9
	mov	w0, 1
	ret
	.p2align 2,,3
.L15:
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
	mov	x22, x3
	cmp	w2, 4
	beq	.L22
	stp	x19, x20, [sp, 16]
	.cfi_offset 20, -40
	.cfi_offset 19, -48
	mov	w19, w1
	cmp	w1, 0
	ble	.L35
	add	w20, w2, 1
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -8
	.cfi_offset 23, -16
	mov	x24, x0
	add	x23, x3, w2, sxtw 2
	mov	w21, 1
.L27:
	str	w21, [x23]
	mov	x3, x22
	mov	w2, w20
	mov	w1, w19
	mov	x0, x24
	add	w21, w21, 1
	bl	_Z13graphColoringPA4_iiiPi
	cbnz	w0, .L28
	str	wzr, [x23]
	cmp	w19, w21
	bge	.L27
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
.L25:
	mov	w0, 0
.L21:
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 64
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L22:
	.cfi_restore_state
	mov	x1, x3
	bl	_Z6isSafePA4_iPi
	cbz	w0, .L25
	stp	x19, x20, [sp, 16]
	.cfi_offset 20, -40
	.cfi_offset 19, -48
	mov	x19, 0
.L26:
	ldr	w0, [x22, x19, lsl 2]
	add	x19, x19, 1
	bl	putint
	mov	w0, 32
	bl	putch
	cmp	x19, 4
	bne	.L26
	mov	w0, 10
	bl	putch
	mov	w0, 1
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L28:
	.cfi_def_cfa_offset 64
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	.cfi_offset 23, -16
	.cfi_offset 24, -8
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	w0, 1
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
	b	.L21
	.p2align 2,,3
.L35:
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
	b	.L25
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
	add	x3, sp, 8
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
	stp	q2, q3, [x0]
	stp	xzr, xzr, [sp, 8]
	stp	q0, q1, [x0, 32]
	bl	_Z13graphColoringPA4_iiiPi
	cbz	w0, .L40
.L37:
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 88]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L41
	mov	w0, 0
	ldp	x29, x30, [sp, 96]
	add	sp, sp, 112
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
.L40:
	.cfi_restore_state
	bl	_Z12printMessagev
	b	.L37
.L41:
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
