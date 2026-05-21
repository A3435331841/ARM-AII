	.arch armv8-a
	.file	"62_percolation.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z4initi
	.type	_Z4initi, %function
_Z4initi:
.LFB0:
	.cfi_startproc
	mov	w2, w0
	adrp	x0, .LANCHOR0
	add	x0, x0, :lo12:.LANCHOR0
	mov	w1, 255
	add	x0, x0, 4
	mul	w2, w2, w2
	sxtw	x2, w2
	add	x2, x2, 1
	lsl	x2, x2, 2
	b	memset
	.cfi_endproc
.LFE0:
	.size	_Z4initi, .-_Z4initi
	.align	2
	.p2align 4,,11
	.global	_Z6findfai
	.type	_Z6findfai, %function
_Z6findfai:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	adrp	x19, .LANCHOR0
	add	x20, x19, :lo12:.LANCHOR0
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	sxtw	x21, w0
	ldr	w1, [x20, x21, lsl 2]
	cmp	w1, w0
	bne	.L9
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 64
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L9:
	.cfi_restore_state
	sxtw	x22, w1
	ldr	w2, [x20, x22, lsl 2]
	cmp	w1, w2
	beq	.L5
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -8
	.cfi_offset 23, -16
	sxtw	x23, w2
	ldr	w1, [x20, x23, lsl 2]
	cmp	w2, w1
	bne	.L10
.L6:
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
	add	x0, x19, :lo12:.LANCHOR0
	mov	w2, w1
	str	w1, [x0, x22, lsl 2]
.L5:
	add	x19, x19, :lo12:.LANCHOR0
	mov	w0, w2
	str	w2, [x19, x21, lsl 2]
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L10:
	.cfi_def_cfa_offset 64
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	.cfi_offset 23, -16
	.cfi_offset 24, -8
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	sxtw	x24, w1
	ldr	w0, [x20, x24, lsl 2]
	cmp	w1, w0
	beq	.L7
	bl	_Z6findfai
	str	w0, [x20, x24, lsl 2]
.L7:
	add	x2, x19, :lo12:.LANCHOR0
	mov	w1, w0
	str	w0, [x2, x23, lsl 2]
	b	.L6
	.cfi_endproc
.LFE1:
	.size	_Z6findfai, .-_Z6findfai
	.align	2
	.p2align 4,,11
	.global	_Z6mmergeii
	.type	_Z6mmergeii, %function
_Z6mmergeii:
.LFB2:
	.cfi_startproc
	sxtw	x6, w0
	adrp	x3, .LANCHOR0
	add	x5, x3, :lo12:.LANCHOR0
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	ldr	w4, [x5, x6, lsl 2]
	cmp	w0, w4
	bne	.L22
	add	x5, x3, :lo12:.LANCHOR0
	sxtw	x6, w1
	ldr	w0, [x5, x6, lsl 2]
	cmp	w1, w0
	bne	.L23
.L16:
	cmp	w0, w4
	beq	.L11
	add	x3, x3, :lo12:.LANCHOR0
	str	w0, [x3, w4, sxtw 2]
.L11:
	ldp	x29, x30, [sp], 32
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L22:
	.cfi_restore_state
	sxtw	x7, w4
	ldr	w0, [x5, x7, lsl 2]
	cmp	w4, w0
	beq	.L13
	sxtw	x4, w0
	ldr	w2, [x5, x4, lsl 2]
	cmp	w0, w2
	bne	.L24
.L14:
	add	x4, x3, :lo12:.LANCHOR0
	mov	w0, w2
	str	w2, [x4, x7, lsl 2]
.L13:
	add	x2, x3, :lo12:.LANCHOR0
	add	x5, x3, :lo12:.LANCHOR0
	mov	w4, w0
	str	w0, [x2, x6, lsl 2]
	sxtw	x6, w1
	ldr	w0, [x5, x6, lsl 2]
	cmp	w1, w0
	beq	.L16
