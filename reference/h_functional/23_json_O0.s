	.arch armv8-a
	.file	"23_json.cpp"
	.text
	.global	pos
	.bss
	.align	2
	.type	pos, %object
	.size	pos, 4
pos:
	.zero	4
	.text
	.align	2
	.global	_Z9is_numberi
	.type	_Z9is_numberi, %function
_Z9is_numberi:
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
	bgt	.L3
	mov	w0, 1
	b	.L4
.L3:
	mov	w0, 0
	b	.L4
.L2:
	mov	w0, 0
.L4:
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z9is_numberi, .-_Z9is_numberi
	.align	2
	.global	_Z10skip_spacePii
	.type	_Z10skip_spacePii, %function
_Z10skip_spacePii:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, 8]
	str	w1, [sp, 4]
.L13:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	ldr	w1, [sp, 4]
	cmp	w1, w0
	ble	.L14
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w0, [x0]
	cmp	w0, 32
	bne	.L8
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	str	w1, [x0]
	b	.L13
.L8:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w0, [x0]
	cmp	w0, 9
	bne	.L10
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	str	w1, [x0]
	b	.L13
.L10:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w0, [x0]
	cmp	w0, 10
	bne	.L11
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	str	w1, [x0]
	b	.L13
.L11:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w0, [x0]
	cmp	w0, 13
	bne	.L15
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	str	w1, [x0]
	b	.L13
.L14:
	nop
	b	.L16
.L15:
	nop
.L16:
	nop
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z10skip_spacePii, .-_Z10skip_spacePii
	.align	2
	.global	_Z11detect_itemiPii
	.type	_Z11detect_itemiPii, %function
_Z11detect_itemiPii:
.LFB2:
	.cfi_startproc
	sub	sp, sp, #64
	.cfi_def_cfa_offset 64
	stp	x29, x30, [sp, 48]
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	add	x29, sp, 48
	str	w0, [sp, 12]
	str	x1, [sp]
	str	w2, [sp, 8]
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 40]
	mov	x1, 0
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	ldr	w1, [sp, 8]
	cmp	w1, w0
	bgt	.L18
	mov	w0, 0
	b	.L19
.L18:
	ldr	w1, [sp, 8]
	ldr	x0, [sp]
	bl	_Z10skip_spacePii
	ldr	w0, [sp, 12]
	cmp	w0, 0
	bne	.L20
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w0, [x0]
	cmp	w0, 123
	bne	.L21
	ldr	w2, [sp, 8]
	ldr	x1, [sp]
	mov	w0, 4
	bl	_Z11detect_itemiPii
	b	.L19
.L21:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w0, [x0]
	cmp	w0, 91
	bne	.L22
	ldr	w2, [sp, 8]
	ldr	x1, [sp]
	mov	w0, 3
	bl	_Z11detect_itemiPii
	b	.L19
.L22:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w0, [x0]
	cmp	w0, 34
	bne	.L23
	ldr	w2, [sp, 8]
	ldr	x1, [sp]
	mov	w0, 2
	bl	_Z11detect_itemiPii
	b	.L19
.L23:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w0, [x0]
	bl	_Z9is_numberi
	cmp	w0, 1
	cset	w0, eq
	and	w0, w0, 255
	cmp	w0, 0
	beq	.L24
	ldr	w2, [sp, 8]
	ldr	x1, [sp]
	mov	w0, 1
	bl	_Z11detect_itemiPii
	b	.L19
.L24:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w0, [x0]
	cmp	w0, 43
	bne	.L25
	ldr	w2, [sp, 8]
	ldr	x1, [sp]
	mov	w0, 1
	bl	_Z11detect_itemiPii
	b	.L19
.L25:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w0, [x0]
	cmp	w0, 45
	bne	.L26
	ldr	w2, [sp, 8]
	ldr	x1, [sp]
	mov	w0, 1
	bl	_Z11detect_itemiPii
	b	.L19
