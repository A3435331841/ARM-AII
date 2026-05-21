	.arch armv8-a
	.file	"66_exgcd.cpp"
	.text
	.align	2
	.global	_Z5exgcdiiPiS_
	.type	_Z5exgcdiiPiS_, %function
_Z5exgcdiiPiS_:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp
	str	w0, [sp, 44]
	str	w1, [sp, 40]
	str	x2, [sp, 32]
	str	x3, [sp, 24]
	ldr	w0, [sp, 40]
	cmp	w0, 0
	bne	.L2
	ldr	x0, [sp, 32]
	mov	w1, 1
	str	w1, [x0]
	ldr	x0, [sp, 24]
	str	wzr, [x0]
	ldr	w0, [sp, 44]
	b	.L3
.L2:
	ldr	w0, [sp, 44]
	ldr	w1, [sp, 40]
	sdiv	w2, w0, w1
	ldr	w1, [sp, 40]
	mul	w1, w2, w1
	sub	w0, w0, w1
	ldr	x3, [sp, 24]
	ldr	x2, [sp, 32]
	mov	w1, w0
	ldr	w0, [sp, 40]
	bl	_Z5exgcdiiPiS_
	str	w0, [sp, 56]
	ldr	x0, [sp, 32]
	ldr	w0, [x0]
	str	w0, [sp, 60]
	ldr	x0, [sp, 24]
	ldr	w1, [x0]
	ldr	x0, [sp, 32]
	str	w1, [x0]
	ldr	w1, [sp, 44]
	ldr	w0, [sp, 40]
	sdiv	w1, w1, w0
	ldr	x0, [sp, 24]
	ldr	w0, [x0]
	mul	w0, w1, w0
	ldr	w1, [sp, 60]
	sub	w1, w1, w0
	ldr	x0, [sp, 24]
	str	w1, [x0]
	ldr	w0, [sp, 56]
.L3:
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z5exgcdiiPiS_, .-_Z5exgcdiiPiS_
	.align	2
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, 32]
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	add	x29, sp, 32
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 24]
	mov	x1, 0
	mov	w0, 7
	str	w0, [sp]
	mov	w0, 15
	str	w0, [sp, 4]
	mov	w0, 1
	str	w0, [sp, 8]
	mov	w0, 1
	str	w0, [sp, 16]
	add	x1, sp, 16
	add	x0, sp, 8
	mov	x3, x1
	mov	x2, x0
	ldr	w1, [sp, 4]
	ldr	w0, [sp]
	bl	_Z5exgcdiiPiS_
	ldr	w0, [sp, 8]
	ldr	w1, [sp, 4]
	sdiv	w2, w0, w1
	ldr	w1, [sp, 4]
	mul	w1, w2, w1
	sub	w1, w0, w1
	ldr	w0, [sp, 4]
	add	w0, w1, w0
	ldr	w1, [sp, 4]
	sdiv	w2, w0, w1
	ldr	w1, [sp, 4]
	mul	w1, w2, w1
	sub	w0, w0, w1
	str	w0, [sp, 8]
	ldr	w0, [sp, 8]
	bl	putint
	mov	w0, 0
	mov	w1, w0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 24]
	ldr	x2, [x0]
	subs	x3, x3, x2
	mov	x2, 0
	beq	.L6
	bl	__stack_chk_fail
.L6:
	mov	w0, w1
	ldp	x29, x30, [sp, 32]
	add	sp, sp, 48
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