.L23:
	sxtw	x7, w0
	ldr	w1, [x5, x7, lsl 2]
	cmp	w0, w1
	beq	.L17
	sxtw	x8, w1
	ldr	w2, [x5, x8, lsl 2]
	cmp	w1, w2
	bne	.L25
.L18:
	add	x0, x3, :lo12:.LANCHOR0
	mov	w1, w2
	str	w2, [x0, x7, lsl 2]
.L17:
	add	x2, x3, :lo12:.LANCHOR0
	mov	w0, w1
	str	w1, [x2, x6, lsl 2]
	b	.L16
	.p2align 2,,3
.L25:
	sxtw	x9, w2
	ldr	w0, [x5, x9, lsl 2]
	cmp	w2, w0
	beq	.L19
	bl	_Z6findfai
	str	w0, [x5, x9, lsl 2]
.L19:
	add	x1, x3, :lo12:.LANCHOR0
	mov	w2, w0
	str	w0, [x1, x8, lsl 2]
	b	.L18
	.p2align 2,,3
.L24:
	sxtw	x8, w2
	ldr	w0, [x5, x8, lsl 2]
	cmp	w2, w0
	beq	.L15
	str	w1, [sp, 28]
	bl	_Z6findfai
	ldr	w1, [sp, 28]
	str	w0, [x5, x8, lsl 2]
.L15:
	add	x5, x3, :lo12:.LANCHOR0
	mov	w2, w0
	str	w0, [x5, x4, lsl 2]
	b	.L14
	.cfi_endproc
.LFE2:
	.size	_Z6mmergeii, .-_Z6mmergeii
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	w1, 4
	mvni	v0.4s, 0
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	adrp	x20, .LANCHOR0
	add	x20, x20, :lo12:.LANCHOR0
	add	x0, x20, 4
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	mov	w22, 0
	mov	w21, 0
	str	x23, [sp, 48]
	.cfi_offset 23, -16
	mov	w23, 17
	str	s0, [x20, 68]
	str	w1, [x20, 440]
	stp	q0, q0, [x0]
	stp	q0, q0, [x0, 32]
	.p2align 3,,7
.L50:
	bl	getint
	add	w21, w21, 1
	mov	w19, w0
	bl	getint
	mov	w10, w0
	cbnz	w22, .L27
	ldr	w0, [x20, 440]
	sub	w11, w19, #1
	madd	w11, w11, w0, w10
	str	w11, [x20, w11, sxtw 2]
	cmp	w19, 1
	beq	.L79
.L28:
	cmp	w19, w0
	beq	.L80
.L29:
	cmp	w10, w0
	bge	.L30
	add	w1, w11, 1
	ldr	w0, [x20, w1, sxtw 2]
	cmn	w0, #1
	beq	.L30
	mov	w0, w11
	bl	_Z6mmergeii
.L30:
	cmp	w10, 1
	ble	.L31
	sub	w1, w11, #1
	ldr	w0, [x20, w1, sxtw 2]
	cmn	w0, #1
	beq	.L31
	mov	w0, w11
	bl	_Z6mmergeii
.L31:
	ldr	w1, [x20, 440]
	cmp	w1, w19
	ble	.L32
	add	w1, w1, w11
	ldr	w0, [x20, w1, sxtw 2]
	cmn	w0, #1
	beq	.L32
	mov	w0, w11
	bl	_Z6mmergeii
.L32:
	cmp	w19, 1
	ble	.L33
	ldr	w1, [x20, 440]
	sub	w1, w11, w1
	ldr	w0, [x20, w1, sxtw 2]
	cmn	w0, #1
	beq	.L33
	mov	w0, w11
	bl	_Z6mmergeii
