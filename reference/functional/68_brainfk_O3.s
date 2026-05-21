	.arch armv8-a
	.file	"68_brainfk.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z12read_programv
	.type	_Z12read_programv, %function
_Z12read_programv:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	stp	x21, x22, [sp, 32]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	.cfi_offset 21, -16
	.cfi_offset 22, -8
	bl	getint
	cmp	w0, 0
	ble	.L4
	adrp	x22, program
	mov	w20, w0
	add	x21, x22, :lo12:program
	mov	x19, 0
	.p2align 3,,7
.L3:
	bl	getch
	str	w0, [x21, x19, lsl 2]
	add	x19, x19, 1
	cmp	w20, w19
	bgt	.L3
	add	x22, x22, :lo12:program
	str	wzr, [x22, w20, sxtw 2]
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 48
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L4:
	.cfi_restore_state
	adrp	x22, program
	add	x22, x22, :lo12:program
	mov	w20, 0
	str	wzr, [x22, w20, sxtw 2]
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z12read_programv, .-_Z12read_programv
	.align	2
	.p2align 4,,11
	.global	_Z9interpretPi
	.type	_Z9interpretPi, %function
_Z9interpretPi:
.LFB1:
	.cfi_startproc
	ldr	w1, [x0]
	cbz	w1, .L28
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	adrp	x20, .LANCHOR0
	add	x20, x20, :lo12:.LANCHOR0
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	adrp	x22, tape
	mov	x21, x0
	add	x22, x22, :lo12:tape
	stp	x23, x24, [sp, 48]
	.cfi_offset 23, -16
	.cfi_offset 24, -8
	sub	x23, x0, #4
	mov	w19, 0
	.p2align 3,,7
.L9:
	cmp	w1, 62
	beq	.L32
	cmp	w1, 60
	beq	.L33
	cmp	w1, 43
	beq	.L34
	cmp	w1, 45
	beq	.L35
	cmp	w1, 46
	beq	.L36
	cmp	w1, 44
	beq	.L37
	cmp	w1, 93
	beq	.L38
.L17:
	add	w19, w19, 1
	ldr	w1, [x21, w19, sxtw 2]
.L11:
	cbnz	w1, .L9
.L39:
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x29, x30, [sp], 64
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L32:
	.cfi_restore_state
	ldr	w0, [x20]
	add	w19, w19, 1
	add	w0, w0, 1
	str	w0, [x20]
	ldr	w1, [x21, w19, sxtw 2]
	cbnz	w1, .L9
	b	.L39
	.p2align 2,,3
.L33:
	ldr	w0, [x20]
	add	w19, w19, 1
	sub	w0, w0, #1
	str	w0, [x20]
	ldr	w1, [x21, w19, sxtw 2]
	cbnz	w1, .L9
	b	.L39
	.p2align 2,,3
.L34:
	ldrsw	x1, [x20]
	add	w19, w19, 1
	ldr	w0, [x22, x1, lsl 2]
	add	w0, w0, 1
	str	w0, [x22, x1, lsl 2]
	ldr	w1, [x21, w19, sxtw 2]
	cbnz	w1, .L9
	b	.L39
	.p2align 2,,3
.L35:
	ldrsw	x1, [x20]
	add	w19, w19, 1
	ldr	w0, [x22, x1, lsl 2]
	sub	w0, w0, #1
	str	w0, [x22, x1, lsl 2]
	ldr	w1, [x21, w19, sxtw 2]
	cbnz	w1, .L9
	b	.L39
	.p2align 2,,3
.L38:
	ldrsw	x0, [x20]
	ldr	w0, [x22, x0, lsl 2]
	cbz	w0, .L17
	sxtw	x0, w19
	mov	w3, 1
	mov	w19, w0
	ldr	w2, [x23, x0, lsl 2]
	sub	x0, x0, #1
	cmp	w2, 91
	beq	.L40
	.p2align 3,,7
.L20:
	cmp	w2, 93
	mov	w1, w2
	cinc	w3, w3, eq
.L41:
	ldr	w2, [x23, x0, lsl 2]
	mov	w19, w0
	sub	x0, x0, #1
	cmp	w2, 91
	bne	.L20
.L40:
	subs	w3, w3, #1
	beq	.L11
	mov	w1, w2
	b	.L41
	.p2align 2,,3
.L36:
	ldrsw	x0, [x20]
	add	w19, w19, 1
	ldr	w0, [x22, x0, lsl 2]
	bl	putch
	ldr	w1, [x21, w19, sxtw 2]
	cbnz	w1, .L9
	b	.L39
	.p2align 2,,3
.L37:
	ldr	w24, [x20]
	add	w19, w19, 1
	bl	getch
	str	w0, [x22, w24, sxtw 2]
	ldr	w1, [x21, w19, sxtw 2]
	cbnz	w1, .L9
	b	.L39
	.p2align 2,,3
.L28:
	.cfi_def_cfa_offset 0
	.cfi_restore 19
	.cfi_restore 20
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 29
	.cfi_restore 30
	ret
	.cfi_endproc
.LFE1:
	.size	_Z9interpretPi, .-_Z9interpretPi
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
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
	.global	ptr11
	.global	program
	.global	tape
	.bss
	.align	4
	.set	.LANCHOR0,. + 0
	.type	ptr11, %object
	.size	ptr11, 4
ptr11:
	.zero	4
	.zero	12
	.type	program, %object
	.size	program, 131072
program:
	.zero	131072
	.type	tape, %object
	.size	tape, 262144
tape:
	.zero	262144
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
