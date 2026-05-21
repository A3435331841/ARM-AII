	.arch armv8-a
	.file	"11_BST.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z6searchii
	.type	_Z6searchii, %function
_Z6searchii:
.LFB0:
	.cfi_startproc
	cmn	w0, #1
	beq	.L1
	adrp	x4, value
	adrp	x6, left_child
	adrp	x5, right_child
	add	x4, x4, :lo12:value
	add	x6, x6, :lo12:left_child
	add	x5, x5, :lo12:right_child
	b	.L3
	.p2align 2,,3
.L12:
	ldr	w0, [x5, x2, lsl 2]
	cmn	w0, #1
	beq	.L1
.L3:
	sxtw	x2, w0
	ldr	w3, [x4, x2, lsl 2]
	cmp	w3, w1
	beq	.L1
	blt	.L12
	ldr	w0, [x6, x2, lsl 2]
	cmn	w0, #1
	bne	.L3
.L1:
	ret
	.cfi_endproc
.LFE0:
	.size	_Z6searchii, .-_Z6searchii
	.align	2
	.p2align 4,,11
	.global	_Z12find_minimumi
	.type	_Z12find_minimumi, %function
_Z12find_minimumi:
.LFB1:
	.cfi_startproc
	adrp	x2, left_child
	add	x2, x2, :lo12:left_child
	b	.L15
	.p2align 2,,3
.L20:
	ldr	w1, [x2, w0, sxtw 2]
	cmn	w1, #1
	beq	.L13
	mov	w0, w1
.L15:
	cmn	w0, #1
	bne	.L20
.L13:
	ret
	.cfi_endproc
.LFE1:
	.size	_Z12find_minimumi, .-_Z12find_minimumi
	.align	2
	.p2align 4,,11
	.global	_Z8new_nodei
	.type	_Z8new_nodei, %function
