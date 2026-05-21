	.arch armv8-a
	.file	"huffman-03.cpp"
	.text
	.global	data
	.bss
	.align	3
	.type	data, %object
	.size	data, 400000
data:
	.zero	400000
	.global	size
	.align	2
	.type	size, %object
	.size	size, 4
size:
	.zero	4
	.global	out
	.align	3
	.type	out, %object
	.size	out, 400000
out:
	.zero	400000
	.global	out_num
	.align	2
	.type	out_num, %object
	.size	out_num, 4
out_num:
	.zero	4
	.global	pos
	.align	2
	.type	pos, %object
	.size	pos, 4
pos:
	.zero	4
	.global	buf
	.align	2
	.type	buf, %object
	.size	buf, 4
buf:
	.zero	4
	.global	bits
	.align	2
	.type	bits, %object
	.size	bits, 4
bits:
	.zero	4
	.text
	.align	2
	.global	_Z4_andii
	.type	_Z4_andii, %function
_Z4_andii:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	str	w0, [sp, 12]
	str	w1, [sp, 8]
	mov	w0, 32
	str	w0, [sp, 28]
	str	wzr, [sp, 32]
	mov	w0, 1
	str	w0, [sp, 36]
	b	.L2
.L4:
	ldr	w0, [sp, 12]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 40]
	ldr	w0, [sp, 8]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 44]
	ldr	w0, [sp, 12]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 12]
	ldr	w0, [sp, 8]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 8]
	ldr	w0, [sp, 40]
	cmp	w0, 1
	bne	.L3
	ldr	w0, [sp, 44]
	cmp	w0, 1
	bne	.L3
	ldr	w1, [sp, 32]
	ldr	w0, [sp, 36]
	add	w0, w1, w0
	str	w0, [sp, 32]
.L3:
	ldr	w0, [sp, 36]
	lsl	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 28]
	sub	w0, w0, #1
	str	w0, [sp, 28]
.L2:
	ldr	w0, [sp, 28]
	cmp	w0, 0
	bne	.L4
	ldr	w0, [sp, 32]
	add	sp, sp, 48
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z4_andii, .-_Z4_andii
	.align	2
	.global	_Z4_xorii
	.type	_Z4_xorii, %function
_Z4_xorii:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	str	w0, [sp, 12]
	str	w1, [sp, 8]
	mov	w0, 32
	str	w0, [sp, 28]
	str	wzr, [sp, 32]
	mov	w0, 1
	str	w0, [sp, 36]
	b	.L7
.L9:
	ldr	w0, [sp, 12]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 40]
	ldr	w0, [sp, 8]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 44]
	ldr	w0, [sp, 12]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 12]
	ldr	w0, [sp, 8]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 8]
	ldr	w1, [sp, 40]
	ldr	w0, [sp, 44]
	cmp	w1, w0
	beq	.L8
	ldr	w1, [sp, 32]
	ldr	w0, [sp, 36]
	add	w0, w1, w0
	str	w0, [sp, 32]
.L8:
	ldr	w0, [sp, 36]
	lsl	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 28]
	sub	w0, w0, #1
	str	w0, [sp, 28]
.L7:
	ldr	w0, [sp, 28]
	cmp	w0, 0
	bne	.L9
	ldr	w0, [sp, 32]
	add	sp, sp, 48
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z4_xorii, .-_Z4_xorii
	.align	2
	.global	_Z3_orii
	.type	_Z3_orii, %function
_Z3_orii:
.LFB2:
	.cfi_startproc
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	str	w0, [sp, 12]
	str	w1, [sp, 8]
	mov	w0, 32
	str	w0, [sp, 28]
	str	wzr, [sp, 32]
	mov	w0, 1
	str	w0, [sp, 36]
	b	.L12
.L15:
	ldr	w0, [sp, 12]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 40]
	ldr	w0, [sp, 8]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 44]
	ldr	w0, [sp, 12]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 12]
	ldr	w0, [sp, 8]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 8]
	ldr	w0, [sp, 40]
	cmp	w0, 1
	beq	.L13
	ldr	w0, [sp, 44]
	cmp	w0, 1
	bne	.L14
.L13:
	ldr	w1, [sp, 32]
	ldr	w0, [sp, 36]
	add	w0, w1, w0
	str	w0, [sp, 32]
.L14:
	ldr	w0, [sp, 36]
	lsl	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 28]
	sub	w0, w0, #1
	str	w0, [sp, 28]
