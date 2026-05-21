	.arch armv8-a
	.file	"many_mat_cal-3.cpp"
	.text
	.global	A
	.bss
	.align	3
	.type	A, %object
	.size	A, 4194304
A:
	.zero	4194304
	.global	B
	.align	3
	.type	B, %object
	.size	B, 4194304
B:
	.zero	4194304
	.global	C
	.align	3
	.type	C, %object
	.size	C, 4194304
C:
	.zero	4194304
	.text
	.align	2
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -80]!
	.cfi_def_cfa_offset 80
	.cfi_offset 29, -80
	.cfi_offset 30, -72
	mov	x29, sp
	bl	getint
	str	w0, [sp, 68]
	bl	getint
	str	w0, [sp, 72]
	str	wzr, [sp, 24]
	b	.L2
.L4:
	ldr	w0, [sp, 68]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	mov	w1, w0
	ldr	w0, [sp, 24]
	cmp	w0, w1
	bge	.L3
	ldrsw	x0, [sp, 24]
	lsl	x1, x0, 12
	adrp	x0, A
	add	x0, x0, :lo12:A
	add	x0, x1, x0
	bl	getarray
.L3:
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L2:
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 68]
	cmp	w1, w0
	blt	.L4
	str	wzr, [sp, 24]
	b	.L5
.L7:
	ldr	w0, [sp, 68]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	mov	w1, w0
	ldr	w0, [sp, 24]
	cmp	w0, w1
	blt	.L6
	ldrsw	x0, [sp, 24]
	lsl	x1, x0, 12
	adrp	x0, B
	add	x0, x0, :lo12:B
	add	x0, x1, x0
	bl	getarray
.L6:
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L5:
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 68]
	cmp	w1, w0
	blt	.L7
	bl	starttime
	str	wzr, [sp, 24]
	b	.L8
.L12:
	ldr	w0, [sp, 68]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	mov	w1, w0
	ldr	w0, [sp, 24]
	cmp	w0, w1
	blt	.L9
	str	wzr, [sp, 28]
	b	.L10
.L11:
	adrp	x0, A
	add	x0, x0, :lo12:A
	ldrsw	x1, [sp, 28]
	ldrsw	x2, [sp, 24]
	lsl	x2, x2, 10
	add	x1, x2, x1
	mov	w2, -1
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L10:
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 68]
	cmp	w1, w0
	blt	.L11
.L9:
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L8:
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 68]
	cmp	w1, w0
	blt	.L12
	str	wzr, [sp, 24]
	b	.L13
.L17:
	ldr	w0, [sp, 68]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	mov	w1, w0
	ldr	w0, [sp, 24]
	cmp	w0, w1
	bge	.L14
	str	wzr, [sp, 32]
	b	.L15
.L16:
	adrp	x0, B
	add	x0, x0, :lo12:B
	ldrsw	x1, [sp, 32]
	ldrsw	x2, [sp, 24]
	lsl	x2, x2, 10
	add	x1, x2, x1
	mov	w2, -1
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L15:
	ldr	w1, [sp, 32]
	ldr	w0, [sp, 68]
	cmp	w1, w0
	blt	.L16
.L14:
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L13:
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 68]
	cmp	w1, w0
	blt	.L17
	str	wzr, [sp, 24]
	b	.L18
.L21:
	str	wzr, [sp, 36]
	b	.L19
.L20:
	adrp	x0, A
	add	x0, x0, :lo12:A
	ldrsw	x1, [sp, 36]
	ldrsw	x2, [sp, 24]
	lsl	x2, x2, 10
	add	x1, x2, x1
	ldr	w0, [x0, x1, lsl 2]
	lsl	w2, w0, 1
	adrp	x0, B
	add	x0, x0, :lo12:B
	ldrsw	x1, [sp, 36]
	ldrsw	x3, [sp, 24]
	lsl	x3, x3, 10
	add	x1, x3, x1
	ldr	w1, [x0, x1, lsl 2]
	mov	w0, w1
	lsl	w0, w0, 1
	add	w0, w0, w1
	add	w2, w2, w0
	adrp	x0, C
	add	x0, x0, :lo12:C
	ldrsw	x1, [sp, 36]
	ldrsw	x3, [sp, 24]
	lsl	x3, x3, 10
	add	x1, x3, x1
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 36]
	add	w0, w0, 1
	str	w0, [sp, 36]
.L19:
	ldr	w1, [sp, 36]
	ldr	w0, [sp, 68]
	cmp	w1, w0
	blt	.L20
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L18:
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 68]
	cmp	w1, w0
	blt	.L21
	str	wzr, [sp, 24]
	b	.L22
