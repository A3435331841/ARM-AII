	.arch armv8-a
	.file	"72_hanoi.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z4moveii
	.type	_Z4moveii, %function
_Z4moveii:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	x19, [sp, 16]
	.cfi_offset 19, -16
	mov	w19, w1
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, w19
	bl	putint
	mov	w0, 44
	bl	putch
	ldr	x19, [sp, 16]
	mov	w0, 32
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	b	putch
	.cfi_endproc
.LFE0:
	.size	_Z4moveii, .-_Z4moveii
	.align	2
	.p2align 4,,11
	.global	_Z5hanoiiiii
	.type	_Z5hanoiiiii, %function
_Z5hanoiiiii:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	mov	w20, w1
	mov	w19, w0
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -16
	.cfi_offset 22, -8
	mov	w22, w3
	mov	w21, w2
	cmp	w0, 1
	beq	.L13
.L5:
	mov	w3, w21
	mov	w2, w22
	mov	w1, w20
	sub	w19, w19, #1
	mov	w0, w19
	bl	_Z5hanoiiiii
	mov	w0, w20
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, w22
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w0, w20
	cmp	w19, 1
	beq	.L6
	mov	w20, w21
	mov	w21, w0
	b	.L5
	.p2align 2,,3
.L13:
	mov	w21, w1
.L6:
	mov	w0, w21
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, w22
	bl	putint
	mov	w0, 44
	bl	putch
	ldp	x19, x20, [sp, 16]
	mov	w0, 32
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	b	putch
	.cfi_endproc
.LFE1:
	.size	_Z5hanoiiiii, .-_Z5hanoiiiii
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	bl	getint
	cmp	w0, 0
	ble	.L15
	stp	x21, x22, [sp, 32]
	.cfi_offset 22, -8
	.cfi_offset 21, -16
	mov	w22, w0
	stp	x19, x20, [sp, 16]
	.cfi_offset 20, -24
	.cfi_offset 19, -32
	.p2align 3,,7
.L17:
	bl	getint
	mov	w21, 2
	mov	w19, w0
	mov	w20, 1
	cmp	w0, w20
	beq	.L26
.L16:
	mov	w1, w20
	mov	w3, w21
	mov	w2, 3
	sub	w19, w19, #1
	mov	w0, w19
	bl	_Z5hanoiiiii
	mov	w0, w20
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, 3
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w1, w20
	cmp	w19, 1
	beq	.L18
	mov	w20, w21
	mov	w21, w1
	b	.L16
	.p2align 2,,3
.L26:
	mov	w21, w0
.L18:
	mov	w0, w21
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, 3
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w0, 10
	bl	putch
	subs	w22, w22, #1
	bne	.L17
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
	ldp	x21, x22, [sp, 32]
	.cfi_restore 22
	.cfi_restore 21
.L15:
	mov	w0, 0
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
