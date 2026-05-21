	.arch armv8-a
	.file	"66_exgcd.cpp"
	.text
	.align	2
	.p2align 4,,11
	.type	_Z5exgcdiiPiS_.part.0, %function
_Z5exgcdiiPiS_.part.0:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	w4, w0
	mov	w5, 0
	mov	x29, sp
	stp	x21, x22, [sp, 32]
	mov	w0, w1
	mov	w6, 1
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	sdiv	w21, w4, w1
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	mov	x19, x2
	mov	x20, x3
	msub	w4, w21, w1, w4
	cbnz	w4, .L13
.L2:
	ldp	x21, x22, [sp, 32]
	str	w6, [x19]
	str	w4, [x20]
	ldr	w1, [x19]
	str	w4, [x19]
	sub	w1, w1, w5
	str	w1, [x20]
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 64
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L13:
	.cfi_restore_state
	sdiv	w22, w1, w4
	mov	w6, 0
	mov	w1, 1
	msub	w7, w22, w4, w0
	cbnz	w7, .L14
.L3:
	str	w1, [x19]
	mov	w0, w4
	str	w6, [x20]
	ldr	w5, [x19]
	sub	w5, w5, w7
	mov	w4, w5
	mul	w5, w21, w5
	b	.L2
	.p2align 2,,3
.L14:
	str	x23, [sp, 48]
	.cfi_offset 23, -16
	sdiv	w23, w4, w7
	msub	w1, w23, w7, w4
	cbnz	w1, .L4
	mov	w0, 1
	mov	w4, w7
	str	w0, [x2]
	mov	w23, 0
	str	wzr, [x3]
.L5:
	ldr	w6, [x19]
	sub	w6, w6, w23
	ldr	x23, [sp, 48]
	.cfi_remember_state
	.cfi_restore 23
	mul	w7, w22, w6
	b	.L3
	.p2align 2,,3
.L4:
	.cfi_restore_state
	mov	w0, w7
	bl	_Z5exgcdiiPiS_.part.0
	ldr	w1, [x20]
	mov	w4, w0
	mul	w23, w23, w1
	b	.L5
	.cfi_endproc
.LFE2:
	.size	_Z5exgcdiiPiS_.part.0, .-_Z5exgcdiiPiS_.part.0
	.align	2
	.p2align 4,,11
	.global	_Z5exgcdiiPiS_
	.type	_Z5exgcdiiPiS_, %function
_Z5exgcdiiPiS_:
.LFB0:
	.cfi_startproc
	cbnz	w1, .L20
	mov	w1, 1
	str	w1, [x2]
	str	wzr, [x3]
	ret
	.p2align 2,,3
.L20:
	b	_Z5exgcdiiPiS_.part.0
	.cfi_endproc
.LFE0:
	.size	_Z5exgcdiiPiS_, .-_Z5exgcdiiPiS_
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	adrp	x4, :got:__stack_chk_guard
	mov	w5, 1
	add	x2, sp, 8
	add	x3, sp, 16
	mov	w1, 15
	stp	x29, x30, [sp, 32]
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	add	x29, sp, 32
	mov	w0, 7
	ldr	x4, [x4, #:got_lo12:__stack_chk_guard]
	ldr	x6, [x4]
	str	x6, [sp, 24]
	mov	x6, 0
	str	w5, [sp, 8]
	str	w5, [sp, 16]
	bl	_Z5exgcdiiPiS_
	ldr	w2, [sp, 8]
	mov	w0, 34953
	movk	w0, 0x8888, lsl 16
	smull	x1, w2, w0
	lsr	x1, x1, 32
	add	w1, w2, w1
	asr	w1, w1, 3
	sub	w1, w1, w2, asr 31
	lsl	w3, w1, 4
	sub	w1, w3, w1
	sub	w2, w2, w1
	add	w2, w2, 15
	umull	x0, w2, w0
	lsr	x0, x0, 35
	lsl	w1, w0, 4
	sub	w0, w1, w0
	sub	w0, w2, w0
	str	w0, [sp, 8]
	bl	putint
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 24]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L24
	mov	w0, 0
	ldp	x29, x30, [sp, 32]
	add	sp, sp, 48
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
.L24:
	.cfi_restore_state
	bl	__stack_chk_fail
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
