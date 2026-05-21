	.arch armv8-a
	.file	"fft0.cpp"
	.text
	.section	.rodata
	.align	2
	.type	_ZL3mod, %object
	.size	_ZL3mod, 4
_ZL3mod:
	.word	998244353
	.global	d
	.bss
	.align	2
	.type	d, %object
	.size	d, 4
d:
	.zero	4
	.text
	.align	2
	.global	_Z8multiplyii
	.type	_Z8multiplyii, %function
_Z8multiplyii:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	w0, [sp, 28]
	str	w1, [sp, 24]
	ldr	w0, [sp, 24]
	cmp	w0, 0
	bne	.L2
	mov	w0, 0
	b	.L3
.L2:
	ldr	w0, [sp, 24]
	cmp	w0, 1
	bne	.L4
	ldr	w1, [sp, 28]
	mov	w0, 51217
	movk	w0, 0x1135, lsl 16
	smull	x0, w1, w0
	lsr	x0, x0, 32
	asr	w2, w0, 26
	asr	w0, w1, 31
	sub	w0, w2, w0
	mov	w2, 1
	movk	w2, 0x3b80, lsl 16
	mul	w0, w0, w2
	sub	w0, w1, w0
	b	.L3
.L4:
	ldr	w0, [sp, 24]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	mov	w1, w0
	ldr	w0, [sp, 28]
	bl	_Z8multiplyii
	str	w0, [sp, 44]
	ldr	w0, [sp, 44]
	lsl	w0, w0, 1
	mov	w1, 51217
	movk	w1, 0x1135, lsl 16
	smull	x1, w0, w1
	lsr	x1, x1, 32
	asr	w2, w1, 26
	asr	w1, w0, 31
	sub	w2, w2, w1
	mov	w1, 1
	movk	w1, 0x3b80, lsl 16
	mul	w1, w2, w1
	sub	w0, w0, w1
	str	w0, [sp, 44]
	ldr	w0, [sp, 24]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	cmp	w0, 1
	bne	.L5
	ldr	w1, [sp, 44]
	ldr	w0, [sp, 28]
	add	w1, w1, w0
	mov	w0, 51217
	movk	w0, 0x1135, lsl 16
	smull	x0, w1, w0
	lsr	x0, x0, 32
	asr	w2, w0, 26
	asr	w0, w1, 31
	sub	w0, w2, w0
	mov	w2, 1
	movk	w2, 0x3b80, lsl 16
	mul	w0, w0, w2
	sub	w0, w1, w0
	b	.L3
.L5:
	ldr	w0, [sp, 44]
.L3:
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z8multiplyii, .-_Z8multiplyii
	.align	2
	.global	_Z5powerii
	.type	_Z5powerii, %function
_Z5powerii:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	w0, [sp, 28]
	str	w1, [sp, 24]
	ldr	w0, [sp, 24]
	cmp	w0, 0
	bne	.L7
	mov	w0, 1
	b	.L8
.L7:
	ldr	w0, [sp, 24]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	mov	w1, w0
	ldr	w0, [sp, 28]
	bl	_Z5powerii
	str	w0, [sp, 44]
	ldr	w1, [sp, 44]
	ldr	w0, [sp, 44]
	bl	_Z8multiplyii
	str	w0, [sp, 44]
	ldr	w0, [sp, 24]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	cmp	w0, 1
	bne	.L9
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 44]
	bl	_Z8multiplyii
	b	.L8
.L9:
	ldr	w0, [sp, 44]
.L8:
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z5powerii, .-_Z5powerii
	.section	.rodata
	.align	2
	.type	_ZL6maxlen, %object
	.size	_ZL6maxlen, 4
_ZL6maxlen:
	.word	2097152
	.global	temp
	.bss
	.align	3
	.type	temp, %object
	.size	temp, 8388608
temp:
	.zero	8388608
	.global	a
	.align	3
	.type	a, %object
	.size	a, 8388608
a:
	.zero	8388608
	.global	b
	.align	3
	.type	b, %object
	.size	b, 8388608
b:
	.zero	8388608
	.global	c
	.align	3
	.type	c, %object
	.size	c, 8388608
