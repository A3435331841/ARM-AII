	.arch armv8-a
	.file	"73_int_io.cpp"
	.text
	.section	.rodata
	.align	2
	.type	_ZL7ascii_0, %object
	.size	_ZL7ascii_0, 4
_ZL7ascii_0:
	.word	48
	.text
	.align	2
	.global	_Z9my_getintv
	.type	_Z9my_getintv, %function
_Z9my_getintv:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	wzr, [sp, 24]
.L4:
	bl	getch
	sub	w0, w0, #48
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	cmp	w0, 0
	blt	.L9
	ldr	w0, [sp, 28]
	cmp	w0, 9
	ble	.L3
.L9:
	nop
	b	.L4
.L3:
	ldr	w0, [sp, 28]
	str	w0, [sp, 24]
.L6:
	bl	getch
	sub	w0, w0, #48
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	cmp	w0, 0
	blt	.L5
	ldr	w0, [sp, 28]
	cmp	w0, 9
	bgt	.L5
	ldr	w1, [sp, 24]
	mov	w0, w1
	lsl	w0, w0, 2
	add	w0, w0, w1
	lsl	w0, w0, 1
	mov	w1, w0
	ldr	w0, [sp, 28]
	add	w0, w0, w1
	str	w0, [sp, 24]
	b	.L6
.L5:
	ldr	w0, [sp, 24]
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z9my_getintv, .-_Z9my_getintv
	.align	2
	.global	_Z9my_putinti
	.type	_Z9my_putinti, %function
_Z9my_putinti:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	stp	x29, x30, [sp, 96]
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	add	x29, sp, 96
	str	w0, [sp, 12]
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 88]
	mov	x1, 0
	str	wzr, [sp, 20]
	b	.L11
.L12:
	ldr	w2, [sp, 12]
	mov	w0, 26215
	movk	w0, 0x6666, lsl 16
	smull	x0, w2, w0
	lsr	x0, x0, 32
	asr	w1, w0, 2
	asr	w0, w2, 31
	sub	w1, w1, w0
	mov	w0, w1
	lsl	w0, w0, 2
	add	w0, w0, w1
	lsl	w0, w0, 1
	sub	w1, w2, w0
	add	w2, w1, 48
	ldrsw	x0, [sp, 20]
	lsl	x0, x0, 2
	add	x1, sp, 24
	str	w2, [x1, x0]
	ldr	w0, [sp, 12]
	mov	w1, 26215
	movk	w1, 0x6666, lsl 16
	smull	x1, w0, w1
	lsr	x1, x1, 32
	asr	w1, w1, 2
	asr	w0, w0, 31
	sub	w0, w1, w0
	str	w0, [sp, 12]
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	str	w0, [sp, 20]
.L11:
	ldr	w0, [sp, 12]
	cmp	w0, 0
	bgt	.L12
	b	.L13
.L14:
	ldr	w0, [sp, 20]
	sub	w0, w0, #1
	str	w0, [sp, 20]
	ldrsw	x0, [sp, 20]
	lsl	x0, x0, 2
	add	x1, sp, 24
	ldr	w0, [x1, x0]
	bl	putch
.L13:
	ldr	w0, [sp, 20]
	cmp	w0, 0
	bgt	.L14
	nop
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 88]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	beq	.L15
	bl	__stack_chk_fail
.L15:
	ldp	x29, x30, [sp, 96]
	add	sp, sp, 112
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z9my_putinti, .-_Z9my_putinti
	.align	2
	.global	main
	.type	main, %function
main:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	bl	_Z9my_getintv
	str	w0, [sp, 24]
	b	.L17
.L18:
	bl	_Z9my_getintv
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	bl	_Z9my_putinti
	mov	w0, 10
	bl	putch
	ldr	w0, [sp, 24]
	sub	w0, w0, #1
	str	w0, [sp, 24]
.L17:
	ldr	w0, [sp, 24]
	cmp	w0, 0
	bgt	.L18
	mov	w0, 0
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
