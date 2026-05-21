	.arch armv8-a
	.file	"03_sort1.cpp"
	.text
	.section	.rodata
	.align	2
	.type	_ZL4base, %object
	.size	_ZL4base, 4
_ZL4base:
	.word	16
	.text
	.align	2
	.global	_Z9getMaxNumiPi
	.type	_Z9getMaxNumiPi, %function
_Z9getMaxNumiPi:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	w0, [sp, 12]
	str	x1, [sp]
	str	wzr, [sp, 24]
	str	wzr, [sp, 28]
	b	.L2
.L4:
	ldrsw	x0, [sp, 28]
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w0, [x0]
	ldr	w1, [sp, 24]
	cmp	w1, w0
	bge	.L3
	ldrsw	x0, [sp, 28]
	lsl	x0, x0, 2
	ldr	x1, [sp]
	add	x0, x1, x0
	ldr	w0, [x0]
	str	w0, [sp, 24]
.L3:
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L2:
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 12]
	cmp	w1, w0
	blt	.L4
	ldr	w0, [sp, 24]
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z9getMaxNumiPi, .-_Z9getMaxNumiPi
	.align	2
	.global	_Z9getNumPosii
	.type	_Z9getNumPosii, %function
_Z9getNumPosii:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	w0, [sp, 12]
	str	w1, [sp, 8]
	mov	w0, 1
	str	w0, [sp, 28]
	str	wzr, [sp, 24]
	b	.L7
.L8:
	ldr	w0, [sp, 12]
	add	w1, w0, 15
	cmp	w0, 0
	csel	w0, w1, w0, lt
	asr	w0, w0, 4
	str	w0, [sp, 12]
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L7:
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 8]
	cmp	w1, w0
	blt	.L8
	ldr	w0, [sp, 12]
	negs	w1, w0
	and	w0, w0, 15
	and	w1, w1, 15
	csneg	w0, w0, w1, mi
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z9getNumPosii, .-_Z9getNumPosii
	.align	2
	.global	_Z9radixSortiPiii
	.type	_Z9radixSortiPiii, %function
_Z9radixSortiPiii:
.LFB2:
	.cfi_startproc
	sub	sp, sp, #288
	.cfi_def_cfa_offset 288
	stp	x29, x30, [sp, 256]
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	add	x29, sp, 256
	stp	x19, x20, [sp, 272]
	.cfi_offset 19, -16
	.cfi_offset 20, -8
	str	w0, [sp, 28]
	str	x1, [sp, 16]
	str	w2, [sp, 24]
	str	w3, [sp, 12]
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 248]
	mov	x1, 0
	add	x0, sp, 56
	movi	v0.4s, 0
	stp	q0, q0, [x0]
	stp	q0, q0, [x0, 32]
	add	x0, sp, 120
	movi	v0.4s, 0
	stp	q0, q0, [x0]
	stp	q0, q0, [x0, 32]
	add	x0, sp, 184
	movi	v0.4s, 0
	stp	q0, q0, [x0]
	stp	q0, q0, [x0, 32]
	ldr	w0, [sp, 28]
	cmn	w0, #1
	beq	.L29
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	ldr	w1, [sp, 12]
	cmp	w1, w0
	ble	.L29
	ldr	w0, [sp, 24]
	str	w0, [sp, 40]
	b	.L14
.L15:
	ldrsw	x0, [sp, 40]
	lsl	x0, x0, 2
	ldr	x1, [sp, 16]
	add	x0, x1, x0
	ldr	w0, [x0]
	ldr	w1, [sp, 28]
	bl	_Z9getNumPosii
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x1, sp, 184
	ldr	w0, [x1, x0]
	add	w19, w0, 1
	ldrsw	x0, [sp, 40]
	lsl	x0, x0, 2
	ldr	x1, [sp, 16]
	add	x0, x1, x0
	ldr	w0, [x0]
	ldr	w1, [sp, 28]
	bl	_Z9getNumPosii
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x1, sp, 184
	str	w19, [x1, x0]
	ldr	w0, [sp, 40]
	add	w0, w0, 1
	str	w0, [sp, 40]
