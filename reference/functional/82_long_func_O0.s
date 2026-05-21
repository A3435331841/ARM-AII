	.arch armv8-a
	.file	"82_long_func.cpp"
	.text
	.section	.rodata
	.align	3
	.type	_ZL11SHIFT_TABLE, %object
	.size	_ZL11SHIFT_TABLE, 64
_ZL11SHIFT_TABLE:
	.word	1
	.word	2
	.word	4
	.word	8
	.word	16
	.word	32
	.word	64
	.word	128
	.word	256
	.word	512
	.word	1024
	.word	2048
	.word	4096
	.word	8192
	.word	16384
	.word	32768
	.text
	.align	2
	.global	_Z9long_funcv
	.type	_Z9long_funcv, %function
_Z9long_funcv:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -384]!
	.cfi_def_cfa_offset 384
	.cfi_offset 29, -384
	.cfi_offset 30, -376
	mov	x29, sp
	mov	w0, 2
	str	w0, [sp, 48]
	str	wzr, [sp, 52]
	mov	w0, 1
	str	w0, [sp, 56]
	b	.L2
.L82:
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 52]
	str	w0, [sp, 36]
	mov	w0, 1
	str	w0, [sp, 40]
	b	.L3
.L5:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L4
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L4
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L4:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L3:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L5
	ldr	w0, [sp, 28]
	cmp	w0, 0
	beq	.L6
	ldr	w0, [sp, 56]
	str	w0, [sp, 60]
	ldr	w0, [sp, 48]
	str	w0, [sp, 64]
	str	wzr, [sp, 68]
	b	.L7
.L41:
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 64]
	str	w0, [sp, 36]
	mov	w0, 1
	str	w0, [sp, 40]
	b	.L8
.L10:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L9
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L9
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L9:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L8:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L10
	ldr	w0, [sp, 28]
	cmp	w0, 0
	beq	.L11
	ldr	w0, [sp, 68]
	str	w0, [sp, 72]
	ldr	w0, [sp, 60]
	str	w0, [sp, 76]
	b	.L12
.L23:
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 72]
	str	w0, [sp, 36]
	ldr	w0, [sp, 76]
	str	w0, [sp, 40]
	b	.L13
.L16:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L14
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	bne	.L15
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
	b	.L15
.L14:
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L15
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L15:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L13:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L16
	ldr	w0, [sp, 28]
	str	w0, [sp, 368]
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 72]
	str	w0, [sp, 36]
	ldr	w0, [sp, 76]
	str	w0, [sp, 40]
	b	.L17
.L19:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L18
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L18
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L18:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L17:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L19
	ldr	w0, [sp, 28]
	str	w0, [sp, 76]
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	mov	w0, 2
	ldr	w1, [sp, 76]
	mul	w0, w1, w0
	str	w0, [sp, 36]
	mov	w0, 65535
	str	w0, [sp, 40]
	b	.L20
.L22:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L21
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L21
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L21:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L20:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L22
	ldr	w0, [sp, 28]
	str	w0, [sp, 76]
	ldr	w0, [sp, 368]
	str	w0, [sp, 72]
.L12:
	ldr	w0, [sp, 76]
	cmp	w0, 0
	bne	.L23
	ldr	w0, [sp, 72]
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	str	w0, [sp, 68]
.L11:
	ldr	w0, [sp, 60]
	str	w0, [sp, 80]
	ldr	w0, [sp, 60]
	str	w0, [sp, 84]
	b	.L24
.L35:
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 80]
	str	w0, [sp, 36]
	ldr	w0, [sp, 84]
	str	w0, [sp, 40]
	b	.L25
.L28:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L26
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	bne	.L27
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
	b	.L27
.L26:
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L27
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L27:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L25:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L28
	ldr	w0, [sp, 28]
	str	w0, [sp, 372]
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 80]
	str	w0, [sp, 36]
	ldr	w0, [sp, 84]
	str	w0, [sp, 40]
	b	.L29
.L31:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L30
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L30
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L30:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L29:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L31
	ldr	w0, [sp, 28]
	str	w0, [sp, 84]
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	mov	w0, 2
	ldr	w1, [sp, 84]
	mul	w0, w1, w0
	str	w0, [sp, 36]
	mov	w0, 65535
	str	w0, [sp, 40]
	b	.L32
.L34:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L33
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L33
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L33:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L32:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L34
	ldr	w0, [sp, 28]
	str	w0, [sp, 84]
	ldr	w0, [sp, 372]
	str	w0, [sp, 80]
.L24:
	ldr	w0, [sp, 84]
	cmp	w0, 0
	bne	.L35
	ldr	w0, [sp, 80]
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	str	w0, [sp, 60]
	ldr	w0, [sp, 64]
	str	w0, [sp, 36]
	mov	w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 40]
	cmp	w0, 14
	ble	.L36
	ldr	w0, [sp, 36]
	cmp	w0, 0
	bge	.L37
	mov	w0, 65535
	str	w0, [sp, 28]
	b	.L38
.L37:
	str	wzr, [sp, 28]
	b	.L38
.L36:
	ldr	w0, [sp, 40]
	cmp	w0, 0
	ble	.L39
	ldr	w1, [sp, 36]
	mov	w0, 32767
	cmp	w1, w0
	ble	.L40
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 40]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 36]
	sdiv	w0, w1, w0
	str	w0, [sp, 36]
	ldr	w0, [sp, 36]
	add	w1, w0, 65536
	mov	w2, 16
	ldr	w0, [sp, 40]
	sub	w2, w2, w0
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	sxtw	x2, w2
	ldr	w0, [x0, x2, lsl 2]
	sub	w0, w1, w0
	str	w0, [sp, 28]
	b	.L38
.L40:
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 40]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 36]
	sdiv	w0, w1, w0
	str	w0, [sp, 28]
	b	.L38
.L39:
	ldr	w0, [sp, 36]
	str	w0, [sp, 28]
.L38:
	ldr	w0, [sp, 28]
	str	w0, [sp, 64]
