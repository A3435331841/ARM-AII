	.arch armv8-a
	.file	"h-10-01.cpp"
	.text
	.section	.rodata
	.align	2
	.type	_ZL1N, %object
	.size	_ZL1N, 4
_ZL1N:
	.word	1024
	.text
	.align	2
	.global	_Z14trsm_optimizediPA1024_fS0_
	.type	_Z14trsm_optimizediPA1024_fS0_, %function
_Z14trsm_optimizediPA1024_fS0_:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	str	w0, [sp, 28]
	str	x1, [sp, 16]
	str	x2, [sp, 8]
	str	wzr, [sp, 36]
	b	.L2
.L9:
	str	wzr, [sp, 40]
	b	.L3
.L4:
	ldrsw	x0, [sp, 36]
	lsl	x0, x0, 12
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldrsw	x1, [sp, 40]
	ldr	s1, [x0, x1, lsl 2]
	ldrsw	x0, [sp, 36]
	lsl	x0, x0, 12
	ldr	x1, [sp, 16]
	add	x0, x1, x0
	ldrsw	x1, [sp, 36]
	ldr	s0, [x0, x1, lsl 2]
	fdiv	s1, s1, s0
	ldrsw	x0, [sp, 36]
	lsl	x0, x0, 12
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	fmov	s0, 1.0e+0
	fadd	s0, s1, s0
	ldrsw	x1, [sp, 40]
	str	s0, [x0, x1, lsl 2]
	ldr	w0, [sp, 40]
	add	w0, w0, 1
	str	w0, [sp, 40]
.L3:
	ldr	w1, [sp, 40]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	blt	.L4
	ldr	w0, [sp, 36]
	add	w0, w0, 1
	str	w0, [sp, 44]
	b	.L5
.L8:
	str	wzr, [sp, 40]
	b	.L6
.L7:
	ldrsw	x0, [sp, 44]
	lsl	x0, x0, 12
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldrsw	x1, [sp, 40]
	ldr	s1, [x0, x1, lsl 2]
	ldrsw	x0, [sp, 44]
	lsl	x0, x0, 12
	ldr	x1, [sp, 16]
	add	x0, x1, x0
	ldrsw	x1, [sp, 36]
	ldr	s2, [x0, x1, lsl 2]
	ldrsw	x0, [sp, 36]
	lsl	x0, x0, 12
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldrsw	x1, [sp, 40]
	ldr	s0, [x0, x1, lsl 2]
	fmul	s0, s2, s0
	ldrsw	x0, [sp, 44]
	lsl	x0, x0, 12
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	fsub	s0, s1, s0
	ldrsw	x1, [sp, 40]
	str	s0, [x0, x1, lsl 2]
	ldr	w0, [sp, 40]
	add	w0, w0, 1
	str	w0, [sp, 40]
.L6:
	ldr	w1, [sp, 40]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	blt	.L7
	ldr	w0, [sp, 44]
	add	w0, w0, 1
	str	w0, [sp, 44]
.L5:
	ldr	w1, [sp, 44]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	blt	.L8
	ldr	w0, [sp, 36]
	add	w0, w0, 1
	str	w0, [sp, 36]
.L2:
	ldr	w1, [sp, 36]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	blt	.L9
	nop
	nop
	add	sp, sp, 48
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z14trsm_optimizediPA1024_fS0_, .-_Z14trsm_optimizediPA1024_fS0_
	.global	A
	.bss
	.align	3
	.type	A, %object
	.size	A, 4194304
A:
	.zero	4194304
	.global	B
	.align	3
	.type	B, %object
	.size	B, 4194304
B:
	.zero	4194304
	.global	C
	.align	3
	.type	C, %object
	.size	C, 4194304
C:
	.zero	4194304
	.text
	.align	2
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	bl	getint
	str	w0, [sp, 44]
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	b	.L11
.L14:
	str	wzr, [sp, 32]
	b	.L12
.L13:
	bl	getfloat
	adrp	x0, A
	add	x0, x0, :lo12:A
	ldrsw	x1, [sp, 32]
	ldrsw	x2, [sp, 28]
	lsl	x2, x2, 10
	add	x1, x2, x1
	str	s0, [x0, x1, lsl 2]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L12:
	ldr	w1, [sp, 32]
	ldr	w0, [sp, 44]
	cmp	w1, w0
	blt	.L13
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L11:
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 44]
	cmp	w1, w0
	blt	.L14
	str	wzr, [sp, 28]
	str	wzr, [sp, 32]
	b	.L15
.L18:
	str	wzr, [sp, 32]
	b	.L16
.L17:
	bl	getfloat
	adrp	x0, C
	add	x0, x0, :lo12:C
	ldrsw	x1, [sp, 32]
	ldrsw	x2, [sp, 28]
	lsl	x2, x2, 10
	add	x1, x2, x1
	str	s0, [x0, x1, lsl 2]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L16:
	ldr	w1, [sp, 32]
	ldr	w0, [sp, 44]
	cmp	w1, w0
	blt	.L17
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L15:
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 44]
	cmp	w1, w0
	blt	.L18
	bl	starttime
	str	wzr, [sp, 36]
	b	.L19
.L24:
	str	wzr, [sp, 28]
	b	.L20
.L23:
	str	wzr, [sp, 32]
	b	.L21
.L22:
	adrp	x0, C
	add	x0, x0, :lo12:C
	ldrsw	x1, [sp, 32]
	ldrsw	x2, [sp, 28]
	lsl	x2, x2, 10
	add	x1, x2, x1
	ldr	s0, [x0, x1, lsl 2]
	adrp	x0, B
	add	x0, x0, :lo12:B
	ldrsw	x1, [sp, 32]
	ldrsw	x2, [sp, 28]
	lsl	x2, x2, 10
	add	x1, x2, x1
	str	s0, [x0, x1, lsl 2]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L21:
	ldr	w1, [sp, 32]
	ldr	w0, [sp, 44]
	cmp	w1, w0
	blt	.L22
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L20:
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 44]
	cmp	w1, w0
	blt	.L23
	adrp	x0, B
	add	x2, x0, :lo12:B
	adrp	x0, A
	add	x1, x0, :lo12:A
	ldr	w0, [sp, 44]
	bl	_Z14trsm_optimizediPA1024_fS0_
	ldr	w0, [sp, 36]
	add	w0, w0, 1
	str	w0, [sp, 36]
.L19:
	ldr	w0, [sp, 36]
	cmp	w0, 4
	ble	.L24
	bl	stoptime
	str	wzr, [sp, 40]
	str	wzr, [sp, 28]
	b	.L25
.L28:
	str	wzr, [sp, 32]
	b	.L26
.L27:
	adrp	x0, B
	add	x0, x0, :lo12:B
	ldrsw	x1, [sp, 32]
	ldrsw	x2, [sp, 28]
	lsl	x2, x2, 10
	add	x1, x2, x1
	ldr	s0, [x0, x1, lsl 2]
	ldr	s1, [sp, 40]
	fadd	s0, s1, s0
	str	s0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L26:
	ldr	w1, [sp, 32]
	ldr	w0, [sp, 44]
	cmp	w1, w0
	blt	.L27
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L25:
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 44]
	cmp	w1, w0
	blt	.L28
	ldr	s0, [sp, 40]
	bl	putfloat
	mov	w0, 10
	bl	putch
	mov	w0, 0
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