.L12:
	ldr	w0, [sp, 28]
	cmp	w0, 0
	bne	.L15
	ldr	w0, [sp, 32]
	add	sp, sp, 48
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z3_orii, .-_Z3_orii
	.align	2
	.global	_Z5rotrNii
	.type	_Z5rotrNii, %function
_Z5rotrNii:
.LFB3:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	str	w1, [sp, 8]
	ldr	w0, [sp, 8]
	cmp	w0, 1
	bne	.L18
	ldr	w0, [sp, 12]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	b	.L19
.L18:
	ldr	w0, [sp, 8]
	cmp	w0, 2
	bne	.L20
	ldr	w0, [sp, 12]
	add	w1, w0, 3
	cmp	w0, 0
	csel	w0, w1, w0, lt
	asr	w0, w0, 2
	b	.L19
.L20:
	ldr	w0, [sp, 8]
	cmp	w0, 3
	bne	.L21
	ldr	w0, [sp, 12]
	add	w1, w0, 7
	cmp	w0, 0
	csel	w0, w1, w0, lt
	asr	w0, w0, 3
	b	.L19
.L21:
	ldr	w0, [sp, 8]
	cmp	w0, 4
	bne	.L22
	ldr	w0, [sp, 12]
	add	w1, w0, 15
	cmp	w0, 0
	csel	w0, w1, w0, lt
	asr	w0, w0, 4
	b	.L19
.L22:
	ldr	w0, [sp, 8]
	cmp	w0, 5
	bne	.L23
	ldr	w0, [sp, 12]
	add	w1, w0, 31
	cmp	w0, 0
	csel	w0, w1, w0, lt
	asr	w0, w0, 5
	b	.L19
.L23:
	ldr	w0, [sp, 8]
	cmp	w0, 6
	bne	.L24
	ldr	w0, [sp, 12]
	add	w1, w0, 63
	cmp	w0, 0
	csel	w0, w1, w0, lt
	asr	w0, w0, 6
	b	.L19
.L24:
	ldr	w0, [sp, 8]
	cmp	w0, 7
	bne	.L25
	ldr	w0, [sp, 12]
	add	w1, w0, 127
	cmp	w0, 0
	csel	w0, w1, w0, lt
	asr	w0, w0, 7
	b	.L19
.L25:
	ldr	w0, [sp, 8]
	cmp	w0, 8
	bne	.L26
	ldr	w0, [sp, 12]
	add	w1, w0, 255
	cmp	w0, 0
	csel	w0, w1, w0, lt
	asr	w0, w0, 8
	b	.L19
.L26:
	ldr	w0, [sp, 12]
.L19:
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	_Z5rotrNii, .-_Z5rotrNii
	.align	2
	.global	_Z5rotlNii
	.type	_Z5rotlNii, %function
_Z5rotlNii:
.LFB4:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	str	w1, [sp, 8]
	ldr	w0, [sp, 8]
	cmp	w0, 1
	bne	.L28
	ldr	w0, [sp, 12]
	lsl	w0, w0, 1
	b	.L29
.L28:
	ldr	w0, [sp, 8]
	cmp	w0, 2
	bne	.L30
	ldr	w0, [sp, 12]
	lsl	w0, w0, 2
	b	.L29
.L30:
	ldr	w0, [sp, 8]
	cmp	w0, 3
	bne	.L31
	ldr	w0, [sp, 12]
	lsl	w0, w0, 3
	b	.L29
.L31:
	ldr	w0, [sp, 8]
	cmp	w0, 4
	bne	.L32
	ldr	w0, [sp, 12]
	lsl	w0, w0, 4
	b	.L29
.L32:
	ldr	w0, [sp, 8]
	cmp	w0, 5
	bne	.L33
	ldr	w0, [sp, 12]
	lsl	w0, w0, 5
	b	.L29
.L33:
	ldr	w0, [sp, 8]
	cmp	w0, 6
	bne	.L34
	ldr	w0, [sp, 12]
	lsl	w0, w0, 6
	b	.L29
.L34:
	ldr	w0, [sp, 8]
	cmp	w0, 7
	bne	.L35
	ldr	w0, [sp, 12]
	lsl	w0, w0, 7
	b	.L29
.L35:
	ldr	w0, [sp, 8]
	cmp	w0, 8
	bne	.L36
	ldr	w0, [sp, 12]
	lsl	w0, w0, 8
	b	.L29
.L36:
	ldr	w0, [sp, 12]
