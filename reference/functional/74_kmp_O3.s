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
	mov	w3, -1
	str	w3, [x1]
	mov	w2, w3
	mov	w5, 0
	ldr	w4, [x0]
	cbz	w4, .L1
	.p2align 3,,7
.L2:
	sxtw	x3, w2
	cmn	w2, #1
	beq	.L3
.L13:
	ldr	w6, [x0, x3, lsl 2]
	cmp	w6, w4
	beq	.L3
	ldr	w2, [x1, x3, lsl 2]
	sxtw	x3, w2
	cmn	w2, #1
	bne	.L13
.L3:
	add	w5, w5, 1
	add	w2, w2, 1
	sxtw	x3, w5
	str	w2, [x1, x3, lsl 2]
	ldr	w4, [x0, x3, lsl 2]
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
	adrp	x3, :got:__stack_chk_guard
	mov	x4, x0
	mov	w2, -1
	ldr	x0, [x3, #:got_lo12:__stack_chk_guard]
	add	x8, sp, 8
	ldr	w5, [x4]
	ldr	x3, [x0]
	str	x3, [sp, 16392]
	mov	x3, 0
	str	w2, [sp, 8]
	mov	w0, w5
	mov	w3, 0
	cbz	w5, .L21
	.p2align 3,,7
.L15:
	cmn	w2, #1
	beq	.L18
.L36:
	sxtw	x6, w2
	ldr	w7, [x4, x6, lsl 2]
	cmp	w7, w0
	beq	.L18
	ldr	w2, [x8, x6, lsl 2]
	cmn	w2, #1
	bne	.L36
.L18:
	add	w3, w3, 1
	add	w2, w2, 1
	sxtw	x6, w3
	ldr	w0, [x4, x6, lsl 2]
	str	w2, [x8, x6, lsl 2]
	cbnz	w0, .L15
.L21:
	ldr	w3, [x1]
	add	x6, sp, 8
	mov	w0, 0
	mov	w2, 0
	cbnz	w3, .L16
	b	.L27
	.p2align 2,,3
.L22:
	ldr	w2, [x6, w2, sxtw 2]
	cmn	w2, #1
	bne	.L23
	add	w0, w0, 1
	mov	w2, 0
.L23:
	ldr	w3, [x1, w0, sxtw 2]
	cbz	w3, .L27
	ldr	w5, [x4, w2, sxtw 2]
.L16:
	cmp	w3, w5
	bne	.L22
	add	w2, w2, 1
	add	w0, w0, 1
	ldr	w3, [x4, w2, sxtw 2]
	cbnz	w3, .L23
.L14:
	adrp	x1, :got:__stack_chk_guard
	ldr	x1, [x1, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 16392]
	ldr	x2, [x1]
	subs	x3, x3, x2
	mov	x2, 0
	bne	.L37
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
.L27:
	.cfi_restore_state
	mov	w0, -1
	b	.L14
.L37:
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
	b	.L40
	.p2align 2,,3
.L42:
	add	w20, w20, 1
.L40:
	bl	getch
	mov	x1, x19
	str	w0, [x19], 4
	cmp	w0, 10
	bne	.L42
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
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x13, 32784
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	stp	x21, x22, [sp, 32]
	sub	sp, sp, x13
	.cfi_def_cfa_offset 32832
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	.cfi_offset 21, -16
	.cfi_offset 22, -8
	str	xzr, [sp, 1024]
	adrp	x0, :got:__stack_chk_guard
	add	x21, sp, 8
	add	x1, sp, 32768
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	mov	x19, x21
	ldr	x2, [x0]
	str	x2, [x1, 8]
	mov	x2, 0
	.p2align 3,,7
.L44:
	bl	getch
	mov	x1, x19
	str	w0, [x19], 4
	cmp	w0, 10
	bne	.L44
	mov	x0, 16392
	add	x22, sp, x0
	mov	x20, x22
	str	wzr, [x1]
	.p2align 3,,7
.L45:
	bl	getch
	mov	w19, w0
	mov	x2, x20
	str	w0, [x20], 4
	cmp	w0, 10
	bne	.L45
	mov	x1, x22
	str	wzr, [x2]
	mov	x0, x21
	bl	_Z3KMPPiS_
	bl	putint
	mov	w0, w19
	bl	putch
	adrp	x0, :got:__stack_chk_guard
	add	x2, sp, 32768
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [x2, 8]
	ldr	x1, [x0]
	subs	x3, x3, x1
	mov	x1, 0
	bne	.L50
	mov	x13, 32784
	add	sp, sp, x13
	.cfi_remember_state
	.cfi_def_cfa_offset 48
	mov	w0, 0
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
.L50:
	.cfi_restore_state
	bl	__stack_chk_fail
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