.L26:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w0, [x0]
	cmp	w0, 116
	bne	.L27
	ldr	w2, [sp, 8]
	ldr	x1, [sp]
	mov	w0, 5
	bl	_Z11detect_itemiPii
	b	.L19
.L27:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w0, [x0]
	cmp	w0, 102
	bne	.L28
	ldr	w2, [sp, 8]
	ldr	x1, [sp]
	mov	w0, 6
	bl	_Z11detect_itemiPii
	b	.L19
.L28:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w0, [x0]
	cmp	w0, 110
	bne	.L29
	ldr	w2, [sp, 8]
	ldr	x1, [sp]
	mov	w0, 7
	bl	_Z11detect_itemiPii
	b	.L19
.L29:
	mov	w0, 0
	b	.L19
.L20:
	ldr	w0, [sp, 12]
	cmp	w0, 1
	bne	.L30
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w0, [x0]
	cmp	w0, 43
	bne	.L31
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	str	w1, [x0]
	b	.L32
.L31:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w0, [x0]
	cmp	w0, 45
	bne	.L32
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	str	w1, [x0]
.L32:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	ldr	w1, [sp, 8]
	cmp	w1, w0
	bgt	.L33
	mov	w0, 0
	b	.L19
.L33:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w0, [x0]
	bl	_Z9is_numberi
	cmp	w0, 0
	cset	w0, eq
	and	w0, w0, 255
	cmp	w0, 0
	beq	.L35
	mov	w0, 0
	b	.L19
.L38:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w0, [x0]
	bl	_Z9is_numberi
	cmp	w0, 1
	cset	w0, ne
	and	w0, w0, 255
	cmp	w0, 0
	bne	.L104
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	str	w1, [x0]
.L35:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	ldr	w1, [sp, 8]
	cmp	w1, w0
	bgt	.L38
	b	.L37
.L104:
	nop
.L37:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	ldr	w1, [sp, 8]
	cmp	w1, w0
	ble	.L39
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w0, [x0]
	cmp	w0, 46
	bne	.L39
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	str	w1, [x0]
	b	.L40
.L43:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w0, [x0]
	bl	_Z9is_numberi
	cmp	w0, 1
	cset	w0, ne
	and	w0, w0, 255
	cmp	w0, 0
	bne	.L105
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	str	w1, [x0]
.L40:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	ldr	w1, [sp, 8]
	cmp	w1, w0
	bgt	.L43
	b	.L39
.L105:
	nop
.L39:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	ldr	w1, [sp, 8]
	cmp	w1, w0
	ble	.L44
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w0, [x0]
	cmp	w0, 101
	bne	.L44
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	str	w1, [x0]
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	ldr	w1, [sp, 8]
	cmp	w1, w0
	ble	.L45
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w0, [x0]
	cmp	w0, 43
	bne	.L45
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	str	w1, [x0]
.L45:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	ldr	w1, [sp, 8]
	cmp	w1, w0
	ble	.L47
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w0, [x0]
	cmp	w0, 45
	bne	.L47
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	str	w1, [x0]
	b	.L47
.L50:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w0, [x0]
	bl	_Z9is_numberi
	cmp	w0, 1
	cset	w0, ne
	and	w0, w0, 255
	cmp	w0, 0
	bne	.L106
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	str	w1, [x0]
.L47:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	ldr	w1, [sp, 8]
	cmp	w1, w0
	bgt	.L50
	b	.L44
.L30:
	ldr	w0, [sp, 12]
	cmp	w0, 2
	bne	.L51
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	str	w1, [x0]
	b	.L52
.L56:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w0, [x0]
	cmp	w0, 34
	beq	.L107
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w0, [x0]
	cmp	w0, 92
	bne	.L55
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w1, w0, 2
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	str	w1, [x0]
	b	.L52
.L55:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	str	w1, [x0]
.L52:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	ldr	w1, [sp, 8]
	cmp	w1, w0
	bgt	.L56
	b	.L54
.L107:
	nop
.L54:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	ldr	w1, [sp, 8]
	cmp	w1, w0
	bgt	.L57
	mov	w0, 0
	b	.L19
