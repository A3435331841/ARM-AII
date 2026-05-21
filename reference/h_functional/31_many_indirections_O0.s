	.arch armv8-a
	.file	"31_many_indirections.cpp"
	.text
	.section	.rodata
	.align	2
	.type	_ZL1N, %object
	.size	_ZL1N, 4
_ZL1N:
	.word	100
	.align	2
	.type	_ZL1M, %object
	.size	_ZL1M, 4
_ZL1M:
	.word	20
	.global	array
	.bss
	.align	3
	.type	array, %object
	.size	array, 8000
array:
	.zero	8000
	.text
	.align	2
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
	str	wzr, [sp, 20]
	str	wzr, [sp, 28]
	b	.L2
.L5:
	str	wzr, [sp, 24]
	b	.L3
.L4:
	adrp	x0, array
	add	x2, x0, :lo12:array
	ldrsw	x3, [sp, 24]
	ldrsw	x1, [sp, 20]
	mov	x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x3
	ldr	w1, [sp, 24]
	str	w1, [x2, x0, lsl 2]
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L3:
	ldr	w0, [sp, 24]
	cmp	w0, 99
	ble	.L4
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	str	w0, [sp, 20]
.L2:
	ldr	w0, [sp, 20]
	cmp	w0, 19
	ble	.L5
	adrp	x0, array
	add	x0, x0, :lo12:array
	ldr	w1, [x0, 7692]
	adrp	x0, array
	add	x0, x0, :lo12:array
	sxtw	x1, w1
	add	x1, x1, 1800
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, array
	add	x0, x0, :lo12:array
	sxtw	x1, w1
	add	x1, x1, 1700
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, array
	add	x0, x0, :lo12:array
	sxtw	x1, w1
	add	x1, x1, 1600
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, array
	add	x0, x0, :lo12:array
	sxtw	x1, w1
	add	x1, x1, 1500
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, array
	add	x0, x0, :lo12:array
	sxtw	x1, w1
	add	x1, x1, 1400
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, array
	add	x0, x0, :lo12:array
	sxtw	x1, w1
	add	x1, x1, 1300
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, array
	add	x0, x0, :lo12:array
	sxtw	x1, w1
	add	x1, x1, 1200
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, array
	add	x0, x0, :lo12:array
	sxtw	x1, w1
	add	x1, x1, 1100
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, array
	add	x0, x0, :lo12:array
	sxtw	x1, w1
	add	x1, x1, 1000
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, array
	add	x0, x0, :lo12:array
	sxtw	x1, w1
	add	x1, x1, 900
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, array
	add	x0, x0, :lo12:array
	sxtw	x1, w1
	add	x1, x1, 800
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, array
	add	x0, x0, :lo12:array
	sxtw	x1, w1
	add	x1, x1, 700
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, array
	add	x0, x0, :lo12:array
	sxtw	x1, w1
	add	x1, x1, 600
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, array
	add	x0, x0, :lo12:array
	sxtw	x1, w1
	add	x1, x1, 500
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, array
	add	x0, x0, :lo12:array
	sxtw	x1, w1
	add	x1, x1, 400
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, array
	add	x0, x0, :lo12:array
	sxtw	x1, w1
	add	x1, x1, 300
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, array
	add	x0, x0, :lo12:array
	sxtw	x1, w1
	add	x1, x1, 200
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, array
	add	x0, x0, :lo12:array
	sxtw	x1, w1
	add	x1, x1, 100
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, array
	add	x0, x0, :lo12:array
	sxtw	x1, w1
	ldr	w2, [x0, x1, lsl 2]
	adrp	x0, array
	add	x0, x0, :lo12:array
	ldr	w1, [x0, 7672]
	adrp	x0, array
	add	x3, x0, :lo12:array
	sxtw	x1, w1
	mov	x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 4
	add	x0, x3, x0
	ldr	w1, [x0, 68]
	adrp	x0, array
	add	x3, x0, :lo12:array
	sxtw	x1, w1
	mov	x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 4
	add	x0, x3, x0
	ldr	w1, [x0, 64]
	adrp	x0, array
	add	x3, x0, :lo12:array
	sxtw	x1, w1
	mov	x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 4
	add	x0, x3, x0
	ldr	w1, [x0, 60]
	adrp	x0, array
	add	x3, x0, :lo12:array
	sxtw	x1, w1
	mov	x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 4
	add	x0, x3, x0
	ldr	w1, [x0, 56]
	adrp	x0, array
	add	x3, x0, :lo12:array
	sxtw	x1, w1
	mov	x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 4
	add	x0, x3, x0
	ldr	w1, [x0, 52]
	adrp	x0, array
	add	x3, x0, :lo12:array
	sxtw	x1, w1
	mov	x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 4
	add	x0, x3, x0
	ldr	w1, [x0, 48]
	adrp	x0, array
	add	x3, x0, :lo12:array
	sxtw	x1, w1
	mov	x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 4
	add	x0, x3, x0
	ldr	w1, [x0, 44]
	adrp	x0, array
	add	x3, x0, :lo12:array
	sxtw	x1, w1
	mov	x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 4
	add	x0, x3, x0
	ldr	w1, [x0, 40]
	adrp	x0, array
	add	x3, x0, :lo12:array
	sxtw	x1, w1
	mov	x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 4
	add	x0, x3, x0
	ldr	w1, [x0, 36]
	adrp	x0, array
	add	x3, x0, :lo12:array
	sxtw	x1, w1
	mov	x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 4
	add	x0, x3, x0
	ldr	w1, [x0, 32]
	adrp	x0, array
	add	x3, x0, :lo12:array
	sxtw	x1, w1
	mov	x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 4
	add	x0, x3, x0
	ldr	w1, [x0, 28]
	adrp	x0, array
	add	x3, x0, :lo12:array
	sxtw	x1, w1
	mov	x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 4
	add	x0, x3, x0
	ldr	w1, [x0, 24]
	adrp	x0, array
	add	x3, x0, :lo12:array
	sxtw	x1, w1
	mov	x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 4
	add	x0, x3, x0
	ldr	w1, [x0, 20]
	adrp	x0, array
	add	x3, x0, :lo12:array
	sxtw	x1, w1
	mov	x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 4
	add	x0, x3, x0
	ldr	w1, [x0, 16]
	adrp	x0, array
	add	x3, x0, :lo12:array
	sxtw	x1, w1
	mov	x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 4
	add	x0, x3, x0
	ldr	w1, [x0, 12]
	adrp	x0, array
	add	x3, x0, :lo12:array
	sxtw	x1, w1
	mov	x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 4
	add	x0, x3, x0
	ldr	w1, [x0, 8]
	adrp	x0, array
	add	x3, x0, :lo12:array
	sxtw	x1, w1
	mov	x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 4
	add	x0, x3, x0
	ldr	w1, [x0, 4]
	adrp	x0, array
	add	x3, x0, :lo12:array
	sxtw	x1, w1
	mov	x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 4
	add	x0, x3, x0
	ldr	w1, [x0]
	adrp	x0, array
	add	x3, x0, :lo12:array
	sxtw	x1, w1
	mov	x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x0, x0, 4
	add	x0, x3, x0
	ldr	w0, [x0, 224]
	add	w0, w2, w0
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
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