.L33:
	ldr	w3, [x20]
	cmn	w3, #1
	beq	.L27
	ldr	w0, [x20, 68]
	cmn	w0, #1
	beq	.L27
	cbz	w3, .L36
	sxtw	x4, w3
	ldr	w1, [x20, x4, lsl 2]
	cmp	w3, w1
	beq	.L37
	sxtw	x3, w1
	ldr	w0, [x20, x3, lsl 2]
	cmp	w1, w0
	beq	.L38
	sxtw	x5, w0
	ldr	w1, [x20, x5, lsl 2]
	cmp	w0, w1
	beq	.L39
	sxtw	x6, w1
	ldr	w2, [x20, x6, lsl 2]
	cmp	w1, w2
	beq	.L40
	sxtw	x7, w2
	ldr	w1, [x20, x7, lsl 2]
	cmp	w2, w1
	bne	.L81
.L41:
	str	w2, [x20, x6, lsl 2]
.L40:
	mov	w1, w2
	str	w2, [x20, x5, lsl 2]
.L39:
	mov	w0, w1
	str	w1, [x20, x3, lsl 2]
.L38:
	str	w0, [x20, x4, lsl 2]
	mov	w1, w0
	ldr	w0, [x20, 68]
.L37:
	str	w1, [x20]
	cmp	w0, 17
	beq	.L43
	mov	w3, w1
.L52:
	sxtw	x4, w0
	ldr	w1, [x20, x4, lsl 2]
	cmp	w1, w0
	beq	.L44
	sxtw	x5, w1
	ldr	w2, [x20, x5, lsl 2]
	cmp	w1, w2
	beq	.L45
	sxtw	x6, w2
	ldr	w0, [x20, x6, lsl 2]
	cmp	w2, w0
	beq	.L46
	sxtw	x7, w0
	ldr	w1, [x20, x7, lsl 2]
	cmp	w0, w1
	beq	.L47
	sxtw	x8, w1
	ldr	w2, [x20, x8, lsl 2]
	cmp	w1, w2
	bne	.L82
.L48:
	str	w1, [x20, x7, lsl 2]
.L47:
	mov	w0, w1
	str	w1, [x20, x6, lsl 2]
.L46:
	mov	w2, w0
	str	w0, [x20, x5, lsl 2]
.L45:
	mov	w0, w2
	str	w2, [x20, x4, lsl 2]
.L44:
	mov	w1, w3
	str	w0, [x20, 68]
.L43:
	cmp	w0, w1
	beq	.L83
	.p2align 3,,7
.L27:
	cmp	w21, 10
	bne	.L50
	cbnz	w22, .L62
	mov	w0, -1
	bl	putint
	mov	w0, w21
	bl	putch
.L62:
	mov	w0, 0
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldr	x23, [sp, 48]
	ldp	x29, x30, [sp], 64
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 23
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L80:
	.cfi_restore_state
	mov	w0, w11
	mov	w1, 17
	str	w23, [x20, 68]
	bl	_Z6mmergeii
	ldr	w0, [x20, 440]
	b	.L29
	.p2align 2,,3
.L79:
	mov	w0, w11
	mov	w1, 0
	str	wzr, [x20]
	bl	_Z6mmergeii
	ldr	w0, [x20, 440]
	b	.L28
	.p2align 2,,3
.L36:
	cmp	w0, 17
	beq	.L27
	b	.L52
	.p2align 2,,3
.L83:
	mov	w0, w21
	bl	putint
	mov	w22, 1
	mov	w0, 10
	bl	putch
	b	.L27
.L82:
	sxtw	x9, w2
	ldr	w0, [x20, x9, lsl 2]
	cmp	w2, w0
	bne	.L84
.L49:
	mov	w1, w0
	str	w0, [x20, x8, lsl 2]
	b	.L48
.L81:
	sxtw	x8, w1
	ldr	w0, [x20, x8, lsl 2]
	cmp	w1, w0
	bne	.L85
.L42:
	mov	w2, w0
	str	w0, [x20, x7, lsl 2]
	b	.L41
.L85:
	bl	_Z6findfai
	str	w0, [x20, x8, lsl 2]
	b	.L42
.L84:
	bl	_Z6findfai
	str	w0, [x20, x9, lsl 2]
	b	.L49
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.global	n
	.global	array
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	array, %object
	.size	array, 440
array:
	.zero	440
	.type	n, %object
	.size	n, 4
n:
	.zero	4
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