.L29:
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE4:
	.size	_Z5rotlNii, .-_Z5rotlNii
	.align	2
	.global	_Z9read_bitsi
	.type	_Z9read_bitsi, %function
_Z9read_bitsi:
.LFB5:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp
	str	x19, [sp, 16]
	.cfi_offset 19, -48
	str	w0, [sp, 44]
	b	.L38
.L40:
	adrp	x0, buf
	add	x0, x0, :lo12:buf
	ldr	w19, [x0]
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w1, [x0]
	adrp	x0, data
	add	x0, x0, :lo12:data
	sxtw	x1, w1
	ldr	w2, [x0, x1, lsl 2]
	adrp	x0, bits
	add	x0, x0, :lo12:bits
	ldr	w0, [x0]
	mov	w1, w0
	mov	w0, w2
	bl	_Z5rotlNii
	mov	w1, w0
	mov	w0, w19
	bl	_Z3_orii
	mov	w1, w0
	adrp	x0, buf
	add	x0, x0, :lo12:buf
	str	w1, [x0]
	adrp	x0, bits
	add	x0, x0, :lo12:bits
	ldr	w0, [x0]
	add	w1, w0, 8
	adrp	x0, bits
	add	x0, x0, :lo12:bits
	str	w1, [x0]
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	str	w1, [x0]
.L38:
	adrp	x0, bits
	add	x0, x0, :lo12:bits
	ldr	w0, [x0]
	ldr	w1, [sp, 44]
	cmp	w1, w0
	ble	.L39
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w1, [x0]
	adrp	x0, size
	add	x0, x0, :lo12:size
	ldr	w0, [x0]
	cmp	w1, w0
	blt	.L40
.L39:
	adrp	x0, buf
	add	x0, x0, :lo12:buf
	ldr	w19, [x0]
	ldr	w1, [sp, 44]
	mov	w0, 1
	bl	_Z5rotlNii
	sub	w0, w0, #1
	mov	w1, w0
	mov	w0, w19
	bl	_Z4_andii
	str	w0, [sp, 60]
	adrp	x0, buf
	add	x0, x0, :lo12:buf
	ldr	w0, [x0]
	ldr	w1, [sp, 44]
	bl	_Z5rotrNii
	mov	w1, w0
	adrp	x0, buf
	add	x0, x0, :lo12:buf
	str	w1, [x0]
	adrp	x0, bits
	add	x0, x0, :lo12:bits
	ldr	w1, [x0]
	ldr	w0, [sp, 44]
	sub	w1, w1, w0
	adrp	x0, bits
	add	x0, x0, :lo12:bits
	str	w1, [x0]
	ldr	w0, [sp, 60]
	ldr	x19, [sp, 16]
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE5:
	.size	_Z9read_bitsi, .-_Z9read_bitsi
	.align	2
	.global	_Z20decode_fixed_huffmanv
	.type	_Z20decode_fixed_huffmanv, %function
_Z20decode_fixed_huffmanv:
.LFB6:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	wzr, [sp, 24]
	b	.L43
.L44:
	mov	w0, 1
	bl	_Z9read_bitsi
.L43:
	adrp	x0, bits
	add	x0, x0, :lo12:bits
	ldr	w0, [x0]
	cmp	w0, 0
	bgt	.L44
.L49:
	mov	w0, 5
	bl	_Z9read_bitsi
	add	w0, w0, 64
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	cmp	w0, 64
	ble	.L45
	ldr	w0, [sp, 28]
	cmp	w0, 144
	bgt	.L45
	adrp	x0, out
	add	x0, x0, :lo12:out
	ldrsw	x1, [sp, 24]
	ldr	w2, [sp, 28]
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
	b	.L46
.L45:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	ldr	w1, [x0]
	adrp	x0, size
	add	x0, x0, :lo12:size
	ldr	w0, [x0]
	cmp	w1, w0
	bge	.L50
	nop
.L46:
	b	.L49
.L50:
	nop
	adrp	x0, out_num
	add	x0, x0, :lo12:out_num
	ldr	w1, [sp, 24]
	str	w1, [x0]
	nop
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE6:
	.size	_Z20decode_fixed_huffmanv, .-_Z20decode_fixed_huffmanv
	.align	2
	.global	_Z11output_datai
	.type	_Z11output_datai, %function