.L7:
	ldr	w0, [sp, 64]
	cmp	w0, 0
	bne	.L41
	ldr	w0, [sp, 68]
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	str	w0, [sp, 56]
.L6:
	ldr	w0, [sp, 48]
	str	w0, [sp, 88]
	ldr	w0, [sp, 48]
	str	w0, [sp, 92]
	str	wzr, [sp, 96]
	b	.L42
.L76:
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 92]
	str	w0, [sp, 36]
	mov	w0, 1
	str	w0, [sp, 40]
	b	.L43
.L45:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L44
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L44
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L44:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L43:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L45
	ldr	w0, [sp, 28]
	cmp	w0, 0
	beq	.L46
	ldr	w0, [sp, 96]
	str	w0, [sp, 100]
	ldr	w0, [sp, 88]
	str	w0, [sp, 104]
	b	.L47
.L58:
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 100]
	str	w0, [sp, 36]
	ldr	w0, [sp, 104]
	str	w0, [sp, 40]
	b	.L48
.L51:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L49
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	bne	.L50
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
	b	.L50
.L49:
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L50
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L50:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L48:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L51
	ldr	w0, [sp, 28]
	str	w0, [sp, 376]
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 100]
	str	w0, [sp, 36]
	ldr	w0, [sp, 104]
	str	w0, [sp, 40]
	b	.L52
.L54:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L53
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L53
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L53:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L52:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L54
	ldr	w0, [sp, 28]
	str	w0, [sp, 104]
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	mov	w0, 2
	ldr	w1, [sp, 104]
	mul	w0, w1, w0
	str	w0, [sp, 36]
	mov	w0, 65535
	str	w0, [sp, 40]
	b	.L55
.L57:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L56
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L56
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L56:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L55:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L57
	ldr	w0, [sp, 28]
	str	w0, [sp, 104]
	ldr	w0, [sp, 376]
	str	w0, [sp, 100]
.L47:
	ldr	w0, [sp, 104]
	cmp	w0, 0
	bne	.L58
	ldr	w0, [sp, 100]
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	str	w0, [sp, 96]
.L46:
	ldr	w0, [sp, 88]
	str	w0, [sp, 108]
	ldr	w0, [sp, 88]
	str	w0, [sp, 112]
	b	.L59
.L70:
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 108]
	str	w0, [sp, 36]
	ldr	w0, [sp, 112]
	str	w0, [sp, 40]
	b	.L60
.L63:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L61
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	bne	.L62
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
	b	.L62
.L61:
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L62
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L62:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L60:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L63
	ldr	w0, [sp, 28]
	str	w0, [sp, 380]
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 108]
	str	w0, [sp, 36]
	ldr	w0, [sp, 112]
	str	w0, [sp, 40]
	b	.L64
.L66:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L65
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L65
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L65:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L64:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L66
	ldr	w0, [sp, 28]
	str	w0, [sp, 112]
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	mov	w0, 2
	ldr	w1, [sp, 112]
	mul	w0, w1, w0
	str	w0, [sp, 36]
	mov	w0, 65535
	str	w0, [sp, 40]
	b	.L67
.L69:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L68
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L68
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L68:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L67:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L69
	ldr	w0, [sp, 28]
	str	w0, [sp, 112]
	ldr	w0, [sp, 380]
	str	w0, [sp, 108]
.L59:
	ldr	w0, [sp, 112]
	cmp	w0, 0
	bne	.L70
	ldr	w0, [sp, 108]
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	str	w0, [sp, 88]
	ldr	w0, [sp, 92]
	str	w0, [sp, 36]
	mov	w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 40]
	cmp	w0, 14
	ble	.L71
	ldr	w0, [sp, 36]
	cmp	w0, 0
	bge	.L72
	mov	w0, 65535
	str	w0, [sp, 28]
	b	.L73
.L72:
	str	wzr, [sp, 28]
	b	.L73
.L71:
	ldr	w0, [sp, 40]
	cmp	w0, 0
	ble	.L74
	ldr	w1, [sp, 36]
	mov	w0, 32767
	cmp	w1, w0
	ble	.L75
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 40]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 36]
	sdiv	w0, w1, w0
	str	w0, [sp, 36]
	ldr	w0, [sp, 36]
	add	w1, w0, 65536
	mov	w2, 16
	ldr	w0, [sp, 40]
	sub	w2, w2, w0
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	sxtw	x2, w2
	ldr	w0, [x0, x2, lsl 2]
	sub	w0, w1, w0
	str	w0, [sp, 28]
	b	.L73
.L75:
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 40]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 36]
	sdiv	w0, w1, w0
	str	w0, [sp, 28]
	b	.L73
.L74:
	ldr	w0, [sp, 36]
	str	w0, [sp, 28]
.L73:
	ldr	w0, [sp, 28]
	str	w0, [sp, 92]
.L42:
	ldr	w0, [sp, 92]
	cmp	w0, 0
	bne	.L76
	ldr	w0, [sp, 96]
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	str	w0, [sp, 48]
	ldr	w0, [sp, 52]
	str	w0, [sp, 36]
	mov	w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 40]
	cmp	w0, 14
	ble	.L77
	ldr	w0, [sp, 36]
	cmp	w0, 0
	bge	.L78
	mov	w0, 65535
	str	w0, [sp, 28]
	b	.L79
.L78:
	str	wzr, [sp, 28]
	b	.L79
.L77:
	ldr	w0, [sp, 40]
	cmp	w0, 0
	ble	.L80
	ldr	w1, [sp, 36]
	mov	w0, 32767
	cmp	w1, w0
	ble	.L81
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 40]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 36]
	sdiv	w0, w1, w0
	str	w0, [sp, 36]
	ldr	w0, [sp, 36]
	add	w1, w0, 65536
	mov	w2, 16
	ldr	w0, [sp, 40]
	sub	w2, w2, w0
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	sxtw	x2, w2
	ldr	w0, [x0, x2, lsl 2]
	sub	w0, w1, w0
	str	w0, [sp, 28]
	b	.L79
.L81:
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 40]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 36]
	sdiv	w0, w1, w0
	str	w0, [sp, 28]
	b	.L79
