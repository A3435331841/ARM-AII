	.arch armv8-a
	.file	"25_while_if.cpp"
	.text
	.align	2
	.global	_Z7get_onei
	.type	_Z7get_onei, %function
_Z7get_onei:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	mov	w0, 1
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z7get_onei, .-_Z7get_onei
	.align	2
	.global	_Z11deepWhileBrii
	.type	_Z11deepWhileBrii, %function
_Z11deepWhileBrii:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	w0, [sp, 28]
	str	w1, [sp, 24]
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 24]
	add	w0, w1, w0
	str	w0, [sp, 36]
	b	.L4
.L5:
	mov	w0, 42
	str	w0, [sp, 40]
	ldr	w0, [sp, 36]
	cmp	w0, 99
	bgt	.L4
	ldr	w1, [sp, 36]
	ldr	w0, [sp, 40]
	add	w0, w1, w0
	str	w0, [sp, 36]
	ldr	w0, [sp, 36]
	cmp	w0, 99
	ble	.L4
	ldr	w0, [sp, 40]
	lsl	w0, w0, 1
	str	w0, [sp, 44]
	mov	w0, 0
	bl	_Z7get_onei
	cmp	w0, 1
	cset	w0, eq
	and	w0, w0, 255
	cmp	w0, 0
	beq	.L4
	ldr	w0, [sp, 44]
	lsl	w0, w0, 1
	str	w0, [sp, 36]
.L4:
	ldr	w0, [sp, 36]
	cmp	w0, 74
	ble	.L5
	ldr	w0, [sp, 36]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z11deepWhileBrii, .-_Z11deepWhileBrii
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
	mov	w0, 2
	str	w0, [sp, 28]
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 28]
	bl	_Z11deepWhileBrii
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	bl	putint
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
