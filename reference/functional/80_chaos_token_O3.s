	.arch armv8-a
	.file	"80_chaos_token.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z6putstrPi
	.type	_Z6putstrPi, %function
_Z6putstrPi:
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
	ldr	w0, [x0]
	cbz	w0, .L4
	sub	x20, x20, #4
	mov	x19, 1
	.p2align 3,,7
.L3:
	bl	putch
	mov	w1, w19
	add	x19, x19, 1
	ldr	w0, [x20, x19, lsl 2]
	cbnz	w0, .L3
	mov	w0, w1
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 32
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L4:
	.cfi_restore_state
	mov	w1, 0
	mov	w0, w1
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
	.size	_Z6putstrPi, .-_Z6putstrPi
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -80]!
	.cfi_def_cfa_offset 80
	.cfi_offset 29, -80
	.cfi_offset 30, -72
	mov	x29, sp
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -48
	.cfi_offset 22, -40
	adrp	x21, .LANCHOR0
	ldr	w0, [x21, #:lo12:.LANCHOR0]
	stp	x19, x20, [sp, 16]
	stp	x23, x24, [sp, 48]
	stp	x25, x26, [sp, 64]
	.cfi_offset 19, -64
	.cfi_offset 20, -56
	.cfi_offset 23, -32
	.cfi_offset 24, -24
	.cfi_offset 25, -16
	.cfi_offset 26, -8
	cbz	w0, .L9
	add	x19, x21, :lo12:.LANCHOR0
	add	x19, x19, 4
	.p2align 3,,7
.L10:
	bl	putch
	ldr	w0, [x19], 4
	cbnz	w0, .L10
.L9:
	add	x21, x21, :lo12:.LANCHOR0
	mov	w23, 43691
	add	x22, x21, 400
	mov	w20, 31
	mov	w19, 23
	movk	w23, 0xaaaa, lsl 16
	mov	w24, 200
	b	.L19
	.p2align 2,,3
.L11:
	add	w19, w19, w19, lsl 4
	subs	w20, w20, #1
	add	w19, w19, 23
	and	w19, w19, 31
	beq	.L42
.L19:
	umull	x0, w19, w23
	lsr	x0, x0, 34
	add	w26, w0, w0, lsl 1
	sub	w26, w19, w26, lsl 1
	cmp	w0, w26
	beq	.L11
	smull	x0, w0, w24
	add	x25, x22, x0
	ldr	w0, [x22, x0]
	cbz	w0, .L12
	add	x25, x25, 4
	.p2align 3,,7
.L13:
	bl	putch
	ldr	w0, [x25], 4
	cbnz	w0, .L13
.L12:
	ldr	w0, [x21, 1600]
	cbz	w0, .L14
	add	x25, x21, 1604
	.p2align 3,,7
.L15:
	bl	putch
	ldr	w0, [x25], 4
	cbnz	w0, .L15
.L14:
	smull	x26, w26, w24
	add	x25, x22, x26
	ldr	w0, [x22, x26]
	cbz	w0, .L16
	add	x25, x25, 4
	.p2align 3,,7
.L17:
	bl	putch
	ldr	w0, [x25], 4
	cbnz	w0, .L17
.L16:
	ldr	w0, [x21, 1760]
	cbz	w0, .L11
	add	x25, x21, 1764
	.p2align 3,,7
.L18:
	bl	putch
	ldr	w0, [x25], 4
	cbnz	w0, .L18
	add	w19, w19, w19, lsl 4
	subs	w20, w20, #1
	add	w19, w19, 23
	and	w19, w19, 31
	bne	.L19
.L42:
	mov	w0, 0
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x25, x26, [sp, 64]
	ldp	x29, x30, [sp], 80
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 25
	.cfi_restore 26
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.global	RET
	.global	saY_HeI10_To
	.global	N4__mE___
	.global	__HELLO
	.data
	.align	4
	.set	.LANCHOR0,. + 0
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
	.type	RET, %object
	.size	RET, 20
RET:
	.word	10
	.zero	16
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
