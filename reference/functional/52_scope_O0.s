	.arch armv8-a
	.file	"52_scope.cpp"
	.text
	.global	a
	.data
	.align	2
	.type	a, %object
	.size	a, 4
a:
	.word	7
	.text
	.align	2
	.global	_Z4funcv
	.type	_Z4funcv, %function
_Z4funcv:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	adrp	x0, a
	add	x0, x0, :lo12:a
	ldr	w0, [x0]
	str	w0, [sp, 8]
	mov	w0, 1
	str	w0, [sp, 12]
	ldr	w1, [sp, 12]
	ldr	w0, [sp, 8]
	cmp	w1, w0
	bne	.L2
	ldr	w0, [sp, 12]
	add	w0, w0, 1
	str	w0, [sp, 12]
	mov	w0, 1
	b	.L3
.L2:
	mov	w0, 0
.L3:
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z4funcv, .-_Z4funcv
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
	str	wzr, [sp, 24]
	str	wzr, [sp, 28]
	b	.L5
.L7:
	bl	_Z4funcv
	cmp	w0, 1
	cset	w0, eq
	and	w0, w0, 255
	cmp	w0, 0
	beq	.L6
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L6:
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L5:
	ldr	w0, [sp, 28]
	cmp	w0, 99
	ble	.L7
	ldr	w0, [sp, 24]
	cmp	w0, 99
	bgt	.L8
	mov	w0, 1
	bl	putint
	b	.L9
.L8:
	mov	w0, 0
	bl	putint
.L9:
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
