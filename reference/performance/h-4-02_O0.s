	.arch armv8-a
	.file	"h-4-02.cpp"
	.text
	.align	2
	.global	_Z3maxii
	.type	_Z3maxii, %function
_Z3maxii:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	str	w1, [sp, 8]
	ldr	w1, [sp, 12]
	ldr	w0, [sp, 8]
	cmp	w1, w0
	bge	.L2
	ldr	w0, [sp, 8]
	b	.L3
.L2:
	ldr	w0, [sp, 12]
.L3:
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z3maxii, .-_Z3maxii
	.align	2
	.global	_Z1fi
	.type	_Z1fi, %function
_Z1fi:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	w0, [sp, 28]
	mov	w1, 2147483647
	ldr	w0, [sp, 28]
	sub	w0, w1, w0
	mov	w1, w0
	ldr	w0, [sp, 28]
	bl	_Z3maxii
	str	w0, [sp, 36]
	mov	w1, 1073741823
	ldr	w0, [sp, 36]
	sub	w0, w1, w0
	mov	w1, w0
	ldr	w0, [sp, 36]
	bl	_Z3maxii
	str	w0, [sp, 40]
	mov	w1, 536870912
	ldr	w0, [sp, 40]
	sub	w0, w1, w0
	mov	w1, w0
	ldr	w0, [sp, 40]
	bl	_Z3maxii
	str	w0, [sp, 44]
	ldr	w1, [sp, 44]
	mov	w0, w1
	lsl	w0, w0, 1
	add	w0, w0, w1
	mov	w1, 19923
	movk	w1, 0x1062, lsl 16
	smull	x1, w0, w1
	lsr	x1, x1, 32
	asr	w1, w1, 6
	asr	w0, w0, 31
	sub	w1, w1, w0
	mov	w0, 1001
	mul	w1, w1, w0
	ldr	w0, [sp, 44]
	add	w0, w1, w0
	mov	w1, 26581
	movk	w1, 0x1b8b, lsl 16
	smull	x1, w0, w1
	lsr	x1, x1, 32
	asr	w2, w1, 21
	asr	w1, w0, 31
	sub	w1, w2, w1
	mov	w2, 26809
	movk	w2, 0x129, lsl 16
	mul	w1, w1, w2
	sub	w1, w0, w1
	mov	w0, w1
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z1fi, .-_Z1fi
	.section	.rodata
	.align	2
	.type	_ZL3mod, %object
	.size	_ZL3mod, 4
_ZL3mod:
	.word	998244853
	.text
	.align	2
	.global	_Z9loop_testiii
	.type	_Z9loop_testiii, %function
_Z9loop_testiii:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	w0, [sp, 28]
	str	w1, [sp, 24]
	str	w2, [sp, 20]
	str	wzr, [sp, 40]
	ldr	w0, [sp, 28]
	str	w0, [sp, 44]
	b	.L7
.L8:
	ldr	w0, [sp, 44]
	bl	_Z1fi
	mov	w1, w0
	ldr	w0, [sp, 40]
	add	w0, w1, w0
	add	w0, w0, 1
	mov	w1, 15363
	movk	w1, 0x89ae, lsl 16
	smull	x1, w0, w1
	lsr	x1, x1, 32
	add	w1, w0, w1
	asr	w2, w1, 29
	asr	w1, w0, 31
	sub	w2, w2, w1
	mov	w1, 501
	movk	w1, 0x3b80, lsl 16
	mul	w1, w2, w1
	sub	w0, w0, w1
	str	w0, [sp, 40]
	ldr	w1, [sp, 44]
	ldr	w0, [sp, 20]
	add	w0, w1, w0
	str	w0, [sp, 44]
.L7:
	ldr	w1, [sp, 44]
	ldr	w0, [sp, 24]
	cmp	w1, w0
	blt	.L8
	ldr	w0, [sp, 40]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z9loop_testiii, .-_Z9loop_testiii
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
	bl	getint
	str	w0, [sp, 16]
	bl	starttime
	b	.L11
.L12:
	bl	getint
	str	w0, [sp, 20]
	bl	getint
	str	w0, [sp, 24]
	bl	getint
	str	w0, [sp, 28]
	ldr	w2, [sp, 28]
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 20]
	bl	_Z9loop_testiii
	bl	putint
	mov	w0, 10
	bl	putch
	ldr	w0, [sp, 16]
	sub	w0, w0, #1
	str	w0, [sp, 16]
.L11:
	ldr	w0, [sp, 16]
	cmp	w0, 0
	bne	.L12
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
