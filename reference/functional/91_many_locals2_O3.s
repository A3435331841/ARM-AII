	.arch armv8-a
	.file	"91_many_locals2.cpp"
	.text
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -16
	.cfi_offset 20, -8
	bl	getint
	cmp	w0, 5
	mov	w19, w0
	mov	w20, 6
	mov	w0, 0
	csel	w19, w19, w20, ne
	bl	putint
	mov	w0, 1
	bl	putint
	mov	w0, 2
	bl	putint
	mov	w0, 3
	bl	putint
	mov	w0, 4
	bl	putint
	mov	w0, 5
	bl	putint
	mov	w0, w20
	bl	putint
	mov	w0, 7
	bl	putint
	mov	w0, 8
	bl	putint
	mov	w0, 9
	bl	putint
	mov	w0, 10
	bl	putint
	mov	w0, 11
	bl	putint
	mov	w0, 12
	bl	putint
	mov	w0, 13
	bl	putint
	mov	w0, 14
	bl	putint
	mov	w0, 15
	bl	putint
	mov	w0, 16
	bl	putint
	mov	w0, 17
	bl	putint
	mov	w0, 18
	bl	putint
	mov	w0, 19
	bl	putint
	mov	w0, 20
	bl	putint
	mov	w0, 21
	bl	putint
	mov	w0, 22
	bl	putint
	mov	w0, 23
	bl	putint
	mov	w0, 24
	bl	putint
	mov	w0, 25
	bl	putint
	mov	w0, 26
	bl	putint
	mov	w0, 27
	bl	putint
	mov	w0, 28
	bl	putint
	mov	w0, 29
	bl	putint
	mov	w0, 10
	bl	putch
	mov	w0, w19
	bl	putint
	mov	w0, 10
	bl	putch
	mov	w0, 25
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.global	n
	.bss
	.align	2
	.type	n, %object
	.size	n, 4
n:
	.zero	4
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
