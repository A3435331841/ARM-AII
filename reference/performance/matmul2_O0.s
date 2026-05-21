	.arch armv8-a
	.file	"matmul2.cpp"
	.text
	.global	a
	.bss
	.align	3
	.type	a, %object
	.size	a, 4000000
a:
	.zero	4000000
	.global	b
	.align	3
	.type	b, %object
	.size	b, 4000000
b:
	.zero	4000000
	.global	c
	.align	3
	.type	c, %object
	.size	c, 4000000
c:
	.zero	4000000
	.section	.rodata
	.align	2
	.type	_ZL3MAX, %object
	.size	_ZL3MAX, 4
_ZL3MAX:
	.word	2147483647
	.text
	.align	2
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp
	str	wzr, [sp, 40]
	str	wzr, [sp, 28]
	b	.L2
.L5:
	ldrsw	x1, [sp, 28]
	mov	x0, x1
	lsl	x0, x0, 5
	sub	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 5
	adrp	x1, a
	add	x1, x1, :lo12:a
	add	x0, x0, x1
	bl	getarray
	str	w0, [sp, 60]
	ldr	w0, [sp, 60]
	cmp	w0, 1000
	beq	.L3
	ldr	w0, [sp, 60]
	b	.L4
.L3:
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L2:
	ldr	w0, [sp, 28]
	cmp	w0, 999
	ble	.L5
	bl	starttime
	str	wzr, [sp, 28]
	b	.L6
.L9:
	str	wzr, [sp, 32]
	b	.L7
.L8:
	adrp	x0, a
	add	x2, x0, :lo12:a
	ldrsw	x3, [sp, 28]
	ldrsw	x1, [sp, 32]
	mov	x0, x1
	lsl	x0, x0, 5
	sub	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x3
	ldr	w3, [x2, x0, lsl 2]
	adrp	x0, b
	add	x2, x0, :lo12:b
	ldrsw	x4, [sp, 32]
	ldrsw	x1, [sp, 28]
	mov	x0, x1
	lsl	x0, x0, 5
	sub	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x4
	str	w3, [x2, x0, lsl 2]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L7:
	ldr	w0, [sp, 32]
	cmp	w0, 999
	ble	.L8
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L6:
	ldr	w0, [sp, 28]
	cmp	w0, 999
	ble	.L9
	str	wzr, [sp, 28]
	b	.L10
.L16:
	str	wzr, [sp, 32]
	b	.L11
.L15:
	str	wzr, [sp, 36]
	str	wzr, [sp, 44]
	b	.L12
.L14:
	adrp	x0, a
	add	x2, x0, :lo12:a
	ldrsw	x3, [sp, 36]
	ldrsw	x1, [sp, 28]
	mov	x0, x1
	lsl	x0, x0, 5
	sub	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x3
	ldr	w2, [x2, x0, lsl 2]
	adrp	x0, b
	add	x3, x0, :lo12:b
	ldrsw	x4, [sp, 32]
	ldrsw	x1, [sp, 36]
	mov	x0, x1
	lsl	x0, x0, 5
	sub	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x4
	ldr	w0, [x3, x0, lsl 2]
	mul	w0, w2, w0
	and	w0, w0, 1
	cmp	w0, 0
	bne	.L13
	adrp	x0, b
	add	x2, x0, :lo12:b
	ldrsw	x3, [sp, 36]
	ldrsw	x1, [sp, 28]
	mov	x0, x1
	lsl	x0, x0, 5
	sub	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x3
	ldr	w2, [x2, x0, lsl 2]
	adrp	x0, a
	add	x3, x0, :lo12:a
	ldrsw	x4, [sp, 32]
	ldrsw	x1, [sp, 36]
	mov	x0, x1
	lsl	x0, x0, 5
	sub	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x4
	ldr	w0, [x3, x0, lsl 2]
	mul	w0, w2, w0
	ldr	w1, [sp, 44]
	add	w0, w1, w0
	str	w0, [sp, 44]
.L13:
	ldr	w0, [sp, 36]
	add	w0, w0, 1
	str	w0, [sp, 36]
