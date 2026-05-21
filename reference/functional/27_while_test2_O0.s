	.arch armv8-a
	.file	"27_while_test2.cpp"
	.text
	.align	2
	.global	_Z9FourWhilev
	.type	_Z9FourWhilev, %function
_Z9FourWhilev:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	mov	w0, 5
	str	w0, [sp]
	mov	w0, 6
	str	w0, [sp, 4]
	mov	w0, 7
	str	w0, [sp, 8]
	mov	w0, 10
	str	w0, [sp, 12]
	b	.L2
.L9:
	ldr	w0, [sp]
	add	w0, w0, 3
	str	w0, [sp]
	b	.L3
.L8:
	ldr	w0, [sp, 4]
	add	w0, w0, 1
	str	w0, [sp, 4]
	b	.L4
.L7:
	ldr	w0, [sp, 8]
	sub	w0, w0, #1
	str	w0, [sp, 8]
	b	.L5
.L6:
	ldr	w0, [sp, 12]
	add	w0, w0, 3
	str	w0, [sp, 12]
.L5:
	ldr	w0, [sp, 12]
	cmp	w0, 19
	ble	.L6
	ldr	w0, [sp, 12]
	sub	w0, w0, #1
	str	w0, [sp, 12]
.L4:
	ldr	w0, [sp, 8]
	cmp	w0, 7
	beq	.L7
	ldr	w0, [sp, 8]
	add	w0, w0, 1
	str	w0, [sp, 8]
.L3:
	ldr	w0, [sp, 4]
	cmp	w0, 9
	ble	.L8
	ldr	w0, [sp, 4]
	sub	w0, w0, #2
	str	w0, [sp, 4]
.L2:
	ldr	w0, [sp]
	cmp	w0, 19
	ble	.L9
	ldr	w1, [sp, 4]
	ldr	w0, [sp, 12]
	add	w1, w1, w0
	ldr	w0, [sp]
	add	w1, w1, w0
	ldr	w0, [sp, 8]
	add	w0, w1, w0
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z9FourWhilev, .-_Z9FourWhilev
	.align	2
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	bl	_Z9FourWhilev
	nop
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
