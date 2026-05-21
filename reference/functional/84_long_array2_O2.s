	.arch armv8-a
	.file	"84_long_array2.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z2f1Pi
	.type	_Z2f1Pi, %function
_Z2f1Pi:
.LFB0:
	.cfi_startproc
	adrp	x1, a
	add	x1, x1, :lo12:a
	mov	w5, 3
	mov	w4, 7
	mov	w3, 4000
	ldr	w2, [x1, 8864]
	str	w5, [x1, 16000]
	str	w4, [x1, 16380]
	add	w2, w2, 9
	str	w2, [x0, 28]
	str	w3, [x1, 20]
	ldr	w0, [x1, 16000]
	ret
	.cfi_endproc
.LFE0:
	.size	_Z2f1Pi, .-_Z2f1Pi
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
	adrp	x1, a
	add	x1, x1, :lo12:a
	mov	x29, sp
	mov	w3, 4000
	mov	w2, 7
	mov	w0, 3
	str	w3, [x1, 20]
	str	w0, [x1, 16000]
	str	w2, [x1, 16380]
	bl	putint
	mov	w0, 10
	bl	putch
	mov	w0, 0
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.global	a
	.bss
	.align	3
	.type	a, %object
	.size	a, 16384
a:
	.zero	16384
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
