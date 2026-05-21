	.arch armv8-a
	.file	"91_many_locals2.cpp"
	.text
	.global	n
	.bss
	.align	2
	.type	n, %object
	.size	n, 4
n:
	.zero	4
	.text
	.align	2
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -144]!
	.cfi_def_cfa_offset 144
	.cfi_offset 29, -144
	.cfi_offset 30, -136
	mov	x29, sp
	bl	getint
	str	w0, [sp, 16]
	b	.L2
.L3:
	ldr	w0, [sp, 16]
	add	w0, w0, 1
	str	w0, [sp, 16]
.L2:
	ldr	w0, [sp, 16]
	cmp	w0, 5
	beq	.L3
	str	wzr, [sp, 20]
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	str	w0, [sp, 24]
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 32]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 36]
	add	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w0, [sp, 40]
	add	w0, w0, 1
	str	w0, [sp, 44]
	ldr	w0, [sp, 44]
	add	w0, w0, 1
	str	w0, [sp, 48]
	ldr	w0, [sp, 48]
	add	w0, w0, 1
	str	w0, [sp, 52]
	ldr	w0, [sp, 52]
	add	w0, w0, 1
	str	w0, [sp, 56]
	ldr	w0, [sp, 56]
	add	w0, w0, 1
	str	w0, [sp, 60]
	ldr	w0, [sp, 60]
	add	w0, w0, 1
	str	w0, [sp, 64]
	ldr	w0, [sp, 64]
	add	w0, w0, 1
	str	w0, [sp, 68]
	ldr	w0, [sp, 68]
	add	w0, w0, 1
	str	w0, [sp, 72]
	ldr	w0, [sp, 72]
	add	w0, w0, 1
	str	w0, [sp, 76]
	ldr	w0, [sp, 76]
	add	w0, w0, 1
	str	w0, [sp, 80]
	ldr	w0, [sp, 80]
	add	w0, w0, 1
	str	w0, [sp, 84]
	ldr	w0, [sp, 84]
	add	w0, w0, 1
	str	w0, [sp, 88]
	ldr	w0, [sp, 88]
	add	w0, w0, 1
	str	w0, [sp, 92]
	ldr	w0, [sp, 92]
	add	w0, w0, 1
	str	w0, [sp, 96]
	ldr	w0, [sp, 96]
	add	w0, w0, 1
	str	w0, [sp, 100]
	ldr	w0, [sp, 100]
	add	w0, w0, 1
	str	w0, [sp, 104]
	ldr	w0, [sp, 104]
	add	w0, w0, 1
	str	w0, [sp, 108]
	ldr	w0, [sp, 108]
	add	w0, w0, 1
	str	w0, [sp, 112]
	ldr	w0, [sp, 112]
	add	w0, w0, 1
	str	w0, [sp, 116]
	ldr	w0, [sp, 116]
	add	w0, w0, 1
	str	w0, [sp, 120]
	ldr	w0, [sp, 120]
	add	w0, w0, 1
	str	w0, [sp, 124]
	ldr	w0, [sp, 124]
	add	w0, w0, 1
	str	w0, [sp, 128]
	ldr	w0, [sp, 128]
	add	w0, w0, 1
	str	w0, [sp, 132]
	ldr	w0, [sp, 132]
	add	w0, w0, 1
	str	w0, [sp, 136]
	ldr	w0, [sp, 20]
	bl	putint
	ldr	w0, [sp, 24]
	bl	putint
	ldr	w0, [sp, 28]
	bl	putint
	ldr	w0, [sp, 32]
	bl	putint
	ldr	w0, [sp, 36]
	bl	putint
	ldr	w0, [sp, 40]
	bl	putint
	ldr	w0, [sp, 44]
	bl	putint
	ldr	w0, [sp, 48]
	bl	putint
	ldr	w0, [sp, 52]
	bl	putint
	ldr	w0, [sp, 56]
	bl	putint
	ldr	w0, [sp, 60]
	bl	putint
	ldr	w0, [sp, 64]
	bl	putint
	ldr	w0, [sp, 68]
	bl	putint
	ldr	w0, [sp, 72]
	bl	putint
	ldr	w0, [sp, 76]
	bl	putint
	ldr	w0, [sp, 80]
	bl	putint
	ldr	w0, [sp, 84]
	bl	putint
	ldr	w0, [sp, 88]
	bl	putint
	ldr	w0, [sp, 92]
	bl	putint
	ldr	w0, [sp, 96]
	bl	putint
	ldr	w0, [sp, 100]
	bl	putint
	ldr	w0, [sp, 104]
	bl	putint
	ldr	w0, [sp, 108]
	bl	putint
	ldr	w0, [sp, 112]
	bl	putint
	ldr	w0, [sp, 116]
	bl	putint
	ldr	w0, [sp, 120]
	bl	putint
	ldr	w0, [sp, 124]
	bl	putint
	ldr	w0, [sp, 128]
	bl	putint
	ldr	w0, [sp, 132]
	bl	putint
	ldr	w0, [sp, 136]
	bl	putint
	mov	w0, 10
	str	w0, [sp, 140]
	ldr	w0, [sp, 140]
	bl	putch
	ldr	w0, [sp, 16]
	bl	putint
	ldr	w0, [sp, 140]
	bl	putch
	ldr	w0, [sp, 120]
	ldp	x29, x30, [sp], 144
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
