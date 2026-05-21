	.arch armv8-a
	.file	"64_calculator.cpp"
	.text
	.global	ints
	.bss
	.align	3
	.type	ints, %object
	.size	ints, 40000
ints:
	.zero	40000
	.global	intt
	.align	2
	.type	intt, %object
	.size	intt, 4
intt:
	.zero	4
	.global	chas
	.align	3
	.type	chas, %object
	.size	chas, 40000
chas:
	.zero	40000
	.global	chat
	.align	2
	.type	chat, %object
	.size	chat, 4
chat:
	.zero	4
	.global	i
	.align	2
	.type	i, %object
	.size	i, 4
i:
	.zero	4
	.global	ii
	.data
	.align	2
	.type	ii, %object
	.size	ii, 4
ii:
	.word	1
	.global	c
	.bss
	.align	2
	.type	c, %object
	.size	c, 4
c:
	.zero	4
	.global	get
	.align	3
	.type	get, %object
	.size	get, 40000
get:
	.zero	40000
	.global	get2
	.align	3
	.type	get2, %object
	.size	get2, 40000
get2:
	.zero	40000
	.text
	.align	2
	.global	_Z7isdigiti
	.type	_Z7isdigiti, %function
_Z7isdigiti:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	ldr	w0, [sp, 12]
	cmp	w0, 47
	ble	.L2
	ldr	w0, [sp, 12]
	cmp	w0, 57
	bgt	.L2
	mov	w0, 1
	b	.L3
.L2:
	mov	w0, 0
.L3:
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z7isdigiti, .-_Z7isdigiti
	.align	2
	.global	_Z5powerii
	.type	_Z5powerii, %function
_Z5powerii:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	w0, [sp, 12]
	str	w1, [sp, 8]
	mov	w0, 1
	str	w0, [sp, 28]
	b	.L5
.L6:
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 12]
	mul	w0, w1, w0
	str	w0, [sp, 28]
	ldr	w0, [sp, 8]
	sub	w0, w0, #1
	str	w0, [sp, 8]
.L5:
	ldr	w0, [sp, 8]
	cmp	w0, 0
	bne	.L6
	ldr	w0, [sp, 28]
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z5powerii, .-_Z5powerii
	.align	2
	.global	_Z6getstrPi
	.type	_Z6getstrPi, %function
_Z6getstrPi:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	x0, [sp, 24]
	bl	getch
	str	w0, [sp, 40]
	str	wzr, [sp, 44]
	b	.L9
.L11:
	ldrsw	x0, [sp, 44]
	lsl	x0, x0, 2
	ldr	x1, [sp, 24]
	add	x0, x1, x0
	ldr	w1, [sp, 40]
	str	w1, [x0]
	ldr	w0, [sp, 44]
	add	w0, w0, 1
	str	w0, [sp, 44]
	bl	getch
	str	w0, [sp, 40]
.L9:
	ldr	w0, [sp, 40]
	cmp	w0, 13
	beq	.L10
	ldr	w0, [sp, 40]
	cmp	w0, 10
	bne	.L11
.L10:
	ldr	w0, [sp, 44]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z6getstrPi, .-_Z6getstrPi
	.align	2
	.global	_Z7intpushi
	.type	_Z7intpushi, %function
_Z7intpushi:
.LFB3:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	adrp	x0, intt
	add	x0, x0, :lo12:intt
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, intt
	add	x0, x0, :lo12:intt
	str	w1, [x0]
	adrp	x0, intt
	add	x0, x0, :lo12:intt
	ldr	w1, [x0]
	adrp	x0, ints
	add	x0, x0, :lo12:ints
	sxtw	x1, w1
	ldr	w2, [sp, 12]
	str	w2, [x0, x1, lsl 2]
	nop
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	_Z7intpushi, .-_Z7intpushi
	.align	2
	.global	_Z7chapushi
	.type	_Z7chapushi, %function
