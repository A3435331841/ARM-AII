	.arch armv8-a
	.file	"23_json.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z9is_numberi
	.type	_Z9is_numberi, %function
_Z9is_numberi:
.LFB0:
	.cfi_startproc
	sub	w0, w0, #48
	cmp	w0, 9
	cset	w0, ls
	ret
	.cfi_endproc
.LFE0:
	.size	_Z9is_numberi, .-_Z9is_numberi
	.align	2
	.p2align 4,,11
	.global	_Z10skip_spacePii
	.type	_Z10skip_spacePii, %function
_Z10skip_spacePii:
.LFB1:
	.cfi_startproc
	adrp	x4, .LANCHOR0
	ldr	w2, [x4, #:lo12:.LANCHOR0]
	cmp	w1, w2
	ble	.L3
	add	x3, x0, w2, sxtw 2
	add	x4, x4, :lo12:.LANCHOR0
	add	w0, w2, 1
	.p2align 3,,7
.L5:
	ldr	w2, [x3]
	cmp	w2, 32
	beq	.L11
	cmp	w2, 9
	beq	.L11
	cmp	w2, 10
	beq	.L11
	cmp	w2, 13
	bne	.L3
.L11:
	mov	w2, w0
	str	w0, [x4]
	add	x3, x3, 4
	add	w0, w0, 1
	cmp	w1, w2
	bgt	.L5
.L3:
	ret
	.cfi_endproc
.LFE1:
	.size	_Z10skip_spacePii, .-_Z10skip_spacePii
	.align	2
	.p2align 4,,11
	.global	_Z11detect_itemiPii
	.type	_Z11detect_itemiPii, %function
_Z11detect_itemiPii:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -16
	.cfi_offset 22, -8
	adrp	x21, .LANCHOR0
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	mov	w20, w2
	ldr	w2, [x21, #:lo12:.LANCHOR0]
	cmp	w2, w20
	bge	.L15
	mov	x19, x1
	mov	w5, w0
	mov	w1, w20
	mov	x0, x19
	bl	_Z10skip_spacePii
	cbnz	w5, .L24
	ldr	w4, [x21, #:lo12:.LANCHOR0]
	ldr	w3, [x19, w4, sxtw 2]
	cmp	w3, 123
	beq	.L25
	cmp	w3, 91
	beq	.L26
	cmp	w3, 34
	beq	.L27
	sub	w0, w3, #48
	cmp	w0, 9
	bls	.L28
	cmp	w3, 110
	beq	.L29
	bgt	.L30
	cmp	w3, 102
	beq	.L31
	ble	.L105
.L77:
	mov	w0, w5
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 48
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
.L25:
	.cfi_restore_state
	cmp	w4, w20
	bge	.L15
	mov	x0, x19
	bl	_Z10skip_spacePii
.L18:
	ldr	w2, [x21, #:lo12:.LANCHOR0]
	mov	x0, x19
	mov	w1, w20
	add	w2, w2, 1
	str	w2, [x21, #:lo12:.LANCHOR0]
	bl	_Z10skip_spacePii
	ldr	w0, [x21, #:lo12:.LANCHOR0]
	cmp	w0, w20
	bge	.L60
	ldr	w1, [x19, w0, sxtw 2]
	cmp	w1, 125
	beq	.L50
.L60:
	mov	w2, w20
	mov	x1, x19
	mov	w0, 2
	bl	_Z11detect_itemiPii
	cbz	w0, .L15
	mov	x0, x19
	mov	w1, w20
	bl	_Z10skip_spacePii
	ldr	w0, [x21, #:lo12:.LANCHOR0]
	cmp	w0, w20
	bge	.L15
	ldr	w2, [x19, w0, sxtw 2]
	cmp	w2, 58
	bne	.L15
	add	w2, w0, 1
	mov	x0, x19
	str	w2, [x21, #:lo12:.LANCHOR0]
	bl	_Z10skip_spacePii
	mov	x1, x19
	mov	w2, w20
	mov	w0, 0
	bl	_Z11detect_itemiPii
	cbz	w0, .L15
	mov	w1, w20
	mov	x0, x19
	bl	_Z10skip_spacePii
	add	x22, x21, :lo12:.LANCHOR0
	ldr	w0, [x21, #:lo12:.LANCHOR0]
	ldr	w1, [x19, w0, sxtw 2]
	cmp	w1, 44
	bne	.L63
.L61:
	add	w2, w0, 1
	mov	w1, w20
	mov	x0, x19
	str	w2, [x22]
	bl	_Z10skip_spacePii
	mov	x1, x19
	mov	w2, w20
	mov	w0, 2
	bl	_Z11detect_itemiPii
	mov	w2, w0
	mov	w1, w20
	mov	x0, x19
	cbz	w2, .L15
	bl	_Z10skip_spacePii
	ldr	w2, [x22]
	mov	x0, x19
	add	w3, w2, 1
	cmp	w2, w20
	bge	.L15
	ldr	w2, [x19, w2, sxtw 2]
	cmp	w2, 58
	bne	.L15
	str	w3, [x22]
	bl	_Z10skip_spacePii
	mov	w2, w20
	mov	x1, x19
	mov	w0, 0
	bl	_Z11detect_itemiPii
	mov	w1, w20
	mov	w2, w0
	mov	x0, x19
	cbz	w2, .L15
	bl	_Z10skip_spacePii
	ldr	w0, [x22]
	ldr	w1, [x19, w0, sxtw 2]
	cmp	w1, 44
	beq	.L61
.L63:
	mov	x0, x19
	mov	w1, w20
	bl	_Z10skip_spacePii
	ldr	w0, [x21, #:lo12:.LANCHOR0]
	cmp	w0, w20
	bge	.L15
	ldr	w1, [x19, w0, sxtw 2]
	cmp	w1, 125
	beq	.L50
	.p2align 3,,7
.L15:
	mov	w5, 0
.L109:
	mov	w0, w5
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 48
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
.L26:
	.cfi_restore_state
	cmp	w4, w20
	bge	.L15
	mov	x0, x19
	bl	_Z10skip_spacePii
.L22:
	ldr	w2, [x21, #:lo12:.LANCHOR0]
	mov	x0, x19
	mov	w1, w20
	add	w2, w2, 1
	str	w2, [x21, #:lo12:.LANCHOR0]
	bl	_Z10skip_spacePii
	ldr	w0, [x21, #:lo12:.LANCHOR0]
	cmp	w0, w20
	bge	.L55
	ldr	w1, [x19, w0, sxtw 2]
	cmp	w1, 93
	beq	.L50
.L55:
	mov	w2, w20
	mov	x1, x19
	mov	w0, 0
	bl	_Z11detect_itemiPii
	cbz	w0, .L15
	mov	w1, w20
	mov	x0, x19
	bl	_Z10skip_spacePii
	add	x22, x21, :lo12:.LANCHOR0
	ldr	w0, [x21, #:lo12:.LANCHOR0]
	ldr	w1, [x19, w0, sxtw 2]
	cmp	w1, 44
	bne	.L58
.L56:
	add	w2, w0, 1
	mov	w1, w20
	mov	x0, x19
	str	w2, [x22]
	bl	_Z10skip_spacePii
	mov	x1, x19
	mov	w2, w20
	mov	w0, 0
	bl	_Z11detect_itemiPii
	mov	w2, w0
	mov	w1, w20
	mov	x0, x19
	cbz	w2, .L15
	bl	_Z10skip_spacePii
	ldr	w0, [x22]
	ldr	w1, [x19, w0, sxtw 2]
	cmp	w1, 44
	beq	.L56
.L58:
	mov	x0, x19
	mov	w1, w20
	bl	_Z10skip_spacePii
	ldr	w0, [x21, #:lo12:.LANCHOR0]
	cmp	w0, w20
	bge	.L15
	ldr	w1, [x19, w0, sxtw 2]
	cmp	w1, 93
	bne	.L15
.L50:
	add	w0, w0, 1
	mov	w5, 1
	str	w0, [x21, #:lo12:.LANCHOR0]
	b	.L77
	.p2align 2,,3
.L105:
	sub	w3, w3, #43
	tst	w3, -3
	bne	.L77
.L28:
	cmp	w4, w20
	bge	.L15
	mov	w1, w20
	mov	x0, x19
	bl	_Z10skip_spacePii
.L19:
	ldr	w0, [x21, #:lo12:.LANCHOR0]
	ldr	w1, [x19, w0, sxtw 2]
	cmp	w1, 43
	beq	.L100
	cmp	w1, 45
	beq	.L100
.L36:
	cmp	w20, w0
	ble	.L15
	ldr	w1, [x19, w0, sxtw 2]
	sub	w1, w1, #48
	cmp	w1, 9
	bhi	.L15
	add	w0, w0, 1
	add	x4, x21, :lo12:.LANCHOR0
	sxtw	x0, w0
.L37:
	str	w0, [x4]
	mov	w1, w0
	sub	w6, w0, #1
	mov	w2, w0
	cmp	w20, w0
	ble	.L41
	ldr	w3, [x19, x0, lsl 2]
	add	x0, x0, 1
	sub	w5, w3, #48
	cmp	w5, 9
	bls	.L37
	cmp	w3, 46
	beq	.L106
.L40:
	cmp	w20, w2
	ble	.L41
	ldr	w0, [x19, w2, sxtw 2]
	sbfiz	x1, x2, 2, 32
	cmp	w0, 101
	beq	.L107
.L41:
	mov	w5, 1
	b	.L77
	.p2align 2,,3
.L30:
	cmp	w3, 116
	bne	.L77
	cmp	w4, w20
	bge	.L15
	mov	w1, w20
	mov	x0, x19
	bl	_Z10skip_spacePii
.L17:
	ldr	w0, [x21, #:lo12:.LANCHOR0]
	add	w1, w0, 3
	cmp	w1, w20
	bge	.L15
	ldr	w2, [x19, w0, sxtw 2]
	sbfiz	x1, x0, 2, 32
	cmp	w2, 116
	bne	.L15
	add	x1, x19, x1
	ldr	w2, [x1, 4]
	cmp	w2, 114
	bne	.L15
	ldr	w2, [x1, 8]
	cmp	w2, 117
	bne	.L15
	ldr	w1, [x1, 12]
	cmp	w1, 101
	bne	.L15
.L101:
	add	w0, w0, 4
	mov	w5, 1
	str	w0, [x21, #:lo12:.LANCHOR0]
	b	.L77
	.p2align 2,,3
.L27:
	cmp	w4, w20
	bge	.L15
	mov	x0, x19
	bl	_Z10skip_spacePii
.L21:
	ldr	w0, [x21, #:lo12:.LANCHOR0]
	add	w0, w0, 1
	str	w0, [x21, #:lo12:.LANCHOR0]
	cmp	w0, w20
	bge	.L15
	add	x2, x21, :lo12:.LANCHOR0
	b	.L53
	.p2align 2,,3
.L108:
	cmp	w1, 92
	cinc	w0, w0, eq
	add	w0, w0, 1
	str	w0, [x2]
	cmp	w20, w0
	ble	.L15
.L53:
	ldr	w1, [x19, w0, sxtw 2]
	cmp	w1, 34
	bne	.L108
	b	.L50
	.p2align 2,,3
.L31:
	cmp	w4, w20
	bge	.L15
	mov	w1, w20
	mov	x0, x19
	bl	_Z10skip_spacePii
.L23:
	ldr	w0, [x21, #:lo12:.LANCHOR0]
	add	w1, w0, 4
	cmp	w1, w20
	bge	.L15
	ldr	w2, [x19, w0, sxtw 2]
	sbfiz	x1, x0, 2, 32
	cmp	w2, 102
	bne	.L15
	add	x1, x19, x1
	ldr	w2, [x1, 4]
	cmp	w2, 97
	bne	.L15
	ldr	w2, [x1, 8]
	cmp	w2, 108
	bne	.L15
	ldr	w2, [x1, 12]
	cmp	w2, 115
	bne	.L15
	ldr	w1, [x1, 16]
	cmp	w1, 101
	bne	.L15
	add	w0, w0, 5
	mov	w5, 1
	str	w0, [x21, #:lo12:.LANCHOR0]
	b	.L77
	.p2align 2,,3
.L29:
	cmp	w4, w20
	bge	.L15
	mov	x0, x19
	bl	_Z10skip_spacePii
.L16:
	ldr	w0, [x21, #:lo12:.LANCHOR0]
	add	w1, w0, 3
	cmp	w1, w20
	bge	.L15
	ldr	w2, [x19, w0, sxtw 2]
	sbfiz	x1, x0, 2, 32
	cmp	w2, 110
	bne	.L15
	add	x1, x19, x1
	ldr	w2, [x1, 4]
	cmp	w2, 117
	bne	.L15
	ldr	w2, [x1, 8]
	cmp	w2, 108
	bne	.L15
	ldr	w1, [x1, 12]
	cmp	w1, 108
	beq	.L101
	mov	w5, 0
	b	.L109
	.p2align 2,,3
.L100:
	add	w0, w0, 1
	str	w0, [x21, #:lo12:.LANCHOR0]
	b	.L36
.L107:
	add	w0, w2, 1
	str	w0, [x21, #:lo12:.LANCHOR0]
	cmp	w0, w20
	bge	.L41
	add	x1, x19, x1
	ldr	w3, [x1, 4]
	cmp	w3, 43
	beq	.L110
.L46:
	cmp	w3, 45
	beq	.L111
	ldr	w0, [x21, #:lo12:.LANCHOR0]
.L66:
	sxtw	x0, w0
	add	x21, x21, :lo12:.LANCHOR0
.L48:
	ldr	w1, [x19, x0, lsl 2]
	sub	w1, w1, #48
	cmp	w1, 9
	bhi	.L41
	add	w1, w0, 1
	add	x0, x0, 1
	str	w1, [x21]
	cmp	w20, w0
	bgt	.L48
	mov	w5, 1
	b	.L77
	.p2align 2,,3
.L106:
	add	w0, w1, 1
	str	w0, [x4]
	cmp	w0, w20
	bge	.L41
	add	w0, w1, 2
	sxtw	x2, w6
	sub	w1, w20, #3
	add	x2, x2, 4
	sub	w1, w1, w6
	sxtw	x0, w0
	add	x1, x1, x2
	sub	x4, x19, #4
	add	x3, x21, :lo12:.LANCHOR0
.L43:
	ldr	w2, [x4, x0, lsl 2]
	sub	w2, w2, #48
	cmp	w2, 9
	bls	.L42
	ldr	w2, [x21, #:lo12:.LANCHOR0]
	b	.L40
.L111:
	add	w0, w0, 1
	str	w0, [x21, #:lo12:.LANCHOR0]
	cmp	w0, w20
	blt	.L66
	mov	w5, 1
	b	.L77
	.p2align 2,,3
.L42:
	str	w0, [x3]
	add	x0, x0, 1
	cmp	x1, x0
	bne	.L43
	mov	w5, 1
	b	.L77
.L110:
	add	w0, w2, 2
	str	w0, [x21, #:lo12:.LANCHOR0]
	cmp	w0, w20
	bge	.L41
	ldr	w3, [x1, 8]
	b	.L46
.L24:
	cmp	w5, 1
	beq	.L19
	cmp	w5, 2
	beq	.L21
	cmp	w5, 3
	beq	.L22
	cmp	w5, 4
	beq	.L18
	cmp	w5, 5
	beq	.L17
	cmp	w5, 6
	beq	.L23
	cmp	w5, 7
	beq	.L16
	mov	w5, 0
	b	.L109
	.cfi_endproc
.LFE2:
	.size	_Z11detect_itemiPii, .-_Z11detect_itemiPii
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	bl	getch
	cmp	w0, 35
	beq	.L117
	stp	x19, x20, [sp, 16]
	.cfi_offset 20, -8
	.cfi_offset 19, -16
	adrp	x20, buffer-4
	add	x20, x20, :lo12:buffer-4
	mov	x19, 1
	.p2align 3,,7
.L114:
	str	w0, [x20, x19, lsl 2]
	bl	getch
	mov	w7, w19
	add	x19, x19, 1
	cmp	w0, 35
	bne	.L114
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
.L113:
	adrp	x8, buffer
	add	x8, x8, :lo12:buffer
	mov	w1, w7
	mov	x0, x8
	bl	_Z10skip_spacePii
	mov	w2, w7
	mov	x1, x8
	mov	w0, 0
	bl	_Z11detect_itemiPii
	mov	w1, w7
	mov	w5, w0
	mov	x0, x8
	bl	_Z10skip_spacePii
	cbz	w5, .L115
	mov	w0, 111
	bl	putch
	mov	w0, 107
	bl	putch
	mov	w0, 10
	bl	putch
	mov	w0, 0
.L112:
	ldp	x29, x30, [sp], 32
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
.L115:
	.cfi_restore_state
	mov	w0, 110
	bl	putch
	mov	w0, 111
	bl	putch
	mov	w0, 116
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w0, 111
	bl	putch
	mov	w0, 107
	bl	putch
	mov	w0, 10
	bl	putch
	mov	w0, 1
	b	.L112
.L117:
	mov	w7, 0
	b	.L113
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.global	buffer
	.global	pos
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	pos, %object
	.size	pos, 4
pos:
	.zero	4
	.zero	4
	.type	buffer, %object
	.size	buffer, 200000000
buffer:
	.zero	200000000
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
