	.arch armv8-a
	.file	"17_maximal_clique.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z9is_cliquei
	.type	_Z9is_cliquei, %function
_Z9is_cliquei:
.LFB0:
	.cfi_startproc
	mov	w5, w0
	cmp	w0, 1
	ble	.L7
	adrp	x4, .LANCHOR0
	add	x4, x4, :lo12:.LANCHOR0
	add	x6, x4, 120
	mov	x7, 2
	cmp	w5, w7
	ble	.L7
.L16:
	add	x0, x4, x7, lsl 2
	mov	x1, x7
	ldrsw	x0, [x0, -4]
	lsl	x3, x0, 4
	sub	x3, x3, x0
	lsl	x3, x3, 1
	b	.L3
	.p2align 2,,3
.L15:
	cmp	w5, w1
	ble	.L14
.L3:
	ldrsw	x2, [x4, x1, lsl 2]
	add	x1, x1, 1
	add	x2, x3, x2
	ldr	w0, [x6, x2, lsl 2]
	cbnz	w0, .L15
	ret
	.p2align 2,,3
.L14:
	add	x7, x7, 1
	cmp	w5, w7
	bgt	.L16
.L7:
	mov	w0, 1
	ret
	.cfi_endproc
.LFE0:
	.size	_Z9is_cliquei, .-_Z9is_cliquei
	.align	2
	.p2align 4,,11
	.global	_Z10maxCliquesii
	.type	_Z10maxCliquesii, %function
_Z10maxCliquesii:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -80]!
	.cfi_def_cfa_offset 80
	.cfi_offset 29, -80
	.cfi_offset 30, -72
	mov	w0, 0
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -64
	.cfi_offset 20, -56
	adrp	x19, .LANCHOR0
	add	x19, x19, :lo12:.LANCHOR0
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -48
	.cfi_offset 22, -40
	mov	w22, w1
	ldr	w1, [x19, 3720]
	cmp	w1, 0
	ble	.L17
	add	x20, x19, 120
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -24
	.cfi_offset 23, -32
	sub	w24, w22, #1
	stp	x25, x26, [sp, 64]
	.cfi_offset 26, -8
	.cfi_offset 25, -16
	add	w26, w22, 1
	sxtw	x25, w22
	mov	w21, 1
.L23:
	str	w21, [x19, x25, lsl 2]
	cmp	w26, 1
	ble	.L19
	mov	x6, 1
	cmp	w22, w6
	ble	.L19
.L33:
	ldrsw	x7, [x19, x6, lsl 2]
	sub	w5, w24, w6
	add	x3, x6, 3
	add	x2, x6, 2
	add	x5, x5, x3
	lsl	x4, x7, 4
	sub	x4, x4, x7
	lsl	x4, x4, 1
	b	.L21
	.p2align 2,,3
.L32:
	cmp	x2, x5
	beq	.L31
.L21:
	add	x3, x19, x2, lsl 2
	add	x2, x2, 1
	ldrsw	x3, [x3, -4]
	add	x3, x4, x3
	ldr	w3, [x20, x3, lsl 2]
	cbnz	w3, .L32
	ldr	w2, [x19, 3720]
	add	w21, w21, 1
	cmp	w2, w21
	bge	.L23
.L34:
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
	ldp	x25, x26, [sp, 64]
	.cfi_restore 26
	.cfi_restore 25
.L17:
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 80
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L31:
	.cfi_def_cfa_offset 80
	.cfi_offset 19, -64
	.cfi_offset 20, -56
	.cfi_offset 21, -48
	.cfi_offset 22, -40
	.cfi_offset 23, -32
	.cfi_offset 24, -24
	.cfi_offset 25, -16
	.cfi_offset 26, -8
	.cfi_offset 29, -80
	.cfi_offset 30, -72
	add	x6, x6, 1
	cmp	w22, w6
	bgt	.L33
.L19:
	cmp	w0, w22
	mov	w1, w26
	csel	w23, w0, w22, ge
	mov	w0, w21
	add	w21, w21, 1
	bl	_Z10maxCliquesii
	cmp	w23, w0
	ldr	w2, [x19, 3720]
	csel	w0, w23, w0, ge
	cmp	w2, w21
	bge	.L23
	b	.L34
	.cfi_endproc
.LFE1:
	.size	_Z10maxCliquesii, .-_Z10maxCliquesii
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x13, 4816
	mov	x29, sp
	stp	x21, x22, [sp, 32]
	str	x23, [sp, 48]
	sub	sp, sp, x13
	.cfi_def_cfa_offset 4880
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	.cfi_offset 23, -16
	str	xzr, [sp, 1024]
	adrp	x0, :got:__stack_chk_guard
	adrp	x22, .LANCHOR0
	add	x23, x22, :lo12:.LANCHOR0
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 4808]
	mov	x1, 0
	bl	getint
	str	w0, [x23, 3720]
	bl	getint
	str	w0, [x23, 3724]
	cmp	w0, 0
	ble	.L36
	str	x20, [sp, 4840]
	.cfi_offset 20, -40
	add	x20, sp, 8
	str	x19, [sp, 4832]
	.cfi_offset 19, -48
	mov	x19, x20
	mov	w21, 0
	.p2align 3,,7
.L37:
	bl	getint
	str	w0, [x19]
	add	w21, w21, 1
	add	x19, x19, 8
	bl	getint
	str	w0, [x19, -4]
	ldr	w1, [x23, 3724]
	cmp	w1, w21
	bgt	.L37
	cmp	w1, 0
	ble	.L44
	sub	w1, w1, #1
	add	x6, x22, :lo12:.LANCHOR0
	add	x4, x20, 8
	add	x6, x6, 120
	add	x5, x4, w1, uxtw 3
	mov	w7, 1
	b	.L38
	.p2align 2,,3
.L45:
	add	x4, x4, 8
.L38:
	ldpsw	x2, x3, [x20]
	mov	x20, x4
	lsl	x1, x2, 4
	lsl	x0, x3, 4
	sub	x1, x1, x2
	sub	x0, x0, x3
	add	x1, x3, x1, lsl 1
	add	x0, x2, x0, lsl 1
	str	w7, [x6, x1, lsl 2]
	str	w7, [x6, x0, lsl 2]
	cmp	x4, x5
	bne	.L45
.L44:
	ldr	x19, [sp, 4832]
	.cfi_restore 19
	ldr	x20, [sp, 4840]
	.cfi_restore 20
.L36:
	mov	w1, 1
	mov	w0, 0
	bl	_Z10maxCliquesii
	bl	putint
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 4808]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L46
	mov	x13, 4816
	add	sp, sp, x13
	.cfi_remember_state
	.cfi_def_cfa_offset 64
	mov	w0, 0
	ldp	x21, x22, [sp, 32]
	ldr	x23, [sp, 48]
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 23
	.cfi_restore 21
	.cfi_restore 22
	.cfi_def_cfa_offset 0
	ret
.L46:
	.cfi_restore_state
	str	x19, [sp, 4832]
	.cfi_offset 19, -48
	str	x20, [sp, 4840]
	.cfi_offset 20, -40
	bl	__stack_chk_fail
	.cfi_endproc
.LFE2:
	.size	main, .-main
	.global	graph
	.global	m
	.global	n
	.global	store
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	store, %object
	.size	store, 120
store:
	.zero	120
	.type	graph, %object
	.size	graph, 3600
graph:
	.zero	3600
	.type	n, %object
	.size	n, 4
n:
	.zero	4
	.type	m, %object
	.size	m, 4
m:
	.zero	4
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
