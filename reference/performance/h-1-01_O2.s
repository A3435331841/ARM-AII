	.arch armv8-a
	.file	"h-1-01.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z3funii
	.type	_Z3funii, %function
_Z3funii:
.LFB0:
	.cfi_startproc
	mov	w2, w0
	cmp	w0, 1
	beq	.L7
	adrp	x0, .LANCHOR0
	add	w1, w1, 1
	ldr	w4, [x0, #:lo12:.LANCHOR0]
	b	.L3
	.p2align 2,,3
.L13:
	asr	w2, w3, 1
	mov	w0, w1
.L5:
	add	w1, w1, 1
	cmp	w2, 1
	beq	.L1
.L3:
	add	w3, w2, w2, lsr 31
	add	w0, w2, w2, lsl 1
	tbz	x2, 0, .L13
	lsl	w2, w2, 2
	cmp	w0, w4
	bge	.L6
	add	w2, w0, 1
	mov	w0, w1
	add	w1, w1, 1
	cmp	w2, 1
	bne	.L3
.L1:
	ret
	.p2align 2,,3
.L6:
	cmp	w4, w2
	ble	.L8
	mov	w0, w1
	add	w2, w2, 1
	b	.L5
	.p2align 2,,3
.L8:
	mov	w0, 7
	ret
.L7:
	mov	w0, w1
	ret
	.cfi_endproc
.LFE0:
	.size	_Z3funii, .-_Z3funii
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	x19, [sp, 16]
	.cfi_offset 19, -16
	adrp	x19, .LANCHOR0
	bl	getint
	str	w0, [x19, #:lo12:.LANCHOR0]
	bl	starttime
	ldr	w4, [x19, #:lo12:.LANCHOR0]
	cmp	w4, 0
	ble	.L23
	mov	w6, 12185
	mov	w5, 51719
	add	w7, w4, 1
	mov	w19, 0
	mov	w0, 1
	mov	w3, 0
	movk	w6, 0x44b8, lsl 16
	movk	w5, 0x3b9a, lsl 16
	.p2align 3,,7
.L16:
	add	w3, w19, w3
	add	w0, w0, 1
	smull	x19, w3, w6
	asr	x19, x19, 60
	sub	w19, w19, w3, asr 31
	msub	w19, w19, w5, w3
	cmp	w0, w7
	beq	.L15
.L25:
	mov	w1, w0
	mov	w2, 1
	add	w3, w1, w1, lsl 1
	tbnz	x1, 0, .L17
	.p2align 3,,7
.L30:
	asr	w1, w1, 1
	mov	w3, w2
	cmp	w1, 1
	beq	.L16
	add	w2, w2, 1
.L31:
	add	w3, w1, w1, lsl 1
	tbz	x1, 0, .L30
.L17:
	lsl	w1, w1, 2
	cmp	w3, w4
	bge	.L20
	add	w1, w3, 1
	add	w2, w2, 1
	b	.L31
	.p2align 2,,3
.L20:
	cmp	w1, w4
	bge	.L24
	add	w1, w1, 1
	add	w2, w2, 1
	b	.L31
	.p2align 2,,3
.L24:
	mov	w3, 7
	add	w3, w19, w3
	add	w0, w0, 1
	smull	x19, w3, w6
	asr	x19, x19, 60
	sub	w19, w19, w3, asr 31
	msub	w19, w19, w5, w3
	cmp	w0, w7
	bne	.L25
.L15:
	bl	stoptime
	mov	w0, w19
	bl	putint
	mov	w0, 0
	ldr	x19, [sp, 16]
	ldp	x29, x30, [sp], 32
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret
.L23:
	.cfi_restore_state
	mov	w19, 0
	b	.L15
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.global	lim
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	lim, %object
	.size	lim, 4
lim:
	.zero	4
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
