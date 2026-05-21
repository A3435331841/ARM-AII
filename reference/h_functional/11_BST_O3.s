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
	stp	x29, x30, [sp, -96]!
	.cfi_def_cfa_offset 96
	.cfi_offset 29, -96
	.cfi_offset 30, -88
	mov	w2, w1
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -80
	.cfi_offset 20, -72
	mov	w19, w0
	cmn	w0, #1
	beq	.L46
	adrp	x0, value
	add	x0, x0, :lo12:value
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -40
	.cfi_offset 23, -48
	sxtw	x23, w19
	stp	x21, x22, [sp, 32]
	.cfi_offset 22, -56
	.cfi_offset 21, -64
	ldr	w3, [x0, x23, lsl 2]
	cmp	w3, w1
	bge	.L25
	adrp	x21, right_child
	add	x24, x21, :lo12:right_child
	ldr	w22, [x24, x23, lsl 2]
	cmn	w22, #1
	beq	.L47
	stp	x25, x26, [sp, 64]
	.cfi_offset 26, -24
	.cfi_offset 25, -32
	sxtw	x25, w22
	ldr	w3, [x0, x25, lsl 2]
	cmp	w1, w3
	ble	.L28
	ldr	w20, [x24, x25, lsl 2]
	cmn	w20, #1
	beq	.L48
	sxtw	x26, w20
	ldr	w0, [x0, x26, lsl 2]
	cmp	w1, w0
	ble	.L31
.L45:
	ldr	w0, [x24, x26, lsl 2]
	bl	_Z6insertii
	str	w0, [x24, x26, lsl 2]
.L30:
	add	x0, x21, :lo12:right_child
	str	w20, [x0, x25, lsl 2]
	ldp	x25, x26, [sp, 64]
	.cfi_restore 26
	.cfi_restore 25
.L27:
	add	x21, x21, :lo12:right_child
	mov	w0, w19
	ldp	x19, x20, [sp, 16]
	str	w22, [x21, x23, lsl 2]
	ldp	x21, x22, [sp, 32]
	.cfi_remember_state
	.cfi_restore 22
	.cfi_restore 21
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
	ldp	x29, x30, [sp], 96
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L25:
	.cfi_restore_state
	adrp	x20, left_child
	add	x24, x20, :lo12:left_child
	ldr	w22, [x24, x23, lsl 2]
	cmn	w22, #1
	beq	.L49
	stp	x25, x26, [sp, 64]
	.cfi_offset 26, -24
	.cfi_offset 25, -32
	sxtw	x25, w22
	ldr	w3, [x0, x25, lsl 2]
	cmp	w1, w3
	ble	.L37
	adrp	x21, right_child
	stp	x27, x28, [sp, 80]
	.cfi_offset 28, -8
	.cfi_offset 27, -16
	add	x27, x21, :lo12:right_child
	ldr	w26, [x27, x25, lsl 2]
	cmn	w26, #1
	beq	.L50
	sxtw	x28, w26
	ldr	w0, [x0, x28, lsl 2]
	cmp	w1, w0
	bgt	.L51
	ldr	w0, [x24, x28, lsl 2]
	bl	_Z6insertii
	str	w0, [x24, x28, lsl 2]
.L39:
	add	x21, x21, :lo12:right_child
	ldp	x27, x28, [sp, 80]
	.cfi_restore 28
	.cfi_restore 27
	str	w26, [x21, x25, lsl 2]
	ldp	x25, x26, [sp, 64]
	.cfi_restore 26
	.cfi_restore 25
	b	.L36
	.p2align 2,,3
.L46:
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 23
	.cfi_restore 24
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
	ldp	x29, x30, [sp], 96
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L28:
	.cfi_def_cfa_offset 96
	.cfi_offset 19, -80
	.cfi_offset 20, -72
	.cfi_offset 21, -64
	.cfi_offset 22, -56
	.cfi_offset 23, -48
	.cfi_offset 24, -40
	.cfi_offset 25, -32
	.cfi_offset 26, -24
	.cfi_offset 29, -96
	.cfi_offset 30, -88
	adrp	x20, left_child
	stp	x27, x28, [sp, 80]
	.cfi_offset 28, -8
	.cfi_offset 27, -16
	add	x27, x20, :lo12:left_child
	ldr	w26, [x27, x25, lsl 2]
	cmn	w26, #1
	beq	.L52
	sxtw	x28, w26
	ldr	w0, [x0, x28, lsl 2]
	cmp	w1, w0
	bgt	.L53
	ldr	w0, [x27, x28, lsl 2]
	bl	_Z6insertii
	str	w0, [x27, x28, lsl 2]
