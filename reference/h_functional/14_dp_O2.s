	.arch armv8-a
	.file	"14_dp.cpp"
	.text
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -96]!
	.cfi_def_cfa_offset 96
	.cfi_offset 29, -96
	.cfi_offset 30, -88
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -80
	.cfi_offset 20, -72
	bl	getint
	mov	w19, w0
	bl	getint
	sxtw	x20, w0
	cmp	w19, 0
	ble	.L2
	stp	x21, x22, [sp, 32]
	.cfi_offset 22, -56
	.cfi_offset 21, -64
	adrp	x22, dp
	add	x22, x22, :lo12:dp
	adrp	x21, t
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -40
	.cfi_offset 23, -48
	add	x23, x21, :lo12:t
	stp	x25, x26, [sp, 64]
	.cfi_offset 26, -24
	.cfi_offset 25, -32
	mov	w25, 1
	mov	x26, x22
	mov	w24, w25
	str	x27, [sp, 80]
	.cfi_offset 27, -16
	adrp	x27, t+12
	add	x27, x27, :lo12:t+12
	.p2align 3,,7
.L3:
	bl	getint
	cmp	w0, 0
	and	w0, w0, 1
	sbfiz	x2, x25, 1, 32
	csneg	w0, w0, w0, ge
	ldr	w1, [x26]
	add	w25, w25, 1
	add	x0, x2, w0, sxtw
	str	w24, [x23, x0, lsl 2]
	ldr	w0, [x27], 8
	add	w0, w1, w0
	str	w0, [x26, 140]!
	cmp	w19, w25
	bge	.L3
	mov	w11, 1
	sub	x22, x22, #144
	add	x21, x21, :lo12:t
	add	w12, w19, 1
	add	w10, w20, w11
	mov	x7, 144
	mov	x8, 0
	.p2align 3,,7
.L4:
	add	x2, x22, x7
	sbfiz	x9, x11, 1, 32
	mov	w4, 1
	cmp	w20, 0
	ble	.L9
	.p2align 3,,7
.L7:
	add	w4, w4, 1
	add	x6, x2, x8
	and	x5, x4, 1
	add	x5, x9, x5
	ldp	w1, w3, [x2]
	add	x2, x2, 4
	ldr	w0, [x21, x5, lsl 2]
	cmp	w3, w1
	add	w3, w3, w0
	add	w1, w1, w0
	csel	w1, w1, w3, le
	str	w1, [x6, x7]
	cmp	w4, w10
	bne	.L7
.L9:
	add	w11, w11, 1
	sub	x8, x8, #140
	add	x7, x7, 140
	cmp	w11, w12
	bne	.L4
	ldp	x21, x22, [sp, 32]
	.cfi_restore 22
	.cfi_restore 21
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
	ldp	x25, x26, [sp, 64]
	.cfi_restore 26
	.cfi_restore 25
	ldr	x27, [sp, 80]
	.cfi_restore 27
.L2:
	tbnz	w20, #31, .L12
	adrp	x2, dp
	add	x2, x2, :lo12:dp
	mov	w3, 140
	mov	x1, 0
	mov	w0, 0
	smaddl	x19, w19, w3, x2
	.p2align 3,,7
.L11:
	ldr	w3, [x19, x1, lsl 2]
	cmp	w0, w3
	csel	w0, w0, w3, ge
	cmp	x20, x1
	add	x1, x1, 1
	bne	.L11
.L1:
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 96
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L12:
	.cfi_restore_state
	mov	w0, 0
	b	.L1
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.global	dp
	.global	t
	.bss
	.align	3
	.type	dp, %object
	.size	dp, 140700
dp:
	.zero	140700
	.zero	4
	.type	t, %object
	.size	t, 8040
t:
	.zero	8040
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
