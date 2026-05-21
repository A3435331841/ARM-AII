	.arch armv8-a
	.file	"01_mm3.cpp"
	.text
	.section	.rodata
	.align	2
	.type	_ZL1N, %object
	.size	_ZL1N, 4
_ZL1N:
	.word	1024
	.text
	.align	2
	.global	_Z2mmiPA1024_iS0_S0_
	.type	_Z2mmiPA1024_iS0_S0_, %function
_Z2mmiPA1024_iS0_S0_:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	str	w0, [sp, 28]
	str	x1, [sp, 16]
	str	x2, [sp, 8]
	str	x3, [sp]
	str	wzr, [sp, 36]
	str	wzr, [sp, 40]
	b	.L2
.L5:
	str	wzr, [sp, 40]
	b	.L3
.L4:
	ldrsw	x0, [sp, 36]
	lsl	x0, x0, 12
	ldr	x1, [sp]
	add	x0, x1, x0
	ldrsw	x1, [sp, 40]
	str	wzr, [x0, x1, lsl 2]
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
	str	w0, [sp, 36]
.L2:
	ldr	w1, [sp, 36]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	blt	.L5
	str	wzr, [sp, 36]
	str	wzr, [sp, 40]
	str	wzr, [sp, 44]
	b	.L6
.L12:
	str	wzr, [sp, 36]
	b	.L7
.L11:
	ldrsw	x0, [sp, 36]
	lsl	x0, x0, 12
	ldr	x1, [sp, 16]
	add	x0, x1, x0
	ldrsw	x1, [sp, 44]
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 1
	bne	.L8
	ldr	w0, [sp, 36]
	add	w0, w0, 1
	str	w0, [sp, 36]
	b	.L7
.L8:
	str	wzr, [sp, 40]
	b	.L9
.L10:
	ldrsw	x0, [sp, 36]
	lsl	x0, x0, 12
	ldr	x1, [sp]
	add	x0, x1, x0
	ldrsw	x1, [sp, 40]
	ldr	w1, [x0, x1, lsl 2]
	ldrsw	x0, [sp, 36]
	lsl	x0, x0, 12
	ldr	x2, [sp, 16]
	add	x0, x2, x0
	ldrsw	x2, [sp, 44]
	ldr	w0, [x0, x2, lsl 2]
	mul	w2, w1, w0
	ldrsw	x0, [sp, 44]
	lsl	x0, x0, 12
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldrsw	x1, [sp, 40]
	ldr	w1, [x0, x1, lsl 2]
	ldrsw	x0, [sp, 36]
	lsl	x0, x0, 12
	ldr	x3, [sp]
	add	x0, x3, x0
	add	w2, w2, w1
	ldrsw	x1, [sp, 40]
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 40]
	add	w0, w0, 1
	str	w0, [sp, 40]
.L9:
	ldr	w1, [sp, 40]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	blt	.L10
	ldr	w0, [sp, 36]
	add	w0, w0, 1
	str	w0, [sp, 36]
.L7:
	ldr	w1, [sp, 36]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	blt	.L11
	ldr	w0, [sp, 44]
	add	w0, w0, 1
	str	w0, [sp, 44]
.L6:
	ldr	w1, [sp, 44]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	blt	.L12
	nop
	nop
	add	sp, sp, 48
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z2mmiPA1024_iS0_S0_, .-_Z2mmiPA1024_iS0_S0_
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
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	bl	getint
	str	w0, [sp, 28]
	str	wzr, [sp, 16]
	str	wzr, [sp, 20]
	b	.L14
.L17:
	str	wzr, [sp, 20]
	b	.L15
.L16:
	bl	getint
	mov	w3, w0
	adrp	x0, A
	add	x0, x0, :lo12:A
	ldrsw	x1, [sp, 20]
	ldrsw	x2, [sp, 16]
	lsl	x2, x2, 10
	add	x1, x2, x1
	str	w3, [x0, x1, lsl 2]
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	str	w0, [sp, 20]
.L15:
	ldr	w1, [sp, 20]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	blt	.L16
	ldr	w0, [sp, 16]
	add	w0, w0, 1
	str	w0, [sp, 16]
.L14:
	ldr	w1, [sp, 16]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	blt	.L17
	str	wzr, [sp, 16]
	str	wzr, [sp, 20]
	b	.L18
.L21:
	str	wzr, [sp, 20]
	b	.L19
.L20:
	bl	getint
	mov	w3, w0
	adrp	x0, B
	add	x0, x0, :lo12:B
	ldrsw	x1, [sp, 20]
	ldrsw	x2, [sp, 16]
	lsl	x2, x2, 10
	add	x1, x2, x1
	str	w3, [x0, x1, lsl 2]
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	str	w0, [sp, 20]
.L19:
	ldr	w1, [sp, 20]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	blt	.L20
	ldr	w0, [sp, 16]
	add	w0, w0, 1
	str	w0, [sp, 16]
.L18:
	ldr	w1, [sp, 16]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	blt	.L21
	bl	starttime
	str	wzr, [sp, 16]
	b	.L22
.L23:
	adrp	x0, C
	add	x3, x0, :lo12:C
	adrp	x0, B
	add	x2, x0, :lo12:B
	adrp	x0, A
	add	x1, x0, :lo12:A
	ldr	w0, [sp, 28]
	bl	_Z2mmiPA1024_iS0_S0_
	adrp	x0, B
	add	x3, x0, :lo12:B
	adrp	x0, C
	add	x2, x0, :lo12:C
	adrp	x0, A
	add	x1, x0, :lo12:A
	ldr	w0, [sp, 28]
	bl	_Z2mmiPA1024_iS0_S0_
	ldr	w0, [sp, 16]
	add	w0, w0, 1
	str	w0, [sp, 16]
.L22:
	ldr	w0, [sp, 16]
	cmp	w0, 4
	ble	.L23
	str	wzr, [sp, 24]
	str	wzr, [sp, 16]
	b	.L24
.L27:
	str	wzr, [sp, 20]
	b	.L25
.L26:
	adrp	x0, B
	add	x0, x0, :lo12:B
	ldrsw	x1, [sp, 20]
	ldrsw	x2, [sp, 16]
	lsl	x2, x2, 10
	add	x1, x2, x1
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 24]
	add	w0, w1, w0
	str	w0, [sp, 24]
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	str	w0, [sp, 20]
.L25:
	ldr	w1, [sp, 20]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	blt	.L26
	ldr	w0, [sp, 16]
	add	w0, w0, 1
	str	w0, [sp, 16]
.L24:
	ldr	w1, [sp, 16]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	blt	.L27
	bl	stoptime
	ldr	w0, [sp, 24]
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
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
