	.arch armv8-a
	.file	"h-9-01.cpp"
	.text
	.global	seed
	.bss
	.align	2
	.type	seed, %object
	.size	seed, 4
seed:
	.zero	4
	.text
	.align	2
	.global	_Z4randv
	.type	_Z4randv, %function
_Z4randv:
.LFB0:
	.cfi_startproc
	adrp	x0, seed
	add	x0, x0, :lo12:seed
	ldr	w1, [x0]
	mov	w0, 57186
	movk	w0, 0x130, lsl 16
	mul	w1, w1, w0
	mov	w0, 23333
	add	w1, w1, w0
	mov	w0, 36553
	movk	w0, 0x1579, lsl 16
	smull	x0, w1, w0
	lsr	x0, x0, 32
	asr	w2, w0, 23
	asr	w0, w1, 31
	sub	w0, w2, w0
	mov	w2, 57607
	movk	w2, 0x5f5, lsl 16
	mul	w0, w0, w2
	sub	w0, w1, w0
	adrp	x1, seed
	add	x1, x1, :lo12:seed
	str	w0, [x1]
	adrp	x0, seed
	add	x0, x0, :lo12:seed
	ldr	w0, [x0]
	cmp	w0, 0
	bge	.L2
	adrp	x0, seed
	add	x0, x0, :lo12:seed
	ldr	w1, [x0]
	mov	w0, 57607
	movk	w0, 0x5f5, lsl 16
	add	w1, w1, w0
	adrp	x0, seed
	add	x0, x0, :lo12:seed
	str	w1, [x0]
.L2:
	adrp	x0, seed
	add	x0, x0, :lo12:seed
	ldr	w0, [x0]
	ret
	.cfi_endproc
.LFE0:
	.size	_Z4randv, .-_Z4randv
	.align	2
	.global	_Z3gcdii
	.type	_Z3gcdii, %function
_Z3gcdii:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	w0, [sp, 12]
	str	w1, [sp, 8]
	b	.L5
.L6:
	ldr	w0, [sp, 8]
	str	w0, [sp, 28]
	ldr	w0, [sp, 12]
	ldr	w1, [sp, 8]
	sdiv	w2, w0, w1
	ldr	w1, [sp, 8]
	mul	w1, w2, w1
	sub	w0, w0, w1
	str	w0, [sp, 8]
	ldr	w0, [sp, 28]
	str	w0, [sp, 12]
.L5:
	ldr	w0, [sp, 8]
	cmp	w0, 0
	bne	.L6
	ldr	w0, [sp, 12]
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z3gcdii, .-_Z3gcdii
	.align	2
	.global	_Z13prime_factorsi
	.type	_Z13prime_factorsi, %function
_Z13prime_factorsi:
.LFB2:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	w0, [sp, 12]
	str	wzr, [sp, 24]
	mov	w0, 3
	str	w0, [sp, 28]
	b	.L9
.L10:
	ldr	w0, [sp, 12]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 12]
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L9:
	ldr	w0, [sp, 12]
	and	w0, w0, 1
	cmp	w0, 0
	beq	.L10
	b	.L11
.L13:
	ldr	w1, [sp, 12]
	ldr	w0, [sp, 28]
	sdiv	w0, w1, w0
	str	w0, [sp, 12]
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L12:
	ldr	w0, [sp, 12]
	ldr	w1, [sp, 28]
	sdiv	w2, w0, w1
	ldr	w1, [sp, 28]
	mul	w1, w2, w1
	sub	w0, w0, w1
	cmp	w0, 0
	beq	.L13
	ldr	w0, [sp, 28]
	add	w0, w0, 2
	str	w0, [sp, 28]
.L11:
	ldr	w0, [sp, 28]
	mul	w0, w0, w0
	ldr	w1, [sp, 12]
	cmp	w1, w0
	bge	.L12
	ldr	w0, [sp, 12]
	cmp	w0, 2
	ble	.L15
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L15:
	ldr	w0, [sp, 24]
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z13prime_factorsi, .-_Z13prime_factorsi
	.align	2
	.global	main
	.type	main, %function
main:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	wzr, [sp, 16]
	str	wzr, [sp, 20]
	bl	getint
	str	w0, [sp, 28]
	bl	getint
	mov	w1, w0
	adrp	x0, seed
	add	x0, x0, :lo12:seed
	str	w1, [x0]
	bl	starttime
	b	.L18
.L21:
	str	wzr, [sp, 24]
	ldr	w0, [sp, 20]
	and	w0, w0, 1
	cmp	w0, 0
	bne	.L19
	bl	_Z4randv
	mov	w1, 50349
	movk	w1, 0x68c8, lsl 16
	smull	x1, w0, w1
	lsr	x1, x1, 32
	asr	w1, w1, 12
	asr	w0, w0, 31
	sub	w0, w0, w1
	ldr	w1, [sp, 16]
	add	w0, w1, w0
	str	w0, [sp, 16]
	ldr	w0, [sp, 16]
	bl	_Z13prime_factorsi
	str	w0, [sp, 24]
	b	.L20
.L19:
	bl	_Z4randv
	mov	w1, w0
	mov	w0, 50349
	movk	w0, 0x68c8, lsl 16
	smull	x0, w1, w0
	lsr	x0, x0, 32
	asr	w2, w0, 12
	asr	w0, w1, 31
	sub	w0, w2, w0
	mov	w2, 10007
	mul	w0, w0, w2
	sub	w0, w1, w0
	ldr	w1, [sp, 16]
	add	w0, w1, w0
	str	w0, [sp, 16]
	ldr	w0, [sp, 16]
	bl	_Z13prime_factorsi
	str	w0, [sp, 24]
.L20:
	ldr	w1, [sp, 16]
	ldr	w0, [sp, 24]
	add	w0, w1, w0
	str	w0, [sp, 16]
	ldr	w0, [sp, 16]
	negs	w1, w0
	and	w0, w0, 255
	and	w1, w1, 255
	csneg	w0, w0, w1, mi
	str	w0, [sp, 16]
	ldr	w0, [sp, 16]
	bl	putint
	mov	w0, 10
	bl	putch
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	str	w0, [sp, 20]
.L18:
	ldr	w1, [sp, 20]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	blt	.L21
	bl	stoptime
	mov	w0, 0
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