_Z7chapushi:
.LFB4:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	adrp	x0, chat
	add	x0, x0, :lo12:chat
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, chat
	add	x0, x0, :lo12:chat
	str	w1, [x0]
	adrp	x0, chat
	add	x0, x0, :lo12:chat
	ldr	w1, [x0]
	adrp	x0, chas
	add	x0, x0, :lo12:chas
	sxtw	x1, w1
	ldr	w2, [sp, 12]
	str	w2, [x0, x1, lsl 2]
	nop
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE4:
	.size	_Z7chapushi, .-_Z7chapushi
	.align	2
	.global	_Z6intpopv
	.type	_Z6intpopv, %function
_Z6intpopv:
.LFB5:
	.cfi_startproc
	adrp	x0, intt
	add	x0, x0, :lo12:intt
	ldr	w0, [x0]
	sub	w1, w0, #1
	adrp	x0, intt
	add	x0, x0, :lo12:intt
	str	w1, [x0]
	adrp	x0, intt
	add	x0, x0, :lo12:intt
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, ints
	add	x0, x0, :lo12:ints
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	ret
	.cfi_endproc
.LFE5:
	.size	_Z6intpopv, .-_Z6intpopv
	.align	2
	.global	_Z6chapopv
	.type	_Z6chapopv, %function
_Z6chapopv:
.LFB6:
	.cfi_startproc
	adrp	x0, chat
	add	x0, x0, :lo12:chat
	ldr	w0, [x0]
	sub	w1, w0, #1
	adrp	x0, chat
	add	x0, x0, :lo12:chat
	str	w1, [x0]
	adrp	x0, chat
	add	x0, x0, :lo12:chat
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, chas
	add	x0, x0, :lo12:chas
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	ret
	.cfi_endproc
.LFE6:
	.size	_Z6chapopv, .-_Z6chapopv
	.align	2
	.global	_Z6intaddi
	.type	_Z6intaddi, %function
_Z6intaddi:
.LFB7:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	adrp	x0, intt
	add	x0, x0, :lo12:intt
	ldr	w1, [x0]
	adrp	x0, ints
	add	x0, x0, :lo12:ints
	sxtw	x1, w1
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, intt
	add	x0, x0, :lo12:intt
	ldr	w3, [x0]
	mov	w0, w1
	lsl	w0, w0, 2
	add	w0, w0, w1
	lsl	w0, w0, 1
	mov	w2, w0
	adrp	x0, ints
	add	x0, x0, :lo12:ints
	sxtw	x1, w3
	str	w2, [x0, x1, lsl 2]
	adrp	x0, intt
	add	x0, x0, :lo12:intt
	ldr	w1, [x0]
	adrp	x0, ints
	add	x0, x0, :lo12:ints
	sxtw	x1, w1
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, intt
	add	x0, x0, :lo12:intt
	ldr	w3, [x0]
	ldr	w0, [sp, 12]
	add	w2, w1, w0
	adrp	x0, ints
	add	x0, x0, :lo12:ints
	sxtw	x1, w3
	str	w2, [x0, x1, lsl 2]
	nop
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE7:
	.size	_Z6intaddi, .-_Z6intaddi
	.align	2
	.global	_Z4findv
	.type	_Z4findv, %function
_Z4findv:
.LFB8:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	bl	_Z6chapopv
	mov	w1, w0
	adrp	x0, c
	add	x0, x0, :lo12:c
	str	w1, [x0]
	adrp	x0, ii
	add	x0, x0, :lo12:ii
	ldr	w1, [x0]
	adrp	x0, get2
	add	x0, x0, :lo12:get2
	sxtw	x1, w1
	mov	w2, 32
	str	w2, [x0, x1, lsl 2]
	adrp	x0, ii
	add	x0, x0, :lo12:ii
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, c
	add	x0, x0, :lo12:c
	ldr	w2, [x0]
	adrp	x0, get2
	add	x0, x0, :lo12:get2
	sxtw	x1, w1
	str	w2, [x0, x1, lsl 2]
	adrp	x0, ii
	add	x0, x0, :lo12:ii
	ldr	w0, [x0]
	add	w1, w0, 2
	adrp	x0, ii
	add	x0, x0, :lo12:ii
	str	w1, [x0]
	adrp	x0, chat
	add	x0, x0, :lo12:chat
	ldr	w0, [x0]
	cmp	w0, 0
	bne	.L21
	mov	w0, 0
	b	.L22
