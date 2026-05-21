	.arch armv8-a
	.file	"11_BST.cpp"
	.text
	.section	.rodata
	.align	2
	.type	_ZL5space, %object
	.size	_ZL5space, 4
_ZL5space:
	.word	32
	.align	2
	.type	_ZL2LF, %object
	.size	_ZL2LF, 4
_ZL2LF:
	.word	10
	.align	2
	.type	_ZL7maxNode, %object
	.size	_ZL7maxNode, 4
_ZL7maxNode:
	.word	10000
	.global	value
	.bss
	.align	3
	.type	value, %object
	.size	value, 40000
value:
	.zero	40000
	.global	left_child
	.align	3
	.type	left_child, %object
	.size	left_child, 40000
left_child:
	.zero	40000
	.global	right_child
	.align	3
	.type	right_child, %object
	.size	right_child, 40000
right_child:
	.zero	40000
	.global	now
	.align	2
	.type	now, %object
	.size	now, 4
now:
	.zero	4
	.text
	.align	2
	.global	_Z6searchii
	.type	_Z6searchii, %function
_Z6searchii:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	w0, [sp, 28]
	str	w1, [sp, 24]
	ldr	w0, [sp, 28]
	cmn	w0, #1
	beq	.L2
	adrp	x0, value
	add	x0, x0, :lo12:value
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 24]
	cmp	w1, w0
	bne	.L3
.L2:
	ldr	w0, [sp, 28]
	b	.L4
.L3:
	adrp	x0, value
	add	x0, x0, :lo12:value
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 24]
	cmp	w1, w0
	ble	.L5
	adrp	x0, right_child
	add	x0, x0, :lo12:right_child
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 24]
	bl	_Z6searchii
	b	.L4
.L5:
	adrp	x0, left_child
	add	x0, x0, :lo12:left_child
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 24]
	bl	_Z6searchii
	nop
.L4:
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z6searchii, .-_Z6searchii
	.align	2
	.global	_Z12find_minimumi
	.type	_Z12find_minimumi, %function
_Z12find_minimumi:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	cmn	w0, #1
	bne	.L7
	mov	w0, -1
	b	.L8
.L7:
	adrp	x0, left_child
	add	x0, x0, :lo12:left_child
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	cmn	w0, #1
	beq	.L9
	adrp	x0, left_child
	add	x0, x0, :lo12:left_child
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	bl	_Z12find_minimumi
	b	.L8
.L9:
	ldr	w0, [sp, 28]
.L8:
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z12find_minimumi, .-_Z12find_minimumi
	.align	2
	.global	_Z8new_nodei
	.type	_Z8new_nodei, %function
_Z8new_nodei:
.LFB2:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	adrp	x0, now
	add	x0, x0, :lo12:now
	ldr	w1, [x0]
	adrp	x0, value
	add	x0, x0, :lo12:value
	sxtw	x1, w1
	ldr	w2, [sp, 12]
	str	w2, [x0, x1, lsl 2]
	adrp	x0, now
	add	x0, x0, :lo12:now
	ldr	w1, [x0]
	adrp	x0, left_child
	add	x0, x0, :lo12:left_child
	sxtw	x1, w1
	mov	w2, -1
	str	w2, [x0, x1, lsl 2]
	adrp	x0, now
	add	x0, x0, :lo12:now
	ldr	w1, [x0]
	adrp	x0, right_child
	add	x0, x0, :lo12:right_child
	sxtw	x1, w1
	mov	w2, -1
	str	w2, [x0, x1, lsl 2]
	adrp	x0, now
	add	x0, x0, :lo12:now
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, now
	add	x0, x0, :lo12:now
	str	w1, [x0]
	adrp	x0, now
	add	x0, x0, :lo12:now
	ldr	w0, [x0]
	sub	w0, w0, #1
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z8new_nodei, .-_Z8new_nodei
	.align	2
	.global	_Z6insertii
	.type	_Z6insertii, %function
_Z6insertii:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	w0, [sp, 28]
	str	w1, [sp, 24]
	ldr	w0, [sp, 28]
	cmn	w0, #1
	bne	.L13
	ldr	w0, [sp, 24]
	bl	_Z8new_nodei
	b	.L14
.L13:
	adrp	x0, value
	add	x0, x0, :lo12:value
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 24]
	cmp	w1, w0
	ble	.L15
	adrp	x0, right_child
	add	x0, x0, :lo12:right_child
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 24]
	bl	_Z6insertii
	mov	w2, w0
	adrp	x0, right_child
	add	x0, x0, :lo12:right_child
	ldrsw	x1, [sp, 28]
	str	w2, [x0, x1, lsl 2]
	b	.L16
.L15:
	adrp	x0, left_child
	add	x0, x0, :lo12:left_child
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 24]
	bl	_Z6insertii
	mov	w2, w0
	adrp	x0, left_child
	add	x0, x0, :lo12:left_child
	ldrsw	x1, [sp, 28]
	str	w2, [x0, x1, lsl 2]
.L16:
	ldr	w0, [sp, 28]
.L14:
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	_Z6insertii, .-_Z6insertii
	.align	2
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
	str	w0, [sp, 28]
	str	w1, [sp, 24]
	ldr	w0, [sp, 28]
	cmn	w0, #1
	bne	.L18
	mov	w0, -1
	b	.L19
