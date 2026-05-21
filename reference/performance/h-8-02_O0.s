	.arch armv8-a
	.file	"h-8-02.cpp"
	.text
	.global	n
	.data
	.align	2
	.type	n, %object
	.size	n, 4
n:
	.word	1400
	.global	seq
	.bss
	.align	3
	.type	seq, %object
	.size	seq, 5600
seq:
	.zero	5600
	.global	table
	.align	3
	.type	table, %object
	.size	table, 7840000
table:
	.zero	7840000
	.text
	.align	2
	.global	_Z15kernel_nussinoviPiPA1400_i
	.type	_Z15kernel_nussinoviPiPA1400_i, %function
_Z15kernel_nussinoviPiPA1400_i:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	str	w0, [sp, 28]
	str	x1, [sp, 16]
	str	x2, [sp, 8]
	ldr	w0, [sp, 28]
	sub	w0, w0, #1
	str	w0, [sp, 32]
	b	.L2
.L13:
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 36]
	b	.L3
.L12:
	ldr	w0, [sp, 36]
	cmp	w0, 0
	ble	.L4
	ldrsw	x1, [sp, 32]
	mov	x0, 5600
	mul	x0, x1, x0
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldrsw	x1, [sp, 36]
	ldr	w1, [x0, x1, lsl 2]
	ldrsw	x2, [sp, 32]
	mov	x0, 5600
	mul	x0, x2, x0
	ldr	x2, [sp, 8]
	add	x0, x2, x0
	ldr	w2, [sp, 36]
	sub	w2, w2, #1
	sxtw	x2, w2
	ldr	w0, [x0, x2, lsl 2]
	cmp	w1, w0
	bge	.L4
	ldrsw	x1, [sp, 32]
	mov	x0, 5600
	mul	x0, x1, x0
	ldr	x1, [sp, 8]
	add	x1, x1, x0
	ldr	w0, [sp, 36]
	sub	w3, w0, #1
	ldrsw	x2, [sp, 32]
	mov	x0, 5600
	mul	x0, x2, x0
	ldr	x2, [sp, 8]
	add	x0, x2, x0
	sxtw	x2, w3
	ldr	w2, [x1, x2, lsl 2]
	ldrsw	x1, [sp, 36]
	str	w2, [x0, x1, lsl 2]
.L4:
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	ldr	w1, [sp, 28]
	cmp	w1, w0
	ble	.L5
	ldrsw	x1, [sp, 32]
	mov	x0, 5600
	mul	x0, x1, x0
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldrsw	x1, [sp, 36]
	ldr	w1, [x0, x1, lsl 2]
	ldrsw	x0, [sp, 32]
	add	x2, x0, 1
	mov	x0, 5600
	mul	x0, x2, x0
	ldr	x2, [sp, 8]
	add	x0, x2, x0
	ldrsw	x2, [sp, 36]
	ldr	w0, [x0, x2, lsl 2]
	cmp	w1, w0
	bge	.L5
	ldrsw	x0, [sp, 32]
	add	x1, x0, 1
	mov	x0, 5600
	mul	x0, x1, x0
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldrsw	x1, [sp, 36]
	ldr	w1, [x0, x1, lsl 2]
	ldrsw	x2, [sp, 32]
	mov	x0, 5600
	mul	x0, x2, x0
	ldr	x2, [sp, 8]
	add	x0, x2, x0
	lsl	w2, w1, 1
	ldrsw	x1, [sp, 36]
	str	w2, [x0, x1, lsl 2]
.L5:
	ldr	w0, [sp, 36]
	cmp	w0, 0
	ble	.L6
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	ldr	w1, [sp, 28]
	cmp	w1, w0
	ble	.L6
	ldr	w0, [sp, 36]
	sub	w0, w0, #1
	ldr	w1, [sp, 32]
	cmp	w1, w0
	bge	.L7
	str	wzr, [sp, 44]
	ldrsw	x0, [sp, 32]
	lsl	x0, x0, 2
	ldr	x1, [sp, 16]
	add	x0, x1, x0
	ldr	w1, [x0]
	ldrsw	x0, [sp, 36]
	lsl	x0, x0, 2
	ldr	x2, [sp, 16]
	add	x0, x2, x0
	ldr	w0, [x0]
	add	w0, w1, w0
	cmp	w0, 3
	bne	.L8
	mov	w0, 3
	str	w0, [sp, 44]
.L8:
	ldrsw	x1, [sp, 32]
	mov	x0, 5600
	mul	x0, x1, x0
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldrsw	x1, [sp, 36]
	ldr	w1, [x0, x1, lsl 2]
	ldrsw	x0, [sp, 32]
	add	x2, x0, 1
	mov	x0, 5600
	mul	x0, x2, x0
	ldr	x2, [sp, 8]
	add	x0, x2, x0
	ldr	w2, [sp, 36]
	sub	w2, w2, #1
	sxtw	x2, w2
	ldr	w2, [x0, x2, lsl 2]
	ldr	w0, [sp, 44]
	add	w0, w2, w0
	cmp	w1, w0
	bge	.L6
	ldrsw	x0, [sp, 32]
	add	x1, x0, 1
	mov	x0, 5600
	mul	x0, x1, x0
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w1, [sp, 36]
	sub	w1, w1, #1
	sxtw	x1, w1
	ldr	w2, [x0, x1, lsl 2]
	ldrsw	x1, [sp, 32]
	mov	x0, 5600
	mul	x0, x1, x0
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w1, [sp, 44]
	add	w2, w2, w1
	ldrsw	x1, [sp, 36]
	str	w2, [x0, x1, lsl 2]
	b	.L6
