	.arch armv8-a
	.file	"94_nested_loops.cpp"
	.text
	.global	arr1
	.bss
	.align	3
	.type	arr1, %object
	.size	arr1, 57600
arr1:
	.zero	57600
	.global	arr2
	.align	3
	.type	arr2, %object
	.size	arr2, 107520
arr2:
	.zero	107520
	.text
	.align	2
	.global	_Z5loop1ii
	.type	_Z5loop1ii, %function
_Z5loop1ii:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	str	w0, [sp, 12]
	str	w1, [sp, 8]
	str	wzr, [sp, 20]
	b	.L2
.L16:
	str	wzr, [sp, 24]
	b	.L3
.L14:
	str	wzr, [sp, 28]
	b	.L4
.L13:
	str	wzr, [sp, 32]
	b	.L5
.L12:
	str	wzr, [sp, 36]
	b	.L6
.L11:
	str	wzr, [sp, 40]
	b	.L7
.L10:
	str	wzr, [sp, 44]
	b	.L8
.L9:
	ldr	w1, [sp, 20]
	ldr	w0, [sp, 24]
	add	w1, w1, w0
	ldr	w0, [sp, 28]
	add	w1, w1, w0
	ldr	w0, [sp, 32]
	add	w1, w1, w0
	ldr	w0, [sp, 36]
	add	w1, w1, w0
	ldr	w0, [sp, 40]
	add	w1, w1, w0
	ldr	w0, [sp, 44]
	add	w1, w1, w0
	ldr	w0, [sp, 12]
	add	w1, w1, w0
	ldr	w0, [sp, 8]
	add	w7, w1, w0
	adrp	x0, arr1
	add	x6, x0, :lo12:arr1
	ldrsw	x8, [sp, 44]
	ldrsw	x1, [sp, 20]
	ldrsw	x5, [sp, 28]
	ldrsw	x3, [sp, 24]
	ldrsw	x2, [sp, 36]
	ldrsw	x4, [sp, 32]
	ldrsw	x9, [sp, 40]
	mov	x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x1
	lsl	x1, x0, 4
	sub	x1, x1, x0
	lsl	x0, x1, 4
	mov	x1, x0
	mov	x0, x5
	lsl	x0, x0, 4
	sub	x0, x0, x5
	lsl	x0, x0, 3
	add	x1, x1, x0
	mov	x0, x4
	lsl	x0, x0, 4
	sub	x0, x0, x4
	lsl	x0, x0, 1
	add	x4, x1, x0
	mov	x0, x3
	lsl	x0, x0, 1
	add	x0, x0, x3
	lsl	x1, x0, 4
	sub	x1, x1, x0
	lsl	x0, x1, 3
	mov	x1, x0
	add	x1, x4, x1
	mov	x0, x2
	lsl	x0, x0, 1
	add	x0, x0, x2
	lsl	x0, x0, 1
	add	x0, x1, x0
	add	x0, x0, x9
	lsl	x0, x0, 1
	add	x0, x0, x8
	str	w7, [x6, x0, lsl 2]
	ldr	w0, [sp, 44]
	add	w0, w0, 1
	str	w0, [sp, 44]
.L8:
	ldr	w0, [sp, 44]
	cmp	w0, 1
	ble	.L9
	ldr	w0, [sp, 40]
	add	w0, w0, 1
	str	w0, [sp, 40]
.L7:
	ldr	w0, [sp, 40]
	cmp	w0, 5
	ble	.L10
	ldr	w0, [sp, 36]
	add	w0, w0, 1
	str	w0, [sp, 36]
.L6:
	ldr	w0, [sp, 36]
	cmp	w0, 4
	ble	.L11
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L5:
	ldr	w0, [sp, 32]
	cmp	w0, 3
	ble	.L12
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L4:
	ldr	w0, [sp, 28]
	cmp	w0, 2
	ble	.L13
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L3:
	ldr	w0, [sp, 24]
	cmp	w0, 1
	ble	.L14
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	str	w0, [sp, 20]
.L2:
	ldr	w1, [sp, 20]
	ldr	w0, [sp, 12]
	cmp	w1, w0
	bge	.L17
	ldr	w1, [sp, 20]
	ldr	w0, [sp, 8]
	cmp	w1, w0
	blt	.L16
