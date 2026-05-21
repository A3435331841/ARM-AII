	.arch armv8-a
	.file	"optimization_scheduling1.cpp"
	.text
	.align	2
	.global	_Z21dependent_computationi
	.type	_Z21dependent_computationi, %function
_Z21dependent_computationi:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	str	w0, [sp, 12]
	mov	w0, 1
	str	w0, [sp, 28]
	mov	w0, 2
	str	w0, [sp, 32]
	mov	w0, 3
	str	w0, [sp, 36]
	mov	w0, 4
	str	w0, [sp, 40]
	str	wzr, [sp, 44]
	b	.L2
.L3:
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 32]
	add	w0, w1, w0
	str	w0, [sp, 28]
	ldr	w1, [sp, 32]
	ldr	w0, [sp, 36]
	add	w0, w1, w0
	str	w0, [sp, 32]
	ldr	w1, [sp, 36]
	ldr	w0, [sp, 40]
	add	w0, w1, w0
	str	w0, [sp, 36]
	ldr	w1, [sp, 40]
	ldr	w0, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 40]
	ldr	w0, [sp, 44]
	add	w0, w0, 1
	str	w0, [sp, 44]
.L2:
	ldr	w1, [sp, 44]
	ldr	w0, [sp, 12]
	cmp	w1, w0
	blt	.L3
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 32]
	add	w1, w1, w0
	ldr	w0, [sp, 36]
	add	w1, w1, w0
	ldr	w0, [sp, 40]
	add	w0, w1, w0
	add	sp, sp, 48
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z21dependent_computationi, .-_Z21dependent_computationi
	.align	2
	.global	_Z23independent_computationi
	.type	_Z23independent_computationi, %function
_Z23independent_computationi:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #64
	.cfi_def_cfa_offset 64
	str	w0, [sp, 12]
	mov	w0, 1
	str	w0, [sp, 28]
	mov	w0, 2
	str	w0, [sp, 32]
	mov	w0, 3
	str	w0, [sp, 36]
	mov	w0, 4
	str	w0, [sp, 40]
	str	wzr, [sp, 44]
	b	.L6
.L7:
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 32]
	add	w0, w1, w0
	str	w0, [sp, 48]
	ldr	w1, [sp, 32]
	ldr	w0, [sp, 36]
	add	w0, w1, w0
	str	w0, [sp, 52]
	ldr	w1, [sp, 36]
	ldr	w0, [sp, 40]
	add	w0, w1, w0
	str	w0, [sp, 56]
	ldr	w1, [sp, 40]
	ldr	w0, [sp, 28]
	add	w0, w1, w0
	str	w0, [sp, 60]
	ldr	w0, [sp, 48]
	str	w0, [sp, 28]
	ldr	w0, [sp, 52]
	str	w0, [sp, 32]
	ldr	w0, [sp, 56]
	str	w0, [sp, 36]
	ldr	w0, [sp, 60]
	str	w0, [sp, 40]
	ldr	w0, [sp, 44]
	add	w0, w0, 1
	str	w0, [sp, 44]
.L6:
	ldr	w1, [sp, 44]
	ldr	w0, [sp, 12]
	cmp	w1, w0
	blt	.L7
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 32]
	add	w1, w1, w0
	ldr	w0, [sp, 36]
	add	w1, w1, w0
	ldr	w0, [sp, 40]
	add	w0, w1, w0
	add	sp, sp, 64
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z23independent_computationi, .-_Z23independent_computationi
	.align	2
	.global	main
	.type	main, %function
main:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	bl	getint
	str	w0, [sp, 20]
	bl	starttime
	ldr	w0, [sp, 20]
	bl	_Z21dependent_computationi
	str	w0, [sp, 24]
	ldr	w0, [sp, 20]
	bl	_Z23independent_computationi
	str	w0, [sp, 28]
	bl	stoptime
	ldr	w0, [sp, 24]
	bl	putint
	mov	w0, 10
	bl	putch
	ldr	w0, [sp, 28]
	bl	putint
	mov	w0, 10
	bl	putch
	mov	w0, 0
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