.L80:
	ldr	w0, [sp, 36]
	str	w0, [sp, 28]
.L79:
	ldr	w0, [sp, 28]
	str	w0, [sp, 52]
.L2:
	ldr	w0, [sp, 52]
	cmp	w0, 0
	bgt	.L82
	ldr	w0, [sp, 56]
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	bl	putint
	mov	w0, 10
	bl	putch
	mov	w0, 2
	str	w0, [sp, 116]
	mov	w0, 1
	str	w0, [sp, 120]
	mov	w0, 1
	str	w0, [sp, 124]
	b	.L83
.L163:
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 120]
	str	w0, [sp, 36]
	mov	w0, 1
	str	w0, [sp, 40]
	b	.L84
.L86:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L85
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L85
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L85:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L84:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L86
	ldr	w0, [sp, 28]
	cmp	w0, 0
	beq	.L87
	ldr	w0, [sp, 124]
	str	w0, [sp, 128]
	ldr	w0, [sp, 116]
	str	w0, [sp, 132]
	str	wzr, [sp, 136]
	b	.L88
.L122:
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 132]
	str	w0, [sp, 36]
	mov	w0, 1
	str	w0, [sp, 40]
	b	.L89
.L91:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L90
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L90
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L90:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L89:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L91
	ldr	w0, [sp, 28]
	cmp	w0, 0
	beq	.L92
	ldr	w0, [sp, 136]
	str	w0, [sp, 140]
	ldr	w0, [sp, 128]
	str	w0, [sp, 144]
	b	.L93
.L104:
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 140]
	str	w0, [sp, 36]
	ldr	w0, [sp, 144]
	str	w0, [sp, 40]
	b	.L94
.L97:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L95
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	bne	.L96
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
	b	.L96
.L95:
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L96
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L96:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L94:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L97
	ldr	w0, [sp, 28]
	str	w0, [sp, 352]
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 140]
	str	w0, [sp, 36]
	ldr	w0, [sp, 144]
	str	w0, [sp, 40]
	b	.L98
.L100:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L99
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L99
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L99:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L98:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L100
	ldr	w0, [sp, 28]
	str	w0, [sp, 144]
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	mov	w0, 2
	ldr	w1, [sp, 144]
	mul	w0, w1, w0
	str	w0, [sp, 36]
	mov	w0, 65535
	str	w0, [sp, 40]
	b	.L101
.L103:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L102
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L102
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L102:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L101:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L103
	ldr	w0, [sp, 28]
	str	w0, [sp, 144]
	ldr	w0, [sp, 352]
	str	w0, [sp, 140]
.L93:
	ldr	w0, [sp, 144]
	cmp	w0, 0
	bne	.L104
	ldr	w0, [sp, 140]
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	str	w0, [sp, 136]
.L92:
	ldr	w0, [sp, 128]
	str	w0, [sp, 148]
	ldr	w0, [sp, 128]
	str	w0, [sp, 152]
	b	.L105
.L116:
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 148]
	str	w0, [sp, 36]
	ldr	w0, [sp, 152]
	str	w0, [sp, 40]
	b	.L106
.L109:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L107
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	bne	.L108
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
	b	.L108
.L107:
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L108
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L108:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L106:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L109
	ldr	w0, [sp, 28]
	str	w0, [sp, 356]
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 148]
	str	w0, [sp, 36]
	ldr	w0, [sp, 152]
	str	w0, [sp, 40]
	b	.L110
.L112:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L111
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L111
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L111:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L110:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L112
	ldr	w0, [sp, 28]
	str	w0, [sp, 152]
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	mov	w0, 2
	ldr	w1, [sp, 152]
	mul	w0, w1, w0
	str	w0, [sp, 36]
	mov	w0, 65535
	str	w0, [sp, 40]
	b	.L113
.L115:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L114
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L114
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L114:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L113:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L115
	ldr	w0, [sp, 28]
	str	w0, [sp, 152]
	ldr	w0, [sp, 356]
	str	w0, [sp, 148]
.L105:
	ldr	w0, [sp, 152]
	cmp	w0, 0
	bne	.L116
	ldr	w0, [sp, 148]
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	str	w0, [sp, 128]
	ldr	w0, [sp, 132]
	str	w0, [sp, 36]
	mov	w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 40]
	cmp	w0, 14
	ble	.L117
	ldr	w0, [sp, 36]
	cmp	w0, 0
	bge	.L118
	mov	w0, 65535
	str	w0, [sp, 28]
	b	.L119
.L118:
	str	wzr, [sp, 28]
	b	.L119
.L117:
	ldr	w0, [sp, 40]
	cmp	w0, 0
	ble	.L120
	ldr	w1, [sp, 36]
	mov	w0, 32767
	cmp	w1, w0
	ble	.L121
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 40]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 36]
	sdiv	w0, w1, w0
	str	w0, [sp, 36]
	ldr	w0, [sp, 36]
	add	w1, w0, 65536
	mov	w2, 16
	ldr	w0, [sp, 40]
	sub	w2, w2, w0
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	sxtw	x2, w2
	ldr	w0, [x0, x2, lsl 2]
	sub	w0, w1, w0
	str	w0, [sp, 28]
	b	.L119
.L121:
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 40]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 36]
	sdiv	w0, w1, w0
	str	w0, [sp, 28]
	b	.L119
.L120:
	ldr	w0, [sp, 36]
	str	w0, [sp, 28]
.L119:
	ldr	w0, [sp, 28]
	str	w0, [sp, 132]
.L88:
	ldr	w0, [sp, 132]
	cmp	w0, 0
	bne	.L122
	ldr	w0, [sp, 136]
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	str	w0, [sp, 124]
.L87:
	ldr	w0, [sp, 116]
	str	w0, [sp, 156]
	ldr	w0, [sp, 116]
	str	w0, [sp, 160]
	str	wzr, [sp, 164]
	b	.L123
.L157:
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 160]
	str	w0, [sp, 36]
	mov	w0, 1
	str	w0, [sp, 40]
	b	.L124
