	.arch armv8-a
	.file	"crc2.cpp"
	.text
	.global	crc32table
	.bss
	.align	3
	.type	crc32table, %object
	.size	crc32table, 1024
crc32table:
	.zero	1024
	.global	a
	.align	3
	.type	a, %object
	.size	a, 400080
a:
	.zero	400080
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
	.global	_Z5rotr8i
	.type	_Z5rotr8i, %function
_Z5rotr8i:
.LFB2:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	ldr	w0, [sp, 12]
	add	w1, w0, 255
	cmp	w0, 0
	csel	w0, w1, w0, lt
	asr	w0, w0, 8
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z5rotr8i, .-_Z5rotr8i
	.align	2
	.global	_Z5crc32iPii
	.type	_Z5crc32iPii, %function
_Z5crc32iPii:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	w0, [sp, 28]
	str	x1, [sp, 16]
	str	w2, [sp, 24]
	str	wzr, [sp, 40]
	b	.L14
.L15:
	mov	w1, 255
	ldr	w0, [sp, 28]
	bl	_Z4_andii
	mov	w2, w0
	ldrsw	x0, [sp, 40]
	lsl	x0, x0, 2
	ldr	x1, [sp, 16]
	add	x0, x1, x0
	ldr	w0, [x0]
	mov	w1, w0
	mov	w0, w2
	bl	_Z4_xorii
	str	w0, [sp, 44]
	ldr	w0, [sp, 28]
	bl	_Z5rotr8i
	mov	w2, w0
	adrp	x0, crc32table
	add	x0, x0, :lo12:crc32table
	ldrsw	x1, [sp, 44]
	ldr	w0, [x0, x1, lsl 2]
	mov	w1, w0
	mov	w0, w2
	bl	_Z4_xorii
	str	w0, [sp, 28]
	ldr	w0, [sp, 40]
	add	w0, w0, 1
	str	w0, [sp, 40]
.L14:
	ldr	w1, [sp, 40]
	ldr	w0, [sp, 24]
	cmp	w1, w0
	blt	.L15
	ldr	w0, [sp, 28]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	_Z5crc32iPii, .-_Z5crc32iPii
	.align	2
	.global	main
	.type	main, %function
main:
.LFB4:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	adrp	x0, a
	add	x0, x0, :lo12:a
	bl	getarray
	str	w0, [sp, 16]
	str	wzr, [sp, 28]
	str	wzr, [sp, 24]
	b	.L18
.L19:
	ldr	w1, [sp, 24]
	mov	w0, 58769
	movk	w0, 0x125, lsl 16
	add	w2, w1, w0
	adrp	x0, crc32table
	add	x0, x0, :lo12:crc32table
	ldrsw	x1, [sp, 24]
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L18:
	ldr	w0, [sp, 24]
	cmp	w0, 255
	ble	.L19
	bl	starttime
	b	.L20
.L21:
	ldr	w2, [sp, 16]
	adrp	x0, a
	add	x1, x0, :lo12:a
	ldr	w0, [sp, 28]
	bl	_Z5crc32iPii
	mov	w1, 23095
	movk	w1, 0x37bf, lsl 16
	smull	x1, w0, w1
	lsr	x1, x1, 32
	asr	w2, w1, 22
	asr	w1, w0, 31
	sub	w2, w2, w1
	mov	w1, 58769
	movk	w1, 0x125, lsl 16
	mul	w1, w2, w1
	sub	w0, w0, w1
	str	w0, [sp, 20]
	ldr	w0, [sp, 16]
	sub	w0, w0, #1
	str	w0, [sp, 16]
.L20:
	ldr	w0, [sp, 16]
	cmp	w0, 0
	bne	.L21
	bl	stoptime
	ldr	w0, [sp, 20]
	bl	putint
	mov	w0, 10
	bl	putch
	mov	w0, 0
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