.L21:
	mov	w0, 1
.L22:
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE8:
	.size	_Z4findv, .-_Z4findv
	.align	2
	.global	main
	.type	main, %function
main:
.LFB9:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	adrp	x0, intt
	add	x0, x0, :lo12:intt
	str	wzr, [x0]
	adrp	x0, chat
	add	x0, x0, :lo12:chat
	str	wzr, [x0]
	adrp	x0, get
	add	x0, x0, :lo12:get
	bl	_Z6getstrPi
	str	w0, [sp, 32]
	b	.L24
.L52:
	adrp	x0, i
	add	x0, x0, :lo12:i
	ldr	w1, [x0]
	adrp	x0, get
	add	x0, x0, :lo12:get
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	bl	_Z7isdigiti
	cmp	w0, 1
	cset	w0, eq
	and	w0, w0, 255
	cmp	w0, 0
	beq	.L25
	adrp	x0, i
	add	x0, x0, :lo12:i
	ldr	w1, [x0]
	adrp	x0, ii
	add	x0, x0, :lo12:ii
	ldr	w3, [x0]
	adrp	x0, get
	add	x0, x0, :lo12:get
	sxtw	x1, w1
	ldr	w2, [x0, x1, lsl 2]
	adrp	x0, get2
	add	x0, x0, :lo12:get2
	sxtw	x1, w3
	str	w2, [x0, x1, lsl 2]
	adrp	x0, ii
	add	x0, x0, :lo12:ii
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, ii
	add	x0, x0, :lo12:ii
	str	w1, [x0]
	b	.L26
.L25:
	adrp	x0, i
	add	x0, x0, :lo12:i
	ldr	w1, [x0]
	adrp	x0, get
	add	x0, x0, :lo12:get
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 40
	bne	.L27
	mov	w0, 40
	bl	_Z7chapushi
.L27:
	adrp	x0, i
	add	x0, x0, :lo12:i
	ldr	w1, [x0]
	adrp	x0, get
	add	x0, x0, :lo12:get
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 94
	bne	.L28
	mov	w0, 94
	bl	_Z7chapushi
.L28:
	adrp	x0, i
	add	x0, x0, :lo12:i
	ldr	w1, [x0]
	adrp	x0, get
	add	x0, x0, :lo12:get
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 41
	bne	.L29
	bl	_Z6chapopv
	mov	w1, w0
	adrp	x0, c
	add	x0, x0, :lo12:c
	str	w1, [x0]
	b	.L30
.L31:
	adrp	x0, ii
	add	x0, x0, :lo12:ii
	ldr	w1, [x0]
	adrp	x0, get2
	add	x0, x0, :lo12:get2
	sxtw	x1, w1
	mov	w2, 32
	str	w2, [x0, x1, lsl 2]
	adrp	x0, ii
	add	x0, x0, :lo12:ii
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, c
	add	x0, x0, :lo12:c
	ldr	w2, [x0]
	adrp	x0, get2
	add	x0, x0, :lo12:get2
	sxtw	x1, w1
	str	w2, [x0, x1, lsl 2]
	adrp	x0, ii
	add	x0, x0, :lo12:ii
	ldr	w0, [x0]
	add	w1, w0, 2
	adrp	x0, ii
	add	x0, x0, :lo12:ii
	str	w1, [x0]
	bl	_Z6chapopv
	mov	w1, w0
	adrp	x0, c
	add	x0, x0, :lo12:c
	str	w1, [x0]
.L30:
	adrp	x0, c
	add	x0, x0, :lo12:c
	ldr	w0, [x0]
	cmp	w0, 40
	bne	.L31