.L126:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L125
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L125
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L125:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L124:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L126
	ldr	w0, [sp, 28]
	cmp	w0, 0
	beq	.L127
	ldr	w0, [sp, 164]
	str	w0, [sp, 168]
	ldr	w0, [sp, 156]
	str	w0, [sp, 172]
	b	.L128
.L139:
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 168]
	str	w0, [sp, 36]
	ldr	w0, [sp, 172]
	str	w0, [sp, 40]
	b	.L129
.L132:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L130
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	bne	.L131
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
	b	.L131
.L130:
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L131
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L131:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L129:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L132
	ldr	w0, [sp, 28]
	str	w0, [sp, 360]
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 168]
	str	w0, [sp, 36]
	ldr	w0, [sp, 172]
	str	w0, [sp, 40]
	b	.L133
.L135:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L134
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L134
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L134:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L133:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L135
	ldr	w0, [sp, 28]
	str	w0, [sp, 172]
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	mov	w0, 2
	ldr	w1, [sp, 172]
	mul	w0, w1, w0
	str	w0, [sp, 36]
	mov	w0, 65535
	str	w0, [sp, 40]
	b	.L136
.L138:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L137
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L137
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L137:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L136:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L138
	ldr	w0, [sp, 28]
	str	w0, [sp, 172]
	ldr	w0, [sp, 360]
	str	w0, [sp, 168]
.L128:
	ldr	w0, [sp, 172]
	cmp	w0, 0
	bne	.L139
	ldr	w0, [sp, 168]
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	str	w0, [sp, 164]
.L127:
	ldr	w0, [sp, 156]
	str	w0, [sp, 176]
	ldr	w0, [sp, 156]
	str	w0, [sp, 180]
	b	.L140
.L151:
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 176]
	str	w0, [sp, 36]
	ldr	w0, [sp, 180]
	str	w0, [sp, 40]
	b	.L141
.L144:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L142
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	bne	.L143
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
	b	.L143
.L142:
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L143
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L143:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L141:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L144
	ldr	w0, [sp, 28]
	str	w0, [sp, 364]
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 176]
	str	w0, [sp, 36]
	ldr	w0, [sp, 180]
	str	w0, [sp, 40]
	b	.L145
.L147:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L146
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L146
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L146:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L145:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L147
	ldr	w0, [sp, 28]
	str	w0, [sp, 180]
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	mov	w0, 2
	ldr	w1, [sp, 180]
	mul	w0, w1, w0
	str	w0, [sp, 36]
	mov	w0, 65535
	str	w0, [sp, 40]
	b	.L148
.L150:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L149
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L149
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L149:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L148:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L150
	ldr	w0, [sp, 28]
	str	w0, [sp, 180]
	ldr	w0, [sp, 364]
	str	w0, [sp, 176]
.L140:
	ldr	w0, [sp, 180]
	cmp	w0, 0
	bne	.L151
	ldr	w0, [sp, 176]
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	str	w0, [sp, 156]
	ldr	w0, [sp, 160]
	str	w0, [sp, 36]
	mov	w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 40]
	cmp	w0, 14
	ble	.L152
	ldr	w0, [sp, 36]
	cmp	w0, 0
	bge	.L153
	mov	w0, 65535
	str	w0, [sp, 28]
	b	.L154
.L153:
	str	wzr, [sp, 28]
	b	.L154
.L152:
	ldr	w0, [sp, 40]
	cmp	w0, 0
	ble	.L155
	ldr	w1, [sp, 36]
	mov	w0, 32767
	cmp	w1, w0
	ble	.L156
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 40]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 36]
	sdiv	w0, w1, w0
	str	w0, [sp, 36]
	ldr	w0, [sp, 36]
	add	w1, w0, 65536
	mov	w2, 16
	ldr	w0, [sp, 40]
	sub	w2, w2, w0
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	sxtw	x2, w2
	ldr	w0, [x0, x2, lsl 2]
	sub	w0, w1, w0
	str	w0, [sp, 28]
	b	.L154
.L156:
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 40]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 36]
	sdiv	w0, w1, w0
	str	w0, [sp, 28]
	b	.L154
.L155:
	ldr	w0, [sp, 36]
	str	w0, [sp, 28]
.L154:
	ldr	w0, [sp, 28]
	str	w0, [sp, 160]
.L123:
	ldr	w0, [sp, 160]
	cmp	w0, 0
	bne	.L157
	ldr	w0, [sp, 164]
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	str	w0, [sp, 116]
	ldr	w0, [sp, 120]
	str	w0, [sp, 36]
	mov	w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 40]
	cmp	w0, 14
	ble	.L158
	ldr	w0, [sp, 36]
	cmp	w0, 0
	bge	.L159
	mov	w0, 65535
	str	w0, [sp, 28]
	b	.L160
.L159:
	str	wzr, [sp, 28]
	b	.L160
.L158:
	ldr	w0, [sp, 40]
	cmp	w0, 0
	ble	.L161
	ldr	w1, [sp, 36]
	mov	w0, 32767
	cmp	w1, w0
	ble	.L162
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 40]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 36]
	sdiv	w0, w1, w0
	str	w0, [sp, 36]
	ldr	w0, [sp, 36]
	add	w1, w0, 65536
	mov	w2, 16
	ldr	w0, [sp, 40]
	sub	w2, w2, w0
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	sxtw	x2, w2
	ldr	w0, [x0, x2, lsl 2]
	sub	w0, w1, w0
	str	w0, [sp, 28]
	b	.L160
.L162:
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 40]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 36]
	sdiv	w0, w1, w0
	str	w0, [sp, 28]
	b	.L160
.L161:
	ldr	w0, [sp, 36]
	str	w0, [sp, 28]
.L160:
	ldr	w0, [sp, 28]
	str	w0, [sp, 120]
.L83:
	ldr	w0, [sp, 120]
	cmp	w0, 0
	bgt	.L163
	ldr	w0, [sp, 124]
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	bl	putint
	mov	w0, 10
	bl	putch
	mov	w0, 2
	str	w0, [sp, 44]
	b	.L164
.L246:
	mov	w0, 2
	str	w0, [sp, 184]
	ldr	w0, [sp, 44]
	str	w0, [sp, 188]
	mov	w0, 1
	str	w0, [sp, 192]
	b	.L165
