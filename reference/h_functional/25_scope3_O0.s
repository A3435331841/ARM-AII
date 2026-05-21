	.arch armv8-a
	.file	"25_scope3.cpp"
	.text
	.align	2
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	mov	w0, 97
	bl	putch
	mov	w0, 10
	bl	putch
	mov	w0, 1
	str	w0, [sp, 16]
	str	wzr, [sp, 20]
	ldr	w0, [sp, 16]
	add	w0, w0, 2
	str	w0, [sp, 16]
	ldr	w0, [sp, 16]
	add	w0, w0, 3
	str	w0, [sp, 24]
	ldr	w0, [sp, 24]
	add	w0, w0, 4
	str	w0, [sp, 24]
	ldr	w1, [sp, 20]
	ldr	w0, [sp, 16]
	add	w0, w1, w0
	ldr	w1, [sp, 24]
	add	w0, w1, w0
	str	w0, [sp, 20]
	ldr	w0, [sp, 24]
	add	w0, w0, 5
	str	w0, [sp, 24]
	ldr	w0, [sp, 24]
	add	w0, w0, 6
	str	w0, [sp, 28]
	ldr	w1, [sp, 16]
	ldr	w0, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 16]
	ldr	w1, [sp, 20]
	ldr	w0, [sp, 16]
	add	w1, w1, w0
	ldr	w0, [sp, 24]
	add	w0, w1, w0
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 20]
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 16]
	add	w0, w1, w0
	str	w0, [sp, 24]
	ldr	w0, [sp, 28]
	add	w0, w0, 7
	str	w0, [sp, 32]
	ldr	w0, [sp, 32]
	add	w0, w0, 8
	str	w0, [sp, 32]
	ldr	w1, [sp, 20]
	ldr	w0, [sp, 32]
	add	w1, w1, w0
	ldr	w0, [sp, 24]
	add	w0, w1, w0
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 20]
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 32]
	add	w0, w1, w0
	str	w0, [sp, 24]
	ldr	w0, [sp, 28]
	add	w0, w0, 9
	str	w0, [sp, 36]
	ldr	w0, [sp, 32]
	add	w0, w0, 10
	str	w0, [sp, 32]
	mov	w0, 11
	str	w0, [sp, 40]
	ldr	w0, [sp, 36]
	add	w0, w0, 12
	str	w0, [sp, 36]
	ldr	w0, [sp, 20]
	add	w1, w0, 11
	ldr	w0, [sp, 36]
	add	w0, w1, w0
	ldr	w1, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 20]
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 36]
	add	w0, w1, w0
	str	w0, [sp, 28]
	ldr	w0, [sp, 36]
	add	w0, w0, 13
	str	w0, [sp, 44]
	ldr	w0, [sp, 44]
	add	w0, w0, 11
	str	w0, [sp, 44]
	ldr	w0, [sp, 20]
	add	w1, w0, 11
	ldr	w0, [sp, 36]
	add	w0, w1, w0
	ldr	w1, [sp, 44]
	add	w0, w1, w0
	str	w0, [sp, 20]
	ldr	w1, [sp, 20]
	ldr	w0, [sp, 28]
	sub	w0, w1, w0
	str	w0, [sp, 20]
	ldr	w1, [sp, 20]
	ldr	w0, [sp, 24]
	sub	w0, w1, w0
	str	w0, [sp, 20]
	ldr	w1, [sp, 20]
	ldr	w0, [sp, 16]
	sub	w0, w1, w0
	str	w0, [sp, 20]
	ldr	w0, [sp, 20]
	mov	w1, 57025
	movk	w1, 0x3531, lsl 16
	smull	x1, w0, w1
	lsr	x1, x1, 32
	asr	w2, w1, 4
	asr	w1, w0, 31
	sub	w1, w2, w1
	mov	w2, 77
	mul	w1, w1, w2
	sub	w1, w0, w1
	mov	w0, w1
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
