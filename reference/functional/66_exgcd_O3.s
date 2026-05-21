	.arch armv8-a
	.file	"66_exgcd.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z5exgcdiiPiS_
	.type	_Z5exgcdiiPiS_, %function
_Z5exgcdiiPiS_:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	w4, 1
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	mov	x19, x2
	mov	x20, x3
	cbnz	w1, .L14
	str	w4, [x19]
	str	w1, [x20]
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 64
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L14:
	.cfi_restore_state
	stp	x21, x22, [sp, 32]
	.cfi_offset 22, -24
	.cfi_offset 21, -32
	mov	w4, 0
	mov	w6, 1
	sdiv	w21, w0, w1
	msub	w5, w21, w1, w0
	cbnz	w5, .L15
.L3:
	ldp	x21, x22, [sp, 32]
	.cfi_remember_state
	.cfi_restore 22
	.cfi_restore 21
	str	w6, [x19]
	str	w4, [x20]
	mov	w0, w1
	ldr	w1, [x19]
	str	w4, [x19]
	sub	w1, w1, w5
	str	w1, [x20]
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L15:
	.cfi_restore_state
	sdiv	w22, w1, w5
	mov	w4, w6
	mov	w0, 0
	msub	w6, w22, w5, w1
	cbnz	w6, .L16
.L4:
	str	w4, [x19]
	mov	w1, w5
	str	w6, [x20]
	ldr	w4, [x19]
	sub	w4, w4, w0
	mul	w5, w21, w4
	b	.L3
	.p2align 2,,3
.L16:
	str	x23, [sp, 48]
	.cfi_offset 23, -16
	mov	w0, w6
	sdiv	w23, w5, w6
	msub	w1, w23, w6, w5
	bl	_Z5exgcdiiPiS_
	mov	w5, w0
	ldr	w6, [x19]
	ldr	w4, [x20]
	msub	w6, w23, w4, w6
	ldr	x23, [sp, 48]
	.cfi_restore 23
	mul	w0, w22, w6
	b	.L4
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
	mov	w1, 7
	stp	x29, x30, [sp, 32]
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	add	x29, sp, 32
	mov	w0, 15
	ldr	x4, [x4, #:got_lo12:__stack_chk_guard]
	ldr	x6, [x4]
	str	x6, [sp, 24]
	mov	x6, 0
	str	w5, [sp, 8]
	str	w5, [sp, 16]
	bl	_Z5exgcdiiPiS_
	ldr	w2, [sp, 16]
	mov	w0, 34953
	ldr	w1, [sp, 8]
	movk	w0, 0x8888, lsl 16
	str	w1, [sp, 16]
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
	bne	.L20
	mov	w0, 0
	ldp	x29, x30, [sp, 32]
	add	sp, sp, 48
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
.L20:
	.cfi_restore_state
	bl	__stack_chk_fail
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