.L17:
	nop
	add	sp, sp, 48
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z5loop1ii, .-_Z5loop1ii
	.align	2
	.global	_Z5loop2v
	.type	_Z5loop2v, %function
_Z5loop2v:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	wzr, [sp, 4]
	b	.L19
.L32:
	str	wzr, [sp, 8]
	b	.L20
.L31:
	str	wzr, [sp, 12]
	b	.L21
.L30:
	str	wzr, [sp, 16]
	b	.L22
.L29:
	str	wzr, [sp, 20]
	b	.L23
.L28:
	str	wzr, [sp, 24]
	b	.L24
.L27:
	str	wzr, [sp, 28]
	b	.L25
.L26:
	ldr	w1, [sp, 4]
	ldr	w0, [sp, 8]
	add	w1, w1, w0
	ldr	w0, [sp, 16]
	add	w1, w1, w0
	ldr	w0, [sp, 28]
	add	w8, w1, w0
	adrp	x0, arr2
	add	x7, x0, :lo12:arr2
	ldrsw	x9, [sp, 28]
	ldrsw	x0, [sp, 20]
	ldrsw	x6, [sp, 24]
	ldrsw	x4, [sp, 12]
	ldrsw	x5, [sp, 16]
	ldrsw	x3, [sp, 4]
	ldrsw	x2, [sp, 8]
	mov	x1, x0
	lsl	x1, x1, 3
	sub	x1, x1, x0
	lsl	x0, x1, 3
	mov	x1, x0
	mov	x0, x3
	lsl	x0, x0, 2
	add	x0, x0, x3
	lsl	x0, x0, 2
	add	x0, x0, x3
	lsl	x0, x0, 7
	add	x1, x1, x0
	mov	x0, x2
	lsl	x0, x0, 2
	add	x0, x0, x2
	lsl	x0, x0, 2
	add	x0, x0, x2
	lsl	x0, x0, 6
	add	x1, x1, x0
	mov	x0, x6
	lsl	x0, x0, 3
	sub	x0, x0, x6
	add	x1, x1, x0
	mov	x0, x5
	lsl	x0, x0, 3
	sub	x0, x0, x5
	lsl	x0, x0, 5
	add	x1, x1, x0
	mov	x0, x4
	lsl	x0, x0, 3
	sub	x0, x0, x4
	lsl	x0, x0, 6
	add	x0, x1, x0
	add	x0, x0, x9
	str	w8, [x7, x0, lsl 2]
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L25:
	ldr	w0, [sp, 28]
	cmp	w0, 6
	ble	.L26
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L24:
	ldr	w0, [sp, 24]
	cmp	w0, 7
	ble	.L27
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	str	w0, [sp, 20]
.L23:
	ldr	w0, [sp, 20]
	cmp	w0, 3
	ble	.L28
	ldr	w0, [sp, 16]
	add	w0, w0, 1
	str	w0, [sp, 16]
.L22:
	ldr	w0, [sp, 16]
	cmp	w0, 1
	ble	.L29
	ldr	w0, [sp, 12]
	add	w0, w0, 1
	str	w0, [sp, 12]
.L21:
	ldr	w0, [sp, 12]
	cmp	w0, 2
	ble	.L30
	ldr	w0, [sp, 8]
	add	w0, w0, 1
	str	w0, [sp, 8]
.L20:
	ldr	w0, [sp, 8]
	cmp	w0, 1
	ble	.L31
	ldr	w0, [sp, 4]
	add	w0, w0, 1
	str	w0, [sp, 4]
.L19:
	ldr	w0, [sp, 4]
	cmp	w0, 9
	ble	.L32
	nop
	nop
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z5loop2v, .-_Z5loop2v
	.align	2
	.global	_Z5loop3iiiiiii
	.type	_Z5loop3iiiiiii, %function
