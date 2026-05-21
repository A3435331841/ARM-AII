	.arch armv8-a
	.file	"90_many_locals.cpp"
	.text
	.align	2
	.global	_Z3foov
	.type	_Z3foov, %function
_Z3foov:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #160
	.cfi_def_cfa_offset 160
	stp	x29, x30, [sp, 144]
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	add	x29, sp, 144
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 136]
	mov	x1, 0
	adrp	x0, .LC0
	add	x1, x0, :lo12:.LC0
	add	x0, sp, 72
	ldp	q0, q1, [x1]
	stp	q0, q1, [x0]
	ldp	q0, q1, [x1, 32]
	stp	q0, q1, [x0, 32]
	mov	w0, 3
	str	w0, [sp]
	mov	w0, 7
	str	w0, [sp, 4]
	mov	w0, 5
	str	w0, [sp, 8]
	mov	w0, 6
	str	w0, [sp, 12]
	mov	w0, 1
	str	w0, [sp, 16]
	str	wzr, [sp, 20]
	mov	w0, 3
	str	w0, [sp, 24]
	mov	w0, 5
	str	w0, [sp, 28]
	mov	w0, 4
	str	w0, [sp, 32]
	mov	w0, 2
	str	w0, [sp, 36]
	mov	w0, 7
	str	w0, [sp, 40]
	mov	w0, 9
	str	w0, [sp, 44]
	mov	w0, 8
	str	w0, [sp, 48]
	mov	w0, 1
	str	w0, [sp, 52]
	mov	w0, 4
	str	w0, [sp, 56]
	mov	w0, 6
	str	w0, [sp, 60]
	ldr	w1, [sp]
	ldr	w0, [sp, 4]
	add	w1, w1, w0
	ldr	w0, [sp, 8]
	add	w1, w1, w0
	ldr	w0, [sp, 12]
	add	w1, w1, w0
	ldr	w0, [sp, 16]
	add	w1, w1, w0
	ldr	w0, [sp, 20]
	add	w1, w1, w0
	ldr	w0, [sp, 24]
	add	w0, w1, w0
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 64]
	ldr	w1, [sp, 32]
	ldr	w0, [sp, 36]
	add	w1, w1, w0
	ldr	w0, [sp, 40]
	add	w1, w1, w0
	ldr	w0, [sp, 44]
	add	w1, w1, w0
	ldr	w0, [sp, 48]
	add	w1, w1, w0
	ldr	w0, [sp, 52]
	add	w1, w1, w0
	ldr	w0, [sp, 56]
	add	w0, w1, w0
	ldr	w1, [sp, 60]
	add	w0, w1, w0
	str	w0, [sp, 68]
	ldr	w1, [sp, 64]
	ldr	w0, [sp, 68]
	add	w1, w1, w0
	ldrsw	x0, [sp]
	lsl	x0, x0, 2
	add	x2, sp, 72
	ldr	w0, [x2, x0]
	add	w0, w1, w0
	mov	w1, w0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 136]
	ldr	x2, [x0]
	subs	x3, x3, x2
	mov	x2, 0
	beq	.L3
	bl	__stack_chk_fail
.L3:
	mov	w0, w1
	ldp	x29, x30, [sp, 144]
	add	sp, sp, 160
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z3foov, .-_Z3foov
	.section	.rodata
	.align	3
