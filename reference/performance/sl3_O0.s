	.arch armv8-a
	.file	"sl3.cpp"
	.text
	.global	x
	.bss
	.align	3
	.type	x, %object
	.size	x, 864000000
x:
	.zero	864000000
	.global	y
	.align	3
	.type	y, %object
	.size	y, 864000000
y:
	.zero	864000000
	.text
	.align	2
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	bl	getint
	str	w0, [sp, 40]
	bl	getint
	str	w0, [sp, 44]
	bl	starttime
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	str	wzr, [sp, 36]
	b	.L2
.L7:
	str	wzr, [sp, 32]
	str	wzr, [sp, 36]
	b	.L3
.L6:
	str	wzr, [sp, 36]
	b	.L4
.L5:
	adrp	x0, x
	add	x2, x0, :lo12:x
	ldrsw	x3, [sp, 36]
	ldrsw	x4, [sp, 28]
	ldrsw	x1, [sp, 32]
	mov	x0, 32320
	movk	x0, 0x5, lsl 16
	mul	x4, x4, x0
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x1, x0, 4
	sub	x1, x1, x0
	lsl	x0, x1, 3
	mov	x1, x0
	add	x0, x4, x1
	add	x0, x0, x3
	mov	w1, 1
	str	w1, [x2, x0, lsl 2]
	adrp	x0, y
	add	x2, x0, :lo12:y
	ldrsw	x3, [sp, 36]
	ldrsw	x4, [sp, 28]
	ldrsw	x1, [sp, 32]
	mov	x0, 32320
	movk	x0, 0x5, lsl 16
	mul	x4, x4, x0
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x1, x0, 4
	sub	x1, x1, x0
	lsl	x0, x1, 3
	mov	x1, x0
	add	x0, x4, x1
	add	x0, x0, x3
	str	wzr, [x2, x0, lsl 2]
	ldr	w0, [sp, 36]
	add	w0, w0, 1
	str	w0, [sp, 36]
.L4:
	ldr	w1, [sp, 36]
	ldr	w0, [sp, 40]
	cmp	w1, w0
	blt	.L5
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L3:
	ldr	w1, [sp, 32]
	ldr	w0, [sp, 40]
	cmp	w1, w0
	blt	.L6
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L2:
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 40]
	cmp	w1, w0
	blt	.L7
	mov	w0, 1
	str	w0, [sp, 28]
	mov	w0, 1
	str	w0, [sp, 32]
	mov	w0, 1
	str	w0, [sp, 36]
	b	.L8
.L13:
	mov	w0, 1
	str	w0, [sp, 32]
	mov	w0, 1
	str	w0, [sp, 36]
	b	.L9
.L12:
	mov	w0, 1
	str	w0, [sp, 36]
	b	.L10
