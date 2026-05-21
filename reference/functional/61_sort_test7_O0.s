	.arch armv8-a
	.file	"61_sort_test7.cpp"
	.text
	.global	buf
	.bss
	.align	3
	.type	buf, %object
	.size	buf, 800
buf:
	.zero	800
	.text
	.align	2
	.global	_Z10merge_sortii
	.type	_Z10merge_sortii, %function
_Z10merge_sortii:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	w0, [sp, 28]
	str	w1, [sp, 24]
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	ldr	w1, [sp, 24]
	cmp	w1, w0
	ble	.L15
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 24]
	add	w0, w1, w0
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 44]
	ldr	w1, [sp, 44]
	ldr	w0, [sp, 28]
	bl	_Z10merge_sortii
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 44]
	bl	_Z10merge_sortii
	ldr	w0, [sp, 28]
	str	w0, [sp, 32]
	ldr	w0, [sp, 44]
	str	w0, [sp, 36]
	ldr	w0, [sp, 28]
	str	w0, [sp, 40]
	b	.L4
.L8:
	adrp	x0, buf
	add	x0, x0, :lo12:buf
	ldrsw	x1, [sp, 32]
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, buf
	add	x0, x0, :lo12:buf
	ldrsw	x2, [sp, 36]
	ldr	w0, [x0, x2, lsl 2]
	cmp	w1, w0
	bge	.L5
	adrp	x0, buf
	add	x0, x0, :lo12:buf
	ldrsw	x1, [sp, 32]
	ldr	w2, [x0, x1, lsl 2]
	adrp	x0, buf
	add	x0, x0, :lo12:buf
	ldrsw	x1, [sp, 40]
	add	x1, x1, 100
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
	b	.L6
.L5:
	adrp	x0, buf
	add	x0, x0, :lo12:buf
	ldrsw	x1, [sp, 36]
	ldr	w2, [x0, x1, lsl 2]
	adrp	x0, buf
	add	x0, x0, :lo12:buf
	ldrsw	x1, [sp, 40]
	add	x1, x1, 100
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 36]
	add	w0, w0, 1
	str	w0, [sp, 36]
.L6:
	ldr	w0, [sp, 40]
	add	w0, w0, 1
	str	w0, [sp, 40]
.L4:
	ldr	w1, [sp, 32]
	ldr	w0, [sp, 44]
	cmp	w1, w0
	bge	.L9
	ldr	w1, [sp, 36]
	ldr	w0, [sp, 24]
	cmp	w1, w0
	blt	.L8
	b	.L9
.L10:
	adrp	x0, buf
	add	x0, x0, :lo12:buf
	ldrsw	x1, [sp, 32]
	ldr	w2, [x0, x1, lsl 2]
	adrp	x0, buf
	add	x0, x0, :lo12:buf
	ldrsw	x1, [sp, 40]
	add	x1, x1, 100
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
	ldr	w0, [sp, 40]
	add	w0, w0, 1
	str	w0, [sp, 40]
.L9:
	ldr	w1, [sp, 32]
	ldr	w0, [sp, 44]
	cmp	w1, w0
	blt	.L10
	b	.L11
.L12:
	adrp	x0, buf
	add	x0, x0, :lo12:buf
	ldrsw	x1, [sp, 36]
	ldr	w2, [x0, x1, lsl 2]
	adrp	x0, buf
	add	x0, x0, :lo12:buf
	ldrsw	x1, [sp, 40]
	add	x1, x1, 100
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 36]
	add	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w0, [sp, 40]
	add	w0, w0, 1
	str	w0, [sp, 40]
.L11:
	ldr	w1, [sp, 36]
	ldr	w0, [sp, 24]
	cmp	w1, w0
	blt	.L12
	b	.L13
.L14:
	adrp	x0, buf
	add	x0, x0, :lo12:buf
	ldrsw	x1, [sp, 28]
	add	x1, x1, 100
	ldr	w2, [x0, x1, lsl 2]
	adrp	x0, buf
	add	x0, x0, :lo12:buf
	ldrsw	x1, [sp, 28]
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L13:
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 24]
	cmp	w1, w0
	blt	.L14
	b	.L1
.L15:
	nop
.L1:
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z10merge_sortii, .-_Z10merge_sortii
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
	adrp	x0, buf
	add	x0, x0, :lo12:buf
	bl	getarray
	str	w0, [sp, 28]
	ldr	w1, [sp, 28]
	mov	w0, 0
	bl	_Z10merge_sortii
	adrp	x0, buf
	add	x1, x0, :lo12:buf
	ldr	w0, [sp, 28]
	bl	putarray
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