.L14:
	ldr	w1, [sp, 40]
	ldr	w0, [sp, 12]
	cmp	w1, w0
	blt	.L15
	ldr	w0, [sp, 24]
	str	w0, [sp, 56]
	ldr	w1, [sp, 184]
	ldr	w0, [sp, 24]
	add	w0, w1, w0
	str	w0, [sp, 120]
	mov	w0, 1
	str	w0, [sp, 40]
	b	.L16
.L17:
	ldr	w0, [sp, 40]
	sub	w0, w0, #1
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x1, sp, 120
	ldr	w2, [x1, x0]
	ldrsw	x0, [sp, 40]
	lsl	x0, x0, 2
	add	x1, sp, 56
	str	w2, [x1, x0]
	ldrsw	x0, [sp, 40]
	lsl	x0, x0, 2
	add	x1, sp, 56
	ldr	w1, [x1, x0]
	ldrsw	x0, [sp, 40]
	lsl	x0, x0, 2
	add	x2, sp, 184
	ldr	w0, [x2, x0]
	add	w2, w1, w0
	ldrsw	x0, [sp, 40]
	lsl	x0, x0, 2
	add	x1, sp, 120
	str	w2, [x1, x0]
	ldr	w0, [sp, 40]
	add	w0, w0, 1
	str	w0, [sp, 40]
.L16:
	ldr	w0, [sp, 40]
	cmp	w0, 15
	ble	.L17
	str	wzr, [sp, 40]
	b	.L18
.L22:
	ldrsw	x0, [sp, 40]
	lsl	x0, x0, 2
	add	x1, sp, 56
	ldr	w0, [x1, x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 16]
	add	x0, x1, x0
	ldr	w0, [x0]
	str	w0, [sp, 44]
	b	.L20
.L21:
	ldr	w0, [sp, 44]
	str	w0, [sp, 52]
	ldr	x19, [sp, 16]
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 52]
	bl	_Z9getNumPosii
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x1, sp, 56
	ldr	w0, [x1, x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x0, x19, x0
	ldr	w0, [x0]
	str	w0, [sp, 44]
	ldr	w19, [sp, 52]
	ldr	x20, [sp, 16]
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 52]
	bl	_Z9getNumPosii
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x1, sp, 56
	ldr	w0, [x1, x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x0, x20, x0
	str	w19, [x0]
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 52]
	bl	_Z9getNumPosii
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x1, sp, 56
	ldr	w0, [x1, x0]
	add	w19, w0, 1
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 52]
	bl	_Z9getNumPosii
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x1, sp, 56
	str	w19, [x1, x0]
.L20:
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 44]
	bl	_Z9getNumPosii
	mov	w1, w0
	ldr	w0, [sp, 40]
	cmp	w0, w1
	cset	w0, ne
	and	w0, w0, 255
	cmp	w0, 0
	bne	.L21
	ldrsw	x0, [sp, 40]
	lsl	x0, x0, 2
	add	x1, sp, 56
	ldr	w0, [x1, x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 16]
	add	x0, x1, x0
	ldr	w1, [sp, 44]
	str	w1, [x0]
	ldrsw	x0, [sp, 40]
	lsl	x0, x0, 2
	add	x1, sp, 56
	ldr	w0, [x1, x0]
	add	w2, w0, 1
	ldrsw	x0, [sp, 40]
	lsl	x0, x0, 2
	add	x1, sp, 56
	str	w2, [x1, x0]
.L19:
	ldrsw	x0, [sp, 40]
	lsl	x0, x0, 2
	add	x1, sp, 56
	ldr	w1, [x1, x0]
	ldrsw	x0, [sp, 40]
	lsl	x0, x0, 2
	add	x2, sp, 120
	ldr	w0, [x2, x0]
	cmp	w1, w0
	blt	.L22
	ldr	w0, [sp, 40]
	add	w0, w0, 1
	str	w0, [sp, 40]
