	.arch armv8-a
	.file	"26_scope4.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z4getAv
	.type	_Z4getAv, %function
_Z4getAv:
.LFB0:
	.cfi_startproc
	adrp	x1, .LANCHOR0
	ldr	w0, [x1, #:lo12:.LANCHOR0]
	add	w0, w0, 1
	str	w0, [x1, #:lo12:.LANCHOR0]
	ret
	.cfi_endproc
.LFE0:
	.size	_Z4getAv, .-_Z4getAv
	.align	2
	.p2align 4,,11
	.global	_Z2f1i
	.type	_Z2f1i, %function
_Z2f1i:
.LFB1:
	.cfi_startproc
	adrp	x2, .LANCHOR0
	add	x3, x2, :lo12:.LANCHOR0
	ldr	w1, [x2, #:lo12:.LANCHOR0]
	ldr	w5, [x3, 4]
	add	w4, w1, 1
	add	w1, w1, 2
	add	w0, w0, w5
	str	w1, [x2, #:lo12:.LANCHOR0]
	add	w1, w1, w4, lsl 1
	add	w1, w1, w0
	add	w1, w1, w4
	str	w1, [x3, 4]
	ret
	.cfi_endproc
.LFE1:
	.size	_Z2f1i, .-_Z2f1i
	.align	2
	.p2align 4,,11
	.global	_Z2f2v
	.type	_Z2f2v, %function
_Z2f2v:
.LFB2:
	.cfi_startproc
	adrp	x2, .LANCHOR0
	add	x0, x2, :lo12:.LANCHOR0
	ldr	w3, [x2, #:lo12:.LANCHOR0]
	ldp	w4, w1, [x0, 4]
	add	w3, w3, 1
	str	w3, [x2, #:lo12:.LANCHOR0]
	add	w1, w4, w1, lsl 1
	str	w1, [x0, 4]
	ret
	.cfi_endproc
.LFE2:
	.size	_Z2f2v, .-_Z2f2v
	.align	2
	.p2align 4,,11
	.global	_Z2f3v
	.type	_Z2f3v, %function
_Z2f3v:
.LFB3:
	.cfi_startproc
	adrp	x2, .LANCHOR0
	add	x4, x2, :lo12:.LANCHOR0
	ldr	w0, [x2, #:lo12:.LANCHOR0]
	ldr	w5, [x4, 4]
	add	w3, w0, 1
	add	w1, w0, 2
	add	w3, w3, w5
	add	w0, w0, 3
	add	w1, w3, w1, lsl 1
	str	w0, [x2, #:lo12:.LANCHOR0]
	str	w1, [x4, 4]
	ret
	.cfi_endproc
.LFE3:
	.size	_Z2f3v, .-_Z2f3v
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB4:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	adrp	x5, .LANCHOR0
	add	x18, x5, :lo12:.LANCHOR0
	mov	x29, sp
	ldr	w1, [x5, #:lo12:.LANCHOR0]
	mov	w4, 0
	str	x19, [sp, 16]
	.cfi_offset 19, -16
	add	w3, w1, 1
	add	w6, w1, 2
	add	w2, w1, 3
	add	w0, w6, w3
	add	w8, w1, 4
	add	w11, w1, 6
	add	w0, w0, w2, lsl 1
	add	w7, w1, 7
	add	w0, w0, w8
	add	w8, w1, 9
	add	w0, w0, w2
	add	w10, w1, 10
	add	w0, w0, w3, lsl 1
	add	w9, w1, 12
	add	w0, w0, w11
	add	w2, w1, 13
	add	w7, w0, w7, lsl 1
	add	w13, w1, 16
	add	w7, w7, w6
	add	w15, w1, 17
	add	w7, w7, w8, lsl 1
	add	w14, w1, 19
	add	w7, w7, w10
	add	w0, w1, 20
	add	w7, w7, w8
	add	w10, w1, 24
	add	w7, w7, w3, lsl 1
	add	w12, w1, 23
	add	w7, w7, w9
	add	w11, w1, 25
	add	w2, w7, w2, lsl 1
	add	w9, w1, 27
	add	w2, w2, w6
	add	w8, w1, 28
	add	w2, w2, w13, lsl 1
	add	w17, w1, 31
	add	w2, w2, w15
	add	w19, w1, 30
	add	w2, w2, w13
	add	w30, w1, 32
	add	w2, w2, w3, lsl 1
	add	w16, w1, 34
	add	w2, w2, w14
	add	w7, w1, 35
	add	w0, w2, w0, lsl 1
	add	w13, w1, 38
	add	w0, w0, w12
	add	w15, w1, 37
	add	w0, w0, w10, lsl 1
	add	w14, w1, 39
	add	w0, w0, w11
	add	w12, w1, 41
	add	w0, w0, w10
	add	w2, w1, 42
	add	w0, w0, w3, lsl 1
	add	w10, w1, 44
	add	w0, w0, w9
	add	w11, w1, 45
	add	w8, w0, w8, lsl 1
	add	w9, w1, 47
	add	w8, w8, w19
	add	w0, w1, 48
	add	w8, w8, w17, lsl 1
	add	w1, w1, 49
	add	w8, w8, w30
	str	w3, [x18, 8]
	add	w8, w8, w17
	add	w8, w8, w3, lsl 1
	add	w8, w8, w16
	add	w7, w8, w7, lsl 1
	add	w7, w7, w15
	add	w7, w7, w13, lsl 1
	add	w7, w7, w14
	add	w7, w7, w13
	add	w7, w7, w3, lsl 1
	add	w7, w7, w12
	add	w2, w7, w2, lsl 1
	add	w2, w2, w6
	add	w2, w2, w10, lsl 1
	add	w2, w2, w11
	add	w2, w2, w10
	add	w2, w2, w3, lsl 1
	add	w2, w2, w9
	add	w0, w2, w0, lsl 1
.L8:
	add	w7, w1, 1
	add	w2, w0, w6
	add	w9, w1, 2
	add	w8, w1, 4
	add	w2, w2, w7, lsl 1
	add	w0, w1, 5
	add	w2, w2, w9
	add	w2, w2, w7
	add	w2, w2, w3, lsl 1
	add	w2, w2, w8
	add	w0, w2, w0, lsl 1
	cmp	w4, 1
	beq	.L11
.L7:
	add	w7, w1, 7
	add	w2, w0, w6
	add	w6, w1, 8
	add	w8, w1, 10
	add	w2, w2, w7, lsl 1
	add	w0, w1, 11
	add	w2, w2, w6
	add	w1, w1, 13
	add	w2, w2, w7
	add	w4, w4, 1
	add	w2, w2, w3, lsl 1
	mov	w6, w1
	add	w2, w2, w8
	add	w0, w2, w0, lsl 1
	cmp	w4, 3
	bne	.L8
	add	x2, x5, :lo12:.LANCHOR0
	str	w1, [x5, #:lo12:.LANCHOR0]
	str	w0, [x2, 4]
	bl	putint
	mov	w0, 0
	ldr	x19, [sp, 16]
	ldp	x29, x30, [sp], 32
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret
.L11:
	.cfi_restore_state
	add	w4, w1, 8
	add	w2, w1, 7
	add	w0, w2, w0
	add	w2, w1, 9
	add	w0, w0, w4, lsl 1
	add	w8, w1, 11
	add	w0, w0, w2
	add	w2, w1, 12
	add	w0, w0, w4
	add	w7, w1, 14
	add	w0, w0, w3, lsl 1
	add	w9, w1, 15
	add	w0, w0, w8
	add	w8, w1, 17
	add	w2, w0, w2, lsl 1
	add	w0, w1, 18
	add	w2, w2, w6
	add	w1, w1, 13
	add	w2, w2, w7, lsl 1
	mov	w4, 2
	add	w2, w2, w9
	add	w2, w2, w7
	add	w2, w2, w3, lsl 1
	add	w2, w2, w8
	add	w0, w2, w0, lsl 1
	b	.L7
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.global	count
	.global	sum
	.global	a
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	count, %object
	.size	count, 4
count:
	.zero	4
	.type	sum, %object
	.size	sum, 4
sum:
	.zero	4
	.type	a, %object
	.size	a, 4
a:
	.zero	4
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
