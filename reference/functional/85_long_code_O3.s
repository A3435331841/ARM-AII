	.arch armv8-a
	.file	"85_long_code.cpp"
	.text
	.align	2
	.p2align 4,,11
	.type	_Z9QuickSortPiii.part.0, %function
_Z9QuickSortPiii.part.0:
.LFB10:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	mov	x20, x0
	str	x21, [sp, 32]
	.cfi_offset 21, -16
	mov	w21, w2
.L14:
	ldr	w6, [x20, w1, sxtw 2]
	add	x0, x20, w1, sxtw 2
	mov	w3, w21
	mov	w2, w1
	cmp	w1, w21
	bge	.L26
	.p2align 3,,7
.L2:
	sxtw	x3, w3
	.p2align 3,,7
.L12:
	ldr	w4, [x20, x3, lsl 2]
	mov	w19, w3
	cmp	w6, w4
	bgt	.L27
	sub	w19, w3, #1
	sub	x3, x3, #1
	cmp	w2, w3
	blt	.L12
	cmp	w2, w19
	bge	.L7
.L28:
	add	x3, x20, w2, sxtw 2
	mov	w4, w2
	b	.L8
	.p2align 2,,3
.L10:
	add	x3, x3, 4
	cmp	w19, w4
	beq	.L9
.L8:
	ldr	w5, [x3]
	mov	w2, w4
	mov	x0, x3
	add	w4, w4, 1
	cmp	w6, w5
	bgt	.L10
	sub	w3, w19, #1
	str	w5, [x20, w19, sxtw 2]
	cmp	w3, w2
	bgt	.L2
	mov	w19, w2
	sub	w2, w2, #1
	b	.L15
	.p2align 2,,3
.L27:
	str	w4, [x20, w2, sxtw 2]
	add	w2, w2, 1
	cmp	w2, w19
	blt	.L28
.L7:
	mov	w19, w2
	sub	w2, w2, #1
	.p2align 3,,7
.L9:
	add	x0, x20, w19, sxtw 2
.L15:
	str	w6, [x0]
	cmp	w1, w2
	bge	.L13
	mov	x0, x20
	bl	_Z9QuickSortPiii.part.0
.L13:
	add	w1, w19, 1
	cmp	w1, w21
	blt	.L14
	ldp	x19, x20, [sp, 16]
	ldr	x21, [sp, 32]
	ldp	x29, x30, [sp], 48
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L26:
	.cfi_restore_state
	sub	w2, w1, #1
	mov	w19, w1
	b	.L15
	.cfi_endproc
.LFE10:
	.size	_Z9QuickSortPiii.part.0, .-_Z9QuickSortPiii.part.0
	.align	2
	.p2align 4,,11
	.global	_Z10bubblesortPi
	.type	_Z10bubblesortPi, %function