_Z5loop3iiiiiii:
.LFB2:
	.cfi_startproc
	sub	sp, sp, #64
	.cfi_def_cfa_offset 64
	str	w0, [sp, 28]
	str	w1, [sp, 24]
	str	w2, [sp, 20]
	str	w3, [sp, 16]
	str	w4, [sp, 12]
	str	w5, [sp, 8]
	str	w6, [sp, 4]
	str	wzr, [sp, 60]
	str	wzr, [sp, 32]
	b	.L34
.L54:
	str	wzr, [sp, 36]
	b	.L35
.L52:
	str	wzr, [sp, 40]
	b	.L36
.L50:
	str	wzr, [sp, 44]
	b	.L37
.L48:
	str	wzr, [sp, 48]
	b	.L38
.L46:
	str	wzr, [sp, 52]
	b	.L39
.L44:
	str	wzr, [sp, 56]
	b	.L40
.L42:
	ldr	w0, [sp, 60]
	mov	w1, 19413
	movk	w1, 0xa06e, lsl 16
	smull	x1, w0, w1
	lsr	x1, x1, 32
	add	w1, w0, w1
	asr	w2, w1, 9
	asr	w1, w0, 31
	sub	w2, w2, w1
	mov	w1, 817
	mul	w1, w2, w1
	sub	w2, w0, w1
	adrp	x0, arr1
	add	x7, x0, :lo12:arr1
	ldrsw	x8, [sp, 56]
	ldrsw	x1, [sp, 32]
	ldrsw	x6, [sp, 40]
	ldrsw	x4, [sp, 36]
	ldrsw	x3, [sp, 48]
	ldrsw	x5, [sp, 44]
	ldrsw	x9, [sp, 52]
	mov	x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x1
	lsl	x1, x0, 4
	sub	x1, x1, x0
	lsl	x0, x1, 4
	mov	x1, x0
	mov	x0, x6
	lsl	x0, x0, 4
	sub	x0, x0, x6
	lsl	x0, x0, 3
	add	x1, x1, x0
	mov	x0, x5
	lsl	x0, x0, 4
	sub	x0, x0, x5
	lsl	x0, x0, 1
	add	x5, x1, x0
	mov	x0, x4
	lsl	x0, x0, 1
	add	x0, x0, x4
	lsl	x1, x0, 4
	sub	x1, x1, x0
	lsl	x0, x1, 3
	mov	x1, x0
	add	x1, x5, x1
	mov	x0, x3
	lsl	x0, x0, 1
	add	x0, x0, x3
	lsl	x0, x0, 1
	add	x0, x1, x0
	add	x0, x0, x9
	lsl	x0, x0, 1
	add	x0, x0, x8
	ldr	w0, [x7, x0, lsl 2]
	add	w7, w2, w0
	adrp	x0, arr2
	add	x8, x0, :lo12:arr2
	ldrsw	x9, [sp, 56]
	ldrsw	x0, [sp, 48]
	ldrsw	x6, [sp, 52]
	ldrsw	x4, [sp, 40]
	ldrsw	x5, [sp, 44]
	ldrsw	x3, [sp, 32]
	ldrsw	x2, [sp, 36]
	mov	x1, x0
	lsl	x1, x1, 3
	sub	x1, x1, x0
	lsl	x0, x1, 3
	mov	x1, x0
	mov	x0, x3
	lsl	x0, x0, 2
	add	x0, x0, x3
	lsl	x0, x0, 2
	add	x0, x0, x3
	lsl	x0, x0, 7
	add	x1, x1, x0
	mov	x0, x2
	lsl	x0, x0, 2
	add	x0, x0, x2
	lsl	x0, x0, 2
	add	x0, x0, x2
	lsl	x0, x0, 6
	add	x1, x1, x0
	mov	x0, x6
	lsl	x0, x0, 3
	sub	x0, x0, x6
	add	x1, x1, x0
	mov	x0, x5
	lsl	x0, x0, 3
	sub	x0, x0, x5
	lsl	x0, x0, 5
	add	x1, x1, x0
	mov	x0, x4
	lsl	x0, x0, 3
	sub	x0, x0, x4
	lsl	x0, x0, 6
	add	x0, x1, x0
	add	x0, x0, x9
	ldr	w0, [x8, x0, lsl 2]
	add	w0, w7, w0
	str	w0, [sp, 60]
	ldr	w0, [sp, 56]
	add	w0, w0, 1
	str	w0, [sp, 56]
	ldr	w1, [sp, 56]
	ldr	w0, [sp, 4]
	cmp	w1, w0
	bge	.L56
