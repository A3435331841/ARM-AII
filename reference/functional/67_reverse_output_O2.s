	.arch armv8-a
	.file	"67_reverse_output.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z7reversei
	.type	_Z7reversei, %function
_Z7reversei:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp
	cmp	w0, 1
	ble	.L13
	stp	x19, x20, [sp, 16]
	.cfi_offset 20, -40
	.cfi_offset 19, -48
	mov	w19, w0
	bl	getint
	mov	w20, w0
	cmp	w19, 2
	beq	.L14
	stp	x21, x22, [sp, 32]
	.cfi_offset 22, -24
	.cfi_offset 21, -32
	bl	getint
	mov	w21, w0
	cmp	w19, 3
	beq	.L15
	bl	getint
	mov	w22, w0
	cmp	w19, 4
	beq	.L16
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -8
	.cfi_offset 23, -16
	bl	getint
	mov	w23, w0
	cmp	w19, 5
	beq	.L17
	bl	getint
	mov	w24, w0
	sub	w0, w19, #5
	bl	_Z7reversei
	mov	w0, w24
	bl	putint
.L10:
	mov	w0, w23
	bl	putint
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
.L8:
	mov	w0, w22
	bl	putint
.L6:
	mov	w0, w21
	bl	putint
	mov	w0, w20
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
	ldp	x21, x22, [sp, 32]
	.cfi_restore 22
	.cfi_restore 21
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	b	putint
	.p2align 2,,3
.L14:
	.cfi_def_cfa_offset 64
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	bl	getint
	bl	putint
	mov	w0, w20
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	b	putint
	.p2align 2,,3
.L13:
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	bl	getint
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	b	putint
	.p2align 2,,3
.L16:
	.cfi_def_cfa_offset 64
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	bl	getint
	bl	putint
	b	.L8
	.p2align 2,,3
.L15:
	bl	getint
	bl	putint
	b	.L6
	.p2align 2,,3
.L17:
	.cfi_offset 23, -16
	.cfi_offset 24, -8
	bl	getint
	bl	putint
	b	.L10
	.cfi_endproc
.LFE0:
	.size	_Z7reversei, .-_Z7reversei
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	w0, 200
	mov	x29, sp
	bl	_Z7reversei
	mov	w0, 0
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