.L245:
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 188]
	str	w0, [sp, 36]
	mov	w0, 1
	str	w0, [sp, 40]
	b	.L166
.L168:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L167
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L167
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L167:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L166:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L168
	ldr	w0, [sp, 28]
	cmp	w0, 0
	beq	.L169
	ldr	w0, [sp, 192]
	str	w0, [sp, 196]
	ldr	w0, [sp, 184]
	str	w0, [sp, 200]
	str	wzr, [sp, 204]
	b	.L170
.L204:
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 200]
	str	w0, [sp, 36]
	mov	w0, 1
	str	w0, [sp, 40]
	b	.L171
.L173:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L172
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L172
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L172:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L171:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L173
	ldr	w0, [sp, 28]
	cmp	w0, 0
	beq	.L174
	ldr	w0, [sp, 204]
	str	w0, [sp, 208]
	ldr	w0, [sp, 196]
	str	w0, [sp, 212]
	b	.L175
.L186:
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 208]
	str	w0, [sp, 36]
	ldr	w0, [sp, 212]
	str	w0, [sp, 40]
	b	.L176
.L179:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L177
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	bne	.L178
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
	b	.L178
.L177:
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L178
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L178:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L176:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L179
	ldr	w0, [sp, 28]
	str	w0, [sp, 336]
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 208]
	str	w0, [sp, 36]
	ldr	w0, [sp, 212]
	str	w0, [sp, 40]
	b	.L180
.L182:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L181
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L181
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L181:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L180:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L182
	ldr	w0, [sp, 28]
	str	w0, [sp, 212]
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	mov	w0, 2
	ldr	w1, [sp, 212]
	mul	w0, w1, w0
	str	w0, [sp, 36]
	mov	w0, 65535
	str	w0, [sp, 40]
	b	.L183
.L185:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L184
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L184
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L184:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L183:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L185
	ldr	w0, [sp, 28]
	str	w0, [sp, 212]
	ldr	w0, [sp, 336]
	str	w0, [sp, 208]
.L175:
	ldr	w0, [sp, 212]
	cmp	w0, 0
	bne	.L186
	ldr	w0, [sp, 208]
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	str	w0, [sp, 204]
.L174:
	ldr	w0, [sp, 196]
	str	w0, [sp, 216]
	ldr	w0, [sp, 196]
	str	w0, [sp, 220]
	b	.L187
.L198:
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 216]
	str	w0, [sp, 36]
	ldr	w0, [sp, 220]
	str	w0, [sp, 40]
	b	.L188
.L191:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L189
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	bne	.L190
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
	b	.L190
.L189:
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L190
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L190:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L188:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L191
	ldr	w0, [sp, 28]
	str	w0, [sp, 340]
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 216]
	str	w0, [sp, 36]
	ldr	w0, [sp, 220]
	str	w0, [sp, 40]
	b	.L192
.L194:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L193
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L193
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L193:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L192:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L194
	ldr	w0, [sp, 28]
	str	w0, [sp, 220]
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	mov	w0, 2
	ldr	w1, [sp, 220]
	mul	w0, w1, w0
	str	w0, [sp, 36]
	mov	w0, 65535
	str	w0, [sp, 40]
	b	.L195
.L197:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L196
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L196
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L196:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L195:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L197
	ldr	w0, [sp, 28]
	str	w0, [sp, 220]
	ldr	w0, [sp, 340]
	str	w0, [sp, 216]
.L187:
	ldr	w0, [sp, 220]
	cmp	w0, 0
	bne	.L198
	ldr	w0, [sp, 216]
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	str	w0, [sp, 196]
	ldr	w0, [sp, 200]
	str	w0, [sp, 36]
	mov	w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 40]
	cmp	w0, 14
	ble	.L199
	ldr	w0, [sp, 36]
	cmp	w0, 0
	bge	.L200
	mov	w0, 65535
	str	w0, [sp, 28]
	b	.L201
.L200:
	str	wzr, [sp, 28]
	b	.L201
.L199:
	ldr	w0, [sp, 40]
	cmp	w0, 0
	ble	.L202
	ldr	w1, [sp, 36]
	mov	w0, 32767
	cmp	w1, w0
	ble	.L203
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 40]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 36]
	sdiv	w0, w1, w0
	str	w0, [sp, 36]
	ldr	w0, [sp, 36]
	add	w1, w0, 65536
	mov	w2, 16
	ldr	w0, [sp, 40]
	sub	w2, w2, w0
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	sxtw	x2, w2
	ldr	w0, [x0, x2, lsl 2]
	sub	w0, w1, w0
	str	w0, [sp, 28]
	b	.L201
.L203:
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 40]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 36]
	sdiv	w0, w1, w0
	str	w0, [sp, 28]
	b	.L201
.L202:
	ldr	w0, [sp, 36]
	str	w0, [sp, 28]
.L201:
	ldr	w0, [sp, 28]
	str	w0, [sp, 200]
.L170:
	ldr	w0, [sp, 200]
	cmp	w0, 0
	bne	.L204
	ldr	w0, [sp, 204]
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	str	w0, [sp, 192]
.L169:
	ldr	w0, [sp, 184]
	str	w0, [sp, 224]
	ldr	w0, [sp, 184]
	str	w0, [sp, 228]
	str	wzr, [sp, 232]
	b	.L205
.L239:
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 228]
	str	w0, [sp, 36]
	mov	w0, 1
	str	w0, [sp, 40]
	b	.L206
.L208:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L207
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L207
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L207:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L206:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L208
	ldr	w0, [sp, 28]
	cmp	w0, 0
	beq	.L209
	ldr	w0, [sp, 232]
	str	w0, [sp, 236]
	ldr	w0, [sp, 224]
	str	w0, [sp, 240]
	b	.L210
.L221:
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 236]
	str	w0, [sp, 36]
	ldr	w0, [sp, 240]
	str	w0, [sp, 40]
	b	.L211
.L214:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L212
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	bne	.L213
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
	b	.L213