.L33:
	add	x20, x20, :lo12:left_child
	ldp	x27, x28, [sp, 80]
	.cfi_restore 28
	.cfi_restore 27
	str	w26, [x20, x25, lsl 2]
	ldp	x25, x26, [sp, 64]
	.cfi_restore 26
	.cfi_restore 25
	b	.L27
	.p2align 2,,3
.L37:
	.cfi_offset 25, -32
	.cfi_offset 26, -24
	ldr	w21, [x24, x25, lsl 2]
	cmn	w21, #1
	beq	.L54
	sxtw	x26, w21
	ldr	w0, [x0, x26, lsl 2]
	cmp	w1, w0
	bgt	.L55
	ldr	w0, [x24, x26, lsl 2]
	bl	_Z6insertii
	str	w0, [x24, x26, lsl 2]
.L42:
	add	x0, x20, :lo12:left_child
	str	w21, [x0, x25, lsl 2]
	ldp	x25, x26, [sp, 64]
	.cfi_restore 26
	.cfi_restore 25
	b	.L36
	.p2align 2,,3
.L49:
	adrp	x3, .LANCHOR0
	adrp	x1, right_child
	add	x1, x1, :lo12:right_child
	mov	w4, -1
	ldr	w22, [x3, #:lo12:.LANCHOR0]
	add	w5, w22, 1
	str	w5, [x3, #:lo12:.LANCHOR0]
	sxtw	x3, w22
	str	w2, [x0, x3, lsl 2]
	str	w4, [x24, x3, lsl 2]
	str	w4, [x1, x3, lsl 2]
.L36:
	add	x20, x20, :lo12:left_child
	mov	w0, w19
	str	w22, [x20, x23, lsl 2]
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	.cfi_remember_state
	.cfi_restore 22
	.cfi_restore 21
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
	ldp	x29, x30, [sp], 96
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L47:
	.cfi_restore_state
	adrp	x1, .LANCHOR0
	adrp	x3, left_child
	add	x3, x3, :lo12:left_child
	mov	w4, -1
	ldr	w22, [x1, #:lo12:.LANCHOR0]
	add	w5, w22, 1
	str	w5, [x1, #:lo12:.LANCHOR0]
	sxtw	x1, w22
	str	w2, [x0, x1, lsl 2]
	str	w4, [x3, x1, lsl 2]
	str	w4, [x24, x1, lsl 2]
	b	.L27
	.p2align 2,,3
.L51:
	.cfi_offset 25, -32
	.cfi_offset 26, -24
	.cfi_offset 27, -16
	.cfi_offset 28, -8
	ldr	w0, [x27, x28, lsl 2]
	bl	_Z6insertii
	str	w0, [x27, x28, lsl 2]
	b	.L39
	.p2align 2,,3
.L55:
	.cfi_restore 27
	.cfi_restore 28
	adrp	x24, right_child
	add	x24, x24, :lo12:right_child
	ldr	w0, [x24, x26, lsl 2]
	bl	_Z6insertii
	str	w0, [x24, x26, lsl 2]
	b	.L42
	.p2align 2,,3
.L31:
	adrp	x24, left_child
	add	x24, x24, :lo12:left_child
	b	.L45
	.p2align 2,,3
.L53:
	.cfi_offset 27, -16
	.cfi_offset 28, -8
	ldr	w0, [x24, x28, lsl 2]
	bl	_Z6insertii
	str	w0, [x24, x28, lsl 2]
	b	.L33
	.p2align 2,,3
.L48:
	.cfi_restore 27
	.cfi_restore 28
	adrp	x1, .LANCHOR0
	adrp	x3, left_child
	add	x3, x3, :lo12:left_child
	mov	w4, -1
	ldr	w20, [x1, #:lo12:.LANCHOR0]
	add	w5, w20, 1
	str	w5, [x1, #:lo12:.LANCHOR0]
	sxtw	x1, w20
	str	w2, [x0, x1, lsl 2]
	str	w4, [x3, x1, lsl 2]
	str	w4, [x24, x1, lsl 2]
	b	.L30
	.p2align 2,,3
.L52:
	.cfi_offset 27, -16
	.cfi_offset 28, -8
	adrp	x1, .LANCHOR0
	mov	w3, -1
	ldr	w26, [x1, #:lo12:.LANCHOR0]
	add	w4, w26, 1
	str	w4, [x1, #:lo12:.LANCHOR0]
	sxtw	x1, w26
	str	w2, [x0, x1, lsl 2]
	str	w3, [x27, x1, lsl 2]
	str	w3, [x24, x1, lsl 2]
	b	.L33
	.p2align 2,,3
.L50:
	adrp	x1, .LANCHOR0
	mov	w3, -1
	ldr	w26, [x1, #:lo12:.LANCHOR0]
	add	w4, w26, 1
	str	w4, [x1, #:lo12:.LANCHOR0]
	sxtw	x1, w26
	str	w2, [x0, x1, lsl 2]
	str	w3, [x24, x1, lsl 2]
	str	w3, [x27, x1, lsl 2]
	b	.L39
	.p2align 2,,3
.L54:
	.cfi_restore 27
	.cfi_restore 28
	adrp	x3, .LANCHOR0
	adrp	x1, right_child
	add	x1, x1, :lo12:right_child
	mov	w4, -1
	ldr	w21, [x3, #:lo12:.LANCHOR0]
	add	w5, w21, 1
	str	w5, [x3, #:lo12:.LANCHOR0]
	sxtw	x3, w21
	str	w2, [x0, x3, lsl 2]
	str	w4, [x24, x3, lsl 2]
	str	w4, [x1, x3, lsl 2]
	b	.L42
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
	beq	.L56
	adrp	x3, value
	add	x2, x3, :lo12:value
	stp	x21, x22, [sp, 32]
	.cfi_offset 22, -8
	.cfi_offset 21, -16
	sxtw	x21, w0
	ldr	w2, [x2, x21, lsl 2]
	cmp	w2, w1
	blt	.L70
	adrp	x19, left_child
	add	x19, x19, :lo12:left_child
	ldr	w2, [x19, x21, lsl 2]
	bgt	.L71
	adrp	x22, right_child
	add	x0, x22, :lo12:right_child
	ldr	w0, [x0, x21, lsl 2]
	cmn	w2, #1
	beq	.L68
	cmn	w0, #1
	beq	.L62
	mov	w1, w0
	.p2align 3,,7
.L60:
	mov	w2, w1
	ldr	w1, [x19, w1, sxtw 2]
	cmn	w1, #1
	bne	.L60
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
.L56:
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L71:
	.cfi_def_cfa_offset 48
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	.cfi_offset 21, -16
	.cfi_offset 22, -8
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	w0, w2
.L69:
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
.L70:
	.cfi_restore_state
	adrp	x19, right_child
	add	x19, x19, :lo12:right_child
	ldr	w0, [x19, x21, lsl 2]
	b	.L69
	.p2align 2,,3
.L62:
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
.L68:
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
	beq	.L128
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
.L90:
	sxtw	x0, w0
	str	x0, [sp, 112]
	ldr	w0, [x21, x0, lsl 2]
	cmn	w0, #1
	beq	.L74
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -72
	.cfi_offset 23, -80
	stp	x25, x26, [sp, 64]
	.cfi_offset 26, -56
	.cfi_offset 25, -64
.L89:
	sxtw	x0, w0
	str	x0, [sp, 96]
	ldr	w25, [x21, x0, lsl 2]
	cmn	w25, #1
	beq	.L75
.L88:
	sxtw	x25, w25
	ldr	w26, [x21, x25, lsl 2]
	cmn	w26, #1
	beq	.L76
.L87:
	sxtw	x26, w26
	ldr	w19, [x21, x26, lsl 2]
	cmn	w19, #1
	beq	.L77
	add	x23, x28, :lo12:value
.L86:
	sxtw	x19, w19
	ldr	w20, [x21, x19, lsl 2]
	cmn	w20, #1
	beq	.L78
.L85:
	sxtw	x20, w20
	ldr	w24, [x21, x20, lsl 2]
	cmn	w24, #1
	beq	.L79
.L84:
	sxtw	x0, w24
	str	x0, [sp, 104]
	ldr	w1, [x21, x0, lsl 2]
	cmn	w1, #1
	beq	.L80
	add	x27, x22, :lo12:right_child
.L83:
	sxtw	x24, w1
	ldr	w0, [x21, x24, lsl 2]
	cmn	w0, #1
	beq	.L81
.L82:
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
	bne	.L82
.L81:
	ldr	w0, [x23, x24, lsl 2]
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	w1, [x27, x24, lsl 2]
	cmn	w1, #1
	bne	.L83
.L80:
	ldr	x24, [sp, 104]
	ldr	w0, [x23, x24, lsl 2]
	bl	putint
	mov	w0, 32
	bl	putch
	add	x0, x22, :lo12:right_child
	ldr	w24, [x0, x24, lsl 2]
	cmn	w24, #1
	bne	.L84
.L79:
	ldr	w0, [x23, x20, lsl 2]
	bl	putint
	mov	w0, 32
	bl	putch
	add	x0, x22, :lo12:right_child
	ldr	w20, [x0, x20, lsl 2]
	cmn	w20, #1
	bne	.L85
.L78:
	ldr	w0, [x23, x19, lsl 2]
	bl	putint
	mov	w0, 32
	bl	putch
	add	x0, x22, :lo12:right_child
	ldr	w19, [x0, x19, lsl 2]
	cmn	w19, #1
	bne	.L86
.L77:
	add	x0, x28, :lo12:value
	ldr	w0, [x0, x26, lsl 2]
	bl	putint
	mov	w0, 32
	bl	putch
	add	x0, x22, :lo12:right_child
	ldr	w26, [x0, x26, lsl 2]
	cmn	w26, #1
	bne	.L87
.L76:
	add	x0, x28, :lo12:value
	ldr	w0, [x0, x25, lsl 2]
	bl	putint
	mov	w0, 32
	bl	putch
	add	x0, x22, :lo12:right_child
	ldr	w25, [x0, x25, lsl 2]
	cmn	w25, #1
	bne	.L88
.L75:
	ldr	x19, [sp, 96]
	add	x0, x28, :lo12:value
	ldr	w0, [x0, x19, lsl 2]
	bl	putint
	mov	w0, 32
	bl	putch
	add	x0, x22, :lo12:right_child
	ldr	w0, [x0, x19, lsl 2]
	cmn	w0, #1
	bne	.L89
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
	ldp	x25, x26, [sp, 64]
	.cfi_restore 26
	.cfi_restore 25
.L74:
	add	x0, x28, :lo12:value
	ldr	x19, [sp, 112]
	ldr	w0, [x0, x19, lsl 2]
	bl	putint
	mov	w0, 32
	bl	putch
	add	x0, x22, :lo12:right_child
	ldr	w0, [x0, x19, lsl 2]
	cmn	w0, #1
	bne	.L90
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
.L128:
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
	stp	x29, x30, [sp, -96]!
	.cfi_def_cfa_offset 96
	.cfi_offset 29, -96
	.cfi_offset 30, -88
	mov	x29, sp
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -64
	.cfi_offset 22, -56
	adrp	x22, .LANCHOR0
	str	wzr, [x22, #:lo12:.LANCHOR0]
	bl	getint
	cbnz	w0, .L182
.L132:
	mov	w0, 0
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 96
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
	.cfi_def_cfa_offset 0
	ret
.L182:
	.cfi_restore_state
	stp	x19, x20, [sp, 16]
	.cfi_offset 20, -72
	.cfi_offset 19, -80
	adrp	x21, value
	add	x21, x21, :lo12:value
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -40
	.cfi_offset 23, -48
	mov	w23, w0
	mov	w24, -1
	stp	x25, x26, [sp, 64]
	.cfi_offset 26, -24
	.cfi_offset 25, -32
	adrp	x25, left_child
	adrp	x26, right_child
	str	x27, [sp, 80]
	.cfi_offset 27, -16
	bl	getint
	ldr	w19, [x22, #:lo12:.LANCHOR0]
	add	x25, x25, :lo12:left_child
	add	x26, x26, :lo12:right_child
	add	w1, w19, 1
	str	w1, [x22, #:lo12:.LANCHOR0]
	sxtw	x27, w19
	str	w0, [x21, x27, lsl 2]
	str	w24, [x25, x27, lsl 2]
	str	w24, [x26, x27, lsl 2]
	cmp	w23, 1
	ble	.L133
	add	x22, x22, :lo12:.LANCHOR0
	mov	w20, 1
	.p2align 3,,7
.L173:
	bl	getint
	mov	w1, w0
	cmn	w19, #1
	beq	.L183
	ldr	w0, [x21, x27, lsl 2]
	cmp	w1, w0
	ble	.L136
	ldr	w7, [x26, x27, lsl 2]
	cmn	w7, #1
	beq	.L184
	sxtw	x8, w7
	ldr	w0, [x21, x8, lsl 2]
	cmp	w1, w0
	ble	.L139
	ldr	w9, [x26, x8, lsl 2]
	cmn	w9, #1
	beq	.L185
	sxtw	x10, w9
	ldr	w0, [x21, x10, lsl 2]
	cmp	w1, w0
	ble	.L142
	ldr	w11, [x26, x10, lsl 2]
	cmn	w11, #1
	beq	.L186
	sxtw	x12, w11
	ldr	w0, [x21, x12, lsl 2]
	cmp	w1, w0
	ble	.L145
	ldr	w0, [x26, x12, lsl 2]
	bl	_Z6insertii
	str	w0, [x26, x12, lsl 2]
	str	w11, [x26, x10, lsl 2]
.L141:
	str	w9, [x26, x8, lsl 2]
.L138:
	str	w7, [x26, x27, lsl 2]
.L190:
	add	w20, w20, 1
	cmp	w23, w20
	bne	.L173
.L133:
	mov	w0, w19
	bl	_Z7inorderi
	mov	w0, 10
	bl	putch
	bl	getint
	mov	w21, w0
	cmp	w0, 0
	ble	.L174
	mov	w20, 0
	.p2align 3,,7
.L175:
	bl	getint
	add	w20, w20, 1
	mov	w1, w0
	mov	w0, w19
	bl	_Z7_deleteii
	mov	w19, w0
	cmp	w21, w20
	bne	.L175
.L174:
	mov	w0, w19
	bl	_Z7inorderi
	mov	w0, 10
	bl	putch
	ldp	x19, x20, [sp, 16]
	.cfi_remember_state
	.cfi_restore 20
	.cfi_restore 19
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
	ldp	x25, x26, [sp, 64]
	.cfi_restore 26
	.cfi_restore 25
	ldr	x27, [sp, 80]
	.cfi_restore 27
	b	.L132
	.p2align 2,,3
.L183:
	.cfi_restore_state
	ldr	w2, [x22]
	add	w0, w2, 1
	str	w0, [x22]
	sxtw	x2, w2
	str	w1, [x21, x2, lsl 2]
	str	w19, [x25, x2, lsl 2]
	str	w19, [x26, x2, lsl 2]
.L135:
	add	w20, w20, 1
	cmp	w23, w20
	bne	.L173
	b	.L133
	.p2align 2,,3
.L136:
	ldr	w7, [x25, x27, lsl 2]
	cmn	w7, #1
	beq	.L187
	sxtw	x8, w7
	ldr	w0, [x21, x8, lsl 2]
	cmp	w1, w0
	ble	.L157
	ldr	w9, [x26, x8, lsl 2]
	cmn	w9, #1
	beq	.L188
	sxtw	x10, w9
	ldr	w0, [x21, x10, lsl 2]
	cmp	w1, w0
	ble	.L160
	ldr	w11, [x26, x10, lsl 2]
	cmn	w11, #1
	beq	.L189
	sxtw	x12, w11
	ldr	w0, [x21, x12, lsl 2]
	cmp	w1, w0
	ble	.L163
	ldr	w0, [x26, x12, lsl 2]
	bl	_Z6insertii
	str	w0, [x26, x12, lsl 2]
	str	w11, [x26, x10, lsl 2]
.L159:
	str	w9, [x26, x8, lsl 2]
.L156:
	str	w7, [x25, x27, lsl 2]
	b	.L135
.L184:
	ldr	w7, [x22]
	add	w0, w7, 1
	str	w0, [x22]
	sxtw	x0, w7
	str	w24, [x26, x0, lsl 2]
	str	w1, [x21, x0, lsl 2]
	str	w24, [x25, x0, lsl 2]
	str	w7, [x26, x27, lsl 2]
	b	.L190
.L187:
	ldr	w7, [x22]
	add	w0, w7, 1
	str	w0, [x22]
	sxtw	x0, w7
	str	w24, [x25, x0, lsl 2]
	str	w1, [x21, x0, lsl 2]
	str	w24, [x26, x0, lsl 2]
	str	w7, [x25, x27, lsl 2]
	b	.L135
.L139:
	ldr	w9, [x25, x8, lsl 2]
	cmn	w9, #1
	beq	.L191
	sxtw	x10, w9
	ldr	w0, [x21, x10, lsl 2]
	cmp	w1, w0
	ble	.L148
	ldr	w11, [x26, x10, lsl 2]
	cmn	w11, #1
	beq	.L192
	sxtw	x12, w11
	ldr	w0, [x21, x12, lsl 2]
	cmp	w1, w0
	ble	.L151
	ldr	w0, [x26, x12, lsl 2]
	bl	_Z6insertii
	str	w0, [x26, x12, lsl 2]
	str	w11, [x26, x10, lsl 2]
.L147:
	str	w9, [x25, x8, lsl 2]
.L197:
	str	w7, [x26, x27, lsl 2]
	b	.L190
.L157:
	ldr	w9, [x25, x8, lsl 2]
	cmn	w9, #1
	beq	.L193
	sxtw	x10, w9
	ldr	w0, [x21, x10, lsl 2]
	cmp	w1, w0
	ble	.L169
	ldr	w11, [x26, x10, lsl 2]
	cmn	w11, #1
	beq	.L194
	sxtw	x12, w11
	ldr	w0, [x21, x12, lsl 2]
	cmp	w1, w0
	ble	.L172
	ldr	w0, [x26, x12, lsl 2]
	bl	_Z6insertii
	str	w0, [x26, x12, lsl 2]
	str	w11, [x26, x10, lsl 2]
.L168:
	str	w9, [x25, x8, lsl 2]
.L195:
	str	w7, [x25, x27, lsl 2]
	b	.L135
.L169:
	ldr	w0, [x25, x10, lsl 2]
	bl	_Z6insertii
	str	w0, [x25, x10, lsl 2]
	str	w9, [x25, x8, lsl 2]
	b	.L195
.L148:
	ldr	w11, [x25, x10, lsl 2]
	cmn	w11, #1
	beq	.L196
	sxtw	x12, w11
	ldr	w0, [x21, x12, lsl 2]
	cmp	w1, w0
	ble	.L154
	ldr	w0, [x26, x12, lsl 2]
	bl	_Z6insertii
	str	w11, [x25, x10, lsl 2]
	str	w0, [x26, x12, lsl 2]
.L200:
	str	w9, [x25, x8, lsl 2]
	b	.L197
.L160:
	ldr	w11, [x25, x10, lsl 2]
	cmn	w11, #1
	beq	.L198
	sxtw	x12, w11
	ldr	w0, [x21, x12, lsl 2]
	cmp	w1, w0
	ble	.L166
	ldr	w0, [x26, x12, lsl 2]
	bl	_Z6insertii
	str	w11, [x25, x10, lsl 2]
	str	w0, [x26, x12, lsl 2]
.L199:
	str	w9, [x26, x8, lsl 2]
	b	.L156
.L142:
	ldr	w0, [x25, x10, lsl 2]
	bl	_Z6insertii
	str	w9, [x26, x8, lsl 2]
	str	w0, [x25, x10, lsl 2]
	b	.L138
.L188:
	ldr	w9, [x22]
	add	w0, w9, 1
	str	w0, [x22]
	sxtw	x0, w9
	str	w24, [x26, x0, lsl 2]
	str	w1, [x21, x0, lsl 2]
	str	w24, [x25, x0, lsl 2]
	str	w9, [x26, x8, lsl 2]
	b	.L156
.L185:
	ldr	w9, [x22]
	add	w0, w9, 1
	str	w0, [x22]
	sxtw	x0, w9
	str	w24, [x26, x0, lsl 2]
	str	w1, [x21, x0, lsl 2]
	str	w24, [x25, x0, lsl 2]
	str	w9, [x26, x8, lsl 2]
	b	.L138
.L193:
	ldr	w9, [x22]
	add	w0, w9, 1
	str	w0, [x22]
	sxtw	x0, w9
	str	w24, [x25, x0, lsl 2]
	str	w1, [x21, x0, lsl 2]
	str	w24, [x26, x0, lsl 2]
	str	w9, [x25, x8, lsl 2]
	b	.L195
.L191:
	ldr	w9, [x22]
	add	w0, w9, 1
	str	w0, [x22]
	sxtw	x0, w9
	str	w24, [x25, x0, lsl 2]
	str	w1, [x21, x0, lsl 2]
	str	w24, [x26, x0, lsl 2]
	str	w9, [x25, x8, lsl 2]
	b	.L197
.L145:
	ldr	w0, [x25, x12, lsl 2]
	bl	_Z6insertii
	str	w11, [x26, x10, lsl 2]
	str	w0, [x25, x12, lsl 2]
	b	.L141
.L163:
	ldr	w0, [x25, x12, lsl 2]
	bl	_Z6insertii
	str	w11, [x26, x10, lsl 2]
	str	w0, [x25, x12, lsl 2]
	b	.L159
.L166:
	ldr	w0, [x25, x12, lsl 2]
	bl	_Z6insertii
	str	w0, [x25, x12, lsl 2]
	str	w11, [x25, x10, lsl 2]
	b	.L199
.L151:
	ldr	w0, [x25, x12, lsl 2]
	bl	_Z6insertii
	str	w11, [x26, x10, lsl 2]
	str	w0, [x25, x12, lsl 2]
	b	.L147
.L154:
	ldr	w0, [x25, x12, lsl 2]
	bl	_Z6insertii
	str	w0, [x25, x12, lsl 2]
	str	w11, [x25, x10, lsl 2]
	b	.L200
.L172:
	ldr	w0, [x25, x12, lsl 2]
	bl	_Z6insertii
	str	w11, [x26, x10, lsl 2]
	str	w0, [x25, x12, lsl 2]
	b	.L168
.L196:
	ldr	w11, [x22]
	add	w0, w11, 1
	str	w0, [x22]
	sxtw	x0, w11
	str	w24, [x25, x0, lsl 2]
	str	w1, [x21, x0, lsl 2]
	str	w24, [x26, x0, lsl 2]
	str	w11, [x25, x10, lsl 2]
	b	.L200
.L194:
	ldr	w11, [x22]
	add	w0, w11, 1
	str	w0, [x22]
	sxtw	x0, w11
	str	w24, [x26, x0, lsl 2]
	str	w1, [x21, x0, lsl 2]
	str	w24, [x25, x0, lsl 2]
	str	w11, [x26, x10, lsl 2]
	b	.L168
.L186:
	ldr	w11, [x22]
	add	w0, w11, 1
	str	w0, [x22]
	sxtw	x0, w11
	str	w24, [x26, x0, lsl 2]
	str	w1, [x21, x0, lsl 2]
	str	w24, [x25, x0, lsl 2]
	str	w11, [x26, x10, lsl 2]
	b	.L141
.L189:
	ldr	w11, [x22]
	add	w0, w11, 1
	str	w0, [x22]
	sxtw	x0, w11
	str	w24, [x26, x0, lsl 2]
	str	w1, [x21, x0, lsl 2]
	str	w24, [x25, x0, lsl 2]
	str	w11, [x26, x10, lsl 2]
	b	.L159
.L198:
	ldr	w11, [x22]
	add	w0, w11, 1
	str	w0, [x22]
	sxtw	x0, w11
	str	w24, [x25, x0, lsl 2]
	str	w1, [x21, x0, lsl 2]
	str	w24, [x26, x0, lsl 2]
	str	w11, [x25, x10, lsl 2]
	b	.L199
.L192:
	ldr	w11, [x22]
	add	w0, w11, 1
	str	w0, [x22]
	sxtw	x0, w11
	str	w24, [x26, x0, lsl 2]
	str	w1, [x21, x0, lsl 2]
	str	w24, [x25, x0, lsl 2]
	str	w11, [x26, x10, lsl 2]
	b	.L147
	.cfi_endproc
.LFE6:
	.size	main, .-main
	.global	now
	.global	right_child
	.global	left_child
	.global	value
	.bss
	.align	4
	.set	.LANCHOR0,. + 0
	.type	now, %object
	.size	now, 4
now:
	.zero	4
	.zero	12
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