.L57:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w0, [x0]
	cmp	w0, 34
	beq	.L58
	mov	w0, 0
	b	.L19
.L58:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	str	w1, [x0]
	b	.L44
.L51:
	ldr	w0, [sp, 12]
	cmp	w0, 3
	bne	.L59
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	str	w1, [x0]
	ldr	w1, [sp, 8]
	ldr	x0, [sp]
	bl	_Z10skip_spacePii
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	ldr	w1, [sp, 8]
	cmp	w1, w0
	ble	.L60
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w0, [x0]
	cmp	w0, 93
	bne	.L60
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	str	w1, [x0]
	mov	w0, 1
	b	.L19
.L60:
	ldr	w2, [sp, 8]
	ldr	x1, [sp]
	mov	w0, 0
	bl	_Z11detect_itemiPii
	cmp	w0, 0
	cset	w0, eq
	and	w0, w0, 255
	cmp	w0, 0
	beq	.L61
	mov	w0, 0
	b	.L19
.L61:
	ldr	w1, [sp, 8]
	ldr	x0, [sp]
	bl	_Z10skip_spacePii
	b	.L62
.L64:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	str	w1, [x0]
	ldr	w1, [sp, 8]
	ldr	x0, [sp]
	bl	_Z10skip_spacePii
	ldr	w2, [sp, 8]
	ldr	x1, [sp]
	mov	w0, 0
	bl	_Z11detect_itemiPii
	cmp	w0, 0
	cset	w0, eq
	and	w0, w0, 255
	cmp	w0, 0
	beq	.L63
	mov	w0, 0
	b	.L19
.L63:
	ldr	w1, [sp, 8]
	ldr	x0, [sp]
	bl	_Z10skip_spacePii
.L62:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w0, [x0]
	cmp	w0, 44
	beq	.L64
	ldr	w1, [sp, 8]
	ldr	x0, [sp]
	bl	_Z10skip_spacePii
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	ldr	w1, [sp, 8]
	cmp	w1, w0
	bgt	.L65
	mov	w0, 0
	b	.L19
.L65:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w0, [x0]
	cmp	w0, 93
	beq	.L66
	mov	w0, 0
	b	.L19
.L66:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	str	w1, [x0]
	b	.L44
.L59:
	ldr	w0, [sp, 12]
	cmp	w0, 4
	bne	.L67
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	str	w1, [x0]
	ldr	w1, [sp, 8]
	ldr	x0, [sp]
	bl	_Z10skip_spacePii
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	ldr	w1, [sp, 8]
	cmp	w1, w0
	ble	.L68
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w0, [x0]
	cmp	w0, 125
	bne	.L68
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	str	w1, [x0]
	mov	w0, 1
	b	.L19
.L68:
	ldr	w2, [sp, 8]
	ldr	x1, [sp]
	mov	w0, 2
	bl	_Z11detect_itemiPii
	cmp	w0, 0
	cset	w0, eq
	and	w0, w0, 255
	cmp	w0, 0
	beq	.L69
	mov	w0, 0
	b	.L19
.L69:
	ldr	w1, [sp, 8]
	ldr	x0, [sp]
	bl	_Z10skip_spacePii
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	ldr	w1, [sp, 8]
	cmp	w1, w0
	bgt	.L70
	mov	w0, 0
	b	.L19
.L70:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w0, [x0]
	cmp	w0, 58
	beq	.L71
	mov	w0, 0
	b	.L19
.L71:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	str	w1, [x0]
	ldr	w1, [sp, 8]
	ldr	x0, [sp]
	bl	_Z10skip_spacePii
	ldr	w2, [sp, 8]
	ldr	x1, [sp]
	mov	w0, 0
	bl	_Z11detect_itemiPii
	cmp	w0, 0
	cset	w0, eq
	and	w0, w0, 255
	cmp	w0, 0
	beq	.L72
	mov	w0, 0
	b	.L19