.L7:
	ldrsw	x1, [sp, 32]
	mov	x0, 5600
	mul	x0, x1, x0
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldrsw	x1, [sp, 36]
	ldr	w1, [x0, x1, lsl 2]
	ldrsw	x0, [sp, 32]
	add	x2, x0, 1
	mov	x0, 5600
	mul	x0, x2, x0
	ldr	x2, [sp, 8]
	add	x0, x2, x0
	ldr	w2, [sp, 36]
	sub	w2, w2, #1
	sxtw	x2, w2
	ldr	w0, [x0, x2, lsl 2]
	cmp	w1, w0
	bge	.L6
	ldrsw	x0, [sp, 32]
	add	x1, x0, 1
	mov	x0, 5600
	mul	x0, x1, x0
	ldr	x1, [sp, 8]
	add	x1, x1, x0
	ldr	w0, [sp, 36]
	sub	w3, w0, #1
	ldrsw	x2, [sp, 32]
	mov	x0, 5600
	mul	x0, x2, x0
	ldr	x2, [sp, 8]
	add	x0, x2, x0
	sxtw	x2, w3
	ldr	w2, [x1, x2, lsl 2]
	ldrsw	x1, [sp, 36]
	str	w2, [x0, x1, lsl 2]
.L6:
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 40]
	b	.L9
.L11:
	ldrsw	x1, [sp, 32]
	mov	x0, 5600
	mul	x0, x1, x0
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldrsw	x1, [sp, 36]
	ldr	w1, [x0, x1, lsl 2]
	ldrsw	x2, [sp, 32]
	mov	x0, 5600
	mul	x0, x2, x0
	ldr	x2, [sp, 8]
	add	x0, x2, x0
	ldrsw	x2, [sp, 40]
	ldr	w2, [x0, x2, lsl 2]
	ldrsw	x0, [sp, 40]
	add	x3, x0, 1
	mov	x0, 5600
	mul	x0, x3, x0
	ldr	x3, [sp, 8]
	add	x0, x3, x0
	ldrsw	x3, [sp, 36]
	ldr	w0, [x0, x3, lsl 2]
	add	w0, w2, w0
	cmp	w1, w0
	bge	.L10
	ldrsw	x1, [sp, 32]
	mov	x0, 5600
	mul	x0, x1, x0
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldrsw	x1, [sp, 40]
	ldr	w0, [x0, x1, lsl 2]
	lsl	w2, w0, 1
	ldrsw	x0, [sp, 40]
	add	x1, x0, 1
	mov	x0, 5600
	mul	x0, x1, x0
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldrsw	x1, [sp, 36]
	ldr	w1, [x0, x1, lsl 2]
	ldrsw	x3, [sp, 32]
	mov	x0, 5600
	mul	x0, x3, x0
	ldr	x3, [sp, 8]
	add	x0, x3, x0
	add	w2, w2, w1
	ldrsw	x1, [sp, 36]
	str	w2, [x0, x1, lsl 2]
.L10:
	ldr	w0, [sp, 40]
	add	w0, w0, 1
	str	w0, [sp, 40]
.L9:
	ldr	w1, [sp, 40]
	ldr	w0, [sp, 36]
	cmp	w1, w0
	blt	.L11
	ldr	w0, [sp, 36]
	add	w0, w0, 1
	str	w0, [sp, 36]
.L3:
	ldr	w1, [sp, 36]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	blt	.L12
	ldr	w0, [sp, 32]
	sub	w0, w0, #1
	str	w0, [sp, 32]
.L2:
	ldr	w0, [sp, 32]
	cmp	w0, 0
	bge	.L13
	str	wzr, [sp, 32]
	b	.L14
.L17:
	str	wzr, [sp, 36]
	b	.L15
.L16:
	ldrsw	x1, [sp, 32]
	mov	x0, 5600
	mul	x0, x1, x0
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldrsw	x1, [sp, 36]
	ldr	w1, [x0, x1, lsl 2]
	ldrsw	x2, [sp, 32]
	mov	x0, 5600
	mul	x0, x2, x0
	ldr	x2, [sp, 8]
	add	x2, x2, x0
	mov	w0, 41705
	movk	w0, 0x2e8b, lsl 16
	smull	x0, w1, w0
	lsr	x0, x0, 32
	asr	w3, w0, 1
	asr	w0, w1, 31
	sub	w0, w3, w0
	mov	w3, 11
	mul	w0, w0, w3
	sub	w0, w1, w0
	ldrsw	x1, [sp, 36]
	str	w0, [x2, x1, lsl 2]
	ldr	w0, [sp, 36]
	add	w0, w0, 1
	str	w0, [sp, 36]
.L15:
	ldr	w1, [sp, 36]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	blt	.L16
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L14:
	ldr	w1, [sp, 32]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	blt	.L17
	nop
	nop
	add	sp, sp, 48
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z15kernel_nussinoviPiPA1400_i, .-_Z15kernel_nussinoviPiPA1400_i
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
	adrp	x0, seq
	add	x0, x0, :lo12:seq
	bl	getarray
	adrp	x0, table
	add	x0, x0, :lo12:table
	bl	getarray
	bl	starttime
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w3, [x0]
	adrp	x0, table
	add	x2, x0, :lo12:table
	adrp	x0, seq
	add	x1, x0, :lo12:seq
	mov	w0, w3
	bl	_Z15kernel_nussinoviPiPA1400_i
	bl	stoptime
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w1, [x0]
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	mul	w2, w1, w0
	adrp	x0, table
	add	x1, x0, :lo12:table
	mov	w0, w2
	bl	putarray
	mov	w0, 0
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