.L29:
	adrp	x0, i
	add	x0, x0, :lo12:i
	ldr	w1, [x0]
	adrp	x0, get
	add	x0, x0, :lo12:get
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 43
	bne	.L32
	b	.L33
.L35:
	bl	_Z4findv
	cmp	w0, 0
	cset	w0, eq
	and	w0, w0, 255
	cmp	w0, 0
	bne	.L69
.L33:
	adrp	x0, chat
	add	x0, x0, :lo12:chat
	ldr	w1, [x0]
	adrp	x0, chas
	add	x0, x0, :lo12:chas
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 43
	beq	.L35
	adrp	x0, chat
	add	x0, x0, :lo12:chat
	ldr	w1, [x0]
	adrp	x0, chas
	add	x0, x0, :lo12:chas
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 45
	beq	.L35
	adrp	x0, chat
	add	x0, x0, :lo12:chat
	ldr	w1, [x0]
	adrp	x0, chas
	add	x0, x0, :lo12:chas
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 42
	beq	.L35
	adrp	x0, chat
	add	x0, x0, :lo12:chat
	ldr	w1, [x0]
	adrp	x0, chas
	add	x0, x0, :lo12:chas
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 47
	beq	.L35
	adrp	x0, chat
	add	x0, x0, :lo12:chat
	ldr	w1, [x0]
	adrp	x0, chas
	add	x0, x0, :lo12:chas
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 37
	beq	.L35
	adrp	x0, chat
	add	x0, x0, :lo12:chat
	ldr	w1, [x0]
	adrp	x0, chas
	add	x0, x0, :lo12:chas
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 94
	beq	.L35
	b	.L34
.L69:
	nop
.L34:
	mov	w0, 43
	bl	_Z7chapushi
.L32:
	adrp	x0, i
	add	x0, x0, :lo12:i
	ldr	w1, [x0]
	adrp	x0, get
	add	x0, x0, :lo12:get
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 45
	bne	.L36
	b	.L37
.L39:
	bl	_Z4findv
	cmp	w0, 0
	cset	w0, eq
	and	w0, w0, 255
	cmp	w0, 0
	bne	.L70
.L37:
	adrp	x0, chat
	add	x0, x0, :lo12:chat
	ldr	w1, [x0]
	adrp	x0, chas
	add	x0, x0, :lo12:chas
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 43
	beq	.L39
	adrp	x0, chat
	add	x0, x0, :lo12:chat
	ldr	w1, [x0]
	adrp	x0, chas
	add	x0, x0, :lo12:chas
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 45
	beq	.L39
	adrp	x0, chat
	add	x0, x0, :lo12:chat
	ldr	w1, [x0]
	adrp	x0, chas
	add	x0, x0, :lo12:chas
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 42
	beq	.L39
	adrp	x0, chat
	add	x0, x0, :lo12:chat
	ldr	w1, [x0]
	adrp	x0, chas
	add	x0, x0, :lo12:chas
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 47
	beq	.L39
	adrp	x0, chat
	add	x0, x0, :lo12:chat
	ldr	w1, [x0]
	adrp	x0, chas
	add	x0, x0, :lo12:chas
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 37
	beq	.L39
	adrp	x0, chat
	add	x0, x0, :lo12:chat
	ldr	w1, [x0]
	adrp	x0, chas
	add	x0, x0, :lo12:chas
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 94
	beq	.L39
	b	.L38
.L70:
	nop
.L38:
	mov	w0, 45
	bl	_Z7chapushi
.L36:
	adrp	x0, i
	add	x0, x0, :lo12:i
	ldr	w1, [x0]
	adrp	x0, get
	add	x0, x0, :lo12:get
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 42
	bne	.L40
	b	.L41
.L43:
	bl	_Z4findv
	cmp	w0, 0
	cset	w0, eq
	and	w0, w0, 255
	cmp	w0, 0
	bne	.L71