_Z10bubblesortPi:
.LFB0:
	.cfi_startproc
	adrp	x1, .LANCHOR0
	add	x5, x0, 4
	add	x9, x1, :lo12:.LANCHOR0
	mov	w8, 0
	ldr	w7, [x1, #:lo12:.LANCHOR0]
	cmp	w7, 1
	ble	.L31
	.p2align 3,,7
.L30:
	sub	w4, w7, w8
	mov	x1, 0
	cmp	w4, 1
	ble	.L34
	.p2align 3,,7
.L35:
	ldr	w3, [x0, x1, lsl 2]
	sub	w6, w4, #1
	ldr	w2, [x5, x1, lsl 2]
	cmp	w3, w2
	ble	.L32
	str	w3, [x5, x1, lsl 2]
	str	w2, [x0, x1, lsl 2]
	add	x1, x1, 1
	ldr	w7, [x9]
	sub	w4, w7, w8
	sub	w2, w4, #1
	cmp	w2, w1
	bgt	.L35
.L34:
	add	w8, w8, 1
	sub	w1, w7, #1
	cmp	w1, w8
	bgt	.L30
.L31:
	mov	w0, 0
	ret
	.p2align 2,,3
.L32:
	add	x1, x1, 1
	cmp	w6, w1
	bgt	.L35
	add	w8, w8, 1
	sub	w1, w7, #1
	cmp	w1, w8
	bgt	.L30
	b	.L31
	.cfi_endproc
.LFE0:
	.size	_Z10bubblesortPi, .-_Z10bubblesortPi
	.align	2
	.p2align 4,,11
	.global	_Z10insertsortPi
	.type	_Z10insertsortPi, %function
_Z10insertsortPi:
.LFB1:
	.cfi_startproc
	adrp	x1, .LANCHOR0
	add	x7, x1, :lo12:.LANCHOR0
	add	x5, x0, 4
	mov	x6, 1
	ldr	w1, [x1, #:lo12:.LANCHOR0]
	cmp	w1, 1
	ble	.L50
	.p2align 3,,7
.L41:
	ldr	w4, [x0, x6, lsl 2]
	sub	x1, x6, #1
	.p2align 3,,7
.L42:
	ldr	w2, [x0, x1, lsl 2]
	cmp	w2, w4
	ble	.L51
	str	w2, [x5, x1, lsl 2]
	sub	x1, x1, #1
	cmn	w1, #1
	bne	.L42
	mov	x3, x0
.L43:
	str	w4, [x3]
	add	x6, x6, 1
	ldr	w1, [x7]
	cmp	w1, w6
	bgt	.L41
.L50:
	mov	w0, 0
	ret
	.p2align 2,,3
.L51:
	add	w3, w1, 1
	add	x3, x0, w3, sxtw 2
	b	.L43
	.cfi_endproc
.LFE1:
	.size	_Z10insertsortPi, .-_Z10insertsortPi
	.align	2
	.p2align 4,,11
	.global	_Z9QuickSortPiii
	.type	_Z9QuickSortPiii, %function
_Z9QuickSortPiii:
.LFB2:
	.cfi_startproc
	cmp	w1, w2
	bge	.L55
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	bl	_Z9QuickSortPiii.part.0
	mov	w0, 0
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L55:
	mov	w0, 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z9QuickSortPiii, .-_Z9QuickSortPiii
	.align	2
	.p2align 4,,11
	.global	_Z6getMidPi
	.type	_Z6getMidPi, %function
_Z6getMidPi:
.LFB3:
	.cfi_startproc
	adrp	x2, .LANCHOR0
	mov	x1, x0
	ldr	w2, [x2, #:lo12:.LANCHOR0]
	add	w0, w2, w2, lsr 31
	asr	w0, w0, 1
	sbfiz	x3, x0, 2, 32
	ldr	w0, [x1, w0, sxtw 2]
	tbnz	x2, 0, .L58
	add	x1, x1, x3
	ldr	w1, [x1, -4]
	add	w0, w0, w1
	add	w0, w0, w0, lsr 31
	asr	w0, w0, 1
.L58:
	ret
	.cfi_endproc
.LFE3:
	.size	_Z6getMidPi, .-_Z6getMidPi
	.align	2
	.p2align 4,,11
	.global	_Z7getMostPi
	.type	_Z7getMostPi, %function
_Z7getMostPi:
.LFB4:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	sub	sp, sp, #4016
	.cfi_def_cfa_offset 4048
	.cfi_offset 19, -16
	.cfi_offset 20, -8
	str	xzr, [sp, 1024]
	adrp	x3, :got:__stack_chk_guard
	add	x6, sp, 8
	mov	x20, x0
	ldr	x3, [x3, #:got_lo12:__stack_chk_guard]
	mov	x0, x6
	mov	x2, 4000
	mov	w1, 0
	ldr	x4, [x3]
	str	x4, [sp, 4008]
	mov	x4, 0
	bl	memset
	mov	x6, x0
	adrp	x0, .LANCHOR0
	ldr	w0, [x0, #:lo12:.LANCHOR0]
	cmp	w0, 0
	ble	.L61
	mov	x2, 0
	mov	w3, 0
	.p2align 3,,7
.L63:
	ldr	w4, [x20, x2, lsl 2]
	add	x2, x2, 1
	sxtw	x5, w4
	ldr	w1, [x6, x5, lsl 2]
	add	w1, w1, 1
	str	w1, [x6, x5, lsl 2]
	cmp	w1, w3
	csel	w19, w19, w4, le
	csel	w3, w3, w1, le
	cmp	w0, w2
	bgt	.L63
.L61:
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 4008]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L67
	add	sp, sp, 4016
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	mov	w0, w19
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L67:
	.cfi_restore_state
	bl	__stack_chk_fail
	.cfi_endproc
.LFE4:
	.size	_Z7getMostPi, .-_Z7getMostPi
	.align	2
	.p2align 4,,11
	.global	_Z6revertPi
	.type	_Z6revertPi, %function
_Z6revertPi:
.LFB5:
	.cfi_startproc
	mov	w0, 0
	ret
	.cfi_endproc
.LFE5:
	.size	_Z6revertPi, .-_Z6revertPi
	.align	2
	.p2align 4,,11
	.global	_Z7arrCopyPiS_
	.type	_Z7arrCopyPiS_, %function
_Z7arrCopyPiS_:
.LFB6:
	.cfi_startproc
	adrp	x4, .LANCHOR0
	ldr	w2, [x4, #:lo12:.LANCHOR0]
	cmp	w2, 0
	ble	.L70
	add	x4, x4, :lo12:.LANCHOR0
	mov	x2, 0
	.p2align 3,,7
.L71:
	ldr	w3, [x0, x2, lsl 2]
	str	w3, [x1, x2, lsl 2]
	add	x2, x2, 1
	ldr	w3, [x4]
	cmp	w3, w2
	bgt	.L71
.L70:
	mov	w0, 0
	ret
	.cfi_endproc
.LFE6:
	.size	_Z7arrCopyPiS_, .-_Z7arrCopyPiS_
	.align	2
	.p2align 4,,11
	.global	_Z6calSumPii
	.type	_Z6calSumPii, %function
_Z6calSumPii:
.LFB7:
	.cfi_startproc
	adrp	x6, .LANCHOR0
	sub	w7, w1, #1
	mov	x2, 0
	mov	w4, 0
	ldr	w3, [x6, #:lo12:.LANCHOR0]
	add	x6, x6, :lo12:.LANCHOR0
	cmp	w3, 0
	ble	.L80
	.p2align 3,,7
.L78:
	sdiv	w3, w2, w1
	ldr	w5, [x0, x2, lsl 2]
	add	w4, w4, w5
	msub	w3, w3, w1, w2
	cmp	w7, w3
	beq	.L82
	str	wzr, [x0, x2, lsl 2]
	add	x2, x2, 1
	ldr	w3, [x6]
	cmp	w3, w2
	bgt	.L78
.L80:
	mov	w0, 0
	ret
	.p2align 2,,3
.L82:
	str	w4, [x0, x2, lsl 2]
	add	x2, x2, 1
	mov	w4, 0
	ldr	w3, [x6]
	cmp	w3, w2
	bgt	.L78
	mov	w0, 0
	ret
	.cfi_endproc
.LFE7:
	.size	_Z6calSumPii, .-_Z6calSumPii
	.align	2
	.p2align 4,,11
	.global	_Z10avgPoolingPii
	.type	_Z10avgPoolingPii, %function
_Z10avgPoolingPii:
.LFB8:
	.cfi_startproc
	adrp	x6, .LANCHOR0
	ldr	w5, [x6, #:lo12:.LANCHOR0]
	cmp	w5, 0
	ble	.L84
	sub	w7, w1, #1
	neg	w4, w1
	add	x10, x6, :lo12:.LANCHOR0
	mov	x2, 0
	mov	w3, 0
	b	.L88
	.p2align 2,,3
.L96:
	ldr	w8, [x0, x2, lsl 2]
	add	w3, w3, w8
.L86:
	add	x2, x2, 1
	add	w4, w4, 1
	cmp	w5, w2
	ble	.L84
.L88:
	cmp	w7, w2
	bgt	.L96
	sxtw	x5, w4
	beq	.L97
	ldr	w8, [x0, x2, lsl 2]
	add	x5, x5, 1
	add	x2, x2, 1
	add	w4, w4, 1
	add	w3, w3, w8
	sub	w3, w3, w9
	ldr	w9, [x0, x5, lsl 2]
	sdiv	w8, w3, w1
	str	w8, [x0, x5, lsl 2]
	ldr	w5, [x10]
	cmp	w5, w2
	bgt	.L88
.L84:
	sub	w1, w5, w1
	add	x3, x6, :lo12:.LANCHOR0
	add	w2, w1, 1
	sxtw	x1, w2
	cmp	w2, w5
	bge	.L95
	.p2align 3,,7
.L90:
	str	wzr, [x0, x1, lsl 2]
	add	x1, x1, 1
	ldr	w2, [x3]
	cmp	w2, w1
	bgt	.L90
.L95:
	mov	w0, 0
	ret
	.p2align 2,,3
.L97:
	sdiv	w5, w3, w1
	ldr	w9, [x0]
	str	w5, [x0]
	ldr	w5, [x10]
	b	.L86
	.cfi_endproc
.LFE8:
	.size	_Z10avgPoolingPii, .-_Z10avgPoolingPii
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB9:
	.cfi_startproc
	sub	sp, sp, #336
	.cfi_def_cfa_offset 336
	adrp	x1, .LC0
	adrp	x2, .LC6
	adrp	x0, :got:__stack_chk_guard
	stp	x29, x30, [sp, 272]
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	add	x29, sp, 272
	ldr	q7, [x1, #:lo12:.LC0]
	adrp	x1, .LC1
	ldr	q1, [x2, #:lo12:.LC6]
	adrp	x2, .LC7
	ldr	q6, [x1, #:lo12:.LC1]
	adrp	x1, .LC2
	ldr	q0, [x2, #:lo12:.LC7]
	stp	x23, x24, [sp, 320]
	.cfi_offset 23, -16
	.cfi_offset 24, -8
	mov	x23, sp
	ldr	q5, [x1, #:lo12:.LC2]
	adrp	x1, .LC3
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	stp	x19, x20, [sp, 288]
	adrp	x24, .LANCHOR0
	ldr	q4, [x1, #:lo12:.LC3]
	adrp	x1, .LC4
	stp	x21, x22, [sp, 304]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	add	x22, sp, 136
	mov	x20, x22
	ldr	q3, [x1, #:lo12:.LC4]
	adrp	x1, .LC5
	ldr	x2, [x0]
	str	x2, [sp, 264]
	mov	x2, 0
	stp	q7, q6, [sp]
	mov	x21, x22
	ldr	q2, [x1, #:lo12:.LC5]
	stp	q5, q4, [sp, 32]
	mov	w1, 32
	stp	q1, q0, [sp, 96]
	add	x19, sp, 264
	stp	q3, q2, [sp, 64]
	ldp	q0, q1, [x23]
	str	w1, [x24, #:lo12:.LANCHOR0]
	ldp	q4, q5, [x23, 32]
	stp	q0, q1, [x22]
	ldp	q2, q3, [x23, 64]
	stp	q4, q5, [x22, 32]
	ldp	q0, q1, [x23, 96]
	stp	q2, q3, [x22, 64]
	stp	q0, q1, [x22, 96]
	.p2align 3,,7
.L99:
	ldr	w0, [x21], 4
	bl	putint
	cmp	x19, x21
	bne	.L99
	mov	x21, x22
	mov	x0, x22
	bl	_Z10bubblesortPi
	.p2align 3,,7
.L100:
	ldr	w0, [x21], 4
	bl	putint
	cmp	x19, x21
	bne	.L100
	ldr	w1, [x24, #:lo12:.LANCHOR0]
	add	w0, w1, w1, lsr 31
	asr	w0, w0, 1
	sbfiz	x2, x0, 2, 32
	ldr	w0, [x22, w0, sxtw 2]
	tbnz	x1, 0, .L101
	add	x1, sp, 132
	mov	w3, 2
	ldr	w1, [x1, x2]
	add	w0, w0, w1
	sdiv	w0, w0, w3
.L101:
	bl	putint
	mov	x0, x22
	bl	_Z7getMostPi
	bl	putint
	ldr	w2, [x24, #:lo12:.LANCHOR0]
	cmp	w2, 0
	ble	.L104
	sbfiz	x2, x2, 2, 32
	mov	x1, x23
	mov	x0, x22
	bl	memcpy
.L104:
	mov	x0, x22
	mov	x21, x22
	bl	_Z10bubblesortPi
	.p2align 3,,7
.L103:
	ldr	w0, [x21], 4
	bl	putint
	cmp	x19, x21
	bne	.L103
	ldr	w2, [x24, #:lo12:.LANCHOR0]
	cmp	w2, 0
	ble	.L107
	sbfiz	x2, x2, 2, 32
	mov	x1, x23
	mov	x0, x22
	bl	memcpy
.L107:
	mov	x0, x22
	mov	x21, x22
	bl	_Z10insertsortPi
	.p2align 3,,7
.L106:
	ldr	w0, [x21], 4
	bl	putint
	cmp	x19, x21
	bne	.L106
	ldr	w2, [x24, #:lo12:.LANCHOR0]
	cmp	w2, 0
	ble	.L110
	sbfiz	x2, x2, 2, 32
	mov	x1, x23
	mov	x0, x22
	bl	memcpy
.L110:
	mov	x0, x22
	mov	x21, x22
	mov	w2, 31
	mov	w1, 0
	bl	_Z9QuickSortPiii.part.0
	.p2align 3,,7
.L109:
	ldr	w0, [x21], 4
	bl	putint
	cmp	x19, x21
	bne	.L109
	ldr	w21, [x24, #:lo12:.LANCHOR0]
	cmp	w21, 0
	ble	.L115
	sbfiz	x2, x21, 2, 32
	mov	x1, x23
	mov	x0, x22
	bl	memcpy
	mov	x2, x22
	mov	w3, 0
	mov	w0, 0
	.p2align 3,,7
.L116:
	ldr	w4, [x2]
	and	w1, w0, 3
	add	w0, w0, 1
	add	w3, w3, w4
	cmp	w1, 3
	beq	.L113
	str	wzr, [x2], 4
	cmp	w21, w0
	bne	.L116
.L115:
	mov	x21, x22
	.p2align 3,,7
.L112:
	ldr	w0, [x21], 4
	bl	putint
	cmp	x19, x21
	bne	.L112
	ldr	w2, [x24, #:lo12:.LANCHOR0]
	cmp	w2, 0
	ble	.L119
	sbfiz	x2, x2, 2, 32
	mov	x1, x23
	mov	x0, x22
	bl	memcpy
.L119:
	mov	x0, x22
	mov	w1, 3
	bl	_Z10avgPoolingPii
	.p2align 3,,7
.L118:
	ldr	w0, [x20], 4
	bl	putint
	cmp	x19, x20
	bne	.L118
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 264]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L129
	mov	w0, 0
	ldp	x29, x30, [sp, 272]
	ldp	x19, x20, [sp, 288]
	ldp	x21, x22, [sp, 304]
	ldp	x23, x24, [sp, 320]
	add	sp, sp, 336
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L113:
	.cfi_restore_state
	str	w3, [x2], 4
	cmp	w21, w0
	beq	.L115
	mov	w3, 0
	b	.L116
.L129:
	bl	__stack_chk_fail
	.cfi_endproc
.LFE9:
	.size	main, .-main
	.global	n
	.section	.rodata.cst16,"aM",@progbits,16
	.align	4
.LC0:
	.word	7
	.word	23
	.word	89
	.word	26
	.align	4
.LC1:
	.word	282
	.word	254
	.word	27
	.word	5
	.align	4
.LC2:
	.word	83
	.word	273
	.word	574
	.word	905
	.align	4
.LC3:
	.word	354
	.word	657
	.word	935
	.word	264
	.align	4
.LC4:
	.word	639
	.word	459
	.word	29
	.word	68
	.align	4
.LC5:
	.word	929
	.word	756
	.word	452
	.word	279
	.align	4
.LC6:
	.word	58
	.word	87
	.word	96
	.word	36
	.align	4
.LC7:
	.word	39
	.word	28
	.word	1
	.word	290
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	n, %object
	.size	n, 4
n:
	.zero	4
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
