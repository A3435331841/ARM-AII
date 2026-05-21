	.arch armv8-a
	.file	"74_kmp.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z8get_nextPiS_
	.type	_Z8get_nextPiS_, %function
_Z8get_nextPiS_:
.LFB0:
	.cfi_startproc
	mov	w4, -1
	str	w4, [x1]
	mov	w2, w4
	mov	w3, 0
	ldr	w4, [x0]
	cbnz	w4, .L2
	b	.L1
	.p2align 2,,3
.L14:
	ldr	w7, [x0, x6, lsl 2]
	cmp	w7, w4
	beq	.L3
	ldr	w4, [x0, x5]
	ldr	w2, [x1, x6, lsl 2]
	cbz	w4, .L1
.L2:
	sxtw	x6, w2
	sbfiz	x5, x3, 2, 32
	cmn	w2, #1
	bne	.L14
.L3:
	add	w3, w3, 1
	add	w2, w2, 1
	sbfiz	x5, x3, 2, 32
	str	w2, [x1, w3, sxtw 2]
	ldr	w4, [x0, x5]
	cbnz	w4, .L2
.L1:
	ret
	.cfi_endproc
.LFE0:
	.size	_Z8get_nextPiS_, .-_Z8get_nextPiS_
	.align	2
	.p2align 4,,11
	.global	_Z3KMPPiS_
	.type	_Z3KMPPiS_, %function
_Z3KMPPiS_:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x13, 16400
	mov	x29, sp
	sub	sp, sp, x13
	.cfi_def_cfa_offset 16416
	str	xzr, [sp, 1024]
	adrp	x2, :got:__stack_chk_guard
	mov	x9, x1
	add	x1, sp, 8
	ldr	x2, [x2, #:got_lo12:__stack_chk_guard]
	ldr	x3, [x2]
	str	x3, [sp, 16392]
	mov	x3, 0
	bl	_Z8get_nextPiS_
	ldr	w3, [x9]
	cbz	w3, .L21
	mov	x8, x0
	mov	w2, 0
	mov	w0, 0
	b	.L19
	.p2align 2,,3
.L17:
	ldr	w2, [x1, x4, lsl 2]
	cmn	w2, #1
	bne	.L18
	add	w0, w0, 1
	mov	w2, 0
.L18:
	ldr	w3, [x9, w0, sxtw 2]
	cbz	w3, .L21
.L19:
	sxtw	x4, w2
	sbfiz	x5, x2, 2, 32
	ldr	w6, [x8, x4, lsl 2]
	cmp	w6, w3
	bne	.L17
	add	x5, x8, x5
	add	w2, w2, 1
	add	w0, w0, 1
	ldr	w3, [x5, 4]
	cbnz	w3, .L18
.L15:
	adrp	x1, :got:__stack_chk_guard
	ldr	x1, [x1, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 16392]
	ldr	x2, [x1]
	subs	x3, x3, x2
	mov	x2, 0
	bne	.L27
	mov	x13, 16400
	add	sp, sp, x13
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L21:
	.cfi_restore_state
	mov	w0, -1
	b	.L15
.L27:
	bl	__stack_chk_fail
	.cfi_endproc
.LFE1:
	.size	_Z3KMPPiS_, .-_Z3KMPPiS_
	.align	2
	.p2align 4,,11
	.global	_Z8read_strPi
	.type	_Z8read_strPi, %function
_Z8read_strPi:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -16
	.cfi_offset 20, -8
	mov	x19, x0
	mov	w20, 0
	b	.L30
	.p2align 2,,3
.L32:
	add	w20, w20, 1
.L30:
	bl	getch
	mov	x1, x19
	str	w0, [x19], 4
	cmp	w0, 10
	bne	.L32
	mov	w0, w20
	ldp	x19, x20, [sp, 16]
	str	wzr, [x1]
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z8read_strPi, .-_Z8read_strPi
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x13, 32784
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	sub	sp, sp, x13
	.cfi_def_cfa_offset 32816
	.cfi_offset 19, -16
	.cfi_offset 20, -8
	str	xzr, [sp, 1024]
	adrp	x1, :got:__stack_chk_guard
	mov	x2, 16392
	add	x19, sp, x2
	ldr	x1, [x1, #:got_lo12:__stack_chk_guard]
	add	x2, sp, 32768
	add	x20, sp, 8
	ldr	x3, [x1]
	str	x3, [x2, 8]
	mov	x3, 0
	mov	x0, x20
	bl	_Z8read_strPi
	mov	x0, x19
	bl	_Z8read_strPi
	mov	x1, x19
	mov	x0, x20
	bl	_Z3KMPPiS_
	bl	putint
	mov	w0, 10
	bl	putch
	adrp	x0, :got:__stack_chk_guard
	add	x2, sp, 32768
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [x2, 8]
	ldr	x1, [x0]
	subs	x3, x3, x1
	mov	x1, 0
	bne	.L36
	mov	x13, 32784
	add	sp, sp, x13
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	mov	w0, 0
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L36:
	.cfi_restore_state
	bl	__stack_chk_fail
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
