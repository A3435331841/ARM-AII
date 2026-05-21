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
	mov	w2, 1313
	mov	w11, 2
	mov	w0, 0
	movk	w2, 0x8334, lsl 16
	mov	w1, 999
	mov	w6, 3
.L16:
	mov	w7, 5
.L14:
	mov	w8, 4
.L12:
	mov	w9, 6
.L10:
	mov	w10, 5
.L8:
	mov	w5, 5
.L6:
	mov	w4, 3
.L3:
	add	w0, w0, 3
	subs	w4, w4, #1
	smull	x3, w0, w2
	lsr	x3, x3, 32
	add	w3, w0, w3
	asr	w3, w3, 9
	sub	w3, w3, w0, asr 31
	msub	w3, w3, w1, w0
	add	w3, w3, 3
	smull	x0, w3, w2
	lsr	x0, x0, 32
	add	w0, w3, w0
	asr	w0, w0, 9
	sub	w0, w0, w3, asr 31
	msub	w0, w0, w1, w3
	add	w0, w0, 3
	smull	x3, w0, w2
	lsr	x3, x3, 32
	add	w3, w0, w3
	asr	w3, w3, 9
	sub	w3, w3, w0, asr 31
	msub	w3, w3, w1, w0
	add	w3, w3, 3
	smull	x0, w3, w2
	lsr	x0, x0, 32
	add	w0, w3, w0
	asr	w0, w0, 9
	sub	w0, w0, w3, asr 31
	msub	w0, w0, w1, w3
	add	w0, w0, 3
	smull	x3, w0, w2
	lsr	x3, x3, 32
	add	w3, w0, w3
	asr	w3, w3, 9
	sub	w3, w3, w0, asr 31
	msub	w3, w3, w1, w0
	add	w3, w3, 3
	smull	x0, w3, w2
	lsr	x0, x0, 32
	add	w0, w3, w0
	asr	w0, w0, 9
	sub	w0, w0, w3, asr 31
	msub	w0, w0, w1, w3
	add	w0, w0, 3
	smull	x3, w0, w2
	lsr	x3, x3, 32
	add	w3, w0, w3
	asr	w3, w3, 9
	sub	w3, w3, w0, asr 31
	msub	w3, w3, w1, w0
	add	w3, w3, 3
	smull	x0, w3, w2
	lsr	x0, x0, 32
	add	w0, w3, w0
	asr	w0, w0, 9
	sub	w0, w0, w3, asr 31
	msub	w0, w0, w1, w3
	add	w0, w0, 3
	smull	x3, w0, w2
	lsr	x3, x3, 32
	add	w3, w0, w3
	asr	w3, w3, 9
	sub	w3, w3, w0, asr 31
	msub	w3, w3, w1, w0
	add	w3, w3, 3
	smull	x0, w3, w2
	lsr	x0, x0, 32
	add	w0, w3, w0
	asr	w0, w0, 9
	sub	w0, w0, w3, asr 31
	msub	w0, w0, w1, w3
	add	w0, w0, 3
	smull	x3, w0, w2
	lsr	x3, x3, 32
	add	w3, w0, w3
	asr	w3, w3, 9
	sub	w3, w3, w0, asr 31
	msub	w3, w3, w1, w0
	add	w3, w3, 3
	smull	x0, w3, w2
	lsr	x0, x0, 32
	add	w0, w3, w0
	asr	w0, w0, 9
	sub	w0, w0, w3, asr 31
	msub	w0, w0, w1, w3
	add	w0, w0, 3
	smull	x3, w0, w2
	lsr	x3, x3, 32
	add	w3, w0, w3
	asr	w3, w3, 9
	sub	w3, w3, w0, asr 31
	msub	w3, w3, w1, w0
	add	w3, w3, 3
	smull	x0, w3, w2
	lsr	x0, x0, 32
	add	w0, w3, w0
	asr	w0, w0, 9
	sub	w0, w0, w3, asr 31
	msub	w0, w0, w1, w3
	add	w0, w0, 3
	smull	x3, w0, w2
	lsr	x3, x3, 32
	add	w3, w0, w3
	asr	w3, w3, 9
	sub	w3, w3, w0, asr 31
	msub	w3, w3, w1, w0
	add	w3, w3, 3
	smull	x0, w3, w2
	lsr	x0, x0, 32
	add	w0, w3, w0
	asr	w0, w0, 9
	sub	w0, w0, w3, asr 31
	msub	w0, w0, w1, w3
	add	w0, w0, 3
	smull	x3, w0, w2
	lsr	x3, x3, 32
	add	w3, w0, w3
	asr	w3, w3, 9
	sub	w3, w3, w0, asr 31
	msub	w3, w3, w1, w0
	add	w3, w3, 3
	smull	x0, w3, w2
	lsr	x0, x0, 32
	add	w0, w3, w0
	asr	w0, w0, 9
	sub	w0, w0, w3, asr 31
	msub	w0, w0, w1, w3
	add	w0, w0, 3
	smull	x3, w0, w2
	lsr	x3, x3, 32
	add	w3, w0, w3
	asr	w3, w3, 9
	sub	w3, w3, w0, asr 31
	msub	w3, w3, w1, w0
	add	w3, w3, 3
	smull	x0, w3, w2
	lsr	x0, x0, 32
	add	w0, w3, w0
	asr	w0, w0, 9
	sub	w0, w0, w3, asr 31
	msub	w0, w0, w1, w3
	add	w0, w0, 3
	smull	x3, w0, w2
	lsr	x3, x3, 32
	add	w3, w0, w3
	asr	w3, w3, 9
	sub	w3, w3, w0, asr 31
	msub	w3, w3, w1, w0
	add	w3, w3, 3
	smull	x0, w3, w2
	lsr	x0, x0, 32
	add	w0, w3, w0
	asr	w0, w0, 9
	sub	w0, w0, w3, asr 31
	msub	w0, w0, w1, w3
	add	w0, w0, 3
	smull	x3, w0, w2
	lsr	x3, x3, 32
	add	w3, w0, w3
	asr	w3, w3, 9
	sub	w3, w3, w0, asr 31
	msub	w3, w3, w1, w0
	add	w3, w3, 3
	smull	x0, w3, w2
	lsr	x0, x0, 32
	add	w0, w3, w0
	asr	w0, w0, 9
	sub	w0, w0, w3, asr 31
	msub	w0, w0, w1, w3
	add	w0, w0, 3
	smull	x3, w0, w2
	lsr	x3, x3, 32
	add	w3, w0, w3
	asr	w3, w3, 9
	sub	w3, w3, w0, asr 31
	msub	w3, w3, w1, w0
	add	w3, w3, 3
	smull	x0, w3, w2
	lsr	x0, x0, 32
	add	w0, w3, w0
	asr	w0, w0, 9
	sub	w0, w0, w3, asr 31
	msub	w0, w0, w1, w3
	add	w0, w0, 3
	smull	x3, w0, w2
	lsr	x3, x3, 32
	add	w3, w0, w3
	asr	w3, w3, 9
	sub	w3, w3, w0, asr 31
	msub	w3, w3, w1, w0
	add	w3, w3, 3
	smull	x0, w3, w2
	lsr	x0, x0, 32
	add	w0, w3, w0
	asr	w0, w0, 9
	sub	w0, w0, w3, asr 31
	msub	w0, w0, w1, w3
	add	w0, w0, 3
	smull	x3, w0, w2
	lsr	x3, x3, 32
	add	w3, w0, w3
	asr	w3, w3, 9
	sub	w3, w3, w0, asr 31
	msub	w3, w3, w1, w0
	add	w3, w3, 3
	smull	x0, w3, w2
	lsr	x0, x0, 32
	add	w0, w3, w0
	asr	w0, w0, 9
	sub	w0, w0, w3, asr 31
	msub	w0, w0, w1, w3
	add	w0, w0, 3
	smull	x3, w0, w2
	lsr	x3, x3, 32
	add	w3, w0, w3
	asr	w3, w3, 9
	sub	w3, w3, w0, asr 31
	msub	w3, w3, w1, w0
	add	w3, w3, 3
	smull	x0, w3, w2
	lsr	x0, x0, 32
	add	w0, w3, w0
	asr	w0, w0, 9
	sub	w0, w0, w3, asr 31
	msub	w0, w0, w1, w3
	add	w0, w0, 3
	smull	x3, w0, w2
	lsr	x3, x3, 32
	add	w3, w0, w3
	asr	w3, w3, 9
	sub	w3, w3, w0, asr 31
	msub	w3, w3, w1, w0
	add	w3, w3, 3
	smull	x0, w3, w2
	lsr	x0, x0, 32
	add	w0, w3, w0
	asr	w0, w0, 9
	sub	w0, w0, w3, asr 31
	msub	w0, w0, w1, w3
	add	w0, w0, 3
	smull	x3, w0, w2
	lsr	x3, x3, 32
	add	w3, w0, w3
	asr	w3, w3, 9
	sub	w3, w3, w0, asr 31
	msub	w3, w3, w1, w0
	add	w3, w3, 3
	smull	x0, w3, w2
	lsr	x0, x0, 32
	add	w0, w3, w0
	asr	w0, w0, 9
	sub	w0, w0, w3, asr 31
	msub	w0, w0, w1, w3
	add	w0, w0, 3
	smull	x3, w0, w2
	lsr	x3, x3, 32
	add	w3, w0, w3
	asr	w3, w3, 9
	sub	w3, w3, w0, asr 31
	msub	w3, w3, w1, w0
	add	w3, w3, 3
	smull	x0, w3, w2
	lsr	x0, x0, 32
	add	w0, w3, w0
	asr	w0, w0, 9
	sub	w0, w0, w3, asr 31
	msub	w0, w0, w1, w3
	add	w0, w0, 3
	smull	x3, w0, w2
	lsr	x3, x3, 32
	add	w3, w0, w3
	asr	w3, w3, 9
	sub	w3, w3, w0, asr 31
	msub	w3, w3, w1, w0
	add	w3, w3, 3
	smull	x0, w3, w2
	lsr	x0, x0, 32
	add	w0, w3, w0
	asr	w0, w0, 9
	sub	w0, w0, w3, asr 31
	msub	w0, w0, w1, w3
	add	w0, w0, 3
	smull	x3, w0, w2
	lsr	x3, x3, 32
	add	w3, w0, w3
	asr	w3, w3, 9
	sub	w3, w3, w0, asr 31
	msub	w3, w3, w1, w0
	add	w3, w3, 3
	smull	x0, w3, w2
	lsr	x0, x0, 32
	add	w0, w3, w0
	asr	w0, w0, 9
	sub	w0, w0, w3, asr 31
	msub	w0, w0, w1, w3
	add	w0, w0, 3
	smull	x3, w0, w2
	lsr	x3, x3, 32
	add	w3, w0, w3
	asr	w3, w3, 9
	sub	w3, w3, w0, asr 31
	msub	w3, w3, w1, w0
	add	w3, w3, 3
	smull	x0, w3, w2
	lsr	x0, x0, 32
	add	w0, w3, w0
	asr	w0, w0, 9
	sub	w0, w0, w3, asr 31
	msub	w0, w0, w1, w3
	add	w0, w0, 3
	smull	x3, w0, w2
	lsr	x3, x3, 32
	add	w3, w0, w3
	asr	w3, w3, 9
	sub	w3, w3, w0, asr 31
	msub	w3, w3, w1, w0
	add	w3, w3, 3
	smull	x0, w3, w2
	lsr	x0, x0, 32
	add	w0, w3, w0
	asr	w0, w0, 9
	sub	w0, w0, w3, asr 31
	msub	w0, w0, w1, w3
	add	w0, w0, 3
	smull	x3, w0, w2
	lsr	x3, x3, 32
	add	w3, w0, w3
	asr	w3, w3, 9
	sub	w3, w3, w0, asr 31
	msub	w3, w3, w1, w0
	add	w3, w3, 3
	smull	x0, w3, w2
	lsr	x0, x0, 32
	add	w0, w3, w0
	asr	w0, w0, 9
	sub	w0, w0, w3, asr 31
	msub	w0, w0, w1, w3
	add	w0, w0, 3
	smull	x3, w0, w2
	lsr	x3, x3, 32
	add	w3, w0, w3
	asr	w3, w3, 9
	sub	w3, w3, w0, asr 31
	msub	w3, w3, w1, w0
	add	w3, w3, 3
	smull	x0, w3, w2
	lsr	x0, x0, 32
	add	w0, w3, w0
	asr	w0, w0, 9
	sub	w0, w0, w3, asr 31
	msub	w0, w0, w1, w3
	add	w0, w0, 3
	smull	x3, w0, w2
	lsr	x3, x3, 32
	add	w3, w0, w3
	asr	w3, w3, 9
	sub	w3, w3, w0, asr 31
	msub	w3, w3, w1, w0
	add	w3, w3, 3
	smull	x0, w3, w2
	lsr	x0, x0, 32
	add	w0, w3, w0
	asr	w0, w0, 9
	sub	w0, w0, w3, asr 31
	msub	w0, w0, w1, w3
	add	w0, w0, 3
	smull	x3, w0, w2
	lsr	x3, x3, 32
	add	w3, w0, w3
	asr	w3, w3, 9
	sub	w3, w3, w0, asr 31
	msub	w3, w3, w1, w0
	add	w3, w3, 3
	smull	x0, w3, w2
	lsr	x0, x0, 32
	add	w0, w3, w0
	asr	w0, w0, 9
	sub	w0, w0, w3, asr 31
	msub	w0, w0, w1, w3
	bne	.L3
	subs	w5, w5, #1
	bne	.L6
	subs	w10, w10, #1
	bne	.L8
	subs	w9, w9, #1
	bne	.L10
	subs	w8, w8, #1
	bne	.L12
	subs	w7, w7, #1
	bne	.L14
	subs	w6, w6, #1
	bne	.L16
	cmp	w11, 1
	beq	.L1
	mov	w11, 1
	mov	w6, 3
	b	.L16
.L1:
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
