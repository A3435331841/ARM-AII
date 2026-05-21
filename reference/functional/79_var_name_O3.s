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
	adrp	x1, :got:__stack_chk_guard
	adrp	x2, .LC0
	add	x0, sp, 16
	movi	v0.4s, 0
	stp	x29, x30, [sp, 96]
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	add	x29, sp, 96
	ldr	x1, [x1, #:got_lo12:__stack_chk_guard]
	stp	x19, x20, [sp, 112]
	ldr	d1, [x2, #:lo12:.LC0]
	str	x21, [sp, 128]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	.cfi_offset 21, -16
	add	x19, sp, 8
	add	x21, sp, 80
	mov	w20, 0
	ldr	x2, [x1]
	str	x2, [sp, 88]
	mov	x2, 0
	str	xzr, [sp, 80]
	str	d1, [sp, 8]
	stp	q0, q0, [x0]
	stp	q0, q0, [x0, 32]
	.p2align 3,,7
.L2:
	ldr	w0, [x19, 8]
	ldp	w1, w2, [x19]
	add	x19, x19, 4
	add	w0, w0, w2
	add	w0, w0, w1
	str	w0, [x19, 4]
	add	w20, w20, w0
	bl	putint
	mov	w0, 10
	bl	putch
	cmp	x19, x21
	bne	.L2
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 88]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L7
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
.L7:
	.cfi_restore_state
	bl	__stack_chk_fail
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.section	.rodata.cst8,"aM",@progbits,8
	.align	3
.LC0:
	.word	1
	.word	2
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