c:
	.zero	8388608
	.text
	.align	2
	.global	_Z7memmovePiiS_i
	.type	_Z7memmovePiiS_i, %function
_Z7memmovePiiS_i:
.LFB2:
	.cfi_startproc
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	str	x0, [sp, 24]
	str	w1, [sp, 20]
	str	x2, [sp, 8]
	str	w3, [sp, 16]
	str	wzr, [sp, 44]
	b	.L11
.L12:
	ldrsw	x0, [sp, 44]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x1, x1, x0
	ldr	w2, [sp, 20]
	ldr	w0, [sp, 44]
	add	w0, w2, w0
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x2, [sp, 24]
	add	x0, x2, x0
	ldr	w1, [x1]
	str	w1, [x0]
	ldr	w0, [sp, 44]
	add	w0, w0, 1
	str	w0, [sp, 44]
.L11:
	ldr	w1, [sp, 44]
	ldr	w0, [sp, 16]
	cmp	w1, w0
	blt	.L12
	ldr	w0, [sp, 44]
	add	sp, sp, 48
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z7memmovePiiS_i, .-_Z7memmovePiiS_i
	.align	2
	.global	_Z3fftPiiii
	.type	_Z3fftPiiii, %function
_Z3fftPiiii:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -80]!
	.cfi_def_cfa_offset 80
	.cfi_offset 29, -80
	.cfi_offset 30, -72
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -64
	.cfi_offset 20, -56
	str	x0, [sp, 56]
	str	w1, [sp, 52]
	str	w2, [sp, 48]
	str	w3, [sp, 44]
	ldr	w0, [sp, 48]
	cmp	w0, 1
	bne	.L15
	mov	w0, 1
	b	.L16
.L15:
	str	wzr, [sp, 64]
	b	.L17
.L20:
	ldr	w0, [sp, 64]
	and	w0, w0, 1
	cmp	w0, 0
	bne	.L18
	ldr	w1, [sp, 64]
	ldr	w0, [sp, 52]
	add	w0, w1, w0
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 56]
	add	x1, x1, x0
	ldr	w0, [sp, 64]
	lsr	w2, w0, 31
	add	w0, w2, w0
	asr	w0, w0, 1
	mov	w3, w0
	ldr	w2, [x1]
	adrp	x0, temp
	add	x0, x0, :lo12:temp
	sxtw	x1, w3
	str	w2, [x0, x1, lsl 2]
	b	.L19
.L18:
	ldr	w1, [sp, 64]
	ldr	w0, [sp, 52]
	add	w0, w1, w0
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 56]
	add	x1, x1, x0
	ldr	w0, [sp, 48]
	lsr	w2, w0, 31
	add	w0, w2, w0
	asr	w0, w0, 1
	mov	w3, w0
	ldr	w0, [sp, 64]
	lsr	w2, w0, 31
	add	w0, w2, w0
	asr	w0, w0, 1
	add	w3, w3, w0
	ldr	w2, [x1]
	adrp	x0, temp
	add	x0, x0, :lo12:temp
	sxtw	x1, w3
	str	w2, [x0, x1, lsl 2]
.L19:
	ldr	w0, [sp, 64]
	add	w0, w0, 1
	str	w0, [sp, 64]
.L17:
	ldr	w1, [sp, 64]
	ldr	w0, [sp, 48]
	cmp	w1, w0
	blt	.L20
	ldr	w3, [sp, 48]
	adrp	x0, temp
	add	x2, x0, :lo12:temp
	ldr	w1, [sp, 52]
	ldr	x0, [sp, 56]
	bl	_Z7memmovePiiS_i
	ldr	w0, [sp, 48]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	mov	w19, w0
	ldr	w1, [sp, 44]
	ldr	w0, [sp, 44]
	bl	_Z8multiplyii
	mov	w3, w0
	mov	w2, w19
	ldr	w1, [sp, 52]
	ldr	x0, [sp, 56]
	bl	_Z3fftPiiii
	ldr	w0, [sp, 48]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	mov	w1, w0
	ldr	w0, [sp, 52]
	add	w19, w1, w0
	ldr	w0, [sp, 48]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	mov	w20, w0
	ldr	w1, [sp, 44]
	ldr	w0, [sp, 44]
	bl	_Z8multiplyii
	mov	w3, w0
	mov	w2, w20
	mov	w1, w19
	ldr	x0, [sp, 56]
	bl	_Z3fftPiiii
	str	wzr, [sp, 64]
	mov	w0, 1
	str	w0, [sp, 68]
	b	.L21