.L72:
	ldr	w1, [sp, 8]
	ldr	x0, [sp]
	bl	_Z10skip_spacePii
	b	.L73
.L78:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	str	w1, [x0]
	ldr	w1, [sp, 8]
	ldr	x0, [sp]
	bl	_Z10skip_spacePii
	ldr	w2, [sp, 8]
	ldr	x1, [sp]
	mov	w0, 2
	bl	_Z11detect_itemiPii
	cmp	w0, 0
	cset	w0, eq
	and	w0, w0, 255
	cmp	w0, 0
	beq	.L74
	mov	w0, 0
	b	.L19
.L74:
	ldr	w1, [sp, 8]
	ldr	x0, [sp]
	bl	_Z10skip_spacePii
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	ldr	w1, [sp, 8]
	cmp	w1, w0
	bgt	.L75
	mov	w0, 0
	b	.L19
.L75:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w0, [x0]
	cmp	w0, 58
	beq	.L76
	mov	w0, 0
	b	.L19
.L76:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	str	w1, [x0]
	ldr	w1, [sp, 8]
	ldr	x0, [sp]
	bl	_Z10skip_spacePii
	ldr	w2, [sp, 8]
	ldr	x1, [sp]
	mov	w0, 0
	bl	_Z11detect_itemiPii
	cmp	w0, 0
	cset	w0, eq
	and	w0, w0, 255
	cmp	w0, 0
	beq	.L77
	mov	w0, 0
	b	.L19
.L77:
	ldr	w1, [sp, 8]
	ldr	x0, [sp]
	bl	_Z10skip_spacePii
.L73:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w0, [x0]
	cmp	w0, 44
	beq	.L78
	ldr	w1, [sp, 8]
	ldr	x0, [sp]
	bl	_Z10skip_spacePii
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	ldr	w1, [sp, 8]
	cmp	w1, w0
	bgt	.L79
	mov	w0, 0
	b	.L19
.L79:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w0, [x0]
	cmp	w0, 125
	beq	.L80
	mov	w0, 0
	b	.L19
.L80:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	str	w1, [x0]
	b	.L44
.L67:
	ldr	w0, [sp, 12]
	cmp	w0, 5
	bne	.L81
	mov	w0, 116
	str	w0, [sp, 16]
	mov	w0, 114
	str	w0, [sp, 20]
	mov	w0, 117
	str	w0, [sp, 24]
	mov	w0, 101
	str	w0, [sp, 28]
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w0, w0, 3
	ldr	w1, [sp, 8]
	cmp	w1, w0
	bgt	.L82
	mov	w0, 0
	b	.L19
.L82:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w1, [x0]
	ldr	w0, [sp, 16]
	cmp	w1, w0
	beq	.L84
	mov	w0, 0
	b	.L19
.L84:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 1
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w1, [x0]
	ldr	w0, [sp, 20]
	cmp	w1, w0
	beq	.L85
	mov	w0, 0
	b	.L19
.L85:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 2
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w1, [x0]
	ldr	w0, [sp, 24]
	cmp	w1, w0
	beq	.L86
	mov	w0, 0
	b	.L19
.L86:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 3
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w1, [x0]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	beq	.L87
	mov	w0, 0
	b	.L19
.L87:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w1, w0, 4
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	str	w1, [x0]
	b	.L44
.L81:
	ldr	w0, [sp, 12]
	cmp	w0, 6
	bne	.L88
	adrp	x0, .LC0
	add	x0, x0, :lo12:.LC0
	add	x2, sp, 16
	mov	x3, x0
	ldp	x0, x1, [x3]
	stp	x0, x1, [x2]
	ldr	w0, [x3, 16]
	str	w0, [x2, 16]
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w0, w0, 4
	ldr	w1, [sp, 8]
	cmp	w1, w0
	bgt	.L89
	mov	w0, 0
	b	.L19
.L89:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w1, [x0]
	ldr	w0, [sp, 16]
	cmp	w1, w0
	beq	.L91
	mov	w0, 0
	b	.L19
