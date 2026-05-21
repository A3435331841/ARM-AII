	.arch armv8-a
	.file	"61_sort_test7.cpp"
	.text
	.align	2
	.p2align 4,,11
	.type	_Z10merge_sortii.part.0, %function
_Z10merge_sortii.part.0:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	add	w20, w0, w1
	add	w19, w0, 1
	add	w20, w20, w20, lsr 31
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	mov	w21, w1
	asr	w20, w20, 1
	stp	x23, x24, [sp, 48]
	.cfi_offset 23, -16
	.cfi_offset 24, -8
	mov	w24, w0
	cmp	w20, w19
	ble	.L2
	mov	w1, w20
	bl	_Z10merge_sortii.part.0
.L2:
	add	w0, w20, 1
	cmp	w21, w0
	ble	.L3
	mov	w1, w21
	mov	w0, w20
	bl	_Z10merge_sortii.part.0
.L3:
	cmp	w24, w20
	ccmp	w21, w20, 4, lt
	ble	.L11
	sxtw	x2, w19
	adrp	x3, .LANCHOR0
	mov	w22, w20
	add	x3, x3, :lo12:.LANCHOR0
	mov	w19, w24
	sxtw	x6, w24
	sxtw	x5, w20
	.p2align 3,,7
.L7:
	ldr	w4, [x3, x6, lsl 2]
	add	x8, x3, x2, lsl 2
	ldr	w1, [x3, x5, lsl 2]
	mov	w23, w2
	cmp	w4, w1
	bge	.L5
.L18:
	str	w4, [x8, 396]
	add	w19, w19, 1
	cmp	w21, w22
	add	x2, x2, 1
	ccmp	w20, w19, 4, gt
	ble	.L4
	sxtw	x6, w19
	ldr	w1, [x3, x5, lsl 2]
	add	x8, x3, x2, lsl 2
	mov	w23, w2
	ldr	w4, [x3, x6, lsl 2]
	cmp	w4, w1
	blt	.L18
.L5:
	str	w1, [x8, 396]
	add	w22, w22, 1
	cmp	w20, w19
	add	x2, x2, 1
	ccmp	w21, w22, 4, gt
	ble	.L4
	sxtw	x5, w22
	b	.L7
	.p2align 2,,3
.L11:
	mov	w23, w24
	mov	w22, w20
	mov	w19, w24
	.p2align 3,,7
.L4:
	cmp	w20, w19
	ble	.L8
	sub	w2, w20, #1
	adrp	x1, .LANCHOR0
	add	w20, w23, w20
	add	x1, x1, :lo12:.LANCHOR0
	add	x0, x1, w23, sxtw 2
	sub	w2, w2, w19
	sub	w23, w20, w19
	add	x2, x2, 1
	add	x0, x0, 400
	add	x1, x1, w19, sxtw 2
	lsl	x2, x2, 2
	bl	memmove
.L8:
	cmp	w21, w22
	ble	.L9
	sub	w2, w21, #1
	adrp	x1, .LANCHOR0
	sub	w2, w2, w22
	add	x1, x1, :lo12:.LANCHOR0
	add	x2, x2, 1
	add	x23, x1, w23, sxtw 2
	add	x0, x23, 400
	add	x1, x1, w22, sxtw 2
	lsl	x2, x2, 2
	bl	memmove
.L9:
	cmp	w24, w21
	bge	.L1
	sub	w2, w21, #1
	sbfiz	x3, x24, 2, 32
	sub	w2, w2, w24
	add	x1, x3, 400
	ldp	x19, x20, [sp, 16]
	add	x2, x2, 1
	ldp	x21, x22, [sp, 32]
	adrp	x0, .LANCHOR0
	ldp	x23, x24, [sp, 48]
	add	x0, x0, :lo12:.LANCHOR0
	ldp	x29, x30, [sp], 64
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	add	x1, x0, x1
	lsl	x2, x2, 2
	add	x0, x0, x3
	b	memmove
	.p2align 2,,3
.L1:
	.cfi_restore_state
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z10merge_sortii.part.0, .-_Z10merge_sortii.part.0
	.align	2
	.p2align 4,,11
	.global	_Z10merge_sortii
	.type	_Z10merge_sortii, %function
_Z10merge_sortii:
.LFB0:
	.cfi_startproc
	add	w2, w0, 1
	cmp	w2, w1
	blt	.L21
	ret
	.p2align 2,,3
.L21:
	b	_Z10merge_sortii.part.0
	.cfi_endproc
.LFE0:
	.size	_Z10merge_sortii, .-_Z10merge_sortii
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -16
	.cfi_offset 20, -8
	adrp	x20, .LANCHOR0
	add	x0, x20, :lo12:.LANCHOR0
	bl	getarray
	mov	w19, w0
	cmp	w0, 1
	ble	.L23
	mov	w1, w0
	mov	w0, 0
	bl	_Z10merge_sortii.part.0
.L23:
	add	x1, x20, :lo12:.LANCHOR0
	mov	w0, w19
	bl	putarray
	mov	w0, 0
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.global	buf
	.bss
	.align	4
	.set	.LANCHOR0,. + 0
	.type	buf, %object
	.size	buf, 800
buf:
	.zero	800
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
