	.arch armv8-a
	.file	"80_chaos_token.cpp"
	.text
	.global	__HELLO
	.data
	.align	3
	.type	__HELLO, %object
	.size	__HELLO, 400
__HELLO:
	.word	87
	.word	101
	.word	108
	.word	99
	.word	111
	.word	109
	.word	101
	.word	32
	.word	116
	.word	111
	.word	32
	.word	116
	.word	104
	.word	101
	.word	32
	.word	74
	.word	97
	.word	112
	.word	97
	.word	114
	.word	105
	.word	32
	.word	80
	.word	97
	.word	114
	.word	107
	.word	33
	.word	10
	.zero	288
	.global	N4__mE___
	.align	3
	.type	N4__mE___, %object
	.size	N4__mE___, 1200
N4__mE___:
	.word	83
	.word	97
	.word	97
	.word	98
	.word	97
	.word	114
	.word	117
	.zero	172
	.word	75
	.word	97
	.word	98
	.word	97
	.word	110
	.zero	180
	.word	72
	.word	97
	.word	115
	.word	104
	.word	105
	.word	98
	.word	105
	.word	114
	.word	111
	.word	107
	.word	111
	.word	117
	.zero	152
	.word	65
	.word	114
	.word	97
	.word	105
	.word	103
	.word	117
	.word	109
	.word	97
	.zero	168
	.word	72
	.word	117
	.word	110
	.word	98
	.word	111
	.word	114
	.word	117
	.word	116
	.word	111
	.word	32
	.word	80
	.word	101
	.word	110
	.word	103
	.word	105
	.word	110
	.zero	136
	.word	84
	.word	97
	.word	105
	.word	114
	.word	105
	.word	107
	.word	117
	.word	32
	.word	79
	.word	111
	.word	107
	.word	97
	.word	109
	.word	105
	.zero	144
	.global	saY_HeI10_To
	.align	3
	.type	saY_HeI10_To, %object
	.size	saY_HeI10_To, 160
saY_HeI10_To:
	.word	32
	.word	115
	.word	97
	.word	121
	.word	115
	.word	32
	.word	104
	.word	101
	.word	108
	.word	108
	.word	111
	.word	32
	.word	116
	.word	111
	.word	32
	.zero	100
	.global	RET
	.align	3
	.type	RET, %object
	.size	RET, 20
RET:
	.word	10
	.zero	16
	.text
	.align	2
	.global	_Z6putstrPi
	.type	_Z6putstrPi, %function
_Z6putstrPi:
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
	bl	putch
	ldr	w0, [sp, 44]
	add	w0, w0, 1
	str	w0, [sp, 44]
.L2:
	ldrsw	x0, [sp, 44]
	lsl	x0, x0, 2
	ldr	x1, [sp, 24]
	add	x0, x1, x0
	ldr	w0, [x0]
	cmp	w0, 0
	bne	.L3
	ldr	w0, [sp, 44]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z6putstrPi, .-_Z6putstrPi
	.align	2
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	adrp	x0, __HELLO
	add	x0, x0, :lo12:__HELLO
	bl	_Z6putstrPi
	str	wzr, [sp, 20]
.L9:
	ldr	w0, [sp, 20]
	mov	w1, 43691
	movk	w1, 0x2aaa, lsl 16
	smull	x1, w0, w1
	lsr	x1, x1, 32
	asr	w0, w0, 31
	sub	w0, w1, w0
	str	w0, [sp, 24]
	ldr	w1, [sp, 20]
	mov	w0, 43691
	movk	w0, 0x2aaa, lsl 16
	smull	x0, w1, w0
	lsr	x2, x0, 32
	asr	w0, w1, 31
	sub	w2, w2, w0
	mov	w0, w2
	lsl	w0, w0, 1
	add	w0, w0, w2
	lsl	w0, w0, 1
	sub	w0, w1, w0
	str	w0, [sp, 28]
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	beq	.L6
	ldrsw	x1, [sp, 24]
	mov	x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 3
	adrp	x1, N4__mE___
	add	x1, x1, :lo12:N4__mE___
	add	x0, x0, x1
	bl	_Z6putstrPi
	adrp	x0, saY_HeI10_To
	add	x0, x0, :lo12:saY_HeI10_To
	bl	_Z6putstrPi
	ldrsw	x1, [sp, 28]
	mov	x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 3
	adrp	x1, N4__mE___
	add	x1, x1, :lo12:N4__mE___
	add	x0, x0, x1
	bl	_Z6putstrPi
	adrp	x0, RET
	add	x0, x0, :lo12:RET
	bl	_Z6putstrPi
.L6:
	ldr	w1, [sp, 20]
	mov	w0, w1
	lsl	w0, w0, 4
	add	w0, w0, w1
	add	w0, w0, 23
	negs	w1, w0
	and	w0, w0, 31
	and	w1, w1, 31
	csneg	w0, w0, w1, mi
	str	w0, [sp, 20]
	ldr	w0, [sp, 20]
	cmp	w0, 0
	beq	.L12
	b	.L9
.L12:
	nop
	mov	w0, 0
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
