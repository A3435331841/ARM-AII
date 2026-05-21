	.arch armv8-a
	.file	"28_side_effect2.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z1fii
	.type	_Z1fii, %function
_Z1fii:
.LFB0:
	.cfi_startproc
	adrp	x2, .LANCHOR0
	cmp	w0, w1
	ccmp	w0, 19, 0, lt
	add	x1, x2, :lo12:.LANCHOR0
	ldr	w3, [x2, #:lo12:.LANCHOR0]
	add	w3, w3, 1
	str	w3, [x2, #:lo12:.LANCHOR0]
	bgt	.L4
	add	x2, x1, 8
	mov	w3, 1
	str	w3, [x2, w0, sxtw 2]
	cbnz	w0, .L3
	ldr	w0, [x1, 8]
	ret
	.p2align 2,,3
.L3:
	sub	w0, w0, #1
	ldr	w0, [x2, w0, sxtw 2]
	ret
	.p2align 2,,3
.L4:
	mov	w0, 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z1fii, .-_Z1fii
	.align	2
	.p2align 4,,11
	.global	_Z1gii
	.type	_Z1gii, %function
_Z1gii:
.LFB1:
	.cfi_startproc
	adrp	x2, .LANCHOR0
	cmp	w0, w1
	ccmp	w0, 19, 0, lt
	add	x1, x2, :lo12:.LANCHOR0
	ldr	w3, [x2, #:lo12:.LANCHOR0]
	add	w3, w3, 2
	str	w3, [x2, #:lo12:.LANCHOR0]
	bgt	.L9
	add	x2, x1, 8
	str	wzr, [x2, w0, sxtw 2]
	cbnz	w0, .L8
	ldr	w0, [x1, 8]
	ret
	.p2align 2,,3
.L8:
	sub	w0, w0, #1
	ldr	w0, [x2, w0, sxtw 2]
	ret
	.p2align 2,,3
.L9:
	mov	w0, 1
	ret
	.cfi_endproc
.LFE1:
	.size	_Z1gii, .-_Z1gii
	.align	2
	.p2align 4,,11
	.global	_Z1hi
	.type	_Z1hi, %function
_Z1hi:
.LFB2:
	.cfi_startproc
	adrp	x1, .LANCHOR0
	add	x3, x1, :lo12:.LANCHOR0
	ldr	w2, [x1, #:lo12:.LANCHOR0]
	add	w2, w2, 3
	str	w2, [x1, #:lo12:.LANCHOR0]
	cmp	w0, 19
	bhi	.L12
	add	x3, x3, 8
	ldr	w0, [x3, w0, sxtw 2]
	ret
	.p2align 2,,3
.L12:
	mov	w0, 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z1hi, .-_Z1hi
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	w6, 1
	adrp	x7, .LANCHOR0
	mov	x29, sp
	mov	w8, w6
	add	x4, x7, :lo12:.LANCHOR0
	mov	w5, 0
	b	.L19
	.p2align 2,,3
.L52:
	add	w5, w5, 1
	add	w6, w6, 1
.L19:
	ldr	w0, [x4]
	add	w1, w0, 1
	str	w1, [x4]
	cbz	w5, .L52
	add	w1, w0, 2
	str	w1, [x4]
	str	w8, [x4, 8]
	cmp	w5, 1
	beq	.L52
	add	w0, w0, 3
	str	w0, [x4]
	str	w8, [x4, 12]
	cmp	w5, 2
	beq	.L52
	str	w8, [x4, 16]
	mov	w1, w5
	mov	w0, 3
	bl	_Z1fii
	cbnz	w0, .L150
.L16:
	cmp	w6, 20
	bne	.L52
	add	x4, x7, :lo12:.LANCHOR0
	mov	w6, 1
	mov	w5, 0
	b	.L18
	.p2align 2,,3
.L24:
	add	w5, w5, 1
	add	w6, w6, 1
.L18:
	ldr	w0, [x4]
	add	w1, w0, 2
	str	w1, [x4]
	cbz	w5, .L24
	add	w1, w0, 4
	str	w1, [x4]
	str	wzr, [x4, 8]
	cmp	w5, 1
	beq	.L24
	add	w0, w0, 6
	str	w0, [x4]
	str	wzr, [x4, 12]
	cmp	w5, 2
	beq	.L24
	str	wzr, [x4, 16]
	mov	w1, w5
	mov	w0, 3
	bl	_Z1gii
	cbz	w0, .L151
.L22:
	ldr	w1, [x4]
	cmp	w6, 20
	bne	.L24
	add	x4, x4, 8
	add	x6, x7, :lo12:.LANCHOR0
	mov	w0, 2
	mov	w3, 1
	b	.L25
	.p2align 2,,3
.L153:
	ldr	w5, [x6, 8]
	cbz	w5, .L152
.L27:
	add	x4, x4, 4
	add	w0, w0, 1
	mov	w1, w2
.L25:
	str	w3, [x4]
	add	w2, w1, 1
	cmp	w0, 2
	beq	.L153
	ldr	w5, [x4, -4]
	cbz	w5, .L29
	cmp	w0, 20
	bne	.L27
.L29:
	add	x0, x7, :lo12:.LANCHOR0
	add	w2, w1, 4
	str	w2, [x7, #:lo12:.LANCHOR0]
	add	x3, x0, 8
	ldr	w2, [x0, 8]
	cbz	w2, .L33
	ldr	w0, [x3, 4]
	add	w1, w1, 7
	str	w1, [x7, #:lo12:.LANCHOR0]
	cbz	w0, .L33
.L34:
	add	x0, x7, :lo12:.LANCHOR0
	ldr	w1, [x7, #:lo12:.LANCHOR0]
	add	x0, x0, 8
	add	w3, w1, 3
	str	w3, [x7, #:lo12:.LANCHOR0]
	ldr	w3, [x0, 16]
	cbz	w3, .L36
	ldr	w4, [x0, 20]
	add	w5, w1, 6
	str	w5, [x7, #:lo12:.LANCHOR0]
	cbz	w4, .L38
	ldr	w4, [x0, 24]
	add	w5, w1, 9
	str	w5, [x7, #:lo12:.LANCHOR0]
	cbnz	w4, .L38
	ldr	w0, [x0, 28]
	add	w1, w1, 12
	str	w1, [x7, #:lo12:.LANCHOR0]
	cbz	w0, .L38
	.p2align 3,,7
.L36:
	add	x0, x7, :lo12:.LANCHOR0
	ldr	w1, [x7, #:lo12:.LANCHOR0]
	add	x0, x0, 8
	add	w4, w1, 3
	str	w4, [x7, #:lo12:.LANCHOR0]
	ldr	w4, [x0, 36]
	cbz	w4, .L43
	ldr	w0, [x0, 40]
	add	w1, w1, 6
	str	w1, [x7, #:lo12:.LANCHOR0]
	cbnz	w0, .L43
.L44:
	ldr	w0, [x7, #:lo12:.LANCHOR0]
	add	x1, x7, :lo12:.LANCHOR0
	cbnz	w2, .L45
	add	w0, w0, 3
	str	w0, [x7, #:lo12:.LANCHOR0]
.L48:
	add	x0, x7, :lo12:.LANCHOR0
	ldr	w1, [x7, #:lo12:.LANCHOR0]
	add	x0, x0, 8
	add	w2, w1, 3
	str	w2, [x7, #:lo12:.LANCHOR0]
	ldr	w2, [x0, 20]
	cbz	w2, .L154
.L46:
	mov	w1, 1
.L49:
	ldr	w0, [x7, #:lo12:.LANCHOR0]
	add	w0, w1, w0
	bl	putint
	mov	w0, 0
	ldp	x29, x30, [sp], 16
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
.L152:
	.cfi_restore_state
	add	w1, w1, 4
	mov	w2, 0
	str	w1, [x6]
	.p2align 3,,7
.L33:
	add	x1, x7, :lo12:.LANCHOR0
	ldr	w0, [x7, #:lo12:.LANCHOR0]
	add	w3, w0, 3
	add	w0, w0, 6
	ldr	w1, [x1, 16]
	cmp	w1, 0
	csel	w0, w0, w3, ne
	str	w0, [x7, #:lo12:.LANCHOR0]
	b	.L34
	.p2align 2,,3
.L43:
	add	x0, x7, :lo12:.LANCHOR0
	ldr	w1, [x7, #:lo12:.LANCHOR0]
	add	x0, x0, 8
	add	w4, w1, 3
	str	w4, [x7, #:lo12:.LANCHOR0]
	ldr	w4, [x0, 44]
	cbz	w4, .L44
	ldr	w4, [x0, 48]
	add	w5, w1, 6
	str	w5, [x7, #:lo12:.LANCHOR0]
	cbz	w4, .L44
	ldr	w4, [x0, 52]
	add	w5, w1, 9
	str	w5, [x7, #:lo12:.LANCHOR0]
	cbz	w4, .L44
	ldr	w5, [x0, 56]
	add	w4, w1, 12
	add	w0, w1, 15
	cmp	w5, 0
	csel	w0, w0, w4, ne
	str	w0, [x7, #:lo12:.LANCHOR0]
	b	.L44
.L45:
	add	w2, w0, 6
	str	w2, [x7, #:lo12:.LANCHOR0]
	ldr	w2, [x1, 16]
	add	x1, x1, 8
	cbz	w2, .L48
	ldr	w1, [x1, 12]
	add	w2, w0, 9
	str	w2, [x7, #:lo12:.LANCHOR0]
	cbnz	w1, .L48
	add	w0, w0, 12
	str	w0, [x7, #:lo12:.LANCHOR0]
	cbnz	w3, .L48
	b	.L46
.L154:
	ldr	w2, [x0, 24]
	add	w3, w1, 6
	str	w3, [x7, #:lo12:.LANCHOR0]
	cbz	w2, .L51
	ldr	w0, [x0, 28]
	add	w1, w1, 9
	str	w1, [x7, #:lo12:.LANCHOR0]
	cbz	w0, .L46
.L51:
	add	x0, x7, :lo12:.LANCHOR0
	ldr	w1, [x7, #:lo12:.LANCHOR0]
	add	w1, w1, 3
	str	w1, [x7, #:lo12:.LANCHOR0]
	ldr	w0, [x0, 40]
	cmp	w0, 0
	cset	w1, ne
	b	.L49
.L38:
	ldr	w0, [x7, #:lo12:.LANCHOR0]
	add	w0, w0, 3
	str	w0, [x7, #:lo12:.LANCHOR0]
	b	.L36
.L151:
	mov	w1, w5
	mov	w0, 4
	bl	_Z1gii
	cbnz	w0, .L22
	mov	w1, w5
	mov	w0, 5
	bl	_Z1gii
	cbnz	w0, .L22
	mov	w1, w5
	mov	w0, 6
	bl	_Z1gii
	cbnz	w0, .L22
	mov	w1, w5
	mov	w0, 7
	bl	_Z1gii
	cbnz	w0, .L22
	mov	w1, w5
	mov	w0, 8
	bl	_Z1gii
	cbnz	w0, .L22
	mov	w1, w5
	mov	w0, 9
	bl	_Z1gii
	cbnz	w0, .L22
	mov	w1, w5
	mov	w0, 10
	bl	_Z1gii
	cbnz	w0, .L22
	mov	w1, w5
	mov	w0, 11
	bl	_Z1gii
	cbnz	w0, .L22
	mov	w1, w5
	mov	w0, 12
	bl	_Z1gii
	cbnz	w0, .L22
	mov	w1, w5
	mov	w0, 13
	bl	_Z1gii
	cbnz	w0, .L22
	mov	w1, w5
	mov	w0, 14
	bl	_Z1gii
	cbnz	w0, .L22
	mov	w1, w5
	mov	w0, 15
	bl	_Z1gii
	cbnz	w0, .L22
	mov	w1, w5
	mov	w0, 16
	bl	_Z1gii
	cbnz	w0, .L22
	mov	w1, w5
	mov	w0, 17
	bl	_Z1gii
	cbnz	w0, .L22
	mov	w1, w5
	mov	w0, 18
	bl	_Z1gii
	cbnz	w0, .L22
	mov	w1, w5
	mov	w0, 19
	bl	_Z1gii
	b	.L22
.L150:
	mov	w1, w5
	mov	w0, 4
	bl	_Z1fii
	cbz	w0, .L16
	mov	w1, w5
	mov	w0, 5
	bl	_Z1fii
	cbz	w0, .L16
	mov	w1, w5
	mov	w0, 6
	bl	_Z1fii
	cbz	w0, .L16
	mov	w1, w5
	mov	w0, 7
	bl	_Z1fii
	cbz	w0, .L16
	mov	w1, w5
	mov	w0, 8
	bl	_Z1fii
	cbz	w0, .L16
	mov	w1, w5
	mov	w0, 9
	bl	_Z1fii
	cbz	w0, .L16
	mov	w1, w5
	mov	w0, 10
	bl	_Z1fii
	cbz	w0, .L16
	mov	w1, w5
	mov	w0, 11
	bl	_Z1fii
	cbz	w0, .L16
	mov	w1, w5
	mov	w0, 12
	bl	_Z1fii
	cbz	w0, .L16
	mov	w1, w5
	mov	w0, 13
	bl	_Z1fii
	cbz	w0, .L16
	mov	w1, w5
	mov	w0, 14
	bl	_Z1fii
	cbz	w0, .L16
	mov	w1, w5
	mov	w0, 15
	bl	_Z1fii
	cbz	w0, .L16
	mov	w1, w5
	mov	w0, 16
	bl	_Z1fii
	cbz	w0, .L16
	mov	w1, w5
	mov	w0, 17
	bl	_Z1fii
	cbz	w0, .L16
	mov	w1, w5
	mov	w0, 18
	bl	_Z1fii
	cbz	w0, .L16
	mov	w1, w5
	mov	w0, 19
	bl	_Z1fii
	b	.L16
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.global	array
	.global	sum
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	sum, %object
	.size	sum, 4
sum:
	.zero	4
	.zero	4
	.type	array, %object
	.size	array, 80
array:
	.zero	80
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
