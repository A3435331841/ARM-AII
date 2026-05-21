	.arch armv8-a
	.file	"34_multi_loop.cpp"
	.text
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	mov	w3, 1313
	mov	w13, 2
	mov	w0, 0
	movk	w3, 0x8334, lsl 16
	mov	w2, 999
	mov	w8, 3
.L20:
	mov	w9, 5
.L18:
	mov	w10, 4
.L16:
	mov	w11, 6
.L14:
	mov	w12, 5
.L12:
	mov	w7, 5
.L10:
	mov	w6, 3
.L8:
	mov	w5, 3
.L6:
	mov	w4, 3
.L3:
	add	w0, w0, 3
	subs	w4, w4, #1
	smull	x1, w0, w3
	lsr	x1, x1, 32
	add	w1, w0, w1
	asr	w1, w1, 9
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w2, w0
	add	w1, w1, 3
	smull	x0, w1, w3
	lsr	x0, x0, 32
	add	w0, w1, w0
	asr	w0, w0, 9
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w2, w1
	add	w0, w0, 3
	smull	x1, w0, w3
	lsr	x1, x1, 32
	add	w1, w0, w1
	asr	w1, w1, 9
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w2, w0
	add	w1, w1, 3
	smull	x0, w1, w3
	lsr	x0, x0, 32
	add	w0, w1, w0
	asr	w0, w0, 9
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w2, w1
	add	w0, w0, 3
	smull	x1, w0, w3
	lsr	x1, x1, 32
	add	w1, w0, w1
	asr	w1, w1, 9
	sub	w1, w1, w0, asr 31
	msub	w1, w1, w2, w0
	add	w1, w1, 3
	smull	x0, w1, w3
	lsr	x0, x0, 32
	add	w0, w1, w0
	asr	w0, w0, 9
	sub	w0, w0, w1, asr 31
	msub	w0, w0, w2, w1
	bne	.L3
	subs	w5, w5, #1
	bne	.L6
	subs	w6, w6, #1
	bne	.L8
	subs	w7, w7, #1
	bne	.L10
	subs	w12, w12, #1
	bne	.L12
	subs	w11, w11, #1
	bne	.L14
	subs	w10, w10, #1
	bne	.L16
	subs	w9, w9, #1
	bne	.L18
	subs	w8, w8, #1
	bne	.L20
	cmp	w13, 1
	beq	.L1
	mov	w13, 1
	mov	w8, 3
	b	.L20
.L1:
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
