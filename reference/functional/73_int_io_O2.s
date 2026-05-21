	.arch armv8-a
	.file	"73_int_io.cpp"
	.text
	.align	2
	.p2align 4,,11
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
	str	x19, [sp, 16]
	.cfi_offset 19, -16
.L2:
	bl	getch
	sub	w19, w0, #48
	cmp	w19, 9
	bls	.L4
	b	.L2
	.p2align 2,,3
.L8:
	add	w19, w0, w1, lsl 1
.L4:
	bl	getch
	sub	w0, w0, #48
	add	w1, w19, w19, lsl 2
	cmp	w0, 9
	bls	.L8
	mov	w0, w19
	ldr	x19, [sp, 16]
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z9my_getintv, .-_Z9my_getintv
	.align	2
	.p2align 4,,11
	.global	_Z9my_putinti
	.type	_Z9my_putinti, %function
_Z9my_putinti:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	adrp	x1, :got:__stack_chk_guard
	mov	w2, w0
	stp	x29, x30, [sp, 80]
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	add	x29, sp, 80
	ldr	x1, [x1, #:got_lo12:__stack_chk_guard]
	ldr	x0, [x1]
	str	x0, [sp, 72]
	mov	x0, 0
	cmp	w2, 0
	ble	.L9
	mov	w6, 52429
	stp	x19, x20, [sp, 96]
	.cfi_offset 20, -8
	.cfi_offset 19, -16
	add	x20, sp, 8
	mov	x3, 1
	movk	w6, 0xcccc, lsl 16
	.p2align 3,,7
.L11:
	umull	x1, w2, w6
	add	x4, x20, x3, lsl 2
	mov	w5, w2
	mov	w19, w3
	add	x3, x3, 1
	lsr	x1, x1, 35
	add	w0, w1, w1, lsl 2
	sub	w0, w2, w0, lsl 1
	mov	w2, w1
	add	w0, w0, 48
	str	w0, [x4, -4]
	cmp	w5, 9
	bgt	.L11
	sub	w19, w19, #1
	sxtw	x19, w19
	b	.L12
	.p2align 2,,3
.L17:
	add	x0, x20, x19, lsl 2
	sub	x19, x19, #1
	ldr	w0, [x0, -4]
.L12:
	bl	putch
	cbnz	w19, .L17
	ldp	x19, x20, [sp, 96]
	.cfi_restore 20
	.cfi_restore 19
.L9:
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 72]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L18
	ldp	x29, x30, [sp, 80]
	add	sp, sp, 112
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
.L18:
	.cfi_restore_state
	stp	x19, x20, [sp, 96]
	.cfi_offset 20, -8
	.cfi_offset 19, -16
	bl	__stack_chk_fail
	.cfi_endproc
.LFE1:
	.size	_Z9my_putinti, .-_Z9my_putinti
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB2:
	.cfi_startproc
	sub	sp, sp, #128
	.cfi_def_cfa_offset 128
	adrp	x0, :got:__stack_chk_guard
	stp	x29, x30, [sp, 80]
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	add	x29, sp, 80
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	stp	x19, x20, [sp, 96]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	add	x20, sp, 8
	stp	x21, x22, [sp, 112]
	.cfi_offset 21, -16
	.cfi_offset 22, -8
	mov	w21, 52429
	movk	w21, 0xcccc, lsl 16
	ldr	x1, [x0]
	str	x1, [sp, 72]
	mov	x1, 0
	bl	_Z9my_getintv
	mov	w22, w0
	cmp	w0, 0
	ble	.L27
	.p2align 3,,7
.L21:
	bl	getch
	sub	w19, w0, #48
	cmp	w19, 9
	bls	.L25
	b	.L21
	.p2align 2,,3
.L22:
	add	w19, w19, w19, lsl 2
	add	w19, w0, w19, lsl 1
.L25:
	bl	getch
	sub	w0, w0, #48
	cmp	w0, 9
	bls	.L22
	mov	x3, 1
	cbz	w19, .L24
	.p2align 3,,7
.L23:
	umull	x1, w19, w21
	add	x4, x20, x3, lsl 2
	mov	w2, w3
	add	x3, x3, 1
	lsr	x1, x1, 35
	add	w0, w1, w1, lsl 2
	sub	w0, w19, w0, lsl 1
	mov	w19, w1
	add	w0, w0, 48
	str	w0, [x4, -4]
	cbnz	w1, .L23
	sub	w19, w2, #1
	sxtw	x19, w19
	b	.L26
	.p2align 2,,3
.L37:
	add	x0, x20, x19, lsl 2
	sub	x19, x19, #1
	ldr	w0, [x0, -4]
.L26:
	bl	putch
	cbnz	w19, .L37
.L24:
	mov	w0, 10
	bl	putch
	subs	w22, w22, #1
	bne	.L21
.L27:
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 72]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L38
	mov	w0, 0
	ldp	x29, x30, [sp, 80]
	ldp	x19, x20, [sp, 96]
	ldp	x21, x22, [sp, 112]
	add	sp, sp, 128
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L38:
	.cfi_restore_state
	bl	__stack_chk_fail
	.cfi_endproc
.LFE2:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