.L12:
	ldr	w0, [sp, 36]
	cmp	w0, 999
	ble	.L14
	adrp	x0, c
	add	x2, x0, :lo12:c
	ldrsw	x3, [sp, 32]
	ldrsw	x1, [sp, 28]
	mov	x0, x1
	lsl	x0, x0, 5
	sub	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x3
	ldr	w1, [sp, 44]
	str	w1, [x2, x0, lsl 2]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L11:
	ldr	w0, [sp, 32]
	cmp	w0, 999
	ble	.L15
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L10:
	ldr	w0, [sp, 28]
	cmp	w0, 999
	ble	.L16
	str	wzr, [sp, 28]
	b	.L17
.L23:
	str	wzr, [sp, 32]
	mov	w0, 2147483647
	str	w0, [sp, 48]
	b	.L18
.L20:
	adrp	x0, c
	add	x2, x0, :lo12:c
	ldrsw	x3, [sp, 32]
	ldrsw	x1, [sp, 28]
	mov	x0, x1
	lsl	x0, x0, 5
	sub	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x3
	ldr	w0, [x2, x0, lsl 2]
	ldr	w1, [sp, 48]
	cmp	w1, w0
	ble	.L19
	adrp	x0, c
	add	x2, x0, :lo12:c
	ldrsw	x3, [sp, 32]
	ldrsw	x1, [sp, 28]
	mov	x0, x1
	lsl	x0, x0, 5
	sub	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x3
	ldr	w0, [x2, x0, lsl 2]
	str	w0, [sp, 48]
.L19:
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L18:
	ldr	w0, [sp, 32]
	cmp	w0, 999
	ble	.L20
	str	wzr, [sp, 32]
	b	.L21
.L22:
	adrp	x0, c
	add	x2, x0, :lo12:c
	ldrsw	x3, [sp, 32]
	ldrsw	x1, [sp, 28]
	mov	x0, x1
	lsl	x0, x0, 5
	sub	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x3
	ldr	w1, [sp, 48]
	str	w1, [x2, x0, lsl 2]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L21:
	ldr	w0, [sp, 32]
	cmp	w0, 999
	ble	.L22
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L17:
	ldr	w0, [sp, 28]
	cmp	w0, 999
	ble	.L23
	str	wzr, [sp, 28]
	b	.L24
.L27:
	str	wzr, [sp, 32]
	mov	w0, 2147483647
	str	w0, [sp, 56]
	b	.L25
.L26:
	adrp	x0, c
	add	x2, x0, :lo12:c
	ldrsw	x3, [sp, 28]
	ldrsw	x1, [sp, 32]
	mov	x0, x1
	lsl	x0, x0, 5
	sub	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x3
	ldr	w0, [x2, x0, lsl 2]
	neg	w3, w0
	adrp	x0, c
	add	x2, x0, :lo12:c
	ldrsw	x4, [sp, 32]
	ldrsw	x1, [sp, 28]
	mov	x0, x1
	lsl	x0, x0, 5
	sub	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x4
	str	w3, [x2, x0, lsl 2]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L25:
	ldr	w0, [sp, 32]
	cmp	w0, 999
	ble	.L26
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L24:
	ldr	w0, [sp, 28]
	cmp	w0, 999
	ble	.L27
	str	wzr, [sp, 28]
	b	.L28
.L31:
	str	wzr, [sp, 32]
	mov	w0, 2147483647
	str	w0, [sp, 52]
	b	.L29
.L30:
	adrp	x0, c
	add	x2, x0, :lo12:c
	ldrsw	x3, [sp, 32]
	ldrsw	x1, [sp, 28]
	mov	x0, x1
	lsl	x0, x0, 5
	sub	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x3
	ldr	w0, [x2, x0, lsl 2]
	ldr	w1, [sp, 40]
	add	w0, w1, w0
	str	w0, [sp, 40]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L29:
	ldr	w0, [sp, 32]
	cmp	w0, 999
	ble	.L30
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L28:
	ldr	w0, [sp, 28]
	cmp	w0, 999
	ble	.L31
	bl	stoptime
	ldr	w0, [sp, 40]
	bl	putint
	mov	w0, 0
.L4:
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