.L212:
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L213
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L213:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L211:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L214
	ldr	w0, [sp, 28]
	str	w0, [sp, 344]
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 236]
	str	w0, [sp, 36]
	ldr	w0, [sp, 240]
	str	w0, [sp, 40]
	b	.L215
.L217:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L216
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L216
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L216:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L215:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L217
	ldr	w0, [sp, 28]
	str	w0, [sp, 240]
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	mov	w0, 2
	ldr	w1, [sp, 240]
	mul	w0, w1, w0
	str	w0, [sp, 36]
	mov	w0, 65535
	str	w0, [sp, 40]
	b	.L218
.L220:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L219
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L219
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L219:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L218:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L220
	ldr	w0, [sp, 28]
	str	w0, [sp, 240]
	ldr	w0, [sp, 344]
	str	w0, [sp, 236]
.L210:
	ldr	w0, [sp, 240]
	cmp	w0, 0
	bne	.L221
	ldr	w0, [sp, 236]
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	str	w0, [sp, 232]
.L209:
	ldr	w0, [sp, 224]
	str	w0, [sp, 244]
	ldr	w0, [sp, 224]
	str	w0, [sp, 248]
	b	.L222
.L233:
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 244]
	str	w0, [sp, 36]
	ldr	w0, [sp, 248]
	str	w0, [sp, 40]
	b	.L223
.L226:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L224
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	bne	.L225
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
	b	.L225
.L224:
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L225
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L225:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L223:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L226
	ldr	w0, [sp, 28]
	str	w0, [sp, 348]
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 244]
	str	w0, [sp, 36]
	ldr	w0, [sp, 248]
	str	w0, [sp, 40]
	b	.L227
.L229:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L228
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L228
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L228:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L227:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L229
	ldr	w0, [sp, 28]
	str	w0, [sp, 248]
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	mov	w0, 2
	ldr	w1, [sp, 248]
	mul	w0, w1, w0
	str	w0, [sp, 36]
	mov	w0, 65535
	str	w0, [sp, 40]
	b	.L230
.L232:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L231
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L231
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L231:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L230:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L232
	ldr	w0, [sp, 28]
	str	w0, [sp, 248]
	ldr	w0, [sp, 348]
	str	w0, [sp, 244]
.L222:
	ldr	w0, [sp, 248]
	cmp	w0, 0
	bne	.L233
	ldr	w0, [sp, 244]
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	str	w0, [sp, 224]
	ldr	w0, [sp, 228]
	str	w0, [sp, 36]
	mov	w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 40]
	cmp	w0, 14
	ble	.L234
	ldr	w0, [sp, 36]
	cmp	w0, 0
	bge	.L235
	mov	w0, 65535
	str	w0, [sp, 28]
	b	.L236
.L235:
	str	wzr, [sp, 28]
	b	.L236
.L234:
	ldr	w0, [sp, 40]
	cmp	w0, 0
	ble	.L237
	ldr	w1, [sp, 36]
	mov	w0, 32767
	cmp	w1, w0
	ble	.L238
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 40]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 36]
	sdiv	w0, w1, w0
	str	w0, [sp, 36]
	ldr	w0, [sp, 36]
	add	w1, w0, 65536
	mov	w2, 16
	ldr	w0, [sp, 40]
	sub	w2, w2, w0
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	sxtw	x2, w2
	ldr	w0, [x0, x2, lsl 2]
	sub	w0, w1, w0
	str	w0, [sp, 28]
	b	.L236
.L238:
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 40]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 36]
	sdiv	w0, w1, w0
	str	w0, [sp, 28]
	b	.L236
.L237:
	ldr	w0, [sp, 36]
	str	w0, [sp, 28]
.L236:
	ldr	w0, [sp, 28]
	str	w0, [sp, 228]
.L205:
	ldr	w0, [sp, 228]
	cmp	w0, 0
	bne	.L239
	ldr	w0, [sp, 232]
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	str	w0, [sp, 184]
	ldr	w0, [sp, 188]
	str	w0, [sp, 36]
	mov	w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 40]
	cmp	w0, 14
	ble	.L240
	ldr	w0, [sp, 36]
	cmp	w0, 0
	bge	.L241
	mov	w0, 65535
	str	w0, [sp, 28]
	b	.L242
.L241:
	str	wzr, [sp, 28]
	b	.L242
.L240:
	ldr	w0, [sp, 40]
	cmp	w0, 0
	ble	.L243
	ldr	w1, [sp, 36]
	mov	w0, 32767
	cmp	w1, w0
	ble	.L244
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 40]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 36]
	sdiv	w0, w1, w0
	str	w0, [sp, 36]
	ldr	w0, [sp, 36]
	add	w1, w0, 65536
	mov	w2, 16
	ldr	w0, [sp, 40]
	sub	w2, w2, w0
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	sxtw	x2, w2
	ldr	w0, [x0, x2, lsl 2]
	sub	w0, w1, w0
	str	w0, [sp, 28]
	b	.L242
.L244:
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 40]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 36]
	sdiv	w0, w1, w0
	str	w0, [sp, 28]
	b	.L242
.L243:
	ldr	w0, [sp, 36]
	str	w0, [sp, 28]
.L242:
	ldr	w0, [sp, 28]
	str	w0, [sp, 188]
.L165:
	ldr	w0, [sp, 188]
	cmp	w0, 0
	bgt	.L245
	ldr	w0, [sp, 192]
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	bl	putint
	mov	w0, 10
	bl	putch
	ldr	w0, [sp, 44]
	add	w0, w0, 1
	str	w0, [sp, 44]
.L164:
	ldr	w0, [sp, 44]
	cmp	w0, 15
	ble	.L246
	str	wzr, [sp, 44]
	b	.L247
.L331:
	mov	w0, 2
	str	w0, [sp, 252]
	ldr	w0, [sp, 44]
	str	w0, [sp, 256]
	mov	w0, 1
	str	w0, [sp, 260]
	b	.L248
.L328:
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 256]
	str	w0, [sp, 36]
	mov	w0, 1
	str	w0, [sp, 40]
	b	.L249
