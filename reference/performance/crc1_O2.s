	.arch armv8-a
	.file	"crc1.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z4_andii
	.type	_Z4_andii, %function
_Z4_andii:
.LFB0:
	.cfi_startproc
	mov	w2, w0
	mov	w6, 32
	mov	w5, 1
	mov	w0, 0
	.p2align 3,,7
.L3:
	cmp	w2, 0
	and	w3, w2, 1
	csneg	w4, w3, w3, ge
	cmp	w1, 0
	and	w3, w1, 1
	add	w2, w2, w2, lsr 31
	csneg	w3, w3, w3, ge
	add	w1, w1, w1, lsr 31
	cmp	w4, 1
	add	w4, w0, w5
	ccmp	w3, 1, 0, eq
	asr	w2, w2, 1
	csel	w0, w4, w0, eq
	asr	w1, w1, 1
	lsl	w5, w5, 1
	subs	w6, w6, #1
	bne	.L3
	ret
	.cfi_endproc
.LFE0:
	.size	_Z4_andii, .-_Z4_andii
	.align	2
	.p2align 4,,11
	.global	_Z4_xorii
	.type	_Z4_xorii, %function
_Z4_xorii:
.LFB1:
	.cfi_startproc
	mov	w2, w0
	mov	w6, 32
	mov	w5, 1
	mov	w0, 0
	.p2align 3,,7
.L10:
	cmp	w2, 0
	and	w3, w2, 1
	csneg	w4, w3, w3, ge
	cmp	w1, 0
	and	w3, w1, 1
	add	w2, w2, w2, lsr 31
	csneg	w3, w3, w3, ge
	add	w1, w1, w1, lsr 31
	cmp	w4, w3
	add	w3, w0, w5
	csel	w0, w3, w0, ne
	asr	w2, w2, 1
	asr	w1, w1, 1
	lsl	w5, w5, 1
	subs	w6, w6, #1
	bne	.L10
	ret
	.cfi_endproc
.LFE1:
	.size	_Z4_xorii, .-_Z4_xorii
	.align	2
	.p2align 4,,11
	.global	_Z5rotr8i
	.type	_Z5rotr8i, %function
_Z5rotr8i:
.LFB2:
	.cfi_startproc
	cmp	w0, 0
	add	w1, w0, 255
	csel	w0, w1, w0, lt
	asr	w0, w0, 8
	ret
	.cfi_endproc
.LFE2:
	.size	_Z5rotr8i, .-_Z5rotr8i
	.align	2
	.p2align 4,,11
	.global	_Z5crc32iPii
	.type	_Z5crc32iPii, %function
_Z5crc32iPii:
.LFB3:
	.cfi_startproc
	mov	w7, w2
	mov	x9, x1
	cmp	w2, 0
	ble	.L14
	adrp	x8, .LANCHOR0
	add	x8, x8, :lo12:.LANCHOR0
	mov	x6, 0
	.p2align 3,,7
.L21:
	mov	w2, w0
	mov	w11, 32
	mov	w10, 1
	mov	w3, 0
	mov	w1, 255
	.p2align 3,,7
.L16:
	cmp	w2, 0
	and	w4, w2, 1
	csneg	w5, w4, w4, ge
	cmp	w1, 0
	and	w4, w1, 1
	add	w2, w2, w2, lsr 31
	csneg	w4, w4, w4, ge
	add	w1, w1, w1, lsr 31
	cmp	w5, 1
	add	w5, w3, w10
	ccmp	w4, 1, 0, eq
	asr	w2, w2, 1
	csel	w3, w5, w3, eq
	asr	w1, w1, 1
	lsl	w10, w10, 1
	subs	w11, w11, #1
	bne	.L16
	ldr	w1, [x9, x6, lsl 2]
	mov	w10, 32
	mov	w5, 1
	mov	w4, 0
	.p2align 3,,7
.L18:
	cmp	w1, 0
	and	w2, w1, 1
	and	w12, w3, 1
	csneg	w2, w2, w2, ge
	add	w1, w1, w1, lsr 31
	add	w11, w4, w5
	cmp	w12, w2
	asr	w3, w3, 1
	csel	w4, w11, w4, ne
	asr	w1, w1, 1
	lsl	w5, w5, 1
	subs	w10, w10, #1
	bne	.L18
	cmp	w0, 0
	add	w1, w0, 255
	csel	w1, w1, w0, lt
	ldr	w2, [x8, w4, sxtw 2]
	mov	w10, 32
	mov	w5, 1
	asr	w1, w1, 8
	mov	w0, 0
	.p2align 3,,7
.L20:
	cmp	w1, 0
	and	w3, w1, 1
	csneg	w4, w3, w3, ge
	cmp	w2, 0
	and	w3, w2, 1
	add	w1, w1, w1, lsr 31
	csneg	w3, w3, w3, ge
	add	w2, w2, w2, lsr 31
	cmp	w4, w3
	add	w3, w0, w5
	csel	w0, w3, w0, ne
	asr	w1, w1, 1
	asr	w2, w2, 1
	lsl	w5, w5, 1
	subs	w10, w10, #1
	bne	.L20
	add	x6, x6, 1
	cmp	w7, w6
	bgt	.L21
.L14:
	ret
	.cfi_endproc
.LFE3:
	.size	_Z5crc32iPii, .-_Z5crc32iPii
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB4:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	mov	w19, 58769
	movk	w19, 0x125, lsl 16
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -16
	.cfi_offset 22, -8
	adrp	x22, a
	add	x0, x22, :lo12:a
	bl	getarray
	mov	w21, w0
	adrp	x3, .LANCHOR0
	add	x3, x3, :lo12:.LANCHOR0
	mov	x1, 0
	.p2align 3,,7
.L29:
	add	w2, w1, w19
	str	w2, [x3, x1, lsl 2]
	add	x1, x1, 1
	cmp	x1, 256
	bne	.L29
	bl	starttime
	cbz	w21, .L30
	add	x1, x22, :lo12:a
	mov	w2, 1
	mov	w0, 0
	bl	_Z5crc32iPii
	mov	w1, 23095
	movk	w1, 0x37bf, lsl 16
	smull	x20, w0, w1
	asr	x20, x20, 54
	sub	w20, w20, w0, asr 31
	msub	w20, w20, w19, w0
.L30:
	bl	stoptime
	mov	w0, w20
	bl	putint
	mov	w0, 10
	bl	putch
	mov	w0, 0
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.global	a
	.global	crc32table
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	crc32table, %object
	.size	crc32table, 1024
crc32table:
	.zero	1024
	.type	a, %object
	.size	a, 400080
a:
	.zero	400080
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
