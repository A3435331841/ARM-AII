	.arch armv8-a
	.file	"24_array_only.cpp"
	.text
	.global	i
	.bss
	.align	3
	.type	i, %object
	.size	i, 4
i:
	.zero	4
	.global	k
	.align	3
	.type	k, %object
	.size	k, 4
k:
	.zero	4
	.text
	.align	2
	.global	_Z8inc_implPii
	.type	_Z8inc_implPii, %function
_Z8inc_implPii:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	x0, [sp, 24]
	str	w1, [sp, 20]
	ldr	w0, [sp, 20]
	cmp	w0, 0
	bne	.L2
	ldr	x0, [sp, 24]
	ldr	w0, [x0]
	add	w1, w0, 1
	ldr	x0, [sp, 24]
	str	w1, [x0]
	b	.L4
.L2:
	ldr	x0, [sp, 24]
	ldr	w0, [x0]
	lsl	w1, w0, 1
	ldr	x0, [sp, 24]
	str	w1, [x0]
	ldr	w0, [sp, 20]
	sub	w0, w0, #1
	mov	w1, w0
	ldr	x0, [sp, 24]
	bl	_Z8inc_implPii
.L4:
	nop
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z8inc_implPii, .-_Z8inc_implPii
	.align	2
	.global	_Z3incPi
	.type	_Z3incPi, %function
_Z3incPi:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	x0, [sp, 24]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	mov	w1, w0
	ldr	x0, [sp, 24]
	bl	_Z8inc_implPii
	nop
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z3incPi, .-_Z3incPi
	.align	2
	.global	_Z8add_implPiS_i
	.type	_Z8add_implPiS_i, %function
_Z8add_implPiS_i:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	x0, [sp, 40]
	str	x1, [sp, 32]
	str	w2, [sp, 28]
	ldr	w0, [sp, 28]
	cmp	w0, 0
	bne	.L7
	ldr	x0, [sp, 40]
	ldr	w1, [x0]
	ldr	x0, [sp, 32]
	ldr	w0, [x0]
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	str	w1, [x0]
	b	.L9
.L7:
	ldr	x0, [sp, 40]
	ldr	w0, [x0]
	lsl	w1, w0, 1
	ldr	x0, [sp, 40]
	str	w1, [x0]
	ldr	w0, [sp, 28]
	sub	w0, w0, #1
	mov	w2, w0
	ldr	x1, [sp, 32]
	ldr	x0, [sp, 40]
	bl	_Z8add_implPiS_i
.L9:
	nop
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z8add_implPiS_i, .-_Z8add_implPiS_i
	.align	2
	.global	_Z3addPiS_
	.type	_Z3addPiS_, %function
_Z3addPiS_:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	x0, [sp, 24]
	str	x1, [sp, 16]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	mov	w2, w0
	ldr	x1, [sp, 16]
	ldr	x0, [sp, 24]
	bl	_Z8add_implPiS_i
	nop
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	_Z3addPiS_, .-_Z3addPiS_
	.align	2
	.global	_Z8sub_implPiS_i
	.type	_Z8sub_implPiS_i, %function
_Z8sub_implPiS_i:
.LFB4:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	x0, [sp, 40]
	str	x1, [sp, 32]
	str	w2, [sp, 28]
	ldr	w0, [sp, 28]
	cmp	w0, 0
	bne	.L12
	ldr	x0, [sp, 40]
	ldr	w1, [x0]
	ldr	x0, [sp, 32]
	ldr	w0, [x0]
	sub	w1, w1, w0
	ldr	x0, [sp, 40]
	str	w1, [x0]
	b	.L14
.L12:
	ldr	x0, [sp, 40]
	ldr	w0, [x0]
	lsl	w1, w0, 1
	ldr	x0, [sp, 40]
	str	w1, [x0]
	ldr	w0, [sp, 28]
	sub	w0, w0, #1
	mov	w2, w0
	ldr	x1, [sp, 32]
	ldr	x0, [sp, 40]
	bl	_Z8sub_implPiS_i
.L14:
	nop
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE4:
	.size	_Z8sub_implPiS_i, .-_Z8sub_implPiS_i
	.align	2
	.global	_Z3subPiS_
	.type	_Z3subPiS_, %function
_Z3subPiS_:
.LFB5:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	x0, [sp, 24]
	str	x1, [sp, 16]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	mov	w2, w0
	ldr	x1, [sp, 16]
	ldr	x0, [sp, 24]
	bl	_Z8sub_implPiS_i
	nop
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE5:
	.size	_Z3subPiS_, .-_Z3subPiS_
	.align	2
	.global	main
	.type	main, %function
main:
.LFB6:
	.cfi_startproc
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, 32]
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	add	x29, sp, 32
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 24]
	mov	x1, 0
	str	xzr, [sp, 16]
	mov	w0, -1
	str	w0, [sp, 16]
	bl	getint
	mov	w1, w0
	adrp	x0, k
	add	x0, x0, :lo12:k
	str	w1, [x0]
	bl	getint
	str	w0, [sp, 8]
	add	x0, sp, 16
	bl	getarray
	b	.L17
.L21:
	ldr	w0, [sp, 16]
	str	w0, [sp]
	b	.L18
.L19:
	adrp	x0, i
	add	x0, x0, :lo12:i
	ldr	w0, [x0]
	bl	putint
	ldr	w0, [sp]
	bl	putint
	ldr	w0, [sp, 8]
	bl	putint
	ldr	w0, [sp, 16]
	bl	putint
	add	x1, sp, 8
	add	x0, sp, 16
	bl	_Z3addPiS_
	add	x1, sp, 8
	mov	x0, sp
	bl	_Z3addPiS_
	add	x1, sp, 8
	add	x0, sp, 16
	bl	_Z3subPiS_
.L18:
	ldr	w0, [sp]
	cmp	w0, 4
	ble	.L19
	adrp	x0, i
	add	x0, x0, :lo12:i
	bl	_Z3incPi
	add	x0, sp, 16
	mov	x1, x0
	adrp	x0, i
	add	x0, x0, :lo12:i
	bl	_Z3addPiS_
	adrp	x0, i
	add	x0, x0, :lo12:i
	ldr	w1, [x0]
	ldr	w0, [sp, 20]
	cmp	w1, w0
	beq	.L24
.L17:
	ldr	w0, [sp, 8]
	cmp	w0, 0
	bne	.L21
	b	.L20
.L24:
	nop
.L20:
	mov	w0, 10
	bl	putch
	mov	w0, 0
	mov	w1, w0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 24]
	ldr	x2, [x0]
	subs	x3, x3, x2
	mov	x2, 0
	beq	.L23
	bl	__stack_chk_fail
.L23:
	mov	w0, w1
	ldp	x29, x30, [sp, 32]
	add	sp, sp, 48
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE6:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