.L251:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L250
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L250
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L250:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L249:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L251
	ldr	w0, [sp, 28]
	cmp	w0, 0
	beq	.L252
	ldr	w0, [sp, 260]
	str	w0, [sp, 264]
	ldr	w0, [sp, 252]
	str	w0, [sp, 268]
	str	wzr, [sp, 272]
	b	.L253
.L287:
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 268]
	str	w0, [sp, 36]
	mov	w0, 1
	str	w0, [sp, 40]
	b	.L254
.L256:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L255
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L255
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L255:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L254:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L256
	ldr	w0, [sp, 28]
	cmp	w0, 0
	beq	.L257
	ldr	w0, [sp, 272]
	str	w0, [sp, 276]
	ldr	w0, [sp, 264]
	str	w0, [sp, 280]
	b	.L258
.L269:
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 276]
	str	w0, [sp, 36]
	ldr	w0, [sp, 280]
	str	w0, [sp, 40]
	b	.L259
.L262:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L260
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	bne	.L261
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
	b	.L261
.L260:
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L261
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L261:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L259:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L262
	ldr	w0, [sp, 28]
	str	w0, [sp, 320]
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 276]
	str	w0, [sp, 36]
	ldr	w0, [sp, 280]
	str	w0, [sp, 40]
	b	.L263
.L265:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L264
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L264
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L264:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L263:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L265
	ldr	w0, [sp, 28]
	str	w0, [sp, 280]
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	mov	w0, 2
	ldr	w1, [sp, 280]
	mul	w0, w1, w0
	str	w0, [sp, 36]
	mov	w0, 65535
	str	w0, [sp, 40]
	b	.L266
.L268:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L267
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L267
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L267:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L266:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L268
	ldr	w0, [sp, 28]
	str	w0, [sp, 280]
	ldr	w0, [sp, 320]
	str	w0, [sp, 276]
.L258:
	ldr	w0, [sp, 280]
	cmp	w0, 0
	bne	.L269
	ldr	w0, [sp, 276]
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	str	w0, [sp, 272]
.L257:
	ldr	w0, [sp, 264]
	str	w0, [sp, 284]
	ldr	w0, [sp, 264]
	str	w0, [sp, 288]
	b	.L270
.L281:
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 284]
	str	w0, [sp, 36]
	ldr	w0, [sp, 288]
	str	w0, [sp, 40]
	b	.L271
.L274:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L272
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	bne	.L273
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
	b	.L273
.L272:
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L273
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L273:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L271:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L274
	ldr	w0, [sp, 28]
	str	w0, [sp, 324]
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 284]
	str	w0, [sp, 36]
	ldr	w0, [sp, 288]
	str	w0, [sp, 40]
	b	.L275
.L277:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L276
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L276
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L276:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L275:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L277
	ldr	w0, [sp, 28]
	str	w0, [sp, 288]
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	mov	w0, 2
	ldr	w1, [sp, 288]
	mul	w0, w1, w0
	str	w0, [sp, 36]
	mov	w0, 65535
	str	w0, [sp, 40]
	b	.L278
.L280:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L279
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L279
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L279:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L278:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L280
	ldr	w0, [sp, 28]
	str	w0, [sp, 288]
	ldr	w0, [sp, 324]
	str	w0, [sp, 284]
.L270:
	ldr	w0, [sp, 288]
	cmp	w0, 0
	bne	.L281
	ldr	w0, [sp, 284]
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	str	w0, [sp, 264]
	ldr	w0, [sp, 268]
	str	w0, [sp, 36]
	mov	w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 40]
	cmp	w0, 14
	ble	.L282
	ldr	w0, [sp, 36]
	cmp	w0, 0
	bge	.L283
	mov	w0, 65535
	str	w0, [sp, 28]
	b	.L284
.L283:
	str	wzr, [sp, 28]
	b	.L284
.L282:
	ldr	w0, [sp, 40]
	cmp	w0, 0
	ble	.L285
	ldr	w1, [sp, 36]
	mov	w0, 32767
	cmp	w1, w0
	ble	.L286
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 40]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 36]
	sdiv	w0, w1, w0
	str	w0, [sp, 36]
	ldr	w0, [sp, 36]
	add	w1, w0, 65536
	mov	w2, 16
	ldr	w0, [sp, 40]
	sub	w2, w2, w0
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	sxtw	x2, w2
	ldr	w0, [x0, x2, lsl 2]
	sub	w0, w1, w0
	str	w0, [sp, 28]
	b	.L284
.L286:
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 40]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 36]
	sdiv	w0, w1, w0
	str	w0, [sp, 28]
	b	.L284
.L285:
	ldr	w0, [sp, 36]
	str	w0, [sp, 28]
.L284:
	ldr	w0, [sp, 28]
	str	w0, [sp, 268]
.L253:
	ldr	w0, [sp, 268]
	cmp	w0, 0
	bne	.L287
	ldr	w0, [sp, 272]
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	str	w0, [sp, 260]
.L252:
	ldr	w0, [sp, 252]
	str	w0, [sp, 292]
	ldr	w0, [sp, 252]
	str	w0, [sp, 296]
	str	wzr, [sp, 300]
	b	.L288
.L322:
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 296]
	str	w0, [sp, 36]
	mov	w0, 1
	str	w0, [sp, 40]
	b	.L289
.L291:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L290
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L290
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L290:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L289:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L291
	ldr	w0, [sp, 28]
	cmp	w0, 0
	beq	.L292
	ldr	w0, [sp, 300]
	str	w0, [sp, 304]
	ldr	w0, [sp, 292]
	str	w0, [sp, 308]
	b	.L293
.L304:
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 304]
	str	w0, [sp, 36]
	ldr	w0, [sp, 308]
	str	w0, [sp, 40]
	b	.L294
.L297:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L295
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	bne	.L296
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
	b	.L296
.L295:
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L296
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L296:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L294:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L297
	ldr	w0, [sp, 28]
	str	w0, [sp, 328]
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 304]
	str	w0, [sp, 36]
	ldr	w0, [sp, 308]
	str	w0, [sp, 40]
	b	.L298
