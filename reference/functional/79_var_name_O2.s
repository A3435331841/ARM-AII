	.arch armv8-a
	.file	"79_var_name.cpp"
	.text
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #144
	.cfi_def_cfa_offset 144
	adrp	x0, :got:__stack_chk_guard
	movi	v0.4s, 0
	add	x3, sp, 16
	mov	x4, 1
	mov	w2, 1
	stp	x29, x30, [sp, 96]
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	add	x29, sp, 96
	movk	x4, 0x2, lsl 32
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	stp	x19, x20, [sp, 112]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	add	x19, sp, 12
	str	x21, [sp, 128]
	.cfi_offset 21, -16
	mov	w20, 0
	add	x21, sp, 84
	ldr	x1, [x0]
	str	x1, [sp, 88]
	mov	x1, 0
	str	xzr, [sp, 80]
	mov	w1, 2
	mov	w0, 0
	stp	q0, q0, [x3]
	str	x4, [sp, 8]
	stp	q0, q0, [x3, 32]
	b	.L3
	.p2align 2,,3
.L7:
	ldp	w2, w1, [x19, -4]
	ldr	w0, [x19, 4]
.L3:
	add	w0, w0, w1
	add	w0, w0, w2
	str	w0, [x19, 4]!
	add	w20, w20, w0
	bl	putint
	mov	w0, 10
	bl	putch
	cmp	x19, x21
	bne	.L7
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 88]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L8
	mov	w0, w20
	ldp	x29, x30, [sp, 96]
	ldp	x19, x20, [sp, 112]
	ldr	x21, [sp, 128]
	add	sp, sp, 144
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
	.cfi_restore 21
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L8:
	.cfi_restore_state
	bl	__stack_chk_fail
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