.L41:
	adrp	x0, chat
	add	x0, x0, :lo12:chat
	ldr	w1, [x0]
	adrp	x0, chas
	add	x0, x0, :lo12:chas
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 42
	beq	.L43
	adrp	x0, chat
	add	x0, x0, :lo12:chat
	ldr	w1, [x0]
	adrp	x0, chas
	add	x0, x0, :lo12:chas
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 47
	beq	.L43
	adrp	x0, chat
	add	x0, x0, :lo12:chat
	ldr	w1, [x0]
	adrp	x0, chas
	add	x0, x0, :lo12:chas
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 37
	beq	.L43
	adrp	x0, chat
	add	x0, x0, :lo12:chat
	ldr	w1, [x0]
	adrp	x0, chas
	add	x0, x0, :lo12:chas
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 94
	beq	.L43
	b	.L42
.L71:
	nop
.L42:
	mov	w0, 42
	bl	_Z7chapushi
.L40:
	adrp	x0, i
	add	x0, x0, :lo12:i
	ldr	w1, [x0]
	adrp	x0, get
	add	x0, x0, :lo12:get
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 47
	bne	.L44
	b	.L45
.L47:
	bl	_Z4findv
	cmp	w0, 0
	cset	w0, eq
	and	w0, w0, 255
	cmp	w0, 0
	bne	.L72
.L45:
	adrp	x0, chat
	add	x0, x0, :lo12:chat
	ldr	w1, [x0]
	adrp	x0, chas
	add	x0, x0, :lo12:chas
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 42
	beq	.L47
	adrp	x0, chat
	add	x0, x0, :lo12:chat
	ldr	w1, [x0]
	adrp	x0, chas
	add	x0, x0, :lo12:chas
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 47
	beq	.L47
	adrp	x0, chat
	add	x0, x0, :lo12:chat
	ldr	w1, [x0]
	adrp	x0, chas
	add	x0, x0, :lo12:chas
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 37
	beq	.L47
	adrp	x0, chat
	add	x0, x0, :lo12:chat
	ldr	w1, [x0]
	adrp	x0, chas
	add	x0, x0, :lo12:chas
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 94
	beq	.L47
	b	.L46
.L72:
	nop
.L46:
	mov	w0, 47
	bl	_Z7chapushi
.L44:
	adrp	x0, i
	add	x0, x0, :lo12:i
	ldr	w1, [x0]
	adrp	x0, get
	add	x0, x0, :lo12:get
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 37
	bne	.L48
	b	.L49
.L51:
	bl	_Z4findv
	cmp	w0, 0
	cset	w0, eq
	and	w0, w0, 255
	cmp	w0, 0
	bne	.L73
.L49:
	adrp	x0, chat
	add	x0, x0, :lo12:chat
	ldr	w1, [x0]
	adrp	x0, chas
	add	x0, x0, :lo12:chas
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 42
	beq	.L51
	adrp	x0, chat
	add	x0, x0, :lo12:chat
	ldr	w1, [x0]
	adrp	x0, chas
	add	x0, x0, :lo12:chas
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 47
	beq	.L51
	adrp	x0, chat
	add	x0, x0, :lo12:chat
	ldr	w1, [x0]
	adrp	x0, chas
	add	x0, x0, :lo12:chas
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 37
	beq	.L51
	adrp	x0, chat
	add	x0, x0, :lo12:chat
	ldr	w1, [x0]
	adrp	x0, chas
	add	x0, x0, :lo12:chas
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 94
	beq	.L51
	b	.L50
.L73:
	nop
.L50:
	mov	w0, 37
	bl	_Z7chapushi
.L48:
	adrp	x0, ii
	add	x0, x0, :lo12:ii
	ldr	w1, [x0]
	adrp	x0, get2
	add	x0, x0, :lo12:get2
	sxtw	x1, w1
	mov	w2, 32
	str	w2, [x0, x1, lsl 2]
	adrp	x0, ii
	add	x0, x0, :lo12:ii
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, ii
	add	x0, x0, :lo12:ii
	str	w1, [x0]
