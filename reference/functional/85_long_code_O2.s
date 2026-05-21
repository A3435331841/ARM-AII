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
	add	x4, x0, 4
	add	x6, x1, :lo12:.LANCHOR0
	mov	w5, 0
	ldr	w3, [x1, #:lo12:.LANCHOR0]
	cmp	w3, 1
	ble	.L31
	.p2align 3,,7
.L30:
	sub	w2, w3, w5
	mov	x1, 0
	cmp	w2, 1
	ble	.L34
	.p2align 3,,7
.L33:
	ldr	w3, [x0, x1, lsl 2]
	ldr	w2, [x4, x1, lsl 2]
	cmp	w3, w2
	ble	.L32
	str	w3, [x4, x1, lsl 2]
	str	w2, [x0, x1, lsl 2]
.L32:
	ldr	w3, [x6]
	add	x1, x1, 1
	sub	w2, w3, w5
	sub	w2, w2, #1
	cmp	w2, w1
	bgt	.L33
.L34:
	add	w5, w5, 1
	sub	w1, w3, #1
	cmp	w1, w5
	bgt	.L30
.L31:
	mov	w0, 0
	ret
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
	adrp	x7, .LANCHOR0
	sub	w8, w1, #1
	mov	x2, 0
	mov	w4, 0
	ldr	w3, [x7, #:lo12:.LANCHOR0]
	add	x7, x7, :lo12:.LANCHOR0
	cmp	w3, 0
	ble	.L81
	.p2align 3,,7
.L76:
	sdiv	w3, w2, w1
	ldr	w6, [x0, x2, lsl 2]
	mov	w5, 0
	add	w4, w4, w6
	msub	w3, w3, w1, w2
	cmp	w3, w8
	bne	.L75
	mov	w5, w4
	mov	w4, 0
.L75:
	str	w5, [x0, x2, lsl 2]
	add	x2, x2, 1
	ldr	w3, [x7]
	cmp	w3, w2
	bgt	.L76
.L81:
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
	ble	.L83
	sub	w8, w1, #1
	neg	w4, w1
	add	x7, x6, :lo12:.LANCHOR0
	mov	x2, 0
	mov	w3, 0
	b	.L87
	.p2align 2,,3
.L95:
	ldr	w5, [x0, x2, lsl 2]
	add	w3, w3, w5
.L85:
	ldr	w5, [x7]
	add	x2, x2, 1
	add	w4, w4, 1
	cmp	w5, w2
	ble	.L83
.L87:
	cmp	w2, w8
	blt	.L95
	sxtw	x5, w4
	beq	.L96
	ldr	w10, [x0, x2, lsl 2]
	add	x5, x5, 1
	add	x2, x2, 1
	add	w4, w4, 1
	add	w3, w3, w10
	sub	w3, w3, w9
	ldr	w9, [x0, x5, lsl 2]
	sdiv	w10, w3, w1
	str	w10, [x0, x5, lsl 2]
	ldr	w5, [x7]
	cmp	w5, w2
	bgt	.L87
.L83:
	sub	w1, w5, w1
	add	x3, x6, :lo12:.LANCHOR0
	add	w2, w1, 1
	sxtw	x1, w2
	cmp	w2, w5
	bge	.L94
	.p2align 3,,7
.L89:
	str	wzr, [x0, x1, lsl 2]
	add	x1, x1, 1
	ldr	w2, [x3]
	cmp	w2, w1
	bgt	.L89
.L94:
	mov	w0, 0
	ret
	.p2align 2,,3
.L96:
	sdiv	w5, w3, w1
	ldr	w9, [x0]
	str	w5, [x0]
	b	.L85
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
	adrp	x0, :got:__stack_chk_guard
	mov	x2, 7
	mov	w1, 32
	movk	x2, 0x17, lsl 32
	mov	x18, 89
	stp	x29, x30, [sp, 272]
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	add	x29, sp, 272
	mov	x17, 282
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	stp	x19, x20, [sp, 288]
	mov	x16, 27
	stp	x21, x22, [sp, 304]
	mov	x15, 83
	mov	x14, 574
	str	x23, [sp, 320]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	.cfi_offset 23, -16
	adrp	x23, .LANCHOR0
	mov	x13, 354
	mov	x12, 935
	ldr	x4, [x0]
	str	x4, [sp, 264]
	mov	x4, 0
	mov	x11, 639
	mov	x10, 29
	mov	x9, 929
	mov	x8, 452
	mov	x7, 58
	mov	x6, 96
	mov	x5, 39
	mov	x4, 1
	movk	x18, 0x1a, lsl 32
	movk	x17, 0xfe, lsl 32
	movk	x16, 0x5, lsl 32
	movk	x15, 0x111, lsl 32
	movk	x14, 0x389, lsl 32
	movk	x13, 0x291, lsl 32
	movk	x12, 0x108, lsl 32
	movk	x11, 0x1cb, lsl 32
	movk	x10, 0x44, lsl 32
	movk	x9, 0x2f4, lsl 32
	movk	x8, 0x117, lsl 32
	movk	x7, 0x57, lsl 32
	movk	x6, 0x24, lsl 32
	movk	x5, 0x1c, lsl 32
	str	w1, [x23, #:lo12:.LANCHOR0]
	movk	x4, 0x122, lsl 32
	add	x22, sp, 136
	add	x3, sp, 8
	mov	x1, 1
	mov	x0, 4
	stp	x2, x18, [sp, 8]
	mov	w2, 7
	stp	x17, x16, [sp, 24]
	stp	x15, x14, [sp, 40]
	stp	x13, x12, [sp, 56]
	stp	x11, x10, [sp, 72]
	stp	x9, x8, [sp, 88]
	stp	x7, x6, [sp, 104]
	stp	x5, x4, [sp, 120]
	b	.L99
	.p2align 2,,3
.L126:
	lsl	x0, x1, 2
	add	x2, x3, x0
	ldr	w2, [x2, -4]
.L99:
	add	x0, x22, x0
	add	x1, x1, 1
	str	w2, [x0, -4]
	cmp	x1, 33
	bne	.L126
	mov	x20, x22
	add	x19, sp, 264
	mov	x21, x22
	.p2align 3,,7
.L100:
	ldr	w0, [x21], 4
	bl	putint
	cmp	x21, x19
	bne	.L100
	mov	x21, x22
	mov	x0, x22
	bl	_Z10bubblesortPi
	.p2align 3,,7
.L101:
	ldr	w0, [x21], 4
	bl	putint
	cmp	x21, x19
	bne	.L101
	mov	x0, x22
	bl	_Z6getMidPi
	bl	putint
	mov	x0, x22
	bl	_Z7getMostPi
	bl	putint
	ldr	w3, [x23, #:lo12:.LANCHOR0]
	cmp	w3, 0
	ble	.L102
	add	w3, w3, 1
	add	x4, sp, 8
	mov	x1, 1
	mov	w2, 7
	mov	x0, 4
	b	.L103
	.p2align 2,,3
.L127:
	lsl	x0, x1, 2
	add	x2, x4, x0
	ldr	w2, [x2, -4]
.L103:
	add	x0, x22, x0
	add	x1, x1, 1
	str	w2, [x0, -4]
	cmp	x1, x3
	bne	.L127
.L102:
	mov	x21, x22
	mov	x0, x22
	bl	_Z10bubblesortPi
	.p2align 3,,7
.L104:
	ldr	w0, [x21], 4
	bl	putint
	cmp	x21, x19
	bne	.L104
	ldr	w3, [x23, #:lo12:.LANCHOR0]
	cmp	w3, 0
	ble	.L105
	add	w3, w3, 1
	add	x4, sp, 8
	mov	x1, 1
	mov	w2, 7
	mov	x0, 4
	b	.L106
	.p2align 2,,3
.L128:
	lsl	x0, x1, 2
	add	x2, x4, x0
	ldr	w2, [x2, -4]
.L106:
	add	x0, x22, x0
	add	x1, x1, 1
	str	w2, [x0, -4]
	cmp	x1, x3
	bne	.L128
.L105:
	mov	x21, x22
	mov	x0, x22
	bl	_Z10insertsortPi
	.p2align 3,,7
.L107:
	ldr	w0, [x21], 4
	bl	putint
	cmp	x21, x19
	bne	.L107
	ldr	w3, [x23, #:lo12:.LANCHOR0]
	cmp	w3, 0
	ble	.L108
	add	w3, w3, 1
	add	x4, sp, 8
	mov	x1, 1
	mov	w2, 7
	mov	x0, 4
	b	.L109
	.p2align 2,,3
.L129:
	lsl	x0, x1, 2
	add	x2, x4, x0
	ldr	w2, [x2, -4]
.L109:
	add	x0, x22, x0
	add	x1, x1, 1
	str	w2, [x0, -4]
	cmp	x1, x3
	bne	.L129
.L108:
	mov	x21, x22
	mov	x0, x22
	mov	w2, 31
	mov	w1, 0
	bl	_Z9QuickSortPiii.part.0
	.p2align 3,,7
.L110:
	ldr	w0, [x21], 4
	bl	putint
	cmp	x21, x19
	bne	.L110
	ldr	w3, [x23, #:lo12:.LANCHOR0]
	cmp	w3, 0
	ble	.L111
	add	w3, w3, 1
	add	x4, sp, 8
	mov	x1, 1
	mov	w2, 7
	mov	x0, 4
	b	.L112
	.p2align 2,,3
.L130:
	lsl	x0, x1, 2
	add	x2, x4, x0
	ldr	w2, [x2, -4]
.L112:
	add	x0, x22, x0
	add	x1, x1, 1
	str	w2, [x0, -4]
	cmp	x1, x3
	bne	.L130
.L111:
	mov	x21, x22
	mov	x0, x22
	mov	w1, 4
	bl	_Z6calSumPii
	.p2align 3,,7
.L113:
	ldr	w0, [x21], 4
	bl	putint
	cmp	x21, x19
	bne	.L113
	ldr	w3, [x23, #:lo12:.LANCHOR0]
	cmp	w3, 0
	ble	.L114
	add	w3, w3, 1
	add	x4, sp, 8
	mov	x1, 1
	mov	w2, 7
	mov	x0, 4
	b	.L115
	.p2align 2,,3
.L131:
	lsl	x0, x1, 2
	add	x2, x4, x0
	ldr	w2, [x2, -4]
.L115:
	add	x0, x22, x0
	add	x1, x1, 1
	str	w2, [x0, -4]
	cmp	x3, x1
	bne	.L131
.L114:
	mov	x0, x22
	mov	w1, 3
	bl	_Z10avgPoolingPii
	.p2align 3,,7
.L116:
	ldr	w0, [x20], 4
	bl	putint
	cmp	x20, x19
	bne	.L116
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 264]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L132
	mov	w0, 0
	ldp	x29, x30, [sp, 272]
	ldp	x19, x20, [sp, 288]
	ldp	x21, x22, [sp, 304]
	ldr	x23, [sp, 320]
	add	sp, sp, 336
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
	.cfi_restore 23
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L132:
	.cfi_restore_state
	bl	__stack_chk_fail
	.cfi_endproc
.LFE9:
	.size	main, .-main
	.global	n
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	n, %object
	.size	n, 4
n:
	.zero	4
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