_Z11output_datai:
.LFB7:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	w0, [sp, 28]
	adrp	x0, out_num
	add	x0, x0, :lo12:out_num
	ldr	w0, [x0]
	cmp	w0, 1000
	bgt	.L52
	adrp	x0, out
	add	x0, x0, :lo12:out
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	bl	putch
	b	.L51
.L52:
	adrp	x0, out_num
	add	x0, x0, :lo12:out_num
	ldr	w0, [x0]
	cmp	w0, 1000
	ble	.L54
	adrp	x0, out_num
	add	x0, x0, :lo12:out_num
	ldr	w1, [x0]
	mov	w0, 10000
	cmp	w1, w0
	bgt	.L54
	ldr	w2, [sp, 28]
	mov	w0, 26215
	movk	w0, 0x6666, lsl 16
	smull	x0, w2, w0
	lsr	x0, x0, 32
	asr	w1, w0, 1
	asr	w0, w2, 31
	sub	w1, w1, w0
	mov	w0, w1
	lsl	w0, w0, 2
	add	w0, w0, w1
	sub	w1, w2, w0
	cmp	w1, 0
	bne	.L51
	adrp	x0, out
	add	x0, x0, :lo12:out
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	bl	putch
	b	.L51
.L54:
	adrp	x0, out_num
	add	x0, x0, :lo12:out_num
	ldr	w1, [x0]
	mov	w0, 10000
	cmp	w1, w0
	ble	.L56
	adrp	x0, out_num
	add	x0, x0, :lo12:out_num
	ldr	w1, [x0]
	mov	w0, 34464
	movk	w0, 0x1, lsl 16
	cmp	w1, w0
	bgt	.L56
	ldr	w1, [sp, 28]
	mov	w0, 34079
	movk	w0, 0x51eb, lsl 16
	smull	x0, w1, w0
	lsr	x0, x0, 32
	asr	w2, w0, 4
	asr	w0, w1, 31
	sub	w0, w2, w0
	mov	w2, 50
	mul	w0, w0, w2
	sub	w0, w1, w0
	cmp	w0, 0
	bne	.L51
	adrp	x0, out
	add	x0, x0, :lo12:out
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	bl	putch
	b	.L51
.L56:
	ldr	w1, [sp, 28]
	mov	w0, 34079
	movk	w0, 0x51eb, lsl 16
	smull	x0, w1, w0
	lsr	x0, x0, 32
	asr	w2, w0, 5
	asr	w0, w1, 31
	sub	w0, w2, w0
	mov	w2, 100
	mul	w0, w0, w2
	sub	w0, w1, w0
	cmp	w0, 0
	bne	.L59
	adrp	x0, out
	add	x0, x0, :lo12:out
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	bl	putch
	b	.L51
.L59:
	nop
.L51:
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE7:
	.size	_Z11output_datai, .-_Z11output_datai
	.align	2
	.global	main
	.type	main, %function
main:
.LFB8:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	wzr, [sp, 16]
	adrp	x0, data
	add	x0, x0, :lo12:data
	bl	getarray
	mov	w1, w0
	adrp	x0, size
	add	x0, x0, :lo12:size
	str	w1, [x0]
	mov	w0, 2000
	str	w0, [sp, 28]
	bl	starttime
	b	.L61
.L62:
	adrp	x0, pos
	add	x0, x0, :lo12:pos
	str	wzr, [x0]
	adrp	x0, bits
	add	x0, x0, :lo12:bits
	str	wzr, [x0]
	mov	w0, 1
	bl	_Z9read_bitsi
	str	w0, [sp, 20]
	mov	w0, 2
	bl	_Z9read_bitsi
	str	w0, [sp, 24]
	bl	_Z20decode_fixed_huffmanv
	ldr	w0, [sp, 28]
	sub	w0, w0, #1
	str	w0, [sp, 28]
.L61:
	ldr	w0, [sp, 28]
	cmp	w0, 0
	bgt	.L62
	bl	stoptime
	ldr	w0, [sp, 20]
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	w0, [sp, 24]
	bl	putint
	mov	w0, 10
	bl	putch
.L66:
	adrp	x0, out_num
	add	x0, x0, :lo12:out_num
	ldr	w0, [x0]
	ldr	w1, [sp, 16]
	cmp	w1, w0
	bge	.L68
	ldr	w0, [sp, 16]
	bl	_Z11output_datai
	ldr	w0, [sp, 16]
	add	w0, w0, 1
	str	w0, [sp, 16]
	b	.L66
.L68:
	nop
	mov	w0, 10
	bl	putch
	mov	w0, 0
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE8:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
