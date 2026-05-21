	.arch armv8-a
	.file	"69_expr_eval.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z9next_charv
	.type	_Z9next_charv, %function
_Z9next_charv:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	bl	getch
	adrp	x1, .LANCHOR0
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	str	w0, [x1, #:lo12:.LANCHOR0]
	ret
	.cfi_endproc
.LFE0:
	.size	_Z9next_charv, .-_Z9next_charv
	.align	2
	.p2align 4,,11
	.global	_Z8is_spacei
	.type	_Z8is_spacei, %function
_Z8is_spacei:
.LFB1:
	.cfi_startproc
	cmp	w0, 32
	ccmp	w0, 10, 4, ne
	cset	w0, eq
	ret
	.cfi_endproc
.LFE1:
	.size	_Z8is_spacei, .-_Z8is_spacei
	.align	2
	.p2align 4,,11
	.global	_Z6is_numi
	.type	_Z6is_numi, %function
_Z6is_numi:
.LFB2:
	.cfi_startproc
	sub	w0, w0, #48
	cmp	w0, 9
	cset	w0, ls
	ret
	.cfi_endproc
.LFE2:
	.size	_Z6is_numi, .-_Z6is_numi
	.align	2
	.p2align 4,,11
	.global	_Z10next_tokenv
	.type	_Z10next_tokenv, %function
_Z10next_tokenv:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	adrp	x20, .LANCHOR0
	ldr	w0, [x20, #:lo12:.LANCHOR0]
	cmp	w0, 32
	ccmp	w0, 10, 4, ne
	bne	.L7
	add	x19, x20, :lo12:.LANCHOR0
.L8:
	bl	getch
	str	w0, [x19]
	cmp	w0, 32
	ccmp	w0, 10, 4, ne
	beq	.L8
.L7:
	sub	w1, w0, #48
	cmp	w1, 9
	bls	.L9
	adrp	x19, .LANCHOR1
	str	w0, [x19, #:lo12:.LANCHOR1]
	add	x19, x19, :lo12:.LANCHOR1
	bl	getch
	mov	w1, w0
	mov	w0, 1
	str	w1, [x20, #:lo12:.LANCHOR0]
	str	w0, [x19, 8]
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 48
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L9:
	.cfi_restore_state
	add	x20, x20, :lo12:.LANCHOR0
	adrp	x19, .LANCHOR1
	str	x21, [sp, 32]
	.cfi_offset 21, -16
	add	x21, x19, :lo12:.LANCHOR1
	str	w1, [x21, 4]
	bl	getch
	sub	w1, w0, #48
	str	w0, [x20]
	cmp	w1, 9
	bhi	.L12
.L18:
	ldr	w1, [x21, 4]
	add	w1, w1, w1, lsl 2
	add	w1, w0, w1, lsl 1
	sub	w1, w1, #48
	str	w1, [x21, 4]
	bl	getch
	sub	w1, w0, #48
	str	w0, [x20]
	cmp	w1, 9
	bls	.L18
.L12:
	add	x19, x19, :lo12:.LANCHOR1
	mov	w0, 0
	ldr	x21, [sp, 32]
	.cfi_restore 21
	str	w0, [x19, 8]
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	_Z10next_tokenv, .-_Z10next_tokenv
	.align	2
	.p2align 4,,11
	.global	_Z5panicv
	.type	_Z5panicv, %function
_Z5panicv:
.LFB4:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	w0, 112
	mov	x29, sp
	bl	putch
	mov	w0, 97
	bl	putch
	mov	w0, 110
	bl	putch
	mov	w0, 105
	bl	putch
	mov	w0, 99
	bl	putch
	mov	w0, 33
	bl	putch
	mov	w0, 10
	bl	putch
	mov	w0, -1
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE4:
	.size	_Z5panicv, .-_Z5panicv
	.align	2
	.p2align 4,,11
	.global	_Z11get_op_preci
	.type	_Z11get_op_preci, %function
_Z11get_op_preci:
.LFB5:
	.cfi_startproc
	cmp	w0, 47
	bhi	.L23
	mov	x1, 1
	mov	x2, 145272973819904
	lsl	x1, x1, x0
	mov	w0, 20
	tst	x1, x2
	bne	.L21
	mov	x0, 43980465111040
	tst	x1, x0
	mov	w0, 10
	csel	w0, wzr, w0, eq
.L21:
	ret
	.p2align 2,,3
.L23:
	mov	w0, 0
	ret
	.cfi_endproc
.LFE5:
	.size	_Z11get_op_preci, .-_Z11get_op_preci
	.align	2
	.p2align 4,,11
	.global	_Z10stack_pushPii
	.type	_Z10stack_pushPii, %function
_Z10stack_pushPii:
.LFB6:
	.cfi_startproc
	ldr	w2, [x0]
	add	w2, w2, 1
	str	w2, [x0]
	str	w1, [x0, w2, sxtw 2]
	ret
	.cfi_endproc
.LFE6:
	.size	_Z10stack_pushPii, .-_Z10stack_pushPii
	.align	2
	.p2align 4,,11
	.global	_Z9stack_popPi
	.type	_Z9stack_popPi, %function
_Z9stack_popPi:
.LFB7:
	.cfi_startproc
	mov	x1, x0
	ldr	w0, [x0]
	sub	w2, w0, #1
	ldr	w0, [x1, w0, sxtw 2]
	str	w2, [x1]
	ret
	.cfi_endproc
.LFE7:
	.size	_Z9stack_popPi, .-_Z9stack_popPi
	.align	2
	.p2align 4,,11
	.global	_Z10stack_peekPi
	.type	_Z10stack_peekPi, %function
_Z10stack_peekPi:
.LFB8:
	.cfi_startproc
	ldrsw	x1, [x0]
	ldr	w0, [x0, x1, lsl 2]
	ret
	.cfi_endproc
.LFE8:
	.size	_Z10stack_peekPi, .-_Z10stack_peekPi
	.align	2
	.p2align 4,,11
	.global	_Z10stack_sizePi
	.type	_Z10stack_sizePi, %function
_Z10stack_sizePi:
.LFB9:
	.cfi_startproc
	ldr	w0, [x0]
	ret
	.cfi_endproc
.LFE9:
	.size	_Z10stack_sizePi, .-_Z10stack_sizePi
	.align	2
	.p2align 4,,11
	.global	_Z7eval_opiii
	.type	_Z7eval_opiii, %function
_Z7eval_opiii:
.LFB10:
	.cfi_startproc
	mov	w3, w0
	add	w0, w1, w2
	cmp	w3, 43
	beq	.L30
	sub	w0, w1, w2
	cmp	w3, 45
	beq	.L30
	cmp	w3, 42
	beq	.L37
	cmp	w3, 47
	beq	.L38
	mov	w0, 0
	cmp	w3, 37
	beq	.L39
.L30:
	ret
	.p2align 2,,3
.L37:
	mul	w0, w1, w2
	ret
	.p2align 2,,3
.L39:
	sdiv	w0, w1, w2
	msub	w0, w0, w2, w1
	ret
	.p2align 2,,3
.L38:
	sdiv	w0, w1, w2
	ret
	.cfi_endproc
.LFE10:
	.size	_Z7eval_opiii, .-_Z7eval_opiii
	.align	2
	.p2align 4,,11
	.global	_Z4evalv
	.type	_Z4evalv, %function
_Z4evalv:
.LFB11:
	.cfi_startproc
	stp	x29, x30, [sp, -80]!
	.cfi_def_cfa_offset 80
	.cfi_offset 29, -80
	.cfi_offset 30, -72
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	stp	x21, x22, [sp, 32]
	sub	sp, sp, #2064
	.cfi_def_cfa_offset 2144
	.cfi_offset 19, -64
	.cfi_offset 20, -56
	.cfi_offset 21, -48
	.cfi_offset 22, -40
	str	xzr, [sp, 1024]
	adrp	x3, :got:__stack_chk_guard
	add	x20, sp, 8
	adrp	x21, .LANCHOR1
	ldr	x3, [x3, #:got_lo12:__stack_chk_guard]
	add	x21, x21, :lo12:.LANCHOR1
	mov	x2, 1024
	mov	w1, 0
	ldr	x4, [x3]
	str	x4, [sp, 2056]
	mov	x4, 0
	mov	x0, x20
	add	x22, sp, 1032
	bl	memset
	mov	x0, x22
	mov	x2, 1024
	mov	w1, 0
	bl	memset
	ldr	w0, [x21, 8]
	cbz	w0, .L41
.L52:
	mov	w0, 112
	bl	putch
	mov	w0, 97
	bl	putch
	mov	w0, 110
	bl	putch
	mov	w0, 105
	bl	putch
	mov	w0, 99
	bl	putch
	mov	w0, 33
	bl	putch
	mov	w0, 10
	bl	putch
	mov	w0, -1
.L40:
	adrp	x1, :got:__stack_chk_guard
	ldr	x1, [x1, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 2056]
	ldr	x2, [x1]
	subs	x3, x3, x2
	mov	x2, 0
	bne	.L94
	add	sp, sp, 2064
	.cfi_remember_state
	.cfi_def_cfa_offset 80
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 80
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L41:
	.cfi_restore_state
	ldr	w0, [x21, 4]
	mov	w1, 1
	stp	w1, w0, [sp, 8]
	mov	w19, 0
	str	x23, [sp, 2112]
	.cfi_offset 23, -32
	mov	x23, 145272973819904
	str	x24, [sp, 2120]
	.cfi_offset 24, -24
	mov	x24, 1
	bl	_Z10next_tokenv
	ldr	w0, [x21, 8]
	cmp	w0, 1
	bne	.L95
	str	x25, [sp, 2128]
	.cfi_offset 25, -16
.L43:
	ldr	w25, [x21]
	cmp	w25, 47
	bhi	.L93
	mov	x0, 189253438930944
	lsr	x0, x0, x25
	tbnz	x0, 0, .L46
.L93:
	ldr	w21, [sp, 8]
	sxtw	x23, w21
	sbfiz	x24, x21, 2, 32
	bl	_Z10next_tokenv
	cbz	w19, .L92
	sub	w0, w19, #1
	sxtw	x0, w0
	b	.L67
	.p2align 2,,3
.L64:
	cmp	w2, 47
	beq	.L96
	mov	w3, 0
	cmp	w2, 37
	beq	.L97
.L62:
	str	w3, [x20, x1]
	cbz	w0, .L98
.L66:
	ldr	w21, [sp, 8]
	sub	x0, x0, #1
	sxtw	x23, w21
.L67:
	lsl	x1, x23, 2
	add	x2, x22, x0, lsl 2
	sub	x1, x1, #4
	ldr	w4, [x20, x23, lsl 2]
	sub	w21, w21, #1
	str	w21, [sp, 8]
	ldr	w2, [x2, 4]
	ldr	w5, [x20, x1]
	str	w0, [sp, 1032]
	add	w3, w5, w4
	cmp	w2, 43
	beq	.L62
	sub	w3, w5, w4
	cmp	w2, 45
	beq	.L62
	cmp	w2, 42
	bne	.L64
	mul	w3, w5, w4
	str	w3, [x20, x1]
	cbnz	w0, .L66
	.p2align 3,,7
.L98:
	ldrsw	x24, [sp, 8]
	ldr	x25, [sp, 2128]
	.cfi_restore 25
	lsl	x24, x24, 2
.L44:
	ldr	w0, [x20, x24]
	ldr	x23, [sp, 2112]
	.cfi_restore 23
	ldr	x24, [sp, 2120]
	.cfi_restore 24
	b	.L40
	.p2align 2,,3
.L46:
	.cfi_offset 23, -32
	.cfi_offset 24, -24
	.cfi_offset 25, -16
	bl	_Z10next_tokenv
	cbz	w19, .L60
	sub	w0, w19, #1
	sxtw	x6, w19
	sub	x6, x6, #2
	lsl	x1, x24, x25
	sub	x6, x6, w0, uxtw
	mov	x8, 43980465111040
	sxtw	x0, w0
	and	x9, x1, x23
	and	x7, x1, x8
	.p2align 3,,7
.L59:
	add	x1, x22, x0, lsl 2
	mov	w3, w0
	ldr	w1, [x1, 4]
	cmp	w1, 47
	bhi	.L50
	lsl	x2, x24, x1
	tst	x2, x23
	bne	.L51
	tst	x2, x8
	bne	.L99
.L50:
	cbnz	x9, .L68
	cbnz	x7, .L68
.L51:
	ldr	w3, [sp, 8]
	str	w0, [sp, 1032]
	sub	w4, w3, #1
	sbfiz	x2, x3, 2, 32
	sub	x2, x2, #4
	ldr	w5, [x20, w3, sxtw 2]
	str	w4, [sp, 8]
	ldr	w4, [x20, x2]
	add	w3, w4, w5
	cmp	w1, 43
	beq	.L55
	sub	w3, w4, w5
	cmp	w1, 45
	beq	.L55
	cmp	w1, 42
	beq	.L100
	cmp	w1, 47
	beq	.L101
	mov	w3, 0
	cmp	w1, 37
	beq	.L102
.L55:
	sub	x0, x0, #1
	str	w3, [x20, x2]
	cmp	x0, x6
	bne	.L59
.L60:
	mov	w3, 1
	mov	x0, 4
	b	.L49
	.p2align 2,,3
.L99:
	cbz	x9, .L51
.L68:
	add	w3, w3, 2
	sbfiz	x0, x3, 2, 32
.L49:
	ldr	w1, [x21, 8]
	str	w3, [sp, 1032]
	str	w25, [x22, x0]
	cbnz	w1, .L103
	ldr	w0, [sp, 8]
	ldr	w1, [x21, 4]
	add	w0, w0, 1
	str	w0, [sp, 8]
	str	w1, [x20, w0, sxtw 2]
	bl	_Z10next_tokenv
	ldr	w0, [x21, 8]
	ldr	w19, [sp, 1032]
	cmp	w0, 1
	beq	.L43
	b	.L93
	.p2align 2,,3
.L100:
	mul	w3, w4, w5
	b	.L55
	.p2align 2,,3
.L101:
	sdiv	w3, w4, w5
	b	.L55
	.p2align 2,,3
.L102:
	sdiv	w3, w4, w5
	msub	w3, w3, w5, w4
	b	.L55
	.p2align 2,,3
.L96:
	sdiv	w3, w5, w4
	b	.L62
	.p2align 2,,3
.L97:
	sdiv	w3, w5, w4
	msub	w3, w3, w4, w5
	b	.L62
.L92:
	ldr	x25, [sp, 2128]
	.cfi_remember_state
	.cfi_restore 25
	b	.L44
.L103:
	.cfi_restore_state
	ldr	x23, [sp, 2112]
	.cfi_restore 23
	ldr	x24, [sp, 2120]
	.cfi_restore 24
	ldr	x25, [sp, 2128]
	.cfi_restore 25
	b	.L52
.L95:
	.cfi_offset 23, -32
	.cfi_offset 24, -24
	mov	x24, 4
	bl	_Z10next_tokenv
	b	.L44
.L94:
	.cfi_restore 23
	.cfi_restore 24
	str	x23, [sp, 2112]
	.cfi_offset 23, -32
	str	x24, [sp, 2120]
	.cfi_offset 24, -24
	str	x25, [sp, 2128]
	.cfi_offset 25, -16
	bl	__stack_chk_fail
	.cfi_endproc
.LFE11:
	.size	_Z4evalv, .-_Z4evalv
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB12:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	x19, [sp, 16]
	.cfi_offset 19, -16
	bl	getint
	mov	w19, w0
	bl	getch
	bl	_Z10next_tokenv
	cbz	w19, .L105
	.p2align 3,,7
.L106:
	bl	_Z4evalv
	bl	putint
	mov	w0, 10
	bl	putch
	subs	w19, w19, #1
	bne	.L106
.L105:
	mov	w0, 0
	ldr	x19, [sp, 16]
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE12:
	.size	main, .-main
	.global	cur_token
	.global	other
	.global	num
	.global	last_char
	.data
	.align	2
	.set	.LANCHOR0,. + 0
	.type	last_char, %object
	.size	last_char, 4
last_char:
	.word	32
	.bss
	.align	2
	.set	.LANCHOR1,. + 0
	.type	other, %object
	.size	other, 4
other:
	.zero	4
	.type	num, %object
	.size	num, 4
num:
	.zero	4
	.type	cur_token, %object
	.size	cur_token, 4
cur_token:
	.zero	4
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
