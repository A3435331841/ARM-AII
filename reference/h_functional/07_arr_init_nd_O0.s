	.arch armv8-a
	.file	"07_arr_init_nd.cpp"
	.text
	.align	2
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #448
	.cfi_def_cfa_offset 448
	stp	x29, x30, [sp, 432]
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	add	x29, sp, 432
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 424]
	mov	x1, 0
	add	x0, sp, 8
	movi	v0.4s, 0
	stp	q0, q0, [x0]
	str	q0, [x0, 32]
	str	q0, [x0, 44]
	adrp	x0, .LC0
	add	x1, x0, :lo12:.LC0
	add	x0, sp, 72
	ldp	q0, q1, [x1]
	stp	q0, q1, [x0]
	ldr	q0, [x1, 32]
	str	q0, [x0, 32]
	ldr	q0, [x1, 44]
	str	q0, [x0, 44]
	adrp	x0, .LC0
	add	x1, x0, :lo12:.LC0
	add	x0, sp, 136
	ldp	q0, q1, [x1]
	stp	q0, q1, [x0]
	ldr	q0, [x1, 32]
	str	q0, [x0, 32]
	ldr	q0, [x1, 44]
	str	q0, [x0, 44]
	adrp	x0, .LC0
	add	x1, x0, :lo12:.LC0
	add	x0, sp, 200
	ldp	q0, q1, [x1]
	stp	q0, q1, [x0]
	ldr	q0, [x1, 32]
	str	q0, [x0, 32]
	ldr	q0, [x1, 44]
	str	q0, [x0, 44]
	add	x0, sp, 264
	movi	v0.4s, 0
	stp	q0, q0, [x0]
	str	q0, [x0, 32]
	str	q0, [x0, 44]
	mov	w0, 1
	str	w0, [sp, 264]
	mov	w0, 2
	str	w0, [sp, 268]
	mov	w0, 3
	str	w0, [sp, 272]
	mov	w0, 4
	str	w0, [sp, 276]
	mov	w0, 7
	str	w0, [sp, 288]
	mov	w0, 10
	str	w0, [sp, 300]
	mov	w0, 11
	str	w0, [sp, 304]
	mov	w0, 12
	str	w0, [sp, 308]
	add	x0, sp, 328
	movi	v0.4s, 0
	stp	q0, q0, [x0]
	stp	q0, q0, [x0, 32]
	stp	q0, q0, [x0, 64]
	mov	w0, 1
	str	w0, [sp, 328]
	mov	w0, 2
	str	w0, [sp, 332]
	mov	w0, 3
	str	w0, [sp, 336]
	mov	w0, 4
	str	w0, [sp, 340]
	mov	w0, 5
	str	w0, [sp, 344]
	mov	w0, 4
	mov	w1, w0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 424]
	ldr	x2, [x0]
	subs	x3, x3, x2
	mov	x2, 0
	beq	.L3
	bl	__stack_chk_fail
.L3:
	mov	w0, w1
	ldp	x29, x30, [sp, 432]
	add	sp, sp, 448
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.section	.rodata
	.align	3
.LC0:
	.word	1
	.word	2
	.word	3
	.word	4
	.word	5
	.word	6
	.word	7
	.word	8
	.word	9
	.word	10
	.word	11
	.word	12
	.word	13
	.word	14
	.word	15
	.text
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
