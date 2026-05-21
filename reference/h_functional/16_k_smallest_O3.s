	.arch armv8-a
	.file	"16_k_smallest.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z4swapii
	.type	_Z4swapii, %function
_Z4swapii:
.LFB0:
	.cfi_startproc
	sxtw	x1, w1
	adrp	x2, .LANCHOR0
	add	x2, x2, :lo12:.LANCHOR0
	sxtw	x0, w0
	ldr	w4, [x2, x1, lsl 2]
	ldr	w3, [x2, x0, lsl 2]
	str	w4, [x2, x0, lsl 2]
	str	w3, [x2, x1, lsl 2]
	ret
	.cfi_endproc
.LFE0:
	.size	_Z4swapii, .-_Z4swapii
	.align	2
	.p2align 4,,11
	.global	_Z9findPivotii
	.type	_Z9findPivotii, %function
_Z9findPivotii:
.LFB1:
	.cfi_startproc
	sxtw	x9, w1
	adrp	x8, .LANCHOR0
	add	x3, x8, :lo12:.LANCHOR0
	ldr	w6, [x3, x9, lsl 2]
	cmp	w1, w0
	ble	.L4
	sxtw	x2, w0
	.p2align 3,,7
.L6:
	ldr	w4, [x3, x2, lsl 2]
	sxtw	x5, w0
	cmp	w4, w6
	bgt	.L5
	ldr	w7, [x3, x5, lsl 2]
	add	w0, w0, 1
	str	w7, [x3, x2, lsl 2]
	str	w4, [x3, x5, lsl 2]
.L5:
	add	x2, x2, 1
	cmp	w1, w2
	bgt	.L6
	add	x1, x8, :lo12:.LANCHOR0
	ldr	w6, [x1, x9, lsl 2]
.L4:
	add	x1, x8, :lo12:.LANCHOR0
	sxtw	x2, w0
	ldr	w3, [x1, x2, lsl 2]
	str	w6, [x1, x2, lsl 2]
	str	w3, [x1, x9, lsl 2]
	ret
	.cfi_endproc
.LFE1:
	.size	_Z9findPivotii, .-_Z9findPivotii
	.align	2
	.p2align 4,,11
	.global	_Z12findSmallestiiii
	.type	_Z12findSmallestiiii, %function
_Z12findSmallestiiii:
.LFB2:
	.cfi_startproc
	cmp	w0, w1
	beq	.L23
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	sxtw	x9, w1
	mov	x29, sp
	str	x21, [sp, 32]
	.cfi_offset 21, -16
	adrp	x21, .LANCHOR0
	add	x4, x21, :lo12:.LANCHOR0
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	.p2align 3,,7
.L11:
	ldr	w7, [x4, x9, lsl 2]
	cmp	w1, w0
	ble	.L19
.L27:
	sxtw	x3, w0
	mov	w19, w0
	.p2align 3,,7
.L14:
	ldr	w5, [x4, x3, lsl 2]
	sxtw	x6, w19
	cmp	w7, w5
	blt	.L13
	ldr	w8, [x4, x6, lsl 2]
	add	w19, w19, 1
	str	w8, [x4, x3, lsl 2]
	str	w5, [x4, x6, lsl 2]
.L13:
	add	x3, x3, 1
	cmp	w1, w3
	bgt	.L14
	sxtw	x3, w19
	ldr	w7, [x4, x9, lsl 2]
	ldr	w5, [x4, x3, lsl 2]
	str	w7, [x4, x3, lsl 2]
	str	w5, [x4, x9, lsl 2]
	cmp	w2, w19
	beq	.L26
.L15:
	bge	.L17
	sub	w1, w19, #1
	cmp	w1, w0
	beq	.L9
	sxtw	x9, w1
	ldr	w7, [x4, x9, lsl 2]
	cmp	w1, w0
	bgt	.L27
.L19:
	mov	w19, w0
	sxtw	x3, w19
	ldr	w5, [x4, x3, lsl 2]
	str	w7, [x4, x3, lsl 2]
	str	w5, [x4, x9, lsl 2]
	cmp	w2, w19
	bne	.L15
.L26:
	cmp	w19, 0
	ble	.L9
	add	x21, x21, :lo12:.LANCHOR0
	mov	x20, 0
	.p2align 3,,7
.L16:
	ldr	w0, [x21, x20, lsl 2]
	add	x20, x20, 1
	bl	putint
	mov	w0, 32
	bl	putch
	cmp	w19, w20
	bgt	.L16
.L9:
	ldp	x19, x20, [sp, 16]
	ldr	x21, [sp, 32]
	ldp	x29, x30, [sp], 48
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L17:
	.cfi_restore_state
	add	w0, w19, 1
	cmp	w0, w1
	bne	.L11
	ldp	x19, x20, [sp, 16]
	ldr	x21, [sp, 32]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L23:
	ret
	.cfi_endproc
.LFE2:
	.size	_Z12findSmallestiiii, .-_Z12findSmallestiiii
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	stp	x21, x22, [sp, 32]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	.cfi_offset 21, -16
	.cfi_offset 22, -8
	bl	getint
	mov	w20, w0
	bl	getint
	mov	w22, w0
	cmp	w20, 0
	ble	.L29
	adrp	x21, .LANCHOR0
	add	x21, x21, :lo12:.LANCHOR0
	mov	x19, 0
	.p2align 3,,7
.L30:
	bl	getint
	str	w0, [x21, x19, lsl 2]
	add	x19, x19, 1
	cmp	w20, w19
	bgt	.L30
.L29:
	mov	w2, w22
	mov	w3, w20
	sub	w1, w20, #1
	mov	w0, 0
	bl	_Z12findSmallestiiii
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
.LFE3:
	.size	main, .-main
	.global	array
	.bss
	.align	4
	.set	.LANCHOR0,. + 0
	.type	array, %object
	.size	array, 4000
array:
	.zero	4000
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
