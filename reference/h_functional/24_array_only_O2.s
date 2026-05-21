	.arch armv8-a
	.file	"24_array_only.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z8inc_implPii
	.type	_Z8inc_implPii, %function
_Z8inc_implPii:
.LFB0:
	.cfi_startproc
	ldr	w2, [x0]
	cbz	w1, .L3
	.p2align 3,,7
.L2:
	lsl	w2, w2, 1
	subs	w1, w1, #1
	bne	.L2
.L3:
	add	w2, w2, 1
	str	w2, [x0]
	ret
	.cfi_endproc
.LFE0:
	.size	_Z8inc_implPii, .-_Z8inc_implPii
	.align	2
	.p2align 4,,11
	.global	_Z3incPi
	.type	_Z3incPi, %function
_Z3incPi:
.LFB1:
	.cfi_startproc
	adrp	x1, .LANCHOR0
	ldr	w2, [x0]
	ldr	w1, [x1, #:lo12:.LANCHOR0]
	cbz	w1, .L12
	.p2align 3,,7
.L11:
	lsl	w2, w2, 1
	subs	w1, w1, #1
	bne	.L11
.L12:
	add	w2, w2, 1
	str	w2, [x0]
	ret
	.cfi_endproc
.LFE1:
	.size	_Z3incPi, .-_Z3incPi
	.align	2
	.p2align 4,,11
	.global	_Z8add_implPiS_i
	.type	_Z8add_implPiS_i, %function
_Z8add_implPiS_i:
.LFB2:
	.cfi_startproc
	ldr	w3, [x0]
	cbz	w2, .L20
	.p2align 3,,7
.L19:
	lsl	w3, w3, 1
	subs	w2, w2, #1
	bne	.L19
	str	w3, [x0]
.L20:
	ldr	w1, [x1]
	add	w1, w1, w3
	str	w1, [x0]
	ret
	.cfi_endproc
.LFE2:
	.size	_Z8add_implPiS_i, .-_Z8add_implPiS_i
	.align	2
	.p2align 4,,11
	.global	_Z3addPiS_
	.type	_Z3addPiS_, %function
_Z3addPiS_:
.LFB3:
	.cfi_startproc
	adrp	x2, .LANCHOR0
	ldr	w3, [x0]
	ldr	w2, [x2, #:lo12:.LANCHOR0]
	cbz	w2, .L26
	.p2align 3,,7
.L25:
	lsl	w3, w3, 1
	subs	w2, w2, #1
	bne	.L25
	str	w3, [x0]
.L26:
	ldr	w1, [x1]
	add	w1, w1, w3
	str	w1, [x0]
	ret
	.cfi_endproc
.LFE3:
	.size	_Z3addPiS_, .-_Z3addPiS_
	.align	2
	.p2align 4,,11
	.global	_Z8sub_implPiS_i
	.type	_Z8sub_implPiS_i, %function
_Z8sub_implPiS_i:
.LFB4:
	.cfi_startproc
	ldr	w3, [x0]
	cbz	w2, .L32
	.p2align 3,,7
.L31:
	lsl	w3, w3, 1
	subs	w2, w2, #1
	bne	.L31
	str	w3, [x0]
.L32:
	ldr	w1, [x1]
	sub	w3, w3, w1
	str	w3, [x0]
	ret
	.cfi_endproc
.LFE4:
	.size	_Z8sub_implPiS_i, .-_Z8sub_implPiS_i
	.align	2
	.p2align 4,,11
	.global	_Z3subPiS_
	.type	_Z3subPiS_, %function
_Z3subPiS_:
.LFB5:
	.cfi_startproc
	adrp	x2, .LANCHOR0
	ldr	w3, [x0]
	ldr	w2, [x2, #:lo12:.LANCHOR0]
	cbz	w2, .L38
	.p2align 3,,7
.L37:
	lsl	w3, w3, 1
	subs	w2, w2, #1
	bne	.L37
	str	w3, [x0]
.L38:
	ldr	w1, [x1]
	sub	w3, w3, w1
	str	w3, [x0]
	ret
	.cfi_endproc
.LFE5:
	.size	_Z3subPiS_, .-_Z3subPiS_
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB6:
	.cfi_startproc
	sub	sp, sp, #64
	.cfi_def_cfa_offset 64
	adrp	x0, :got:__stack_chk_guard
	mov	x1, 4294967295
	stp	x29, x30, [sp, 16]
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	add	x29, sp, 16
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	stp	x19, x20, [sp, 32]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	adrp	x19, .LANCHOR0
	str	x21, [sp, 48]
	.cfi_offset 21, -16
	add	x21, x19, :lo12:.LANCHOR0
	ldr	x2, [x0]
	str	x2, [sp, 8]
	mov	x2, 0
	str	x1, [sp]
	bl	getint
	str	w0, [x19, #:lo12:.LANCHOR0]
	bl	getint
	mov	w20, w0
	mov	x0, sp
	bl	getarray
	.p2align 3,,7
.L43:
	cbz	w20, .L60
	ldr	w19, [sp]
	cmp	w19, 4
	bgt	.L44
	.p2align 3,,7
.L50:
	ldr	w0, [x21, 8]
	bl	putint
	mov	w0, w19
	bl	putint
	mov	w0, w20
	bl	putint
	ldr	w0, [sp]
	bl	putint
	ldr	w2, [x21]
	cbz	w2, .L45
	ldr	w0, [sp]
	mov	w1, w2
	.p2align 3,,7
.L47:
	lsl	w0, w0, 1
	subs	w1, w1, #1
	bne	.L47
	add	w0, w20, w0
	mov	w1, w2
	.p2align 3,,7
.L49:
	lsl	w19, w19, 1
	subs	w1, w1, #1
	bne	.L49
	add	w19, w19, w20
	mov	w1, w2
	.p2align 3,,7
.L53:
	lsl	w0, w0, 1
	subs	w1, w1, #1
	bne	.L53
	sub	w0, w0, w20
.L61:
	str	w0, [sp]
	cmp	w19, 4
	ble	.L50
	ldr	w1, [x21, 8]
	cbz	w2, .L54
.L71:
	mov	w3, w2
	.p2align 3,,7
.L56:
	lsl	w1, w1, 1
	subs	w3, w3, #1
	bne	.L56
	add	w1, w1, 1
	.p2align 3,,7
.L58:
	lsl	w1, w1, 1
	subs	w2, w2, #1
	bne	.L58
	ldr	w2, [sp, 4]
	add	w0, w0, w1
	str	w0, [x21, 8]
	cmp	w2, w0
	bne	.L43
.L60:
	mov	w0, 10
	bl	putch
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 8]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L70
	mov	w0, 0
	ldp	x29, x30, [sp, 16]
	ldp	x19, x20, [sp, 32]
	ldr	x21, [sp, 48]
	add	sp, sp, 64
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
	.cfi_restore 21
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L45:
	.cfi_restore_state
	ldr	w0, [sp]
	add	w19, w19, w20
	b	.L61
.L44:
	ldr	w2, [x21]
	mov	w0, w19
	ldr	w1, [x21, 8]
	cbnz	w2, .L71
.L54:
	add	w1, w1, 1
	ldr	w2, [sp, 4]
	add	w0, w0, w1
	str	w0, [x21, 8]
	cmp	w2, w0
	bne	.L43
	b	.L60
.L70:
	bl	__stack_chk_fail
	.cfi_endproc
.LFE6:
	.size	main, .-main
	.global	k
	.global	i
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	k, %object
	.size	k, 4
k:
	.zero	4
	.zero	4
	.type	i, %object
	.size	i, 4
i:
	.zero	4
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