.L26:
	adrp	x0, i
	add	x0, x0, :lo12:i
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, i
	add	x0, x0, :lo12:i
	str	w1, [x0]
.L24:
	adrp	x0, i
	add	x0, x0, :lo12:i
	ldr	w0, [x0]
	ldr	w1, [sp, 32]
	cmp	w1, w0
	bgt	.L52
	b	.L53
.L54:
	bl	_Z6chapopv
	str	w0, [sp, 44]
	adrp	x0, ii
	add	x0, x0, :lo12:ii
	ldr	w1, [x0]
	adrp	x0, get2
	add	x0, x0, :lo12:get2
	sxtw	x1, w1
	mov	w2, 32
	str	w2, [x0, x1, lsl 2]
	adrp	x0, ii
	add	x0, x0, :lo12:ii
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, get2
	add	x0, x0, :lo12:get2
	sxtw	x1, w1
	ldr	w2, [sp, 44]
	str	w2, [x0, x1, lsl 2]
	adrp	x0, ii
	add	x0, x0, :lo12:ii
	ldr	w0, [x0]
	add	w1, w0, 2
	adrp	x0, ii
	add	x0, x0, :lo12:ii
	str	w1, [x0]
.L53:
	adrp	x0, chat
	add	x0, x0, :lo12:chat
	ldr	w0, [x0]
	cmp	w0, 0
	bgt	.L54
	adrp	x0, ii
	add	x0, x0, :lo12:ii
	ldr	w1, [x0]
	adrp	x0, get2
	add	x0, x0, :lo12:get2
	sxtw	x1, w1
	mov	w2, 64
	str	w2, [x0, x1, lsl 2]
	adrp	x0, i
	add	x0, x0, :lo12:i
	mov	w1, 1
	str	w1, [x0]
	b	.L55
.L67:
	adrp	x0, i
	add	x0, x0, :lo12:i
	ldr	w1, [x0]
	adrp	x0, get2
	add	x0, x0, :lo12:get2
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 43
	beq	.L56
	adrp	x0, i
	add	x0, x0, :lo12:i
	ldr	w1, [x0]
	adrp	x0, get2
	add	x0, x0, :lo12:get2
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 45
	beq	.L56
	adrp	x0, i
	add	x0, x0, :lo12:i
	ldr	w1, [x0]
	adrp	x0, get2
	add	x0, x0, :lo12:get2
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 42
	beq	.L56
	adrp	x0, i
	add	x0, x0, :lo12:i
	ldr	w1, [x0]
	adrp	x0, get2
	add	x0, x0, :lo12:get2
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 47
	beq	.L56
	adrp	x0, i
	add	x0, x0, :lo12:i
	ldr	w1, [x0]
	adrp	x0, get2
	add	x0, x0, :lo12:get2
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 37
	beq	.L56
	adrp	x0, i
	add	x0, x0, :lo12:i
	ldr	w1, [x0]
	adrp	x0, get2
	add	x0, x0, :lo12:get2
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 94
	bne	.L57
.L56:
	bl	_Z6intpopv
	str	w0, [sp, 36]
	bl	_Z6intpopv
	str	w0, [sp, 40]
	str	wzr, [sp, 28]
	adrp	x0, i
	add	x0, x0, :lo12:i
	ldr	w1, [x0]
	adrp	x0, get2
	add	x0, x0, :lo12:get2
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 43
	bne	.L58
	ldr	w1, [sp, 36]
	ldr	w0, [sp, 40]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L58:
	adrp	x0, i
	add	x0, x0, :lo12:i
	ldr	w1, [x0]
	adrp	x0, get2
	add	x0, x0, :lo12:get2
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 45
	bne	.L59
	ldr	w1, [sp, 40]
	ldr	w0, [sp, 36]
	sub	w0, w1, w0
	str	w0, [sp, 28]
