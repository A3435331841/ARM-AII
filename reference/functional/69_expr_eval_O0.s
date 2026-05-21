	.arch armv8-a
	.file	"69_expr_eval.cpp"
	.text
	.section	.rodata
	.align	2
	.type	_ZL9TOKEN_NUM, %object
	.size	_ZL9TOKEN_NUM, 4
_ZL9TOKEN_NUM:
	.zero	4
	.align	2
	.type	_ZL11TOKEN_OTHER, %object
	.size	_ZL11TOKEN_OTHER, 4
_ZL11TOKEN_OTHER:
	.word	1
	.global	last_char
	.data
	.align	2
	.type	last_char, %object
	.size	last_char, 4
last_char:
	.word	32
	.global	num
	.bss
	.align	2
	.type	num, %object
	.size	num, 4
num:
	.zero	4
	.global	other
	.align	2
	.type	other, %object
	.size	other, 4
other:
	.zero	4
	.global	cur_token
	.align	2
	.type	cur_token, %object
	.size	cur_token, 4
cur_token:
	.zero	4
	.text
	.align	2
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
	mov	w1, w0
	adrp	x0, last_char
	add	x0, x0, :lo12:last_char
	str	w1, [x0]
	adrp	x0, last_char
	add	x0, x0, :lo12:last_char
	ldr	w0, [x0]
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z9next_charv, .-_Z9next_charv
	.align	2
	.global	_Z8is_spacei
	.type	_Z8is_spacei, %function
_Z8is_spacei:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	ldr	w0, [sp, 12]
	cmp	w0, 32
	beq	.L4
	ldr	w0, [sp, 12]
	cmp	w0, 10
	bne	.L5
.L4:
	mov	w0, 1
	b	.L6
.L5:
	mov	w0, 0
.L6:
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z8is_spacei, .-_Z8is_spacei
	.align	2
	.global	_Z6is_numi
	.type	_Z6is_numi, %function
_Z6is_numi:
.LFB2:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	ldr	w0, [sp, 12]
	cmp	w0, 47
	ble	.L8
	ldr	w0, [sp, 12]
	cmp	w0, 57
	bgt	.L8
	mov	w0, 1
	b	.L9
.L8:
	mov	w0, 0
.L9:
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z6is_numi, .-_Z6is_numi
	.align	2
	.global	_Z10next_tokenv
	.type	_Z10next_tokenv, %function
_Z10next_tokenv:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	b	.L11
.L12:
	bl	_Z9next_charv
.L11:
	adrp	x0, last_char
	add	x0, x0, :lo12:last_char
	ldr	w0, [x0]
	bl	_Z8is_spacei
	cmp	w0, 0
	cset	w0, ne
	and	w0, w0, 255
	cmp	w0, 0
	bne	.L12
	adrp	x0, last_char
	add	x0, x0, :lo12:last_char
	ldr	w0, [x0]
	bl	_Z6is_numi
	cmp	w0, 0
	cset	w0, ne
	and	w0, w0, 255
	cmp	w0, 0
	beq	.L13
	adrp	x0, last_char
	add	x0, x0, :lo12:last_char
	ldr	w0, [x0]
	sub	w1, w0, #48
	adrp	x0, num
	add	x0, x0, :lo12:num
	str	w1, [x0]
	b	.L14
.L15:
	adrp	x0, num
	add	x0, x0, :lo12:num
	ldr	w1, [x0]
	mov	w0, w1
	lsl	w0, w0, 2
	add	w0, w0, w1
	lsl	w0, w0, 1
	mov	w1, w0
	adrp	x0, last_char
	add	x0, x0, :lo12:last_char
	ldr	w0, [x0]
	add	w0, w1, w0
	sub	w1, w0, #48
	adrp	x0, num
	add	x0, x0, :lo12:num
	str	w1, [x0]
.L14:
	bl	_Z9next_charv
	bl	_Z6is_numi
	cmp	w0, 0
	cset	w0, ne
	and	w0, w0, 255
	cmp	w0, 0
	bne	.L15
	adrp	x0, cur_token
	add	x0, x0, :lo12:cur_token
	str	wzr, [x0]
	b	.L16
.L13:
	adrp	x0, last_char
	add	x0, x0, :lo12:last_char
	ldr	w1, [x0]
	adrp	x0, other
	add	x0, x0, :lo12:other
	str	w1, [x0]
	bl	_Z9next_charv
	adrp	x0, cur_token
	add	x0, x0, :lo12:cur_token
	mov	w1, 1
	str	w1, [x0]
.L16:
	adrp	x0, cur_token
	add	x0, x0, :lo12:cur_token
	ldr	w0, [x0]
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	_Z10next_tokenv, .-_Z10next_tokenv
	.align	2
	.global	_Z5panicv
	.type	_Z5panicv, %function
