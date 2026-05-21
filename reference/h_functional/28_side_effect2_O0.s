	.arch armv8-a
	.file	"28_side_effect2.cpp"
	.text
	.global	sum
	.bss
	.align	2
	.type	sum, %object
	.size	sum, 4
sum:
	.zero	4
	.global	array
	.align	3
	.type	array, %object
	.size	array, 80
array:
	.zero	80
	.text
	.align	2
	.global	_Z1fii
	.type	_Z1fii, %function
_Z1fii:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	str	w1, [sp, 8]
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	str	w1, [x0]
	ldr	w1, [sp, 12]
	ldr	w0, [sp, 8]
	cmp	w1, w0
	bge	.L2
	ldr	w0, [sp, 12]
	cmp	w0, 19
	ble	.L3
.L2:
	mov	w0, 0
	b	.L4
.L3:
	adrp	x0, array
	add	x0, x0, :lo12:array
	ldrsw	x1, [sp, 12]
	mov	w2, 1
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 12]
	cmp	w0, 0
	bne	.L5
	adrp	x0, array
	add	x0, x0, :lo12:array
	ldr	w0, [x0]
	b	.L4
.L5:
	ldr	w0, [sp, 12]
	sub	w1, w0, #1
	adrp	x0, array
	add	x0, x0, :lo12:array
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
.L4:
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z1fii, .-_Z1fii
	.align	2
	.global	_Z1gii
	.type	_Z1gii, %function
_Z1gii:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	str	w1, [sp, 8]
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	ldr	w0, [x0]
	add	w1, w0, 2
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	str	w1, [x0]
	ldr	w1, [sp, 12]
	ldr	w0, [sp, 8]
	cmp	w1, w0
	bge	.L7
	ldr	w0, [sp, 12]
	cmp	w0, 19
	ble	.L8
.L7:
	mov	w0, 1
	b	.L9
.L8:
	adrp	x0, array
	add	x0, x0, :lo12:array
	ldrsw	x1, [sp, 12]
	str	wzr, [x0, x1, lsl 2]
	ldr	w0, [sp, 12]
	cmp	w0, 0
	bne	.L10
	adrp	x0, array
	add	x0, x0, :lo12:array
	ldr	w0, [x0]
	b	.L9
.L10:
	ldr	w0, [sp, 12]
	sub	w1, w0, #1
	adrp	x0, array
	add	x0, x0, :lo12:array
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
.L9:
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z1gii, .-_Z1gii
	.align	2
	.global	_Z1hi
	.type	_Z1hi, %function
_Z1hi:
.LFB2:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	ldr	w0, [x0]
	add	w1, w0, 3
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	str	w1, [x0]
	ldr	w0, [sp, 12]
	cmp	w0, 0
	blt	.L12
	ldr	w0, [sp, 12]
	cmp	w0, 19
	ble	.L13
.L12:
	mov	w0, 0
	b	.L14
.L13:
	adrp	x0, array
	add	x0, x0, :lo12:array
	ldrsw	x1, [sp, 12]
	ldr	w0, [x0, x1, lsl 2]
.L14:
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z1hi, .-_Z1hi
	.align	2
	.global	main
	.type	main, %function
main:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	wzr, [sp, 24]
	b	.L16