_Z8new_nodei:
.LFB2:
	.cfi_startproc
	adrp	x7, .LANCHOR0
	adrp	x4, value
	adrp	x3, left_child
	add	x4, x4, :lo12:value
	ldr	w5, [x7, #:lo12:.LANCHOR0]
	add	x3, x3, :lo12:left_child
	adrp	x1, right_child
	add	x1, x1, :lo12:right_child
	mov	w8, w0
	mov	w6, -1
	sxtw	x2, w5
	add	w9, w5, 1
	mov	w0, w5
	str	w9, [x7, #:lo12:.LANCHOR0]
	str	w8, [x4, x2, lsl 2]
	str	w6, [x3, x2, lsl 2]
	str	w6, [x1, x2, lsl 2]
	ret
	.cfi_endproc
.LFE2:
	.size	_Z8new_nodei, .-_Z8new_nodei
	.align	2
	.p2align 4,,11
	.global	_Z6insertii
	.type	_Z6insertii, %function
_Z6insertii:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	w2, w1
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	mov	w19, w0
	cmn	w0, #1
	beq	.L28
	sxtw	x20, w19
	adrp	x0, value
	add	x0, x0, :lo12:value
	ldr	w0, [x0, x20, lsl 2]
	str	x21, [sp, 32]
	.cfi_offset 21, -16
	cmp	w0, w1
	blt	.L29
	adrp	x21, left_child
	add	x21, x21, :lo12:left_child
.L27:
	ldr	w0, [x21, x20, lsl 2]
	bl	_Z6insertii
	mov	w1, w0
	str	w1, [x21, x20, lsl 2]
	mov	w0, w19
	ldp	x19, x20, [sp, 16]
	ldr	x21, [sp, 32]
	.cfi_remember_state
	.cfi_restore 21
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L29:
	.cfi_restore_state
	adrp	x21, right_child
	add	x21, x21, :lo12:right_child
	b	.L27
	.p2align 2,,3
.L28:
	.cfi_restore 21
	adrp	x3, .LANCHOR0
	adrp	x5, value
	adrp	x4, left_child
	add	x5, x5, :lo12:value
	ldr	w0, [x3, #:lo12:.LANCHOR0]
	add	x4, x4, :lo12:left_child
	adrp	x1, right_child
	add	x1, x1, :lo12:right_child
	add	w6, w0, 1
	str	w6, [x3, #:lo12:.LANCHOR0]
	sxtw	x3, w0
	str	w19, [x4, x3, lsl 2]
	str	w19, [x1, x3, lsl 2]
	str	w2, [x5, x3, lsl 2]
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	_Z6insertii, .-_Z6insertii
	.align	2
	.p2align 4,,11
	.global	_Z7_deleteii
	.type	_Z7_deleteii, %function
_Z7_deleteii:
.LFB4:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	mov	w20, w0
	cmn	w0, #1
	beq	.L30
	adrp	x3, value
	add	x2, x3, :lo12:value
	stp	x21, x22, [sp, 32]
	.cfi_offset 22, -8
	.cfi_offset 21, -16
	sxtw	x21, w0
	ldr	w2, [x2, x21, lsl 2]
	cmp	w2, w1
	blt	.L44
	adrp	x19, left_child
	add	x19, x19, :lo12:left_child
	ldr	w2, [x19, x21, lsl 2]
	bgt	.L45
	adrp	x22, right_child
	add	x0, x22, :lo12:right_child
	ldr	w0, [x0, x21, lsl 2]
	cmn	w2, #1
	beq	.L42
	cmn	w0, #1
	beq	.L36
	mov	w1, w0
	.p2align 3,,7
.L34:
	mov	w2, w1
	ldr	w1, [x19, w1, sxtw 2]
	cmn	w1, #1
	bne	.L34
	add	x3, x3, :lo12:value
	add	x22, x22, :lo12:right_child
	ldr	w1, [x3, w2, sxtw 2]
	str	w1, [x3, x21, lsl 2]
	bl	_Z7_deleteii
	mov	w1, w0
	str	w1, [x22, x21, lsl 2]
	mov	w0, w20
	ldp	x21, x22, [sp, 32]
	.cfi_restore 22
	.cfi_restore 21
.L30:
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L45:
	.cfi_def_cfa_offset 48
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	.cfi_offset 21, -16
	.cfi_offset 22, -8
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	w0, w2
.L43:
	bl	_Z7_deleteii
	mov	w1, w0
	str	w1, [x19, x21, lsl 2]
	mov	w0, w20
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	.cfi_remember_state
	.cfi_restore 22
	.cfi_restore 21
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L44:
	.cfi_restore_state
	adrp	x19, right_child
	add	x19, x19, :lo12:right_child
	ldr	w0, [x19, x21, lsl 2]
	b	.L43
	.p2align 2,,3
.L36:
	mov	w0, w2
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	.cfi_remember_state
	.cfi_restore 22
	.cfi_restore 21
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L42:
	.cfi_restore_state
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	.cfi_restore 22
	.cfi_restore 21
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE4:
	.size	_Z7_deleteii, .-_Z7_deleteii
	.align	2
	.p2align 4,,11
	.global	_Z7inorderi
	.type	_Z7inorderi, %function
_Z7inorderi:
.LFB5:
	.cfi_startproc
	cmn	w0, #1
	beq	.L102
	stp	x29, x30, [sp, -128]!
	.cfi_def_cfa_offset 128
	.cfi_offset 29, -128
	.cfi_offset 30, -120
	mov	x29, sp
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -96
	.cfi_offset 22, -88
	adrp	x21, left_child
	add	x21, x21, :lo12:left_child
	adrp	x22, right_child
	stp	x19, x20, [sp, 16]
	stp	x27, x28, [sp, 80]
	.cfi_offset 19, -112
	.cfi_offset 20, -104
	.cfi_offset 27, -48
	.cfi_offset 28, -40
	adrp	x28, value
.L64:
	sxtw	x0, w0
	str	x0, [sp, 112]
	ldr	w0, [x21, x0, lsl 2]
	cmn	w0, #1
	beq	.L48
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -72
	.cfi_offset 23, -80
	stp	x25, x26, [sp, 64]
	.cfi_offset 26, -56
	.cfi_offset 25, -64
.L63:
	sxtw	x0, w0
	str	x0, [sp, 96]
	ldr	w25, [x21, x0, lsl 2]
	cmn	w25, #1
	beq	.L49
.L62:
	sxtw	x25, w25
	ldr	w26, [x21, x25, lsl 2]
	cmn	w26, #1
	beq	.L50
.L61:
	sxtw	x26, w26
	ldr	w19, [x21, x26, lsl 2]
	cmn	w19, #1
	beq	.L51
	add	x23, x28, :lo12:value
.L60:
	sxtw	x19, w19
	ldr	w20, [x21, x19, lsl 2]
	cmn	w20, #1
	beq	.L52
.L59:
	sxtw	x20, w20
	ldr	w24, [x21, x20, lsl 2]
	cmn	w24, #1
	beq	.L53
.L58:
	sxtw	x0, w24
	str	x0, [sp, 104]
	ldr	w1, [x21, x0, lsl 2]
	cmn	w1, #1
	beq	.L54
	add	x27, x22, :lo12:right_child
.L57:
	sxtw	x24, w1
	ldr	w0, [x21, x24, lsl 2]
	cmn	w0, #1
	beq	.L55
.L56:
	sxtw	x2, w0
	str	x2, [sp, 120]
	ldr	w0, [x21, x2, lsl 2]
	bl	_Z7inorderi
	ldr	x2, [sp, 120]
	ldr	w0, [x23, x2, lsl 2]
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	x2, [sp, 120]
	ldr	w0, [x27, x2, lsl 2]
	cmn	w0, #1
	bne	.L56
.L55:
	ldr	w0, [x23, x24, lsl 2]
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	w1, [x27, x24, lsl 2]
	cmn	w1, #1
	bne	.L57
.L54:
	ldr	x24, [sp, 104]
	ldr	w0, [x23, x24, lsl 2]
	bl	putint
	mov	w0, 32
	bl	putch
	add	x0, x22, :lo12:right_child
	ldr	w24, [x0, x24, lsl 2]
	cmn	w24, #1
	bne	.L58
.L53:
	ldr	w0, [x23, x20, lsl 2]
	bl	putint
	mov	w0, 32
	bl	putch
	add	x0, x22, :lo12:right_child
	ldr	w20, [x0, x20, lsl 2]
	cmn	w20, #1
	bne	.L59
.L52:
	ldr	w0, [x23, x19, lsl 2]
	bl	putint
	mov	w0, 32
	bl	putch
	add	x0, x22, :lo12:right_child
	ldr	w19, [x0, x19, lsl 2]
	cmn	w19, #1
	bne	.L60
.L51:
	add	x0, x28, :lo12:value
	ldr	w0, [x0, x26, lsl 2]
	bl	putint
	mov	w0, 32
	bl	putch
	add	x0, x22, :lo12:right_child
	ldr	w26, [x0, x26, lsl 2]
	cmn	w26, #1
	bne	.L61
.L50:
	add	x0, x28, :lo12:value
	ldr	w0, [x0, x25, lsl 2]
	bl	putint
	mov	w0, 32
	bl	putch
	add	x0, x22, :lo12:right_child
	ldr	w25, [x0, x25, lsl 2]
	cmn	w25, #1
	bne	.L62
.L49:
	ldr	x19, [sp, 96]
	add	x0, x28, :lo12:value
	ldr	w0, [x0, x19, lsl 2]
	bl	putint
	mov	w0, 32
	bl	putch
	add	x0, x22, :lo12:right_child
	ldr	w0, [x0, x19, lsl 2]
	cmn	w0, #1
	bne	.L63
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
	ldp	x25, x26, [sp, 64]
	.cfi_restore 26
	.cfi_restore 25
.L48:
	add	x0, x28, :lo12:value
	ldr	x19, [sp, 112]
	ldr	w0, [x0, x19, lsl 2]
	bl	putint
	mov	w0, 32
	bl	putch
	add	x0, x22, :lo12:right_child
	ldr	w0, [x0, x19, lsl 2]
	cmn	w0, #1
	bne	.L64
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x27, x28, [sp, 80]
	ldp	x29, x30, [sp], 128
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 27
	.cfi_restore 28
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L102:
	ret
	.cfi_endproc
.LFE5:
	.size	_Z7inorderi, .-_Z7inorderi
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB6:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	adrp	x20, .LANCHOR0
	str	wzr, [x20, #:lo12:.LANCHOR0]
	bl	getint
	cbnz	w0, .L117
.L106:
	mov	w0, 0
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 48
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L117:
	.cfi_restore_state
	str	x21, [sp, 32]
	.cfi_offset 21, -16
	mov	w21, w0
	bl	getint
	ldr	w19, [x20, #:lo12:.LANCHOR0]
	adrp	x4, value
	adrp	x3, left_child
	add	x4, x4, :lo12:value
	add	x3, x3, :lo12:left_child
	sxtw	x2, w19
	adrp	x1, right_child
	add	x1, x1, :lo12:right_child
	mov	w5, -1
	add	w6, w19, 1
	str	w6, [x20, #:lo12:.LANCHOR0]
	str	w0, [x4, x2, lsl 2]
	str	w5, [x3, x2, lsl 2]
	str	w5, [x1, x2, lsl 2]
	cmp	w21, 1
	ble	.L107
	mov	w20, 1
	.p2align 3,,7
.L108:
	bl	getint
	add	w20, w20, 1
	mov	w1, w0
	mov	w0, w19
	bl	_Z6insertii
	cmp	w21, w20
	bne	.L108
.L107:
	mov	w0, w19
	bl	_Z7inorderi
	mov	w0, 10
	bl	putch
	bl	getint
	mov	w21, w0
	cmp	w0, 0
	ble	.L109
	mov	w20, 0
	.p2align 3,,7
.L110:
	bl	getint
	add	w20, w20, 1
	mov	w1, w0
	mov	w0, w19
	bl	_Z7_deleteii
	mov	w19, w0
	cmp	w21, w20
	bne	.L110
.L109:
	mov	w0, w19
	bl	_Z7inorderi
	mov	w0, 10
	bl	putch
	ldr	x21, [sp, 32]
	.cfi_restore 21
	b	.L106
	.cfi_endproc
.LFE6:
	.size	main, .-main
	.global	now
	.global	right_child
	.global	left_child
	.global	value
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	now, %object
	.size	now, 4
now:
	.zero	4
	.zero	4
	.type	right_child, %object
	.size	right_child, 40000
right_child:
	.zero	40000
	.type	left_child, %object
	.size	left_child, 40000
left_child:
	.zero	40000
	.type	value, %object
	.size	value, 40000
value:
	.zero	40000
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
