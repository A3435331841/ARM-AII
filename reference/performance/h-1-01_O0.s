	.arch armv8-a
	.file	"h-1-01.cpp"
	.text
	.global	lim
	.bss
	.align	2
	.type	lim, %object
	.size	lim, 4
lim:
	.zero	4
	.text
	.align	2
	.global	_Z3funii
	.type	_Z3funii, %function
_Z3funii:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	w0, [sp, 28]
	str	w1, [sp, 24]
	ldr	w0, [sp, 28]
	cmp	w0, 1
	bne	.L2
	ldr	w0, [sp, 24]
	b	.L3
.L2:
	ldr	w0, [sp, 28]
	and	w0, w0, 1
	cmp	w0, 0
	bne	.L4
	ldr	w0, [sp, 28]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	mov	w2, w0
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	mov	w1, w0
	mov	w0, w2
	bl	_Z3funii
	b	.L3
.L4:
	ldr	w1, [sp, 28]
	mov	w0, w1
	lsl	w0, w0, 1
	add	w1, w0, w1
	adrp	x0, lim
	add	x0, x0, :lo12:lim
	ldr	w0, [x0]
	cmp	w1, w0
	bge	.L5
	ldr	w1, [sp, 28]
	mov	w0, w1
	lsl	w0, w0, 1
	add	w0, w0, w1
	add	w2, w0, 1
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	mov	w1, w0
	mov	w0, w2
	bl	_Z3funii
	b	.L3
.L5:
	ldr	w0, [sp, 28]
	lsl	w1, w0, 2
	adrp	x0, lim
	add	x0, x0, :lo12:lim
	ldr	w0, [x0]
	cmp	w1, w0
	bge	.L6
	ldr	w0, [sp, 28]
	lsl	w0, w0, 2
	add	w2, w0, 1
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	mov	w1, w0
	mov	w0, w2
	bl	_Z3funii
	b	.L3
.L6:
	mov	w0, 7
.L3:
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z3funii, .-_Z3funii
	.section	.rodata
	.align	2
	.type	_ZL3mod, %object
	.size	_ZL3mod, 4
_ZL3mod:
	.word	1000000007
	.text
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
	bl	getint
	mov	w1, w0
	adrp	x0, lim
	add	x0, x0, :lo12:lim
	str	w1, [x0]
	str	wzr, [sp, 24]
	mov	w0, 1
	str	w0, [sp, 28]
	bl	starttime
	b	.L8
.L9:
	mov	w1, 0
	ldr	w0, [sp, 28]
	bl	_Z3funii
	mov	w1, w0
	ldr	w0, [sp, 24]
	add	w0, w1, w0
	mov	w1, 12185
	movk	w1, 0x44b8, lsl 16
	smull	x1, w0, w1
	lsr	x1, x1, 32
	asr	w2, w1, 28
	asr	w1, w0, 31
	sub	w2, w2, w1
	mov	w1, 51719
	movk	w1, 0x3b9a, lsl 16
	mul	w1, w2, w1
	sub	w0, w0, w1
	str	w0, [sp, 24]
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L8:
	adrp	x0, lim
	add	x0, x0, :lo12:lim
	ldr	w0, [x0]
	ldr	w1, [sp, 28]
	cmp	w1, w0
	ble	.L9
	bl	stoptime
	ldr	w0, [sp, 24]
	bl	putint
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