.L19:
	ldr	w1, [sp, 24]
	mov	w0, 0
	bl	_Z1fii
	cmp	w0, 0
	beq	.L51
	ldr	w1, [sp, 24]
	mov	w0, 1
	bl	_Z1fii
	cmp	w0, 0
	beq	.L51
	ldr	w1, [sp, 24]
	mov	w0, 2
	bl	_Z1fii
	cmp	w0, 0
	beq	.L51
	ldr	w1, [sp, 24]
	mov	w0, 3
	bl	_Z1fii
	cmp	w0, 0
	beq	.L51
	ldr	w1, [sp, 24]
	mov	w0, 4
	bl	_Z1fii
	cmp	w0, 0
	beq	.L51
	ldr	w1, [sp, 24]
	mov	w0, 5
	bl	_Z1fii
	cmp	w0, 0
	beq	.L51
	ldr	w1, [sp, 24]
	mov	w0, 6
	bl	_Z1fii
	cmp	w0, 0
	beq	.L51
	ldr	w1, [sp, 24]
	mov	w0, 7
	bl	_Z1fii
	cmp	w0, 0
	beq	.L51
	ldr	w1, [sp, 24]
	mov	w0, 8
	bl	_Z1fii
	cmp	w0, 0
	beq	.L51
	ldr	w1, [sp, 24]
	mov	w0, 9
	bl	_Z1fii
	cmp	w0, 0
	beq	.L51
	ldr	w1, [sp, 24]
	mov	w0, 10
	bl	_Z1fii
	cmp	w0, 0
	beq	.L51
	ldr	w1, [sp, 24]
	mov	w0, 11
	bl	_Z1fii
	cmp	w0, 0
	beq	.L51
	ldr	w1, [sp, 24]
	mov	w0, 12
	bl	_Z1fii
	cmp	w0, 0
	beq	.L51
	ldr	w1, [sp, 24]
	mov	w0, 13
	bl	_Z1fii
	cmp	w0, 0
	beq	.L51
	ldr	w1, [sp, 24]
	mov	w0, 14
	bl	_Z1fii
	cmp	w0, 0
	beq	.L51
	ldr	w1, [sp, 24]
	mov	w0, 15
	bl	_Z1fii
	cmp	w0, 0
	beq	.L51
	ldr	w1, [sp, 24]
	mov	w0, 16
	bl	_Z1fii
	cmp	w0, 0
	beq	.L51
	ldr	w1, [sp, 24]
	mov	w0, 17
	bl	_Z1fii
	cmp	w0, 0
	beq	.L51
	ldr	w1, [sp, 24]
	mov	w0, 18
	bl	_Z1fii
	cmp	w0, 0
	beq	.L51
	ldr	w1, [sp, 24]
	mov	w0, 19
	bl	_Z1fii
	cmp	w0, 0
.L51:
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L16:
	ldr	w0, [sp, 24]
	cmp	w0, 19
	ble	.L19
	str	wzr, [sp, 24]
	b	.L20
.L24:
	ldr	w1, [sp, 24]
	mov	w0, 0
	bl	_Z1gii
	cmp	w0, 0
	bne	.L53
	ldr	w1, [sp, 24]
	mov	w0, 1
	bl	_Z1gii
	cmp	w0, 0
	bne	.L53
	ldr	w1, [sp, 24]
	mov	w0, 2
	bl	_Z1gii
	cmp	w0, 0
	bne	.L53
	ldr	w1, [sp, 24]
	mov	w0, 3
	bl	_Z1gii
	cmp	w0, 0
	bne	.L53
	ldr	w1, [sp, 24]
	mov	w0, 4
	bl	_Z1gii
	cmp	w0, 0
	bne	.L53
	ldr	w1, [sp, 24]
	mov	w0, 5
	bl	_Z1gii
	cmp	w0, 0
	bne	.L53
	ldr	w1, [sp, 24]
	mov	w0, 6
	bl	_Z1gii
	cmp	w0, 0
	bne	.L53
	ldr	w1, [sp, 24]
	mov	w0, 7
	bl	_Z1gii
	cmp	w0, 0
	bne	.L53
	ldr	w1, [sp, 24]
	mov	w0, 8
	bl	_Z1gii
	cmp	w0, 0
	bne	.L53
	ldr	w1, [sp, 24]
	mov	w0, 9
	bl	_Z1gii
	cmp	w0, 0
	bne	.L53
	ldr	w1, [sp, 24]
	mov	w0, 10
	bl	_Z1gii
	cmp	w0, 0
	bne	.L53
	ldr	w1, [sp, 24]
	mov	w0, 11
	bl	_Z1gii
	cmp	w0, 0
	bne	.L53
	ldr	w1, [sp, 24]
	mov	w0, 12
	bl	_Z1gii
	cmp	w0, 0
	bne	.L53
	ldr	w1, [sp, 24]
	mov	w0, 13
	bl	_Z1gii
	cmp	w0, 0
	bne	.L53
	ldr	w1, [sp, 24]
	mov	w0, 14
	bl	_Z1gii
	cmp	w0, 0
	bne	.L53
	ldr	w1, [sp, 24]
	mov	w0, 15
	bl	_Z1gii
	cmp	w0, 0
	bne	.L53
	ldr	w1, [sp, 24]
	mov	w0, 16
	bl	_Z1gii
	cmp	w0, 0
	bne	.L53
	ldr	w1, [sp, 24]
	mov	w0, 17
	bl	_Z1gii
	cmp	w0, 0
	bne	.L53
	ldr	w1, [sp, 24]
	mov	w0, 18
	bl	_Z1gii
	cmp	w0, 0
	bne	.L53
	ldr	w1, [sp, 24]
	mov	w0, 19
	bl	_Z1gii
	cmp	w0, 0
