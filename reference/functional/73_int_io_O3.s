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
	stp	x29, x30, [sp, 80]
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	add	x29, sp, 80
	ldr	x1, [x1, #:got_lo12:__stack_chk_guard]
	ldr	x2, [x1]
	str	x2, [sp, 72]
	mov	x2, 0
	cmp	w0, 0
	ble	.L9
	mov	w1, 26215
	stp	x19, x20, [sp, 96]
	.cfi_offset 20, -8
	.cfi_offset 19, -16
	movk	w1, 0x6666, lsl 16
	smull	x1, w0, w1
	asr	x1, x1, 34
	sub	w1, w1, w0, asr 31
	add	w2, w1, w1, lsl 2
	sub	w2, w0, w2, lsl 1
	add	w2, w2, 48
	str	w2, [sp, 8]
	cmp	w0, 9
	ble	.L14
	mov	w2, 52429
	movk	w2, 0xcccc, lsl 16
	umull	x3, w1, w2
	lsr	x3, x3, 35
	add	w4, w3, w3, lsl 2
	sub	w1, w1, w4, lsl 1
	add	w1, w1, 48
	str	w1, [sp, 12]
	cmp	w0, 99
	ble	.L15
	umull	x1, w3, w2
	lsr	x1, x1, 35
	add	w4, w1, w1, lsl 2
	sub	w3, w3, w4, lsl 1
	add	w3, w3, 48
	str	w3, [sp, 16]
	cmp	w0, 999
	ble	.L16
	umull	x3, w1, w2
	mov	w5, 9999
	lsr	x3, x3, 35
	add	w4, w3, w3, lsl 2
	sub	w1, w1, w4, lsl 1
	add	w1, w1, 48
	str	w1, [sp, 20]
	cmp	w0, w5
	ble	.L17
	umull	x1, w3, w2
	mov	w5, 34463
	movk	w5, 0x1, lsl 16
	lsr	x1, x1, 35
	add	w4, w1, w1, lsl 2
	sub	w3, w3, w4, lsl 1
	add	w3, w3, 48
	str	w3, [sp, 24]
	cmp	w0, w5
	ble	.L18
	umull	x3, w1, w2
	mov	w5, 16959
	movk	w5, 0xf, lsl 16
	lsr	x3, x3, 35
	add	w4, w3, w3, lsl 2
	sub	w1, w1, w4, lsl 1
	add	w1, w1, 48
	str	w1, [sp, 28]
	cmp	w0, w5
	ble	.L19
	umull	x1, w3, w2
	mov	w5, 38527
	movk	w5, 0x98, lsl 16
	lsr	x1, x1, 35
	add	w4, w1, w1, lsl 2
	sub	w3, w3, w4, lsl 1
	add	w3, w3, 48
	str	w3, [sp, 32]
	cmp	w0, w5
	ble	.L20
	umull	x3, w1, w2
	mov	w5, 57599
	movk	w5, 0x5f5, lsl 16
	lsr	x3, x3, 35
	add	w4, w3, w3, lsl 2
	sub	w1, w1, w4, lsl 1
	add	w1, w1, 48
	str	w1, [sp, 36]
	cmp	w0, w5
	ble	.L21
	umull	x2, w3, w2
	mov	w4, 51711
	movk	w4, 0x3b9a, lsl 16
	lsr	x2, x2, 35
	add	w1, w2, w2, lsl 2
	sub	w1, w3, w1, lsl 1
	add	w1, w1, 48
	str	w1, [sp, 40]
	cmp	w0, w4
	ble	.L22
	add	w2, w2, 48
	mov	x19, 10
	str	w2, [sp, 44]
.L11:
	add	x20, sp, 8
	.p2align 3,,7
.L12:
	add	x0, x20, x19, lsl 2
	sub	x19, x19, #1
	ldr	w0, [x0, -4]
	bl	putch
	cbnz	w19, .L12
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
	bne	.L25
	ldp	x29, x30, [sp, 80]
	add	sp, sp, 112
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
.L18:
	.cfi_def_cfa_offset 112
	.cfi_offset 19, -16
	.cfi_offset 20, -8
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x19, 5
	b	.L11
	.p2align 2,,3
.L14:
	mov	x19, 1
	b	.L11
.L15:
	mov	x19, 2
	b	.L11
.L16:
	mov	x19, 3
	b	.L11
.L17:
	mov	x19, 4
	b	.L11
.L19:
	mov	x19, 6
	b	.L11
.L20:
	mov	x19, 7
	b	.L11
.L21:
	mov	x19, 8
	b	.L11
.L22:
	mov	x19, 9
	b	.L11
.L25:
	.cfi_restore 19
	.cfi_restore 20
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
	ldr	x1, [x0]
	str	x1, [sp, 72]
	mov	x1, 0
	bl	_Z9my_getintv
	cmp	w0, 0
	ble	.L27
	stp	x19, x20, [sp, 96]
	.cfi_offset 20, -24
	.cfi_offset 19, -32
	add	x20, sp, 8
	stp	x21, x22, [sp, 112]
	.cfi_offset 22, -8
	.cfi_offset 21, -16
	mov	w21, 52429
	mov	w22, w0
	movk	w21, 0xcccc, lsl 16
	.p2align 3,,7
.L28:
	bl	getch
	sub	w19, w0, #48
	cmp	w19, 9
	bls	.L32
	b	.L28
	.p2align 2,,3
.L29:
	add	w19, w19, w19, lsl 2
	add	w19, w0, w19, lsl 1
.L32:
	bl	getch
	sub	w0, w0, #48
	cmp	w0, 9
	bls	.L29
	cbz	w19, .L31
	umull	x0, w19, w21
	lsr	x0, x0, 35
	add	w1, w0, w0, lsl 2
	sub	w1, w19, w1, lsl 1
	add	w1, w1, 48
	str	w1, [sp, 8]
	cbz	w0, .L37
	umull	x1, w0, w21
	lsr	x1, x1, 35
	add	w2, w1, w1, lsl 2
	sub	w0, w0, w2, lsl 1
	add	w0, w0, 48
	str	w0, [sp, 12]
	cbz	w1, .L38
	umull	x0, w1, w21
	lsr	x0, x0, 35
	add	w2, w0, w0, lsl 2
	sub	w1, w1, w2, lsl 1
	add	w1, w1, 48
	str	w1, [sp, 16]
	cbz	w0, .L39
	umull	x1, w0, w21
	lsr	x1, x1, 35
	add	w2, w1, w1, lsl 2
	sub	w0, w0, w2, lsl 1
	add	w0, w0, 48
	str	w0, [sp, 20]
	cbz	w1, .L40
	umull	x0, w1, w21
	lsr	x0, x0, 35
	add	w2, w0, w0, lsl 2
	sub	w1, w1, w2, lsl 1
	add	w1, w1, 48
	str	w1, [sp, 24]
	cbz	w0, .L41
	umull	x1, w0, w21
	lsr	x1, x1, 35
	add	w2, w1, w1, lsl 2
	sub	w0, w0, w2, lsl 1
	add	w0, w0, 48
	str	w0, [sp, 28]
	cbz	w1, .L42
	umull	x0, w1, w21
	lsr	x0, x0, 35
	add	w2, w0, w0, lsl 2
	sub	w1, w1, w2, lsl 1
	add	w1, w1, 48
	str	w1, [sp, 32]
	cbz	w0, .L43
	umull	x1, w0, w21
	lsr	x1, x1, 35
	add	w2, w1, w1, lsl 2
	sub	w0, w0, w2, lsl 1
	add	w0, w0, 48
	str	w0, [sp, 36]
	cbz	w1, .L44
	umull	x0, w1, w21
	lsr	x0, x0, 35
	add	w2, w0, w0, lsl 2
	sub	w1, w1, w2, lsl 1
	add	w1, w1, 48
	str	w1, [sp, 40]
	cbz	w0, .L45
	add	w0, w0, 48
	mov	x19, 10
	str	w0, [sp, 44]
	.p2align 3,,7
.L35:
	add	x0, x20, x19, lsl 2
	sub	x19, x19, #1
	ldr	w0, [x0, -4]
	bl	putch
	cbnz	w19, .L35
.L31:
	mov	w0, 10
	bl	putch
	subs	w22, w22, #1
	bne	.L28
	ldp	x19, x20, [sp, 96]
	.cfi_restore 20
	.cfi_restore 19
	ldp	x21, x22, [sp, 112]
	.cfi_restore 22
	.cfi_restore 21
.L27:
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 72]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L50
	mov	w0, 0
	ldp	x29, x30, [sp, 80]
	add	sp, sp, 128
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L37:
	.cfi_def_cfa_offset 128
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	.cfi_offset 21, -16
	.cfi_offset 22, -8
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x19, 1
	b	.L35
.L38:
	mov	x19, 2
	b	.L35
.L39:
	mov	x19, 3
	b	.L35
.L40:
	mov	x19, 4
	b	.L35
.L41:
	mov	x19, 5
	b	.L35
.L42:
	mov	x19, 6
	b	.L35
.L43:
	mov	x19, 7
	b	.L35
.L44:
	mov	x19, 8
	b	.L35
.L45:
	mov	x19, 9
	b	.L35
.L50:
	.cfi_restore 19
	.cfi_restore 20
	.cfi_restore 21
	.cfi_restore 22
	stp	x19, x20, [sp, 96]
	.cfi_offset 20, -24
	.cfi_offset 19, -32
	stp	x21, x22, [sp, 112]
	.cfi_offset 22, -8
	.cfi_offset 21, -16
	bl	__stack_chk_fail
	.cfi_endproc
.LFE2:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