.L22:
	ldr	w1, [sp, 52]
	ldr	w0, [sp, 64]
	add	w0, w1, w0
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 56]
	add	x0, x1, x0
	ldr	w0, [x0]
	str	w0, [sp, 72]
	ldr	w1, [sp, 52]
	ldr	w0, [sp, 64]
	add	w1, w1, w0
	ldr	w0, [sp, 48]
	lsr	w2, w0, 31
	add	w0, w2, w0
	asr	w0, w0, 1
	add	w0, w1, w0
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 56]
	add	x0, x1, x0
	ldr	w0, [x0]
	str	w0, [sp, 76]
	ldr	w1, [sp, 76]
	ldr	w0, [sp, 68]
	bl	_Z8multiplyii
	mov	w1, w0
	ldr	w0, [sp, 72]
	add	w1, w1, w0
	ldr	w2, [sp, 52]
	ldr	w0, [sp, 64]
	add	w0, w2, w0
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x2, [sp, 56]
	add	x2, x2, x0
	mov	w0, 51217
	movk	w0, 0x1135, lsl 16
	smull	x0, w1, w0
	lsr	x0, x0, 32
	asr	w3, w0, 26
	asr	w0, w1, 31
	sub	w0, w3, w0
	mov	w3, 1
	movk	w3, 0x3b80, lsl 16
	mul	w0, w0, w3
	sub	w0, w1, w0
	str	w0, [x2]
	ldr	w1, [sp, 76]
	ldr	w0, [sp, 68]
	bl	_Z8multiplyii
	mov	w1, w0
	ldr	w0, [sp, 72]
	sub	w1, w0, w1
	mov	w0, 1
	movk	w0, 0x3b80, lsl 16
	add	w1, w1, w0
	ldr	w2, [sp, 52]
	ldr	w0, [sp, 64]
	add	w2, w2, w0
	ldr	w0, [sp, 48]
	lsr	w3, w0, 31
	add	w0, w3, w0
	asr	w0, w0, 1
	add	w0, w2, w0
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x2, [sp, 56]
	add	x2, x2, x0
	mov	w0, 51217
	movk	w0, 0x1135, lsl 16
	smull	x0, w1, w0
	lsr	x0, x0, 32
	asr	w3, w0, 26
	asr	w0, w1, 31
	sub	w0, w3, w0
	mov	w3, 1
	movk	w3, 0x3b80, lsl 16
	mul	w0, w0, w3
	sub	w0, w1, w0
	str	w0, [x2]
	ldr	w1, [sp, 44]
	ldr	w0, [sp, 68]
	bl	_Z8multiplyii
	str	w0, [sp, 68]
	ldr	w0, [sp, 64]
	add	w0, w0, 1
	str	w0, [sp, 64]
.L21:
	ldr	w0, [sp, 48]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	mov	w1, w0
	ldr	w0, [sp, 64]
	cmp	w0, w1
	blt	.L22
	mov	w0, 0
.L16:
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 80
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	_Z3fftPiiii, .-_Z3fftPiiii
	.align	2
	.global	main
	.type	main, %function
main:
.LFB4:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	x19, [sp, 16]
	.cfi_offset 19, -32
	adrp	x0, a
	add	x0, x0, :lo12:a
	bl	getarray
	str	w0, [sp, 40]
	adrp	x0, b
	add	x0, x0, :lo12:b
	bl	getarray
	str	w0, [sp, 44]
	bl	starttime
	adrp	x0, d
	add	x0, x0, :lo12:d
	mov	w1, 1
	str	w1, [x0]
	b	.L24
.L25:
	adrp	x0, d
	add	x0, x0, :lo12:d
	ldr	w0, [x0]
	lsl	w1, w0, 1
	adrp	x0, d
	add	x0, x0, :lo12:d
	str	w1, [x0]
