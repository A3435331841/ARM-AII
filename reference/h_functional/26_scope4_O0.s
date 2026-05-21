	.arch armv8-a
	.file	"26_scope4.cpp"
	.text
	.global	a
	.bss
	.align	2
	.type	a, %object
	.size	a, 4
a:
	.zero	4
	.global	sum
	.align	2
	.type	sum, %object
	.size	sum, 4
sum:
	.zero	4
	.global	count
	.align	2
	.type	count, %object
	.size	count, 4
count:
	.zero	4
	.text
	.align	2
	.global	_Z4getAv
	.type	_Z4getAv, %function
_Z4getAv:
.LFB0:
	.cfi_startproc
	adrp	x0, count
	add	x0, x0, :lo12:count
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, count
	add	x0, x0, :lo12:count
	str	w1, [x0]
	adrp	x0, count
	add	x0, x0, :lo12:count
	ldr	w0, [x0]
	ret
	.cfi_endproc
.LFE0:
	.size	_Z4getAv, .-_Z4getAv
	.align	2
	.global	_Z2f1i
	.type	_Z2f1i, %function
_Z2f1i:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	w0, [sp, 28]
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	ldr	w1, [x0]
	ldr	w0, [sp, 28]
	add	w1, w1, w0
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	str	w1, [x0]
	bl	_Z4getAv
	str	w0, [sp, 28]
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	ldr	w1, [x0]
	ldr	w0, [sp, 28]
	add	w1, w1, w0
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	str	w1, [x0]
	bl	_Z4getAv
	str	w0, [sp, 44]
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	ldr	w1, [x0]
	ldr	w0, [sp, 44]
	add	w1, w1, w0
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	str	w1, [x0]
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	ldr	w1, [x0]
	ldr	w0, [sp, 28]
	add	w1, w1, w0
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	str	w1, [x0]
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	ldr	w1, [x0]
	ldr	w0, [sp, 28]
	add	w1, w1, w0
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	str	w1, [x0]
	nop
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z2f1i, .-_Z2f1i
	.align	2
	.global	_Z2f2v
	.type	_Z2f2v, %function
_Z2f2v:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	ldr	w1, [x0]
	adrp	x0, a
	add	x0, x0, :lo12:a
	ldr	w0, [x0]
	add	w1, w1, w0
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	str	w1, [x0]
	bl	_Z4getAv
	str	w0, [sp, 28]
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	ldr	w1, [x0]
	adrp	x0, a
	add	x0, x0, :lo12:a
	ldr	w0, [x0]
	add	w1, w1, w0
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	str	w1, [x0]
	nop
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z2f2v, .-_Z2f2v
	.align	2
	.global	_Z2f3v
	.type	_Z2f3v, %function
_Z2f3v:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	bl	_Z4getAv
	str	w0, [sp, 24]
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	ldr	w1, [x0]
	ldr	w0, [sp, 24]
	add	w1, w1, w0
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	str	w1, [x0]
	bl	_Z4getAv
	str	w0, [sp, 24]
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	ldr	w1, [x0]
	ldr	w0, [sp, 24]
	add	w1, w1, w0
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	str	w1, [x0]
	bl	_Z4getAv
	str	w0, [sp, 28]
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	ldr	w1, [x0]
	ldr	w0, [sp, 24]
	add	w1, w1, w0
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	str	w1, [x0]
	nop
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	_Z2f3v, .-_Z2f3v
	.align	2
	.global	main
	.type	main, %function
main:
.LFB4:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	str	wzr, [x0]
	bl	_Z4getAv
	mov	w1, w0
	adrp	x0, a
	add	x0, x0, :lo12:a
	str	w1, [x0]
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	ldr	w1, [x0]
	adrp	x0, a
	add	x0, x0, :lo12:a
	ldr	w0, [x0]
	add	w1, w1, w0
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	str	w1, [x0]
	bl	_Z4getAv
	str	w0, [sp, 20]
	ldr	w0, [sp, 20]
	bl	_Z2f1i
	bl	_Z2f2v
	bl	_Z2f3v
	ldr	w0, [sp, 20]
	bl	_Z2f1i
	bl	_Z2f2v
	bl	_Z2f3v
	bl	_Z4getAv
	str	w0, [sp, 28]
	ldr	w0, [sp, 20]
	bl	_Z2f1i
	bl	_Z2f2v
	bl	_Z2f3v
	bl	_Z4getAv
	str	w0, [sp, 32]
	bl	_Z4getAv
	str	w0, [sp, 36]
	ldr	w0, [sp, 36]
	bl	_Z2f1i
	bl	_Z2f2v
	bl	_Z2f3v
	bl	_Z4getAv
	str	w0, [sp, 40]
	ldr	w0, [sp, 40]
	bl	_Z2f1i
	bl	_Z2f2v
	bl	_Z2f3v
	bl	_Z4getAv
	str	w0, [sp, 40]
	ldr	w0, [sp, 40]
	bl	_Z2f1i
	bl	_Z2f2v
	bl	_Z2f3v
	ldr	w0, [sp, 20]
	bl	_Z2f1i
	bl	_Z2f2v
	bl	_Z2f3v
	str	wzr, [sp, 24]
	b	.L7
.L9:
	ldr	w0, [sp, 20]
	bl	_Z2f1i
	bl	_Z2f2v
	bl	_Z2f3v
	nop
	ldr	w0, [sp, 24]
	cmp	w0, 1
	bne	.L8
	bl	_Z4getAv
	str	w0, [sp, 44]
	ldr	w0, [sp, 44]
	bl	_Z2f1i
	bl	_Z2f2v
	bl	_Z2f3v
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
	b	.L7
.L8:
	ldr	w0, [sp, 20]
	bl	_Z2f1i
	bl	_Z2f2v
	bl	_Z2f3v
	bl	_Z4getAv
	str	w0, [sp, 20]
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L7:
	ldr	w0, [sp, 24]
	cmp	w0, 2
	ble	.L9
	nop
	nop
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	ldr	w0, [x0]
	bl	putint
	mov	w0, 0
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
