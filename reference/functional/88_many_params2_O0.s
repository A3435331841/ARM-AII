	.arch armv8-a
	.file	"88_many_params2.cpp"
	.text
	.align	2
	.global	_Z4funciPA59_iiPiiiS1_ii
	.type	_Z4funciPA59_iiPiiiS1_ii, %function
_Z4funciPA59_iiPiiiS1_ii:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -80]!
	.cfi_def_cfa_offset 80
	.cfi_offset 29, -80
	.cfi_offset 30, -72
	mov	x29, sp
	str	w0, [sp, 60]
	str	x1, [sp, 48]
	str	w2, [sp, 56]
	str	x3, [sp, 40]
	str	w4, [sp, 36]
	str	w5, [sp, 32]
	str	x6, [sp, 24]
	str	w7, [sp, 20]
	str	wzr, [sp, 76]
	b	.L2
.L3:
	ldrsw	x1, [sp, 60]
	mov	x0, x1
	lsl	x0, x0, 4
	sub	x0, x0, x1
	lsl	x0, x0, 2
	sub	x0, x0, x1
	lsl	x0, x0, 2
	mov	x1, x0
	ldr	x0, [sp, 48]
	add	x0, x0, x1
	ldrsw	x1, [sp, 76]
	ldr	w0, [x0, x1, lsl 2]
	bl	putint
	ldr	w0, [sp, 76]
	add	w0, w0, 1
	str	w0, [sp, 76]
.L2:
	ldr	w0, [sp, 76]
	cmp	w0, 9
	ble	.L3
	mov	w0, 10
	bl	putch
	ldrsw	x0, [sp, 56]
	lsl	x0, x0, 2
	ldr	x1, [sp, 40]
	add	x0, x1, x0
	ldr	w0, [x0]
	bl	putint
	mov	w0, 10
	bl	putch
	b	.L4
.L5:
	ldr	w1, [sp, 20]
	mov	w0, 63339
	movk	w0, 0x1, lsl 16
	mul	w0, w1, w0
	ldrsw	x1, [sp, 80]
	lsl	x1, x1, 2
	ldr	x2, [sp, 24]
	add	x2, x2, x1
	mov	w1, 18373
	movk	w1, 0x8cc9, lsl 16
	smull	x1, w0, w1
	lsr	x1, x1, 32
	add	w1, w0, w1
	asr	w3, w1, 11
	asr	w1, w0, 31
	sub	w1, w3, w1
	mov	w3, 3724
	mul	w1, w1, w3
	sub	w1, w0, w1
	str	w1, [x2]
	ldr	w0, [sp, 80]
	add	w0, w0, 1
	str	w0, [sp, 80]
	ldr	w0, [sp, 20]
	add	w0, w0, 7
	str	w0, [sp, 20]
.L4:
	ldr	w0, [sp, 80]
	cmp	w0, 9
	ble	.L5
	ldr	w1, [sp, 36]
	ldr	w0, [sp, 32]
	add	w0, w1, w0
	ldp	x29, x30, [sp], 80
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z4funciPA59_iiPiiiS1_ii, .-_Z4funciPA59_iiPiiiS1_ii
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
	mov	x13, 28896
	sub	sp, sp, x13
	.cfi_def_cfa_offset 28912
	str	xzr, [sp, 1024]
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 28888]
	mov	x1, 0
	add	x0, sp, 12288
	add	x0, x0, 248
	mov	x1, 16348
	mov	x2, x1
	mov	w1, 0
	bl	memset
	add	x0, sp, 24
	mov	x1, 12508
	mov	x2, x1
	mov	w1, 0
	bl	memset
	mov	w0, 6
	add	x1, sp, 16384
	str	w0, [x1, 712]
	mov	w0, 7
	add	x1, sp, 16384
	str	w0, [x1, 720]
	mov	w0, 4
	add	x1, sp, 16384
	str	w0, [x1, 724]
	mov	w0, 9
	add	x1, sp, 16384
	str	w0, [x1, 736]
	mov	w0, 11
	add	x1, sp, 16384
	str	w0, [x1, 752]
	mov	w0, 1
	str	w0, [sp, 1444]
	mov	w0, 2
	str	w0, [sp, 1448]
	mov	w0, 3
	str	w0, [sp, 1452]
	mov	w0, 9
	str	w0, [sp, 1476]
	add	x0, sp, 16384
	ldr	w8, [x0, 712]
	add	x0, sp, 16384
	ldr	w9, [x0, 720]
	ldr	w3, [sp, 1452]
	ldr	w4, [sp, 1440]
	ldr	w6, [sp, 8064]
	ldr	w0, [sp, 12132]
	add	x1, sp, 24
	add	x5, x1, 1416
	add	x2, sp, 12288
	add	x2, x2, 248
	mov	x1, 4556
	add	x2, x2, x1
	add	x1, sp, 24
	str	w0, [sp]
	mov	w7, w6
	mov	x6, x5
	mov	w5, w4
	mov	w4, w3
	mov	x3, x2
	mov	w2, w9
	mov	w0, w8
	bl	_Z4funciPA59_iiPiiiS1_ii
	mov	w1, w0
	mov	w0, w1
	lsl	w0, w0, 1
	add	w0, w0, w1
	str	w0, [sp, 20]
	b	.L8
.L9:
	ldrsw	x0, [sp, 20]
	add	x0, x0, 354
	lsl	x0, x0, 2
	add	x1, sp, 24
	ldr	w0, [x1, x0]
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	w0, [sp, 20]
	sub	w0, w0, #1
	str	w0, [sp, 20]
.L8:
	ldr	w0, [sp, 20]
	cmp	w0, 0
	bge	.L9
	mov	w0, 10
	bl	putch
	mov	w0, 0
	mov	w1, w0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 28888]
	ldr	x2, [x0]
	subs	x3, x3, x2
	mov	x2, 0
	beq	.L11
	bl	__stack_chk_fail
.L11:
	mov	w0, w1
	mov	x13, 28896
	add	sp, sp, x13
	.cfi_def_cfa_offset 16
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
