	.arch armv8-a
	.file	"04_break_continue.cpp"
	.text
	.align	2
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	wzr, [sp, 8]
	str	wzr, [sp, 12]
	b	.L2
.L14:
	str	wzr, [sp, 16]
	b	.L3
.L13:
	str	wzr, [sp, 20]
	b	.L4
.L12:
	str	wzr, [sp, 24]
	b	.L5
.L11:
	ldr	w0, [sp, 24]
	cmp	w0, 1
	ble	.L6
	ldr	w0, [sp, 24]
	cmp	w0, 0
	beq	.L6
	ldr	w0, [sp, 24]
	cmp	w0, 0
	bne	.L7
	ldr	w0, [sp, 24]
	cmp	w0, 0
	bne	.L6
.L7:
	ldr	w0, [sp, 24]
	cmp	w0, 1
	bgt	.L16
.L6:
	str	wzr, [sp, 28]
	b	.L9
.L10:
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
	nop
.L9:
	ldr	w0, [sp, 28]
	cmp	w0, 1
	ble	.L10
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
	ldr	w0, [sp, 8]
	add	w0, w0, 1
	str	w0, [sp, 8]
.L5:
	ldr	w0, [sp, 24]
	cmp	w0, 2
	ble	.L11
	b	.L8
.L16:
	nop
.L8:
	nop
	nop
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	str	w0, [sp, 20]
.L4:
	ldr	w0, [sp, 20]
	cmp	w0, 4
	ble	.L12
	ldr	w0, [sp, 16]
	add	w0, w0, 1
	str	w0, [sp, 16]
	nop
.L3:
	ldr	w0, [sp, 16]
	cmp	w0, 9
	ble	.L13
	ldr	w0, [sp, 12]
	add	w0, w0, 1
	str	w0, [sp, 12]
.L2:
	ldr	w0, [sp, 12]
	cmp	w0, 19
	ble	.L14
	ldr	w0, [sp, 8]
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