.L300:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L299
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L299
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L299:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L298:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L300
	ldr	w0, [sp, 28]
	str	w0, [sp, 308]
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	mov	w0, 2
	ldr	w1, [sp, 308]
	mul	w0, w1, w0
	str	w0, [sp, 36]
	mov	w0, 65535
	str	w0, [sp, 40]
	b	.L301
.L303:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L302
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L302
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L302:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L301:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L303
	ldr	w0, [sp, 28]
	str	w0, [sp, 308]
	ldr	w0, [sp, 328]
	str	w0, [sp, 304]
.L293:
	ldr	w0, [sp, 308]
	cmp	w0, 0
	bne	.L304
	ldr	w0, [sp, 304]
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	str	w0, [sp, 300]
.L292:
	ldr	w0, [sp, 292]
	str	w0, [sp, 312]
	ldr	w0, [sp, 292]
	str	w0, [sp, 316]
	b	.L305
.L316:
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 312]
	str	w0, [sp, 36]
	ldr	w0, [sp, 316]
	str	w0, [sp, 40]
	b	.L306
.L309:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L307
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	bne	.L308
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
	b	.L308
.L307:
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L308
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L308:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L306:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L309
	ldr	w0, [sp, 28]
	str	w0, [sp, 332]
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	ldr	w0, [sp, 312]
	str	w0, [sp, 36]
	ldr	w0, [sp, 316]
	str	w0, [sp, 40]
	b	.L310
.L312:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L311
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L311
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L311:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L310:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L312
	ldr	w0, [sp, 28]
	str	w0, [sp, 316]
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	mov	w0, 2
	ldr	w1, [sp, 316]
	mul	w0, w1, w0
	str	w0, [sp, 36]
	mov	w0, 65535
	str	w0, [sp, 40]
	b	.L313
.L315:
	ldr	w0, [sp, 36]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L314
	ldr	w0, [sp, 40]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L314
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 28]
.L314:
	ldr	w0, [sp, 36]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L313:
	ldr	w0, [sp, 32]
	cmp	w0, 15
	ble	.L315
	ldr	w0, [sp, 28]
	str	w0, [sp, 316]
	ldr	w0, [sp, 332]
	str	w0, [sp, 312]
.L305:
	ldr	w0, [sp, 316]
	cmp	w0, 0
	bne	.L316
	ldr	w0, [sp, 312]
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	str	w0, [sp, 292]
	ldr	w0, [sp, 296]
	str	w0, [sp, 36]
	mov	w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 40]
	cmp	w0, 14
	ble	.L317
	ldr	w0, [sp, 36]
	cmp	w0, 0
	bge	.L318
	mov	w0, 65535
	str	w0, [sp, 28]
	b	.L319
.L318:
	str	wzr, [sp, 28]
	b	.L319
.L317:
	ldr	w0, [sp, 40]
	cmp	w0, 0
	ble	.L320
	ldr	w1, [sp, 36]
	mov	w0, 32767
	cmp	w1, w0
	ble	.L321
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 40]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 36]
	sdiv	w0, w1, w0
	str	w0, [sp, 36]
	ldr	w0, [sp, 36]
	add	w1, w0, 65536
	mov	w2, 16
	ldr	w0, [sp, 40]
	sub	w2, w2, w0
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	sxtw	x2, w2
	ldr	w0, [x0, x2, lsl 2]
	sub	w0, w1, w0
	str	w0, [sp, 28]
	b	.L319
.L321:
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 40]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 36]
	sdiv	w0, w1, w0
	str	w0, [sp, 28]
	b	.L319
.L320:
	ldr	w0, [sp, 36]
	str	w0, [sp, 28]
.L319:
	ldr	w0, [sp, 28]
	str	w0, [sp, 296]
.L288:
	ldr	w0, [sp, 296]
	cmp	w0, 0
	bne	.L322
	ldr	w0, [sp, 300]
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	str	w0, [sp, 252]
	ldr	w0, [sp, 256]
	str	w0, [sp, 36]
	mov	w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 40]
	cmp	w0, 14
	ble	.L323
	ldr	w0, [sp, 36]
	cmp	w0, 0
	bge	.L324
	mov	w0, 65535
	str	w0, [sp, 28]
	b	.L325
.L324:
	str	wzr, [sp, 28]
	b	.L325
.L323:
	ldr	w0, [sp, 40]
	cmp	w0, 0
	ble	.L326
	ldr	w1, [sp, 36]
	mov	w0, 32767
	cmp	w1, w0
	ble	.L327
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 40]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 36]
	sdiv	w0, w1, w0
	str	w0, [sp, 36]
	ldr	w0, [sp, 36]
	add	w1, w0, 65536
	mov	w2, 16
	ldr	w0, [sp, 40]
	sub	w2, w2, w0
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	sxtw	x2, w2
	ldr	w0, [x0, x2, lsl 2]
	sub	w0, w1, w0
	str	w0, [sp, 28]
	b	.L325
.L327:
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 40]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 36]
	sdiv	w0, w1, w0
	str	w0, [sp, 28]
	b	.L325
.L326:
	ldr	w0, [sp, 36]
	str	w0, [sp, 28]
.L325:
	ldr	w0, [sp, 28]
	str	w0, [sp, 256]
.L248:
	ldr	w0, [sp, 256]
	cmp	w0, 0
	bgt	.L328
	ldr	w0, [sp, 260]
	str	w0, [sp, 28]
	adrp	x0, _ZL11SHIFT_TABLE
	add	x0, x0, :lo12:_ZL11SHIFT_TABLE
	ldrsw	x1, [sp, 44]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	cmp	w1, w0
	beq	.L329
	mov	w0, 1
	b	.L330
.L329:
	ldr	w0, [sp, 44]
	add	w0, w0, 1
	str	w0, [sp, 44]
.L247:
	ldr	w0, [sp, 44]
	cmp	w0, 15
	ble	.L331
	mov	w0, 0
.L330:
	ldp	x29, x30, [sp], 384
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z9long_funcv, .-_Z9long_funcv
	.align	2
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	bl	_Z9long_funcv
	nop
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
