	.arch armv8-a
	.file	"88_many_params2.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z4funciPA59_iiPiiiS1_ii
	.type	_Z4funciPA59_iiPiiiS1_ii, %function
_Z4funciPA59_iiPiiiS1_ii:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -96]!
	.cfi_def_cfa_offset 96
	.cfi_offset 29, -96
	.cfi_offset 30, -88
	mov	w8, 236
	mov	x29, sp
	stp	x23, x24, [sp, 48]
	.cfi_offset 23, -48
	.cfi_offset 24, -40
	smaddl	x24, w0, w8, x1
	ldr	w23, [sp, 96]
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -80
	.cfi_offset 20, -72
	mov	w20, w5
	mov	x19, x6
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -64
	.cfi_offset 22, -56
	mov	w21, w4
	mov	w22, w7
	stp	x25, x26, [sp, 64]
	.cfi_offset 25, -32
	.cfi_offset 26, -24
	mov	x26, x3
	add	x25, x24, 40
	str	x27, [sp, 80]
	.cfi_offset 27, -16
	mov	w27, w2
	.p2align 3,,7
.L2:
	ldr	w0, [x24], 4
	bl	putint
	cmp	x24, x25
	bne	.L2
	mov	w0, 10
	bl	putch
	ldr	w0, [x26, w27, sxtw 2]
	bl	putint
	mov	w0, 10
	bl	putch
	cmp	w23, 9
	bgt	.L3
	mov	w0, 63339
	mov	w4, 18373
	movk	w0, 0x1, lsl 16
	mov	w2, 50157
	sxtw	x1, w23
	movk	w4, 0x8cc9, lsl 16
	mul	w7, w22, w0
	mov	w3, 3724
	movk	w2, 0xd, lsl 16
	.p2align 3,,7
.L4:
	smull	x0, w7, w4
	lsr	x0, x0, 32
	add	w0, w7, w0
	asr	w0, w0, 11
	sub	w0, w0, w7, asr 31
	msub	w0, w0, w3, w7
	add	w7, w7, w2
	str	w0, [x19, x1, lsl 2]
	add	x1, x1, 1
	cmp	w1, 9
	ble	.L4
.L3:
	add	w0, w21, w20
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x25, x26, [sp, 64]
	ldr	x27, [sp, 80]
	ldp	x29, x30, [sp], 96
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 27
	.cfi_restore 25
	.cfi_restore 26
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z4funciPA59_iiPiiiS1_ii, .-_Z4funciPA59_iiPiiiS1_ii
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x13, 28896
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	stp	x21, x22, [sp, 32]
	sub	sp, sp, x13
	.cfi_def_cfa_offset 28944
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	.cfi_offset 21, -16
	.cfi_offset 22, -8
	str	xzr, [sp, 1024]
	adrp	x4, :got:__stack_chk_guard
	mov	x0, 12536
	add	x22, sp, x0
	ldr	x4, [x4, #:got_lo12:__stack_chk_guard]
	mov	x2, 16348
	mov	w1, 0
	mov	x0, x22
	ldr	x3, [x4]
	str	x3, [sp, 28888]
	mov	x3, 0
	mov	w21, 6
	mov	w19, 9
	add	x20, sp, 24
	bl	memset
	add	x5, sp, 16384
	mov	x4, 7
	movk	x4, 0x4, lsl 32
	mov	w3, 11
	mov	x2, 12508
	mov	w1, 0
	str	w21, [x5, 712]
	mov	x0, x20
	str	w19, [x5, 736]
	str	w3, [x5, 752]
	str	x4, [sp, 17104]
	bl	memset
	str	wzr, [sp]
	mov	x8, 2
	mov	w9, 1
	movk	x8, 0x3, lsl 32
	mov	x1, 17092
	mov	w0, w21
	add	x3, sp, x1
	add	x6, x20, 1416
	mov	x1, x20
	mov	w7, 0
	mov	w5, 0
	mov	w4, 3
	mov	w2, 7
	str	w9, [sp, 1444]
	str	x8, [sp, 1448]
	str	w19, [sp, 1476]
	bl	_Z4funciPA59_iiPiiiS1_ii
	adds	w0, w0, w0, lsl 1
	bmi	.L10
	sxtw	x19, w0
	.p2align 3,,7
.L11:
	add	x0, x20, x19, lsl 2
	sub	x19, x19, #1
	ldr	w0, [x0, 1416]
	bl	putint
	mov	w0, 32
	bl	putch
	tbz	w19, #31, .L11
.L10:
	mov	w0, 10
	bl	putch
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 28888]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L15
	mov	x13, 28896
	add	sp, sp, x13
	.cfi_remember_state
	.cfi_def_cfa_offset 48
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
.L15:
	.cfi_restore_state
	bl	__stack_chk_fail
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