.L11:
	ldr	w0, [sp, 28]
	sub	w1, w0, #1
	adrp	x0, x
	add	x2, x0, :lo12:x
	ldrsw	x3, [sp, 36]
	sxtw	x4, w1
	ldrsw	x1, [sp, 32]
	mov	x0, 32320
	movk	x0, 0x5, lsl 16
	mul	x4, x4, x0
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x1, x0, 4
	sub	x1, x1, x0
	lsl	x0, x1, 3
	mov	x1, x0
	add	x0, x4, x1
	add	x0, x0, x3
	ldr	w2, [x2, x0, lsl 2]
	ldr	w0, [sp, 28]
	add	w1, w0, 1
	adrp	x0, x
	add	x3, x0, :lo12:x
	ldrsw	x4, [sp, 36]
	sxtw	x5, w1
	ldrsw	x1, [sp, 32]
	mov	x0, 32320
	movk	x0, 0x5, lsl 16
	mul	x5, x5, x0
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x1, x0, 4
	sub	x1, x1, x0
	lsl	x0, x1, 3
	mov	x1, x0
	add	x0, x5, x1
	add	x0, x0, x4
	ldr	w0, [x3, x0, lsl 2]
	add	w2, w2, w0
	ldr	w0, [sp, 32]
	sub	w1, w0, #1
	adrp	x0, x
	add	x3, x0, :lo12:x
	ldrsw	x4, [sp, 36]
	ldrsw	x5, [sp, 28]
	sxtw	x1, w1
	mov	x0, 32320
	movk	x0, 0x5, lsl 16
	mul	x5, x5, x0
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x1, x0, 4
	sub	x1, x1, x0
	lsl	x0, x1, 3
	mov	x1, x0
	add	x0, x5, x1
	add	x0, x0, x4
	ldr	w0, [x3, x0, lsl 2]
	add	w2, w2, w0
	ldr	w0, [sp, 32]
	add	w1, w0, 1
	adrp	x0, x
	add	x3, x0, :lo12:x
	ldrsw	x4, [sp, 36]
	ldrsw	x5, [sp, 28]
	sxtw	x1, w1
	mov	x0, 32320
	movk	x0, 0x5, lsl 16
	mul	x5, x5, x0
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x1, x0, 4
	sub	x1, x1, x0
	lsl	x0, x1, 3
	mov	x1, x0
	add	x0, x5, x1
	add	x0, x0, x4
	ldr	w0, [x3, x0, lsl 2]
	add	w2, w2, w0
	ldr	w0, [sp, 36]
	sub	w1, w0, #1
	adrp	x0, x
	add	x3, x0, :lo12:x
	sxtw	x4, w1
	ldrsw	x5, [sp, 28]
	ldrsw	x1, [sp, 32]
	mov	x0, 32320
	movk	x0, 0x5, lsl 16
	mul	x5, x5, x0
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x1, x0, 4
	sub	x1, x1, x0
	lsl	x0, x1, 3
	mov	x1, x0
	add	x0, x5, x1
	add	x0, x0, x4
	ldr	w0, [x3, x0, lsl 2]
	add	w2, w2, w0
	ldr	w0, [sp, 36]
	add	w1, w0, 1
	adrp	x0, x
	add	x3, x0, :lo12:x
	sxtw	x4, w1
	ldrsw	x5, [sp, 28]
	ldrsw	x1, [sp, 32]
	mov	x0, 32320
	movk	x0, 0x5, lsl 16
	mul	x5, x5, x0
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x1, x0, 4
	sub	x1, x1, x0
	lsl	x0, x1, 3
	mov	x1, x0
	add	x0, x5, x1
	add	x0, x0, x4
	ldr	w0, [x3, x0, lsl 2]
	add	w2, w2, w0
	ldr	w0, [sp, 28]
	sub	w5, w0, #1
	ldr	w0, [sp, 32]
	sub	w1, w0, #1
	ldr	w0, [sp, 36]
	sub	w4, w0, #1
	adrp	x0, x
	add	x3, x0, :lo12:x
	sxtw	x4, w4
	sxtw	x5, w5
	sxtw	x1, w1
	mov	x0, 32320
	movk	x0, 0x5, lsl 16
	mul	x5, x5, x0
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x1, x0, 4
	sub	x1, x1, x0
	lsl	x0, x1, 3
	mov	x1, x0
	add	x0, x5, x1
	add	x0, x0, x4
	ldr	w0, [x3, x0, lsl 2]
	add	w1, w2, w0
	ldr	w0, [sp, 44]
	sdiv	w3, w1, w0
	adrp	x0, x
	add	x2, x0, :lo12:x
	ldrsw	x4, [sp, 36]
	ldrsw	x5, [sp, 28]
	ldrsw	x1, [sp, 32]
	mov	x0, 32320
	movk	x0, 0x5, lsl 16
	mul	x5, x5, x0
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x1, x0, 4
	sub	x1, x1, x0
	lsl	x0, x1, 3
	mov	x1, x0
	add	x0, x5, x1
	add	x0, x0, x4
	str	w3, [x2, x0, lsl 2]
	ldr	w0, [sp, 36]
	add	w0, w0, 1
	str	w0, [sp, 36]
.L10:
	ldr	w0, [sp, 40]
	sub	w0, w0, #1
	ldr	w1, [sp, 36]
	cmp	w1, w0
	blt	.L11
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L9:
	ldr	w0, [sp, 40]
	sub	w0, w0, #1
	ldr	w1, [sp, 32]
	cmp	w1, w0
	blt	.L12
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L8:
	ldr	w0, [sp, 40]
	sub	w0, w0, #1
	ldr	w1, [sp, 28]
	cmp	w1, w0
	blt	.L13
	bl	stoptime
	adrp	x0, x
	add	x1, x0, :lo12:x
	ldr	w0, [sp, 40]
	bl	putarray
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	mov	w2, w0
	ldr	w0, [sp, 40]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	sxtw	x1, w0
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x1, x0, 4
	sub	x1, x1, x0
	lsl	x0, x1, 5
	mov	x1, x0
	sxtw	x2, w2
	mov	x0, 63744
	movk	x0, 0x15, lsl 16
	mul	x0, x2, x0
	add	x1, x1, x0
	adrp	x0, x
	add	x0, x0, :lo12:x
	add	x0, x1, x0
	mov	x1, x0
	ldr	w0, [sp, 40]
	bl	putarray
	ldr	w0, [sp, 28]
	sub	w2, w0, #1
	ldr	w0, [sp, 32]
	sub	w0, w0, #1
	sxtw	x1, w0
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x1, x0, 4
	sub	x1, x1, x0
	lsl	x0, x1, 5
	mov	x1, x0
	sxtw	x2, w2
	mov	x0, 63744
	movk	x0, 0x15, lsl 16
	mul	x0, x2, x0
	add	x1, x1, x0
	adrp	x0, x
	add	x0, x0, :lo12:x
	add	x0, x1, x0
	mov	x1, x0
	ldr	w0, [sp, 40]
	bl	putarray
	mov	w0, 0
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
