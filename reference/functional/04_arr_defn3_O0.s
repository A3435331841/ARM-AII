	.arch armv8-a
	.file	"04_arr_defn3.cpp"
	.text
	.align	2
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #192
	.cfi_def_cfa_offset 192
	stp	x29, x30, [sp, 176]
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	add	x29, sp, 176
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 168]
	mov	x1, 0
	add	x0, sp, 184
	sub	x0, x0, #176
	adrp	x1, .LC1
	add	x1, x1, :lo12:.LC1
	ld1	{v0.16b - v1.16b}, [x1]
	st1	{v0.16b - v1.16b}, [x0]
	add	x0, sp, 184
	sub	x0, x0, #144
	adrp	x1, .LC0
	add	x1, x1, :lo12:.LC0
	ld1	{v0.16b - v1.16b}, [x1]
	st1	{v0.16b - v1.16b}, [x0]
	add	x0, sp, 184
	sub	x0, x0, #112
	adrp	x1, .LC0
	add	x1, x1, :lo12:.LC0
	ld1	{v0.16b - v1.16b}, [x1]
	st1	{v0.16b - v1.16b}, [x0]
	add	x0, sp, 184
	sub	x0, x0, #80
	adrp	x1, .LC1
	add	x1, x1, :lo12:.LC1
	ld1	{v0.16b - v1.16b}, [x1]
	st1	{v0.16b - v1.16b}, [x0]
	add	x0, sp, 184
	sub	x0, x0, #80
	mov	w1, 1
	str	w1, [x0]
	add	x0, sp, 184
	sub	x0, x0, #80
	mov	w1, 2
	str	w1, [x0, 4]
	add	x0, sp, 184
	sub	x0, x0, #80
	mov	w1, 3
	str	w1, [x0, 8]
	add	x0, sp, 184
	sub	x0, x0, #80
	mov	w1, 5
	str	w1, [x0, 16]
	add	x0, sp, 184
	sub	x0, x0, #80
	mov	w1, 7
	str	w1, [x0, 24]
	add	x0, sp, 184
	sub	x0, x0, #80
	mov	w1, 8
	str	w1, [x0, 28]
	add	x0, sp, 184
	sub	x0, x0, #48
	adrp	x1, .LC1
	add	x1, x1, :lo12:.LC1
	ld1	{v0.16b - v1.16b}, [x1]
	st1	{v0.16b - v1.16b}, [x0]
	add	x0, sp, 184
	sub	x0, x0, #48
	mov	w1, 3
	str	w1, [x0, 8]
	add	x0, sp, 184
	sub	x0, x0, #48
	mov	w1, 4
	str	w1, [x0, 12]
	add	x0, sp, 184
	sub	x0, x0, #48
	mov	w1, 5
	str	w1, [x0, 16]
	add	x0, sp, 184
	sub	x0, x0, #48
	mov	w1, 6
	str	w1, [x0, 20]
	add	x0, sp, 184
	sub	x0, x0, #48
	mov	w1, 7
	str	w1, [x0, 24]
	add	x0, sp, 184
	sub	x0, x0, #48
	mov	w1, 8
	str	w1, [x0, 28]
	add	x0, sp, 184
	sub	x0, x0, #80
	ldr	w1, [x0, 20]
	add	x0, sp, 184
	sub	x0, x0, #48
	str	w1, [x0]
	add	x0, sp, 184
	sub	x0, x0, #112
	ldr	w1, [x0, 20]
	add	x0, sp, 184
	sub	x0, x0, #48
	str	w1, [x0, 4]
	add	x0, sp, 184
	sub	x0, x0, #48
	ldr	w1, [x0, 28]
	add	x0, sp, 184
	sub	x0, x0, #48
	ldr	w0, [x0]
	add	w1, w1, w0
	add	x0, sp, 184
	sub	x0, x0, #48
	ldr	w0, [x0, 4]
	add	w1, w1, w0
	add	x0, sp, 184
	sub	x0, x0, #176
	ldr	w0, [x0, 16]
	add	w0, w1, w0
	mov	w1, w0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 168]
	ldr	x2, [x0]
	subs	x3, x3, x2
	mov	x2, 0
	beq	.L3
	bl	__stack_chk_fail
.L3:
	mov	w0, w1
	ldp	x29, x30, [sp, 176]
	add	sp, sp, 192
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
	.text
	.section	.rodata
	.align	4
.LC1:
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
