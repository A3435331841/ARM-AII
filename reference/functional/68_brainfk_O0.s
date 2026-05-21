	.arch armv8-a
	.file	"68_brainfk.cpp"
	.text
	.section	.rodata
	.align	2
	.type	_ZL8TAPE_LEN, %object
	.size	_ZL8TAPE_LEN, 4
_ZL8TAPE_LEN:
	.word	65536
	.align	2
	.type	_ZL10BUFFER_LEN, %object
	.size	_ZL10BUFFER_LEN, 4
_ZL10BUFFER_LEN:
	.word	32768
	.global	tape
	.bss
	.align	3
	.type	tape, %object
	.size	tape, 262144
tape:
	.zero	262144
	.global	program
	.align	3
	.type	program, %object
	.size	program, 131072
program:
	.zero	131072
	.global	ptr11
	.align	2
	.type	ptr11, %object
	.size	ptr11, 4
ptr11:
	.zero	4
	.text
	.align	2
	.global	_Z12read_programv
	.type	_Z12read_programv, %function
_Z12read_programv:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	wzr, [sp, 24]
	bl	getint
	str	w0, [sp, 28]
	b	.L2
.L3:
	bl	getch
	mov	w2, w0
	adrp	x0, program
	add	x0, x0, :lo12:program
	ldrsw	x1, [sp, 24]
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L2:
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	blt	.L3
	adrp	x0, program
	add	x0, x0, :lo12:program
	ldrsw	x1, [sp, 24]
	str	wzr, [x0, x1, lsl 2]
	nop
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z12read_programv, .-_Z12read_programv
	.align	2
	.global	_Z9interpretPi
	.type	_Z9interpretPi, %function
_Z9interpretPi:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp
	str	x19, [sp, 16]
	.cfi_offset 19, -48
	str	x0, [sp, 40]
	str	wzr, [sp, 56]
	b	.L5
.L16:
	ldrsw	x0, [sp, 56]
	lsl	x0, x0, 2
	ldr	x1, [sp, 40]
	add	x0, x1, x0
	ldr	w0, [x0]
	str	w0, [sp, 60]
	ldr	w0, [sp, 60]
	cmp	w0, 62
	bne	.L6
	adrp	x0, ptr11
	add	x0, x0, :lo12:ptr11
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, ptr11
	add	x0, x0, :lo12:ptr11
	str	w1, [x0]
	b	.L7
.L6:
	ldr	w0, [sp, 60]
	cmp	w0, 60
	bne	.L8
	adrp	x0, ptr11
	add	x0, x0, :lo12:ptr11
	ldr	w0, [x0]
	sub	w1, w0, #1
	adrp	x0, ptr11
	add	x0, x0, :lo12:ptr11
	str	w1, [x0]
	b	.L7
.L8:
	ldr	w0, [sp, 60]
	cmp	w0, 43
	bne	.L9
	adrp	x0, ptr11
	add	x0, x0, :lo12:ptr11
	ldr	w1, [x0]
	adrp	x0, tape
	add	x0, x0, :lo12:tape
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	adrp	x1, ptr11
	add	x1, x1, :lo12:ptr11
	ldr	w1, [x1]
	add	w2, w0, 1
	adrp	x0, tape
	add	x0, x0, :lo12:tape
	sxtw	x1, w1
	str	w2, [x0, x1, lsl 2]
	b	.L7
.L9:
	ldr	w0, [sp, 60]
	cmp	w0, 45
	bne	.L10
	adrp	x0, ptr11
	add	x0, x0, :lo12:ptr11
	ldr	w1, [x0]
	adrp	x0, tape
	add	x0, x0, :lo12:tape
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	adrp	x1, ptr11
	add	x1, x1, :lo12:ptr11
	ldr	w1, [x1]
	sub	w2, w0, #1
	adrp	x0, tape
	add	x0, x0, :lo12:tape
	sxtw	x1, w1
	str	w2, [x0, x1, lsl 2]
	b	.L7
.L10:
	ldr	w0, [sp, 60]
	cmp	w0, 46
	bne	.L11
	adrp	x0, ptr11
	add	x0, x0, :lo12:ptr11
	ldr	w1, [x0]
	adrp	x0, tape
	add	x0, x0, :lo12:tape
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	bl	putch
	b	.L7
.L11:
	ldr	w0, [sp, 60]
	cmp	w0, 44
	bne	.L12
	adrp	x0, ptr11
	add	x0, x0, :lo12:ptr11
	ldr	w19, [x0]
	bl	getch
	mov	w2, w0
	adrp	x0, tape
	add	x0, x0, :lo12:tape
	sxtw	x1, w19
	str	w2, [x0, x1, lsl 2]
	b	.L7
.L12:
	ldr	w0, [sp, 60]
	cmp	w0, 93
	bne	.L7
	adrp	x0, ptr11
	add	x0, x0, :lo12:ptr11
	ldr	w1, [x0]
	adrp	x0, tape
	add	x0, x0, :lo12:tape
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 0
	beq	.L7
	mov	w0, 1
	str	w0, [sp, 52]
	b	.L13
.L15:
	ldr	w0, [sp, 56]
	sub	w0, w0, #1
	str	w0, [sp, 56]
	ldrsw	x0, [sp, 56]
	lsl	x0, x0, 2
	ldr	x1, [sp, 40]
	add	x0, x1, x0
	ldr	w0, [x0]
	str	w0, [sp, 60]
	ldr	w0, [sp, 60]
	cmp	w0, 91
	bne	.L14
	ldr	w0, [sp, 52]
	sub	w0, w0, #1
	str	w0, [sp, 52]
	b	.L13
.L14:
	ldr	w0, [sp, 60]
	cmp	w0, 93
	bne	.L13
	ldr	w0, [sp, 52]
	add	w0, w0, 1
	str	w0, [sp, 52]
.L13:
	ldr	w0, [sp, 52]
	cmp	w0, 0
	bgt	.L15
.L7:
	ldr	w0, [sp, 56]
	add	w0, w0, 1
	str	w0, [sp, 56]
.L5:
	ldrsw	x0, [sp, 56]
	lsl	x0, x0, 2
	ldr	x1, [sp, 40]
	add	x0, x1, x0
	ldr	w0, [x0]
	cmp	w0, 0
	bne	.L16
	nop
	nop
	ldr	x19, [sp, 16]
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z9interpretPi, .-_Z9interpretPi
	.align	2
	.global	main
	.type	main, %function
main:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	bl	_Z12read_programv
	adrp	x0, program
	add	x0, x0, :lo12:program
	bl	_Z9interpretPi
	mov	w0, 0
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