.L18:
	ldr	w0, [sp, 40]
	cmp	w0, 15
	ble	.L19
	ldr	w0, [sp, 24]
	str	w0, [sp, 48]
	ldr	w0, [sp, 24]
	str	w0, [sp, 56]
	ldr	w1, [sp, 184]
	ldr	w0, [sp, 24]
	add	w0, w1, w0
	str	w0, [sp, 120]
	str	wzr, [sp, 48]
	b	.L24
.L26:
	ldr	w0, [sp, 48]
	cmp	w0, 0
	ble	.L25
	ldr	w0, [sp, 48]
	sub	w0, w0, #1
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x1, sp, 120
	ldr	w2, [x1, x0]
	ldrsw	x0, [sp, 48]
	lsl	x0, x0, 2
	add	x1, sp, 56
	str	w2, [x1, x0]
	ldrsw	x0, [sp, 48]
	lsl	x0, x0, 2
	add	x1, sp, 56
	ldr	w1, [x1, x0]
	ldrsw	x0, [sp, 48]
	lsl	x0, x0, 2
	add	x2, sp, 184
	ldr	w0, [x2, x0]
	add	w2, w1, w0
	ldrsw	x0, [sp, 48]
	lsl	x0, x0, 2
	add	x1, sp, 120
	str	w2, [x1, x0]
.L25:
	ldr	w0, [sp, 28]
	sub	w4, w0, #1
	ldrsw	x0, [sp, 48]
	lsl	x0, x0, 2
	add	x1, sp, 56
	ldr	w2, [x1, x0]
	ldrsw	x0, [sp, 48]
	lsl	x0, x0, 2
	add	x1, sp, 120
	ldr	w0, [x1, x0]
	mov	w3, w0
	ldr	x1, [sp, 16]
	mov	w0, w4
	bl	_Z9radixSortiPiii
	ldr	w0, [sp, 48]
	add	w0, w0, 1
	str	w0, [sp, 48]
.L24:
	ldr	w0, [sp, 48]
	cmp	w0, 15
	ble	.L26
	b	.L10
.L29:
	nop
.L10:
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 248]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	beq	.L28
	bl	__stack_chk_fail
.L28:
	ldp	x19, x20, [sp, 272]
	ldp	x29, x30, [sp, 256]
	add	sp, sp, 288
	.cfi_restore 29
	.cfi_restore 30
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z9radixSortiPiii, .-_Z9radixSortiPiii
	.global	a
	.bss
	.align	3
	.type	a, %object
	.size	a, 120000040
a:
	.zero	120000040
	.global	ans
	.align	2
	.type	ans, %object
	.size	ans, 4
ans:
	.zero	4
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
	adrp	x0, a
	add	x0, x0, :lo12:a
	bl	getarray
	str	w0, [sp, 28]
	bl	starttime
	ldr	w3, [sp, 28]
	mov	w2, 0
	adrp	x0, a
	add	x1, x0, :lo12:a
	mov	w0, 9
	bl	_Z9radixSortiPiii
	str	wzr, [sp, 24]
	b	.L31
.L32:
	adrp	x0, a
	add	x0, x0, :lo12:a
	ldrsw	x1, [sp, 24]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 24]
	add	w1, w1, 2
	sdiv	w2, w0, w1
	mul	w1, w2, w1
	sub	w1, w0, w1
	ldr	w0, [sp, 24]
	mul	w1, w1, w0
	adrp	x0, ans
	add	x0, x0, :lo12:ans
	ldr	w0, [x0]
	add	w0, w1, w0
	add	w1, w0, 3
	adrp	x0, ans
	add	x0, x0, :lo12:ans
	str	w1, [x0]
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L31:
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	blt	.L32
	adrp	x0, ans
	add	x0, x0, :lo12:ans
	ldr	w0, [x0]
	cmp	w0, 0
	bge	.L33
	adrp	x0, ans
	add	x0, x0, :lo12:ans
	ldr	w0, [x0]
	neg	w1, w0
	adrp	x0, ans
	add	x0, x0, :lo12:ans
	str	w1, [x0]
.L33:
	bl	stoptime
	adrp	x0, ans
	add	x0, x0, :lo12:ans
	ldr	w0, [x0]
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
.LFE3:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
