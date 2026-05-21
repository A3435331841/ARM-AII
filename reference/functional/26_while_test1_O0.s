	.arch armv8-a
	.file	"26_while_test1.cpp"
	.text
	.align	2
	.global	_Z11doubleWhilev
	.type	_Z11doubleWhilev, %function
_Z11doubleWhilev:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	mov	w0, 5
	str	w0, [sp, 8]
	mov	w0, 7
	str	w0, [sp, 12]
	b	.L2
.L5:
	ldr	w0, [sp, 8]
	add	w0, w0, 30
	str	w0, [sp, 8]
	b	.L3
.L4:
	ldr	w0, [sp, 12]
	add	w0, w0, 6
	str	w0, [sp, 12]
.L3:
	ldr	w0, [sp, 12]
	cmp	w0, 99
	ble	.L4
	ldr	w0, [sp, 12]
	sub	w0, w0, #100
	str	w0, [sp, 12]
.L2:
	ldr	w0, [sp, 8]
	cmp	w0, 99
	ble	.L5
	ldr	w0, [sp, 12]
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z11doubleWhilev, .-_Z11doubleWhilev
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
	bl	_Z11doubleWhilev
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