.L18:
	adrp	x0, value
	add	x0, x0, :lo12:value
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 24]
	cmp	w1, w0
	ble	.L20
	adrp	x0, right_child
	add	x0, x0, :lo12:right_child
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 24]
	bl	_Z7_deleteii
	mov	w2, w0
	adrp	x0, right_child
	add	x0, x0, :lo12:right_child
	ldrsw	x1, [sp, 28]
	str	w2, [x0, x1, lsl 2]
	b	.L21
.L20:
	adrp	x0, value
	add	x0, x0, :lo12:value
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 24]
	cmp	w1, w0
	bge	.L22
	adrp	x0, left_child
	add	x0, x0, :lo12:left_child
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 24]
	bl	_Z7_deleteii
	mov	w2, w0
	adrp	x0, left_child
	add	x0, x0, :lo12:left_child
	ldrsw	x1, [sp, 28]
	str	w2, [x0, x1, lsl 2]
	b	.L21
.L22:
	adrp	x0, left_child
	add	x0, x0, :lo12:left_child
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	cmn	w0, #1
	bne	.L23
	adrp	x0, right_child
	add	x0, x0, :lo12:right_child
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	cmn	w0, #1
	bne	.L23
	mov	w0, -1
	b	.L19
.L23:
	adrp	x0, left_child
	add	x0, x0, :lo12:left_child
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	cmn	w0, #1
	beq	.L24
	adrp	x0, right_child
	add	x0, x0, :lo12:right_child
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	cmn	w0, #1
	bne	.L25
.L24:
	adrp	x0, left_child
	add	x0, x0, :lo12:left_child
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	cmn	w0, #1
	bne	.L26
	adrp	x0, right_child
	add	x0, x0, :lo12:right_child
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	b	.L19
.L26:
	adrp	x0, left_child
	add	x0, x0, :lo12:left_child
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	b	.L19
.L25:
	adrp	x0, right_child
	add	x0, x0, :lo12:right_child
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	bl	_Z12find_minimumi
	str	w0, [sp, 44]
	adrp	x0, value
	add	x0, x0, :lo12:value
	ldrsw	x1, [sp, 44]
	ldr	w2, [x0, x1, lsl 2]
	adrp	x0, value
	add	x0, x0, :lo12:value
	ldrsw	x1, [sp, 28]
	str	w2, [x0, x1, lsl 2]
	adrp	x0, right_child
	add	x0, x0, :lo12:right_child
	ldrsw	x1, [sp, 28]
	ldr	w2, [x0, x1, lsl 2]
	adrp	x0, value
	add	x0, x0, :lo12:value
	ldrsw	x1, [sp, 44]
	ldr	w0, [x0, x1, lsl 2]
	mov	w1, w0
	mov	w0, w2
	bl	_Z7_deleteii
	mov	w2, w0
	adrp	x0, right_child
	add	x0, x0, :lo12:right_child
	ldrsw	x1, [sp, 28]
	str	w2, [x0, x1, lsl 2]
.L21:
	ldr	w0, [sp, 28]
.L19:
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE4:
	.size	_Z7_deleteii, .-_Z7_deleteii
	.align	2
	.global	_Z7inorderi
	.type	_Z7inorderi, %function
_Z7inorderi:
.LFB5:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	cmn	w0, #1
	beq	.L29
	adrp	x0, left_child
	add	x0, x0, :lo12:left_child
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	bl	_Z7inorderi
	adrp	x0, value
	add	x0, x0, :lo12:value
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	bl	putint
	mov	w0, 32
	bl	putch
	adrp	x0, right_child
	add	x0, x0, :lo12:right_child
	ldrsw	x1, [sp, 28]
	ldr	w0, [x0, x1, lsl 2]
	bl	_Z7inorderi
.L29:
	nop
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE5:
	.size	_Z7inorderi, .-_Z7inorderi
	.align	2
	.global	main
	.type	main, %function
main:
.LFB6:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	adrp	x0, now
	add	x0, x0, :lo12:now
	str	wzr, [x0]
	bl	getint
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	cmp	w0, 0
	bne	.L31
	mov	w0, 0
	b	.L32
.L31:
	bl	getint
	bl	_Z8new_nodei
	str	w0, [sp, 20]
	mov	w0, 1
	str	w0, [sp, 24]
	b	.L33
.L34:
	bl	getint
	mov	w1, w0
	ldr	w0, [sp, 20]
	bl	_Z6insertii
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L33:
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	blt	.L34
	ldr	w0, [sp, 20]
	bl	_Z7inorderi
	mov	w0, 10
	bl	putch
	bl	getint
	str	w0, [sp, 28]
	str	wzr, [sp, 24]
	b	.L35
.L36:
	bl	getint
	mov	w1, w0
	ldr	w0, [sp, 20]
	bl	_Z7_deleteii
	str	w0, [sp, 20]
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L35:
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	blt	.L36
	ldr	w0, [sp, 20]
	bl	_Z7inorderi
	mov	w0, 10
	bl	putch
	mov	w0, 0
.L32:
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE6:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
