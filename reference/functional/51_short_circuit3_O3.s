	.arch armv8-a
	.file	"51_short_circuit3.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z5set_ai
	.type	_Z5set_ai, %function
_Z5set_ai:
.LFB0:
	.cfi_startproc
	adrp	x1, .LANCHOR0
	str	w0, [x1, #:lo12:.LANCHOR0]
	ret
	.cfi_endproc
.LFE0:
	.size	_Z5set_ai, .-_Z5set_ai
	.align	2
	.p2align 4,,11
	.global	_Z5set_bi
	.type	_Z5set_bi, %function
_Z5set_bi:
.LFB1:
	.cfi_startproc
	adrp	x1, .LANCHOR0+4
	str	w0, [x1, #:lo12:.LANCHOR0+4]
	ret
	.cfi_endproc
.LFE1:
	.size	_Z5set_bi, .-_Z5set_bi
	.align	2
	.p2align 4,,11
	.global	_Z5set_di
	.type	_Z5set_di, %function
_Z5set_di:
.LFB2:
	.cfi_startproc
	adrp	x1, .LANCHOR0+8
	str	w0, [x1, #:lo12:.LANCHOR0+8]
	ret
	.cfi_endproc
.LFE2:
	.size	_Z5set_di, .-_Z5set_di
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	w0, 0
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	mov	w20, 3
	str	x21, [sp, 32]
	.cfi_offset 21, -16
	adrp	x21, .LANCHOR0
	add	x19, x21, :lo12:.LANCHOR0
	str	wzr, [x21, #:lo12:.LANCHOR0]
	str	w20, [x19, 4]
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	w0, [x19, 4]
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, 0
	str	wzr, [x21, #:lo12:.LANCHOR0]
	str	w20, [x19, 4]
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	w0, [x19, 4]
	bl	putint
	mov	w0, 10
	bl	putch
	mov	w0, w20
	str	w20, [x19, 8]
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	w0, [x19, 8]
	bl	putint
	mov	w0, 10
	bl	putch
	mov	w0, 65
	bl	putch
	mov	w0, 68
	bl	putch
	mov	w0, 70
	bl	putch
	mov	w0, 10
	bl	putch
	mov	w0, 67
	bl	putch
	mov	w0, 73
	bl	putch
	mov	w0, 74
	bl	putch
	mov	w0, 75
	bl	putch
	mov	w0, 10
	bl	putch
	mov	w0, 0
	ldp	x19, x20, [sp, 16]
	ldr	x21, [sp, 32]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.global	d
	.global	b
	.global	a
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	a, %object
	.size	a, 4
a:
	.zero	4
	.type	b, %object
	.size	b, 4
b:
	.zero	4
	.type	d, %object
	.size	d, 4
d:
	.zero	4
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