.L59:
	adrp	x0, i
	add	x0, x0, :lo12:i
	ldr	w1, [x0]
	adrp	x0, get2
	add	x0, x0, :lo12:get2
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 42
	bne	.L60
	ldr	w1, [sp, 36]
	ldr	w0, [sp, 40]
	mul	w0, w1, w0
	str	w0, [sp, 28]
.L60:
	adrp	x0, i
	add	x0, x0, :lo12:i
	ldr	w1, [x0]
	adrp	x0, get2
	add	x0, x0, :lo12:get2
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 47
	bne	.L61
	ldr	w1, [sp, 40]
	ldr	w0, [sp, 36]
	sdiv	w0, w1, w0
	str	w0, [sp, 28]
.L61:
	adrp	x0, i
	add	x0, x0, :lo12:i
	ldr	w1, [x0]
	adrp	x0, get2
	add	x0, x0, :lo12:get2
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 37
	bne	.L62
	ldr	w0, [sp, 40]
	ldr	w1, [sp, 36]
	sdiv	w2, w0, w1
	ldr	w1, [sp, 36]
	mul	w1, w2, w1
	sub	w0, w0, w1
	str	w0, [sp, 28]
.L62:
	adrp	x0, i
	add	x0, x0, :lo12:i
	ldr	w1, [x0]
	adrp	x0, get2
	add	x0, x0, :lo12:get2
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 94
	bne	.L63
	ldr	w1, [sp, 36]
	ldr	w0, [sp, 40]
	bl	_Z5powerii
	str	w0, [sp, 28]
.L63:
	ldr	w0, [sp, 28]
	bl	_Z7intpushi
	b	.L64
.L57:
	adrp	x0, i
	add	x0, x0, :lo12:i
	ldr	w1, [x0]
	adrp	x0, get2
	add	x0, x0, :lo12:get2
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 32
	beq	.L64
	adrp	x0, i
	add	x0, x0, :lo12:i
	ldr	w1, [x0]
	adrp	x0, get2
	add	x0, x0, :lo12:get2
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	sub	w0, w0, #48
	bl	_Z7intpushi
	adrp	x0, ii
	add	x0, x0, :lo12:ii
	mov	w1, 1
	str	w1, [x0]
	b	.L65
.L66:
	adrp	x0, i
	add	x0, x0, :lo12:i
	ldr	w1, [x0]
	adrp	x0, ii
	add	x0, x0, :lo12:ii
	ldr	w0, [x0]
	add	w1, w1, w0
	adrp	x0, get2
	add	x0, x0, :lo12:get2
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	sub	w0, w0, #48
	bl	_Z6intaddi
	adrp	x0, ii
	add	x0, x0, :lo12:ii
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, ii
	add	x0, x0, :lo12:ii
	str	w1, [x0]
.L65:
	adrp	x0, i
	add	x0, x0, :lo12:i
	ldr	w1, [x0]
	adrp	x0, ii
	add	x0, x0, :lo12:ii
	ldr	w0, [x0]
	add	w1, w1, w0
	adrp	x0, get2
	add	x0, x0, :lo12:get2
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 32
	bne	.L66
	adrp	x0, i
	add	x0, x0, :lo12:i
	ldr	w1, [x0]
	adrp	x0, ii
	add	x0, x0, :lo12:ii
	ldr	w0, [x0]
	add	w0, w1, w0
	sub	w1, w0, #1
	adrp	x0, i
	add	x0, x0, :lo12:i
	str	w1, [x0]
.L64:
	adrp	x0, i
	add	x0, x0, :lo12:i
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, i
	add	x0, x0, :lo12:i
	str	w1, [x0]
.L55:
	adrp	x0, i
	add	x0, x0, :lo12:i
	ldr	w1, [x0]
	adrp	x0, get2
	add	x0, x0, :lo12:get2
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 64
	bne	.L67
	adrp	x0, ints
	add	x0, x0, :lo12:ints
	ldr	w0, [x0, 4]
	bl	putint
	mov	w0, 0
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE9:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