.L53:
	nop
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L20:
	ldr	w0, [sp, 24]
	cmp	w0, 19
	ble	.L24
	mov	w0, 1
	str	w0, [sp, 24]
	b	.L25
.L28:
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L25:
	ldr	w0, [sp, 24]
	cmp	w0, 19
	bgt	.L26
	ldr	w0, [sp, 24]
	sub	w0, w0, #1
	ldr	w1, [sp, 24]
	bl	_Z1fii
	cmp	w0, 0
	beq	.L26
	mov	w0, 1
	b	.L27
.L26:
	mov	w0, 0
.L27:
	cmp	w0, 0
	bne	.L28
	str	wzr, [sp, 28]
	mov	w0, 0
	bl	_Z1hi
	cmp	w0, 0
	beq	.L29
	mov	w0, 1
	bl	_Z1hi
	cmp	w0, 0
	bne	.L30
.L29:
	mov	w0, 2
	bl	_Z1hi
	cmp	w0, 0
	beq	.L30
	mov	w0, 3
	bl	_Z1hi
	cmp	w0, 0
	beq	.L31
.L30:
	mov	w0, 1
	b	.L32
.L31:
	mov	w0, 0
.L32:
	cmp	w0, 0
	beq	.L33
	mov	w0, 1
	str	w0, [sp, 28]
.L33:
	str	wzr, [sp, 28]
	mov	w0, 4
	bl	_Z1hi
	cmp	w0, 0
	beq	.L34
	mov	w0, 5
	bl	_Z1hi
	cmp	w0, 0
	beq	.L35
	mov	w0, 6
	bl	_Z1hi
	cmp	w0, 0
	bne	.L35
	mov	w0, 7
	bl	_Z1hi
	cmp	w0, 0
	bne	.L34
.L35:
	mov	w0, 8
	bl	_Z1hi
	cmp	w0, 0
	bne	.L36
.L34:
	mov	w0, 1
	b	.L37
.L36:
	mov	w0, 0
.L37:
	cmp	w0, 0
	beq	.L38
	mov	w0, 1
	str	w0, [sp, 28]
.L38:
	str	wzr, [sp, 28]
	mov	w0, 9
	bl	_Z1hi
	cmp	w0, 0
	beq	.L39
	mov	w0, 10
	bl	_Z1hi
	cmp	w0, 0
	beq	.L40
.L39:
	mov	w0, 11
	bl	_Z1hi
	cmp	w0, 0
	beq	.L40
	mov	w0, 12
	bl	_Z1hi
	cmp	w0, 0
	beq	.L40
	mov	w0, 13
	bl	_Z1hi
	cmp	w0, 0
	beq	.L40
	mov	w0, 14
	bl	_Z1hi
	cmp	w0, 0
	beq	.L41
	mov	w0, 15
	bl	_Z1hi
	cmp	w0, 0
	beq	.L41
.L40:
	mov	w0, 1
	b	.L42
.L41:
	mov	w0, 0
.L42:
	cmp	w0, 0
	beq	.L43
	mov	w0, 1
	str	w0, [sp, 28]
.L43:
	str	wzr, [sp, 28]
	mov	w0, 0
	bl	_Z1hi
	cmp	w0, 0
	beq	.L44
	mov	w0, 2
	bl	_Z1hi
	cmp	w0, 0
	beq	.L44
	mov	w0, 3
	bl	_Z1hi
	cmp	w0, 0
	bne	.L44
	mov	w0, 4
	bl	_Z1hi
	cmp	w0, 0
	beq	.L45
.L44:
	mov	w0, 5
	bl	_Z1hi
	cmp	w0, 0
	bne	.L45
	mov	w0, 6
	bl	_Z1hi
	cmp	w0, 0
	beq	.L46
	mov	w0, 7
	bl	_Z1hi
	cmp	w0, 0
	beq	.L45
.L46:
	mov	w0, 8
	bl	_Z1hi
	cmp	w0, 0
	beq	.L47
.L45:
	mov	w0, 1
	b	.L48
.L47:
	mov	w0, 0
.L48:
	cmp	w0, 0
	beq	.L49
	mov	w0, 1
	str	w0, [sp, 28]
.L49:
	adrp	x0, sum
	add	x0, x0, :lo12:sum
	ldr	w1, [x0]
	ldr	w0, [sp, 28]
	add	w0, w1, w0
	bl	putint
	mov	w0, 0
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