_Z5panicv:
.LFB4:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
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
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE4:
	.size	_Z5panicv, .-_Z5panicv
	.align	2
	.global	_Z11get_op_preci
	.type	_Z11get_op_preci, %function
_Z11get_op_preci:
.LFB5:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	ldr	w0, [sp, 12]
	cmp	w0, 43
	beq	.L21
	ldr	w0, [sp, 12]
	cmp	w0, 45
	bne	.L22
.L21:
	mov	w0, 10
	b	.L23
.L22:
	ldr	w0, [sp, 12]
	cmp	w0, 42
	beq	.L24
	ldr	w0, [sp, 12]
	cmp	w0, 47
	beq	.L24
	ldr	w0, [sp, 12]
	cmp	w0, 37
	bne	.L25
.L24:
	mov	w0, 20
	b	.L23
.L25:
	mov	w0, 0
.L23:
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE5:
	.size	_Z11get_op_preci, .-_Z11get_op_preci
	.align	2
	.global	_Z10stack_pushPii
	.type	_Z10stack_pushPii, %function
_Z10stack_pushPii:
.LFB6:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, 8]
	str	w1, [sp, 4]
	ldr	x0, [sp, 8]
	ldr	w0, [x0]
	add	w1, w0, 1
	ldr	x0, [sp, 8]
	str	w1, [x0]
	ldr	x0, [sp, 8]
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w1, [sp, 4]
	str	w1, [x0]
	nop
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE6:
	.size	_Z10stack_pushPii, .-_Z10stack_pushPii
	.align	2
	.global	_Z9stack_popPi
	.type	_Z9stack_popPi, %function
_Z9stack_popPi:
.LFB7:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	x0, [sp, 8]
	ldr	x0, [sp, 8]
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w0, [x0]
	str	w0, [sp, 28]
	ldr	x0, [sp, 8]
	ldr	w0, [x0]
	sub	w1, w0, #1
	ldr	x0, [sp, 8]
	str	w1, [x0]
	ldr	w0, [sp, 28]
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE7:
	.size	_Z9stack_popPi, .-_Z9stack_popPi
	.align	2
	.global	_Z10stack_peekPi
	.type	_Z10stack_peekPi, %function
_Z10stack_peekPi:
.LFB8:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, 8]
	ldr	x0, [sp, 8]
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w0, [x0]
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE8:
	.size	_Z10stack_peekPi, .-_Z10stack_peekPi
	.align	2
	.global	_Z10stack_sizePi
	.type	_Z10stack_sizePi, %function
_Z10stack_sizePi:
.LFB9:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, 8]
	ldr	x0, [sp, 8]
	ldr	w0, [x0]
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE9:
	.size	_Z10stack_sizePi, .-_Z10stack_sizePi
	.align	2
	.global	_Z7eval_opiii
	.type	_Z7eval_opiii, %function
_Z7eval_opiii:
.LFB10:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	str	w1, [sp, 8]
	str	w2, [sp, 4]
	ldr	w0, [sp, 12]
	cmp	w0, 43
	bne	.L34
	ldr	w1, [sp, 8]
	ldr	w0, [sp, 4]
	add	w0, w1, w0
	b	.L35
.L34:
	ldr	w0, [sp, 12]
	cmp	w0, 45
	bne	.L36
	ldr	w1, [sp, 8]
	ldr	w0, [sp, 4]
	sub	w0, w1, w0
	b	.L35
.L36:
	ldr	w0, [sp, 12]
	cmp	w0, 42
	bne	.L37
	ldr	w1, [sp, 8]
	ldr	w0, [sp, 4]
	mul	w0, w1, w0
	b	.L35
.L37:
	ldr	w0, [sp, 12]
	cmp	w0, 47
	bne	.L38
	ldr	w1, [sp, 8]
	ldr	w0, [sp, 4]
	sdiv	w0, w1, w0
	b	.L35
.L38:
	ldr	w0, [sp, 12]
	cmp	w0, 37
	bne	.L39
	ldr	w0, [sp, 8]
	ldr	w1, [sp, 4]
	sdiv	w2, w0, w1
	ldr	w1, [sp, 4]
	mul	w1, w2, w1
	sub	w0, w0, w1
	b	.L35
.L39:
	mov	w0, 0
.L35:
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE10:
	.size	_Z7eval_opiii, .-_Z7eval_opiii
	.align	2
	.global	_Z4evalv
	.type	_Z4evalv, %function
