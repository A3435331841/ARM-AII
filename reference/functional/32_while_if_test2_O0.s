	.arch armv8-a
	.file	"32_while_if_test2.cpp"
	.text
	.align	2
	.global	_Z7ifWhilev
	.type	_Z7ifWhilev, %function
_Z7ifWhilev:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	wzr, [sp, 8]
	mov	w0, 3
	str	w0, [sp, 12]
	ldr	w0, [sp, 8]
	cmp	w0, 5
	bne	.L6
	b	.L3
.L4:
	ldr	w0, [sp, 12]
	add	w0, w0, 2
	str	w0, [sp, 12]
.L3:
	ldr	w0, [sp, 12]
	cmp	w0, 2
	beq	.L4
	ldr	w0, [sp, 12]
	add	w0, w0, 25
	str	w0, [sp, 12]
	b	.L5
.L7:
	ldr	w0, [sp, 12]
	lsl	w0, w0, 1
	str	w0, [sp, 12]
	ldr	w0, [sp, 8]
	add	w0, w0, 1
	str	w0, [sp, 8]
.L6:
	ldr	w0, [sp, 8]
	cmp	w0, 4
	ble	.L7
.L5:
	ldr	w0, [sp, 12]
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z7ifWhilev, .-_Z7ifWhilev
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
	bl	_Z7ifWhilev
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