.L91:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 1
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w1, [x0]
	ldr	w0, [sp, 20]
	cmp	w1, w0
	beq	.L92
	mov	w0, 0
	b	.L19
.L92:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 2
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w1, [x0]
	ldr	w0, [sp, 24]
	cmp	w1, w0
	beq	.L93
	mov	w0, 0
	b	.L19
.L93:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 3
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w1, [x0]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	beq	.L94
	mov	w0, 0
	b	.L19
.L94:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 4
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w1, [x0]
	ldr	w0, [sp, 32]
	cmp	w1, w0
	beq	.L95
	mov	w0, 0
	b	.L19
.L95:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w1, w0, 5
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	str	w1, [x0]
	b	.L44
.L88:
	ldr	w0, [sp, 12]
	cmp	w0, 7
	bne	.L96
	mov	w0, 110
	str	w0, [sp, 16]
	mov	w0, 117
	str	w0, [sp, 20]
	mov	w0, 108
	str	w0, [sp, 24]
	mov	w0, 108
	str	w0, [sp, 28]
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w0, w0, 3
	ldr	w1, [sp, 8]
	cmp	w1, w0
	bgt	.L97
	mov	w0, 0
	b	.L19
.L97:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w1, [x0]
	ldr	w0, [sp, 16]
	cmp	w1, w0
	beq	.L99
	mov	w0, 0
	b	.L19
.L99:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 1
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w1, [x0]
	ldr	w0, [sp, 20]
	cmp	w1, w0
	beq	.L100
	mov	w0, 0
	b	.L19
.L100:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 2
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w1, [x0]
	ldr	w0, [sp, 24]
	cmp	w1, w0
	beq	.L101
	mov	w0, 0
	b	.L19
.L101:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 3
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w1, [x0]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	beq	.L102
	mov	w0, 0
	b	.L19
.L102:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w1, w0, 4
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	str	w1, [x0]
	b	.L44
.L96:
	mov	w0, 0
	b	.L19
.L106:
	nop
.L44:
	mov	w0, 1
.L19:
	mov	w1, w0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 40]
	ldr	x2, [x0]
	subs	x3, x3, x2
	mov	x2, 0
	beq	.L103
	bl	__stack_chk_fail
.L103:
	mov	w0, w1
	ldp	x29, x30, [sp, 48]
	add	sp, sp, 64
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z11detect_itemiPii, .-_Z11detect_itemiPii
	.section	.rodata
	.align	3
.LC0:
	.word	102
	.word	97
	.word	108
	.word	115
	.word	101
	.text
	.global	buffer
	.bss
	.align	3
	.type	buffer, %object
	.size	buffer, 200000000
buffer:
	.zero	200000000
	.text
	.align	2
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
	str	w0, [sp, 20]
	str	wzr, [sp, 24]
	b	.L109
.L110:
	adrp	x0, buffer
	add	x0, x0, :lo12:buffer
	ldrsw	x1, [sp, 24]
	ldr	w2, [sp, 20]
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
	bl	getch
	str	w0, [sp, 20]
.L109:
	ldr	w0, [sp, 20]
	cmp	w0, 35
	bne	.L110
	ldr	w1, [sp, 24]
	adrp	x0, buffer
	add	x0, x0, :lo12:buffer
	bl	_Z10skip_spacePii
	ldr	w2, [sp, 24]
	adrp	x0, buffer
	add	x1, x0, :lo12:buffer
	mov	w0, 0
	bl	_Z11detect_itemiPii
	str	w0, [sp, 28]
	ldr	w1, [sp, 24]
	adrp	x0, buffer
	add	x0, x0, :lo12:buffer
	bl	_Z10skip_spacePii
	ldr	w0, [sp, 28]
	cmp	w0, 0
	beq	.L111
	mov	w0, 111
	bl	putch
	mov	w0, 107
	bl	putch
	mov	w0, 10
	bl	putch
	mov	w0, 0
	b	.L112
.L111:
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
.L112:
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