_Z4evalv:
.LFB11:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	x19, [sp, 16]
	sub	sp, sp, #2096
	.cfi_def_cfa_offset 2128
	.cfi_offset 19, -16
	str	xzr, [sp, 1024]
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 2088]
	mov	x1, 0
	add	x0, sp, 40
	mov	x1, 1024
	mov	x2, x1
	mov	w1, 0
	bl	memset
	add	x0, sp, 1064
	mov	x1, 1024
	mov	x2, x1
	mov	w1, 0
	bl	memset
	adrp	x0, cur_token
	add	x0, x0, :lo12:cur_token
	ldr	w0, [x0]
	cmp	w0, 0
	beq	.L41
	bl	_Z5panicv
	b	.L54
.L41:
	adrp	x0, num
	add	x0, x0, :lo12:num
	ldr	w1, [x0]
	add	x0, sp, 40
	bl	_Z10stack_pushPii
	bl	_Z10next_tokenv
	b	.L43
.L51:
	adrp	x0, other
	add	x0, x0, :lo12:other
	ldr	w0, [x0]
	str	w0, [sp, 12]
	ldr	w0, [sp, 12]
	bl	_Z11get_op_preci
	cmp	w0, 0
	cset	w0, eq
	and	w0, w0, 255
	cmp	w0, 0
	bne	.L56
	bl	_Z10next_tokenv
	b	.L46
.L49:
	add	x0, sp, 1064
	bl	_Z9stack_popPi
	str	w0, [sp, 16]
	add	x0, sp, 40
	bl	_Z9stack_popPi
	str	w0, [sp, 20]
	add	x0, sp, 40
	bl	_Z9stack_popPi
	str	w0, [sp, 24]
	ldr	w2, [sp, 20]
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 16]
	bl	_Z7eval_opiii
	mov	w1, w0
	add	x0, sp, 40
	bl	_Z10stack_pushPii
.L46:
	add	x0, sp, 1064
	bl	_Z10stack_sizePi
	cmp	w0, 0
	beq	.L47
	add	x0, sp, 1064
	bl	_Z10stack_peekPi
	bl	_Z11get_op_preci
	mov	w19, w0
	ldr	w0, [sp, 12]
	bl	_Z11get_op_preci
	cmp	w19, w0
	blt	.L47
	mov	w0, 1
	b	.L48
.L47:
	mov	w0, 0
.L48:
	cmp	w0, 0
	bne	.L49
	add	x0, sp, 1064
	ldr	w1, [sp, 12]
	bl	_Z10stack_pushPii
	adrp	x0, cur_token
	add	x0, x0, :lo12:cur_token
	ldr	w0, [x0]
	cmp	w0, 0
	beq	.L50
	bl	_Z5panicv
	b	.L54
.L50:
	adrp	x0, num
	add	x0, x0, :lo12:num
	ldr	w1, [x0]
	add	x0, sp, 40
	bl	_Z10stack_pushPii
	bl	_Z10next_tokenv
.L43:
	adrp	x0, cur_token
	add	x0, x0, :lo12:cur_token
	ldr	w0, [x0]
	cmp	w0, 1
	beq	.L51
	b	.L45
.L56:
	nop
.L45:
	bl	_Z10next_tokenv
	b	.L52
.L53:
	add	x0, sp, 1064
	bl	_Z9stack_popPi
	str	w0, [sp, 28]
	add	x0, sp, 40
	bl	_Z9stack_popPi
	str	w0, [sp, 32]
	add	x0, sp, 40
	bl	_Z9stack_popPi
	str	w0, [sp, 36]
	ldr	w2, [sp, 32]
	ldr	w1, [sp, 36]
	ldr	w0, [sp, 28]
	bl	_Z7eval_opiii
	mov	w1, w0
	add	x0, sp, 40
	bl	_Z10stack_pushPii
.L52:
	add	x0, sp, 1064
	bl	_Z10stack_sizePi
	cmp	w0, 0
	cset	w0, ne
	and	w0, w0, 255
	cmp	w0, 0
	bne	.L53
	add	x0, sp, 40
	bl	_Z10stack_peekPi
	nop
.L54:
	mov	w1, w0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 2088]
	ldr	x2, [x0]
	subs	x3, x3, x2
	mov	x2, 0
	beq	.L55
	bl	__stack_chk_fail
.L55:
	mov	w0, w1
	add	sp, sp, 2096
	.cfi_def_cfa_offset 32
	ldr	x19, [sp, 16]
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE11:
	.size	_Z4evalv, .-_Z4evalv
	.align	2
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
	bl	getint
	str	w0, [sp, 28]
	bl	getch
	bl	_Z10next_tokenv
	b	.L58
.L59:
	bl	_Z4evalv
	bl	putint
	mov	w0, 10
	bl	putch
	ldr	w0, [sp, 28]
	sub	w0, w0, #1
	str	w0, [sp, 28]
.L58:
	ldr	w0, [sp, 28]
	cmp	w0, 0
	bne	.L59
	mov	w0, 0
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE12:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