.L40:
	ldr	w1, [sp, 56]
	mov	w0, 38527
	movk	w0, 0x98, lsl 16
	cmp	w1, w0
	ble	.L42
	b	.L41
.L56:
	nop
.L41:
	ldr	w0, [sp, 52]
	add	w0, w0, 1
	str	w0, [sp, 52]
	ldr	w1, [sp, 52]
	ldr	w0, [sp, 8]
	cmp	w1, w0
	bge	.L57
.L39:
	ldr	w1, [sp, 52]
	mov	w0, 16959
	movk	w0, 0xf, lsl 16
	cmp	w1, w0
	ble	.L44
	b	.L43
.L57:
	nop
.L43:
	ldr	w0, [sp, 48]
	add	w0, w0, 1
	str	w0, [sp, 48]
	ldr	w1, [sp, 48]
	ldr	w0, [sp, 12]
	cmp	w1, w0
	bge	.L58
.L38:
	ldr	w1, [sp, 48]
	mov	w0, 34463
	movk	w0, 0x1, lsl 16
	cmp	w1, w0
	ble	.L46
	b	.L45
.L58:
	nop
.L45:
	ldr	w0, [sp, 44]
	add	w0, w0, 1
	str	w0, [sp, 44]
	ldr	w1, [sp, 44]
	ldr	w0, [sp, 16]
	cmp	w1, w0
	bge	.L59
.L37:
	ldr	w1, [sp, 44]
	mov	w0, 9999
	cmp	w1, w0
	ble	.L48
	b	.L47
.L59:
	nop
.L47:
	ldr	w0, [sp, 40]
	add	w0, w0, 1
	str	w0, [sp, 40]
	ldr	w1, [sp, 40]
	ldr	w0, [sp, 20]
	cmp	w1, w0
	bge	.L60
.L36:
	ldr	w0, [sp, 40]
	cmp	w0, 999
	ble	.L50
	b	.L49
.L60:
	nop
.L49:
	ldr	w0, [sp, 36]
	add	w0, w0, 1
	str	w0, [sp, 36]
	ldr	w1, [sp, 36]
	ldr	w0, [sp, 24]
	cmp	w1, w0
	bge	.L61
.L35:
	ldr	w0, [sp, 36]
	cmp	w0, 99
	ble	.L52
	b	.L51
.L61:
	nop
.L51:
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
	ldr	w1, [sp, 32]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	bge	.L62
.L34:
	ldr	w0, [sp, 32]
	cmp	w0, 9
	ble	.L54
	b	.L53
.L62:
	nop
.L53:
	ldr	w0, [sp, 60]
	add	sp, sp, 64
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z5loop3iiiiiii, .-_Z5loop3iiiiiii
	.align	2
	.global	main
	.type	main, %function
main:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp
	bl	getint
	str	w0, [sp, 28]
	bl	getint
	str	w0, [sp, 32]
	bl	getint
	str	w0, [sp, 36]
	bl	getint
	str	w0, [sp, 40]
	bl	getint
	str	w0, [sp, 44]
	bl	getint
	str	w0, [sp, 48]
	bl	getint
	str	w0, [sp, 52]
	bl	getint
	str	w0, [sp, 56]
	bl	getint
	str	w0, [sp, 60]
	ldr	w1, [sp, 32]
	ldr	w0, [sp, 28]
	bl	_Z5loop1ii
	bl	_Z5loop2v
	ldr	w6, [sp, 60]
	ldr	w5, [sp, 56]
	ldr	w4, [sp, 52]
	ldr	w3, [sp, 48]
	ldr	w2, [sp, 44]
	ldr	w1, [sp, 40]
	ldr	w0, [sp, 36]
	bl	_Z5loop3iiiiiii
	nop
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