.L25:
	str	wzr, [sp, 40]
	b	.L23
.L24:
	adrp	x0, C
	add	x0, x0, :lo12:C
	ldrsw	x1, [sp, 40]
	ldrsw	x2, [sp, 24]
	lsl	x2, x2, 10
	add	x1, x2, x1
	ldr	w0, [x0, x1, lsl 2]
	str	w0, [sp, 76]
	ldr	w0, [sp, 76]
	mul	w0, w0, w0
	add	w0, w0, 7
	str	w0, [sp, 76]
	ldr	w0, [sp, 76]
	mov	w1, 21846
	movk	w1, 0x5555, lsl 16
	smull	x1, w0, w1
	lsr	x1, x1, 32
	asr	w0, w0, 31
	sub	w0, w1, w0
	str	w0, [sp, 76]
	adrp	x0, C
	add	x0, x0, :lo12:C
	ldrsw	x1, [sp, 40]
	ldrsw	x2, [sp, 24]
	lsl	x2, x2, 10
	add	x1, x2, x1
	ldr	w2, [sp, 76]
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 40]
	add	w0, w0, 1
	str	w0, [sp, 40]
.L23:
	ldr	w1, [sp, 40]
	ldr	w0, [sp, 68]
	cmp	w1, w0
	blt	.L24
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L22:
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 68]
	cmp	w1, w0
	blt	.L25
	str	wzr, [sp, 24]
	b	.L26
.L31:
	str	wzr, [sp, 44]
	b	.L27
.L30:
	str	wzr, [sp, 48]
	str	wzr, [sp, 52]
	b	.L28
.L29:
	adrp	x0, C
	add	x0, x0, :lo12:C
	ldrsw	x1, [sp, 48]
	ldrsw	x2, [sp, 24]
	lsl	x2, x2, 10
	add	x1, x2, x1
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, A
	add	x0, x0, :lo12:A
	ldrsw	x2, [sp, 44]
	ldrsw	x3, [sp, 48]
	lsl	x3, x3, 10
	add	x2, x3, x2
	ldr	w0, [x0, x2, lsl 2]
	mul	w0, w1, w0
	ldr	w1, [sp, 52]
	add	w0, w1, w0
	str	w0, [sp, 52]
	ldr	w0, [sp, 48]
	add	w0, w0, 1
	str	w0, [sp, 48]
.L28:
	ldr	w1, [sp, 48]
	ldr	w0, [sp, 68]
	cmp	w1, w0
	blt	.L29
	adrp	x0, A
	add	x0, x0, :lo12:A
	ldrsw	x1, [sp, 44]
	ldrsw	x2, [sp, 24]
	lsl	x2, x2, 10
	add	x1, x2, x1
	ldr	w2, [sp, 52]
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 44]
	add	w0, w0, 1
	str	w0, [sp, 44]
.L27:
	ldr	w1, [sp, 44]
	ldr	w0, [sp, 68]
	cmp	w1, w0
	blt	.L30
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L26:
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 68]
	cmp	w1, w0
	blt	.L31
	str	wzr, [sp, 56]
	str	wzr, [sp, 60]
	b	.L32
.L37:
	str	wzr, [sp, 24]
	b	.L33
.L36:
	str	wzr, [sp, 64]
	b	.L34
.L35:
	adrp	x0, A
	add	x0, x0, :lo12:A
	ldrsw	x1, [sp, 64]
	ldrsw	x2, [sp, 24]
	lsl	x2, x2, 10
	add	x1, x2, x1
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, A
	add	x0, x0, :lo12:A
	ldrsw	x2, [sp, 64]
	ldrsw	x3, [sp, 24]
	lsl	x3, x3, 10
	add	x2, x3, x2
	ldr	w0, [x0, x2, lsl 2]
	mul	w0, w1, w0
	ldr	w1, [sp, 56]
	add	w0, w1, w0
	str	w0, [sp, 56]
	ldr	w0, [sp, 64]
	add	w0, w0, 1
	str	w0, [sp, 64]
.L34:
	ldr	w1, [sp, 64]
	ldr	w0, [sp, 68]
	cmp	w1, w0
	blt	.L35
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L33:
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 68]
	cmp	w1, w0
	blt	.L36
	ldr	w0, [sp, 60]
	add	w0, w0, 1
	str	w0, [sp, 60]
.L32:
	ldr	w1, [sp, 60]
	ldr	w0, [sp, 72]
	cmp	w1, w0
	blt	.L37
	bl	stoptime
	ldr	w0, [sp, 56]
	bl	putint
	mov	w0, 10
	bl	putch
	mov	w0, 0
	ldp	x29, x30, [sp], 80
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
