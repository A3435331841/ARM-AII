	.arch armv8-a
	.file	"02_ret_in_block.cpp"
	.text
	.align	2
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	mov	w0, 893
	str	w0, [sp, 24]
	mov	w0, 716
	str	w0, [sp, 12]
	mov	w0, 837
	str	w0, [sp, 20]
	ldr	w0, [sp, 20]
	add	w0, w0, 128
	str	w0, [sp, 20]
	ldr	w1, [sp, 12]
	ldr	w0, [sp, 20]
	add	w0, w1, w0
	str	w0, [sp, 12]
	mov	w0, 241
	str	w0, [sp, 16]
	ldr	w1, [sp, 20]
	ldr	w0, [sp, 16]
	add	w0, w1, w0
	sub	w0, w0, #412
	str	w0, [sp, 20]
	mov	w0, 771
	str	w0, [sp, 28]
	ldr	w1, [sp, 16]
	ldr	w0, [sp, 28]
	add	w0, w1, w0
	sub	w0, w0, #18
	str	w0, [sp, 16]
	ldr	w0, [sp, 16]
	add	w0, w0, 66
	str	w0, [sp, 28]
	ldr	w1, [sp, 16]
	ldr	w0, [sp, 20]
	add	w0, w1, w0
	sub	w0, w0, #33
	str	w0, [sp, 16]
	ldr	w0, [sp, 16]
	sub	w0, w0, #55
	str	w0, [sp, 20]
	ldr	w1, [sp, 20]
	ldr	w0, [sp, 16]
	add	w0, w1, w0
	mov	w1, 3121
	movk	w1, 0x30c3, lsl 16
	smull	x1, w0, w1
	lsr	x1, x1, 32
	asr	w2, w1, 2
	asr	w1, w0, 31
	sub	w1, w2, w1
	mov	w2, 21
	mul	w1, w1, w2
	sub	w1, w0, w1
	mov	w0, w1
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