.LC0:
	.word	0
	.word	1
	.word	2
	.word	3
	.word	0
	.word	1
	.word	2
	.word	3
	.word	0
	.word	1
	.word	2
	.word	3
	.word	0
	.word	1
	.word	2
	.word	3
	.text
	.align	2
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -128]!
	.cfi_def_cfa_offset 128
	.cfi_offset 29, -128
	.cfi_offset 30, -120
	mov	x29, sp
	mov	w0, 3
	str	w0, [sp, 16]
	mov	w0, 7
	str	w0, [sp, 20]
	mov	w0, 5
	str	w0, [sp, 24]
	mov	w0, 6
	str	w0, [sp, 28]
	mov	w0, 1
	str	w0, [sp, 32]
	str	wzr, [sp, 36]
	mov	w0, 3
	str	w0, [sp, 40]
	mov	w0, 5
	str	w0, [sp, 44]
	mov	w0, 4
	str	w0, [sp, 48]
	mov	w0, 2
	str	w0, [sp, 52]
	mov	w0, 7
	str	w0, [sp, 56]
	mov	w0, 9
	str	w0, [sp, 60]
	mov	w0, 8
	str	w0, [sp, 64]
	mov	w0, 1
	str	w0, [sp, 68]
	mov	w0, 4
	str	w0, [sp, 72]
	mov	w0, 6
	str	w0, [sp, 76]
	ldr	w1, [sp, 16]
	ldr	w0, [sp, 20]
	add	w1, w1, w0
	ldr	w0, [sp, 24]
	add	w1, w1, w0
	ldr	w0, [sp, 28]
	add	w1, w1, w0
	ldr	w0, [sp, 32]
	add	w1, w1, w0
	ldr	w0, [sp, 36]
	add	w1, w1, w0
	ldr	w0, [sp, 40]
	add	w0, w1, w0
	ldr	w1, [sp, 44]
	add	w0, w1, w0
	str	w0, [sp, 80]
	ldr	w1, [sp, 48]
	ldr	w0, [sp, 52]
	add	w1, w1, w0
	ldr	w0, [sp, 56]
	add	w1, w1, w0
	ldr	w0, [sp, 60]
	add	w1, w1, w0
	ldr	w0, [sp, 64]
	add	w1, w1, w0
	ldr	w0, [sp, 68]
	add	w1, w1, w0
	ldr	w0, [sp, 72]
	add	w0, w1, w0
	ldr	w1, [sp, 76]
	add	w0, w1, w0
	str	w0, [sp, 84]
	bl	_Z3foov
	mov	w1, w0
	ldr	w0, [sp, 80]
	add	w0, w0, w1
	str	w0, [sp, 80]
	mov	w0, 4
	str	w0, [sp, 88]
	mov	w0, 7
	str	w0, [sp, 92]
	mov	w0, 2
	str	w0, [sp, 96]
	mov	w0, 5
	str	w0, [sp, 100]
	mov	w0, 8
	str	w0, [sp, 104]
	str	wzr, [sp, 108]
	mov	w0, 6
	str	w0, [sp, 112]
	mov	w0, 3
	str	w0, [sp, 116]
	bl	_Z3foov
	mov	w1, w0
	ldr	w0, [sp, 84]
	add	w0, w0, w1
	str	w0, [sp, 84]
	ldr	w0, [sp, 48]
	str	w0, [sp, 16]
	ldr	w0, [sp, 52]
	str	w0, [sp, 20]
	ldr	w0, [sp, 56]
	str	w0, [sp, 24]
	ldr	w0, [sp, 60]
	str	w0, [sp, 28]
	ldr	w0, [sp, 64]
	str	w0, [sp, 32]
	ldr	w0, [sp, 68]
	str	w0, [sp, 36]
	ldr	w0, [sp, 72]
	str	w0, [sp, 40]
	ldr	w0, [sp, 76]
	str	w0, [sp, 44]
	ldr	w1, [sp, 88]
	ldr	w0, [sp, 92]
	add	w1, w1, w0
	ldr	w0, [sp, 96]
	add	w1, w1, w0
	ldr	w0, [sp, 100]
	add	w1, w1, w0
	ldr	w0, [sp, 104]
	add	w1, w1, w0
	ldr	w0, [sp, 108]
	add	w1, w1, w0
	ldr	w0, [sp, 112]
	add	w0, w1, w0
	ldr	w1, [sp, 116]
	add	w0, w1, w0
	str	w0, [sp, 120]
	ldr	w1, [sp, 80]
	ldr	w0, [sp, 84]
	add	w0, w1, w0
	ldr	w1, [sp, 120]
	add	w0, w1, w0
	str	w0, [sp, 124]
	ldr	w0, [sp, 124]
	bl	putint
	mov	w0, 10
	bl	putch
	mov	w0, 0
	ldp	x29, x30, [sp], 128
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
