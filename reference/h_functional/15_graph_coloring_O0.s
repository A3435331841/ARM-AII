	.arch armv8-a
	.file	"15_graph_coloring.cpp"
	.text
	.section	.rodata
	.align	2
	.type	_ZL1V, %object
	.size	_ZL1V, 4
_ZL1V:
	.word	4
	.align	2
	.type	_ZL5space, %object
	.size	_ZL5space, 4
_ZL5space:
	.word	32
	.align	2
	.type	_ZL2LF, %object
	.size	_ZL2LF, 4
_ZL2LF:
	.word	10
	.text
	.align	2
	.global	_Z13printSolutionPi
	.type	_Z13printSolutionPi, %function
_Z13printSolutionPi:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	x0, [sp, 24]
	str	wzr, [sp, 44]
	b	.L2
.L3:
	ldrsw	x0, [sp, 44]
	lsl	x0, x0, 2
	ldr	x1, [sp, 24]
	add	x0, x1, x0
	ldr	w0, [x0]
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	w0, [sp, 44]
	add	w0, w0, 1
	str	w0, [sp, 44]
.L2:
	ldr	w0, [sp, 44]
	cmp	w0, 3
	ble	.L3
	mov	w0, 10
	bl	putch
	nop
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z13printSolutionPi, .-_Z13printSolutionPi
	.align	2
	.global	_Z12printMessagev
	.type	_Z12printMessagev, %function
_Z12printMessagev:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	mov	w0, 78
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
	mov	w0, 116
	bl	putch
	nop
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z12printMessagev, .-_Z12printMessagev
	.align	2
	.global	_Z6isSafePA4_iPi
	.type	_Z6isSafePA4_iPi, %function
_Z6isSafePA4_iPi:
.LFB2:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	x0, [sp, 8]
	str	x1, [sp]
	str	wzr, [sp, 24]
	b	.L6
.L11:
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 28]
	b	.L7
.L10:
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 4
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 0
	beq	.L8
	ldrsw	x0, [sp, 28]
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w1, [x0]
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	ldr	x2, [sp]
	add	x0, x2, x0
	ldr	w0, [x0]
	cmp	w1, w0
	bne	.L8
	mov	w0, 0
	b	.L9
.L8:
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L7:
	ldr	w0, [sp, 28]
	cmp	w0, 3
	ble	.L10
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L6:
	ldr	w0, [sp, 24]
	cmp	w0, 3
	ble	.L11
	mov	w0, 1
.L9:
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z6isSafePA4_iPi, .-_Z6isSafePA4_iPi
	.align	2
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
	str	x0, [sp, 40]
	str	w1, [sp, 36]
	str	w2, [sp, 32]
	str	x3, [sp, 24]
	ldr	w0, [sp, 32]
	cmp	w0, 4
	bne	.L13
	ldr	x1, [sp, 24]
	ldr	x0, [sp, 40]
	bl	_Z6isSafePA4_iPi
	cmp	w0, 0
	cset	w0, ne
	and	w0, w0, 255
	cmp	w0, 0
	beq	.L14
	ldr	x0, [sp, 24]
	bl	_Z13printSolutionPi
	mov	w0, 1
	b	.L15
.L14:
	mov	w0, 0
	b	.L15
.L13:
	mov	w0, 1
	str	w0, [sp, 60]
	b	.L16
.L18:
	ldrsw	x0, [sp, 32]
	lsl	x0, x0, 2
	ldr	x1, [sp, 24]
	add	x0, x1, x0
	ldr	w1, [sp, 60]
	str	w1, [x0]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	ldr	x3, [sp, 24]
	mov	w2, w0
	ldr	w1, [sp, 36]
	ldr	x0, [sp, 40]
	bl	_Z13graphColoringPA4_iiiPi
	cmp	w0, 0
	cset	w0, ne
	and	w0, w0, 255
	cmp	w0, 0
	beq	.L17
	mov	w0, 1
	b	.L15
.L17:
	ldrsw	x0, [sp, 32]
	lsl	x0, x0, 2
	ldr	x1, [sp, 24]
	add	x0, x1, x0
	str	wzr, [x0]
	ldr	w0, [sp, 60]
	add	w0, w0, 1
	str	w0, [sp, 60]
.L16:
	ldr	w1, [sp, 60]
	ldr	w0, [sp, 36]
	cmp	w1, w0
	ble	.L18
	mov	w0, 0
.L15:
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	_Z13graphColoringPA4_iiiPi, .-_Z13graphColoringPA4_iiiPi
	.align	2
	.global	main
	.type	main, %function
main:
.LFB4:
	.cfi_startproc
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	stp	x29, x30, [sp, 96]
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	add	x29, sp, 96
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 88]
	mov	x1, 0
	adrp	x0, .LC0
	add	x1, x0, :lo12:.LC0
	add	x0, sp, 24
	ldp	q0, q1, [x1]
	stp	q0, q1, [x0]
	ldp	q0, q1, [x1, 32]
	stp	q0, q1, [x0, 32]
	mov	w0, 3
	str	w0, [sp, 4]
	str	wzr, [sp]
	b	.L20
.L21:
	ldrsw	x0, [sp]
	lsl	x0, x0, 2
	add	x1, sp, 8
	str	wzr, [x1, x0]
	ldr	w0, [sp]
	add	w0, w0, 1
	str	w0, [sp]
.L20:
	ldr	w0, [sp]
	cmp	w0, 3
	ble	.L21
	add	x1, sp, 8
	add	x0, sp, 24
	mov	x3, x1
	mov	w2, 0
	ldr	w1, [sp, 4]
	bl	_Z13graphColoringPA4_iiiPi
	cmp	w0, 0
	cset	w0, eq
	and	w0, w0, 255
	cmp	w0, 0
	beq	.L22
	bl	_Z12printMessagev
.L22:
	mov	w0, 0
	mov	w1, w0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 88]
	ldr	x2, [x0]
	subs	x3, x3, x2
	mov	x2, 0
	beq	.L24
	bl	__stack_chk_fail
.L24:
	mov	w0, w1
	ldp	x29, x30, [sp, 96]
	add	sp, sp, 112
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.section	.rodata
	.align	3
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
	.text
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