.L24:
	ldr	w1, [sp, 40]
	ldr	w0, [sp, 44]
	add	w0, w1, w0
	sub	w1, w0, #1
	adrp	x0, d
	add	x0, x0, :lo12:d
	ldr	w0, [x0]
	cmp	w1, w0
	bgt	.L25
	adrp	x0, d
	add	x0, x0, :lo12:d
	ldr	w19, [x0]
	adrp	x0, d
	add	x0, x0, :lo12:d
	ldr	w0, [x0]
	mov	w1, 998244352
	sdiv	w0, w1, w0
	mov	w1, w0
	mov	w0, 5
	bl	_Z5powerii
	mov	w3, w0
	mov	w2, w19
	mov	w1, 0
	adrp	x0, a
	add	x0, x0, :lo12:a
	bl	_Z3fftPiiii
	adrp	x0, d
	add	x0, x0, :lo12:d
	ldr	w19, [x0]
	adrp	x0, d
	add	x0, x0, :lo12:d
	ldr	w0, [x0]
	mov	w1, 998244352
	sdiv	w0, w1, w0
	mov	w1, w0
	mov	w0, 5
	bl	_Z5powerii
	mov	w3, w0
	mov	w2, w19
	mov	w1, 0
	adrp	x0, b
	add	x0, x0, :lo12:b
	bl	_Z3fftPiiii
	str	wzr, [sp, 36]
	b	.L26
.L27:
	adrp	x0, a
	add	x0, x0, :lo12:a
	ldrsw	x1, [sp, 36]
	ldr	w2, [x0, x1, lsl 2]
	adrp	x0, b
	add	x0, x0, :lo12:b
	ldrsw	x1, [sp, 36]
	ldr	w0, [x0, x1, lsl 2]
	mov	w1, w0
	mov	w0, w2
	bl	_Z8multiplyii
	mov	w2, w0
	adrp	x0, a
	add	x0, x0, :lo12:a
	ldrsw	x1, [sp, 36]
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 36]
	add	w0, w0, 1
	str	w0, [sp, 36]
.L26:
	adrp	x0, d
	add	x0, x0, :lo12:d
	ldr	w0, [x0]
	ldr	w1, [sp, 36]
	cmp	w1, w0
	blt	.L27
	adrp	x0, d
	add	x0, x0, :lo12:d
	ldr	w19, [x0]
	adrp	x0, d
	add	x0, x0, :lo12:d
	ldr	w0, [x0]
	mov	w1, -998244352
	sdiv	w1, w1, w0
	mov	w0, 998244352
	add	w0, w1, w0
	mov	w1, w0
	mov	w0, 5
	bl	_Z5powerii
	mov	w3, w0
	mov	w2, w19
	mov	w1, 0
	adrp	x0, a
	add	x0, x0, :lo12:a
	bl	_Z3fftPiiii
	str	wzr, [sp, 36]
	b	.L28
.L29:
	adrp	x0, a
	add	x0, x0, :lo12:a
	ldrsw	x1, [sp, 36]
	ldr	w19, [x0, x1, lsl 2]
	adrp	x0, d
	add	x0, x0, :lo12:d
	ldr	w0, [x0]
	mov	w1, 998244351
	bl	_Z5powerii
	mov	w1, w0
	mov	w0, w19
	bl	_Z8multiplyii
	mov	w2, w0
	adrp	x0, a
	add	x0, x0, :lo12:a
	ldrsw	x1, [sp, 36]
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 36]
	add	w0, w0, 1
	str	w0, [sp, 36]
.L28:
	adrp	x0, d
	add	x0, x0, :lo12:d
	ldr	w0, [x0]
	ldr	w1, [sp, 36]
	cmp	w1, w0
	blt	.L29
	bl	stoptime
	ldr	w1, [sp, 40]
	ldr	w0, [sp, 44]
	add	w0, w1, w0
	sub	w2, w0, #1
	adrp	x0, a
	add	x1, x0, :lo12:a
	mov	w0, w2
	bl	putarray
	mov	w0, 0
	ldr	x19, [sp, 16]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
