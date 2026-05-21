	.arch armv8-a
	.file	"85_long_code.cpp"
	.text
	.global	n
	.bss
	.align	2
	.type	n, %object
	.size	n, 4
n:
	.zero	4
	.text
	.align	2
	.global	_Z10bubblesortPi
	.type	_Z10bubblesortPi, %function
_Z10bubblesortPi:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	x0, [sp, 8]
	str	wzr, [sp, 20]
	b	.L2
.L6:
	str	wzr, [sp, 24]
	b	.L3
.L5:
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w1, [x0]
	ldrsw	x0, [sp, 24]
	add	x0, x0, 1
	lsl	x0, x0, 2
	ldr	x2, [sp, 8]
	add	x0, x2, x0
	ldr	w0, [x0]
	cmp	w1, w0
	ble	.L4
	ldrsw	x0, [sp, 24]
	add	x0, x0, 1
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w0, [x0]
	str	w0, [sp, 28]
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x1, x1, x0
	ldrsw	x0, [sp, 24]
	add	x0, x0, 1
	lsl	x0, x0, 2
	ldr	x2, [sp, 8]
	add	x0, x2, x0
	ldr	w1, [x1]
	str	w1, [x0]
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w1, [sp, 28]
	str	w1, [x0]
.L4:
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L3:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w1, [x0]
	ldr	w0, [sp, 20]
	sub	w0, w1, w0
	sub	w0, w0, #1
	ldr	w1, [sp, 24]
	cmp	w1, w0
	blt	.L5
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	str	w0, [sp, 20]
.L2:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	sub	w0, w0, #1
	ldr	w1, [sp, 20]
	cmp	w1, w0
	blt	.L6
	mov	w0, 0
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z10bubblesortPi, .-_Z10bubblesortPi
	.align	2
	.global	_Z10insertsortPi
	.type	_Z10insertsortPi, %function
_Z10insertsortPi:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	x0, [sp, 8]
	mov	w0, 1
	str	w0, [sp, 20]
	b	.L9
.L13:
	ldrsw	x0, [sp, 20]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w0, [x0]
	str	w0, [sp, 28]
	ldr	w0, [sp, 20]
	sub	w0, w0, #1
	str	w0, [sp, 24]
	b	.L10
.L12:
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x1, x1, x0
	ldrsw	x0, [sp, 24]
	add	x0, x0, 1
	lsl	x0, x0, 2
	ldr	x2, [sp, 8]
	add	x0, x2, x0
	ldr	w1, [x1]
	str	w1, [x0]
	ldr	w0, [sp, 24]
	sub	w0, w0, #1
	str	w0, [sp, 24]
.L10:
	ldr	w0, [sp, 24]
	cmp	w0, 0
	blt	.L11
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w0, [x0]
	ldr	w1, [sp, 28]
	cmp	w1, w0
	blt	.L12
.L11:
	ldrsw	x0, [sp, 24]
	add	x0, x0, 1
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w1, [sp, 28]
	str	w1, [x0]
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	str	w0, [sp, 20]
.L9:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 20]
	cmp	w1, w0
	blt	.L13
	mov	w0, 0
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z10insertsortPi, .-_Z10insertsortPi
	.align	2
	.global	_Z9QuickSortPiii
	.type	_Z9QuickSortPiii, %function
_Z9QuickSortPiii:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	x0, [sp, 24]
	str	w1, [sp, 20]
	str	w2, [sp, 16]
	ldr	w1, [sp, 20]
	ldr	w0, [sp, 16]
	cmp	w1, w0
	bge	.L16
	ldr	w0, [sp, 20]
	str	w0, [sp, 32]
	ldr	w0, [sp, 16]
	str	w0, [sp, 36]
	ldrsw	x0, [sp, 20]
	lsl	x0, x0, 2
	ldr	x1, [sp, 24]
	add	x0, x1, x0
	ldr	w0, [x0]
	str	w0, [sp, 40]
	b	.L17
.L20:
	ldr	w0, [sp, 36]
	sub	w0, w0, #1
	str	w0, [sp, 36]
.L18:
	ldr	w1, [sp, 32]
	ldr	w0, [sp, 36]
	cmp	w1, w0
	bge	.L19
	ldrsw	x0, [sp, 36]
	lsl	x0, x0, 2
	ldr	x1, [sp, 24]
	add	x0, x1, x0
	ldr	w0, [x0]
	ldr	w1, [sp, 40]
	cmp	w1, w0
	ble	.L20
.L19:
	ldr	w1, [sp, 32]
	ldr	w0, [sp, 36]
	cmp	w1, w0
	bge	.L22
	ldrsw	x0, [sp, 36]
	lsl	x0, x0, 2
	ldr	x1, [sp, 24]
	add	x1, x1, x0
	ldrsw	x0, [sp, 32]
	lsl	x0, x0, 2
	ldr	x2, [sp, 24]
	add	x0, x2, x0
	ldr	w1, [x1]
	str	w1, [x0]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
	b	.L22
.L24:
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L22:
	ldr	w1, [sp, 32]
	ldr	w0, [sp, 36]
	cmp	w1, w0
	bge	.L23
	ldrsw	x0, [sp, 32]
	lsl	x0, x0, 2
	ldr	x1, [sp, 24]
	add	x0, x1, x0
	ldr	w0, [x0]
	ldr	w1, [sp, 40]
	cmp	w1, w0
	bgt	.L24
.L23:
	ldr	w1, [sp, 32]
	ldr	w0, [sp, 36]
	cmp	w1, w0
	bge	.L17
	ldrsw	x0, [sp, 32]
	lsl	x0, x0, 2
	ldr	x1, [sp, 24]
	add	x1, x1, x0
	ldrsw	x0, [sp, 36]
	lsl	x0, x0, 2
	ldr	x2, [sp, 24]
	add	x0, x2, x0
	ldr	w1, [x1]
	str	w1, [x0]
	ldr	w0, [sp, 36]
	sub	w0, w0, #1
	str	w0, [sp, 36]
.L17:
	ldr	w1, [sp, 32]
	ldr	w0, [sp, 36]
	cmp	w1, w0
	blt	.L18
	ldrsw	x0, [sp, 32]
	lsl	x0, x0, 2
	ldr	x1, [sp, 24]
	add	x0, x1, x0
	ldr	w1, [sp, 40]
	str	w1, [x0]
	ldr	w0, [sp, 32]
	sub	w0, w0, #1
	str	w0, [sp, 44]
	ldr	w2, [sp, 44]
	ldr	w1, [sp, 20]
	ldr	x0, [sp, 24]
	bl	_Z9QuickSortPiii
	str	w0, [sp, 44]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 44]
	ldr	w2, [sp, 16]
	ldr	w1, [sp, 44]
	ldr	x0, [sp, 24]
	bl	_Z9QuickSortPiii
	str	w0, [sp, 44]
.L16:
	mov	w0, 0
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z9QuickSortPiii, .-_Z9QuickSortPiii
	.align	2
	.global	_Z6getMidPi
	.type	_Z6getMidPi, %function
_Z6getMidPi:
.LFB3:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	x0, [sp, 8]
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	and	w0, w0, 1
	cmp	w0, 0
	bne	.L28
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 28]
	ldrsw	x0, [sp, 28]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w1, [x0]
	ldrsw	x0, [sp, 28]
	lsl	x0, x0, 2
	sub	x0, x0, #4
	ldr	x2, [sp, 8]
	add	x0, x2, x0
	ldr	w0, [x0]
	add	w0, w1, w0
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	b	.L29
.L28:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 28]
	ldrsw	x0, [sp, 28]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w0, [x0]
.L29:
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	_Z6getMidPi, .-_Z6getMidPi
	.align	2
	.global	_Z7getMostPi
	.type	_Z7getMostPi, %function
_Z7getMostPi:
.LFB4:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	sub	sp, sp, #4048
	.cfi_def_cfa_offset 4064
	str	xzr, [sp, 1024]
	str	x0, [sp, 8]
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 4040]
	mov	x1, 0
	str	wzr, [sp, 24]
	b	.L31
.L32:
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	add	x1, sp, 40
	str	wzr, [x1, x0]
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L31:
	ldr	w0, [sp, 24]
	cmp	w0, 999
	ble	.L32
	str	wzr, [sp, 24]
	str	wzr, [sp, 28]
	b	.L33
.L35:
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w0, [x0]
	str	w0, [sp, 36]
	ldrsw	x0, [sp, 36]
	lsl	x0, x0, 2
	add	x1, sp, 40
	ldr	w0, [x1, x0]
	add	w2, w0, 1
	ldrsw	x0, [sp, 36]
	lsl	x0, x0, 2
	add	x1, sp, 40
	str	w2, [x1, x0]
	ldrsw	x0, [sp, 36]
	lsl	x0, x0, 2
	add	x1, sp, 40
	ldr	w0, [x1, x0]
	ldr	w1, [sp, 28]
	cmp	w1, w0
	bge	.L34
	ldrsw	x0, [sp, 36]
	lsl	x0, x0, 2
	add	x1, sp, 40
	ldr	w0, [x1, x0]
	str	w0, [sp, 28]
	ldr	w0, [sp, 36]
	str	w0, [sp, 32]
.L34:
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L33:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 24]
	cmp	w1, w0
	blt	.L35
	ldr	w0, [sp, 32]
	mov	w1, w0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 4040]
	ldr	x2, [x0]
	subs	x3, x3, x2
	mov	x2, 0
	beq	.L37
	bl	__stack_chk_fail
.L37:
	mov	w0, w1
	add	sp, sp, 4048
	.cfi_def_cfa_offset 16
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE4:
	.size	_Z7getMostPi, .-_Z7getMostPi
	.align	2
	.global	_Z6revertPi
	.type	_Z6revertPi, %function
_Z6revertPi:
.LFB5:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	x0, [sp, 8]
	str	wzr, [sp, 20]
	str	wzr, [sp, 24]
	b	.L39
.L40:
	ldrsw	x0, [sp, 20]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w0, [x0]
	str	w0, [sp, 28]
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x1, x1, x0
	ldrsw	x0, [sp, 20]
	lsl	x0, x0, 2
	ldr	x2, [sp, 8]
	add	x0, x2, x0
	ldr	w1, [x1]
	str	w1, [x0]
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w1, [sp, 28]
	str	w1, [x0]
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	str	w0, [sp, 20]
	ldr	w0, [sp, 24]
	sub	w0, w0, #1
	str	w0, [sp, 24]
.L39:
	ldr	w1, [sp, 20]
	ldr	w0, [sp, 24]
	cmp	w1, w0
	blt	.L40
	mov	w0, 0
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE5:
	.size	_Z6revertPi, .-_Z6revertPi
	.align	2
	.global	_Z7arrCopyPiS_
	.type	_Z7arrCopyPiS_, %function
_Z7arrCopyPiS_:
.LFB6:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	x0, [sp, 8]
	str	x1, [sp]
	str	wzr, [sp, 28]
	b	.L43
.L44:
	ldrsw	x0, [sp, 28]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x1, x1, x0
	ldrsw	x0, [sp, 28]
	lsl	x0, x0, 2
	ldr	x2, [sp]
	add	x0, x2, x0
	ldr	w1, [x1]
	str	w1, [x0]
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L43:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 28]
	cmp	w1, w0
	blt	.L44
	mov	w0, 0
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE6:
	.size	_Z7arrCopyPiS_, .-_Z7arrCopyPiS_
	.align	2
	.global	_Z6calSumPii
	.type	_Z6calSumPii, %function
_Z6calSumPii:
.LFB7:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	x0, [sp, 8]
	str	w1, [sp, 4]
	str	wzr, [sp, 24]
	str	wzr, [sp, 28]
	b	.L47
.L50:
	ldrsw	x0, [sp, 28]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w0, [x0]
	ldr	w1, [sp, 24]
	add	w0, w1, w0
	str	w0, [sp, 24]
	ldr	w0, [sp, 28]
	ldr	w1, [sp, 4]
	sdiv	w2, w0, w1
	ldr	w1, [sp, 4]
	mul	w1, w2, w1
	sub	w1, w0, w1
	ldr	w0, [sp, 4]
	sub	w0, w0, #1
	cmp	w1, w0
	beq	.L48
	ldrsw	x0, [sp, 28]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	str	wzr, [x0]
	b	.L49
.L48:
	ldrsw	x0, [sp, 28]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w1, [sp, 24]
	str	w1, [x0]
	str	wzr, [sp, 24]
.L49:
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L47:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 28]
	cmp	w1, w0
	blt	.L50
	mov	w0, 0
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE7:
	.size	_Z6calSumPii, .-_Z6calSumPii
	.align	2
	.global	_Z10avgPoolingPii
	.type	_Z10avgPoolingPii, %function
_Z10avgPoolingPii:
.LFB8:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	x0, [sp, 8]
	str	w1, [sp, 4]
	str	wzr, [sp, 24]
	str	wzr, [sp, 20]
	b	.L53
.L57:
	ldr	w0, [sp, 4]
	sub	w0, w0, #1
	ldr	w1, [sp, 24]
	cmp	w1, w0
	bge	.L54
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w0, [x0]
	ldr	w1, [sp, 20]
	add	w0, w1, w0
	str	w0, [sp, 20]
	b	.L55
.L54:
	ldr	w0, [sp, 4]
	sub	w0, w0, #1
	ldr	w1, [sp, 24]
	cmp	w1, w0
	bne	.L56
	ldr	x0, [sp, 8]
	ldr	w0, [x0]
	str	w0, [sp, 28]
	ldr	w1, [sp, 20]
	ldr	w0, [sp, 4]
	sdiv	w1, w1, w0
	ldr	x0, [sp, 8]
	str	w1, [x0]
	b	.L55
.L56:
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w1, [x0]
	ldr	w0, [sp, 20]
	add	w1, w1, w0
	ldr	w0, [sp, 28]
	sub	w0, w1, w0
	str	w0, [sp, 20]
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 4]
	sub	w0, w1, w0
	sxtw	x0, w0
	add	x0, x0, 1
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w0, [x0]
	str	w0, [sp, 28]
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 4]
	sub	w0, w1, w0
	sxtw	x0, w0
	add	x0, x0, 1
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w2, [sp, 20]
	ldr	w1, [sp, 4]
	sdiv	w1, w2, w1
	str	w1, [x0]
.L55:
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L53:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 24]
	cmp	w1, w0
	blt	.L57
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w1, [x0]
	ldr	w0, [sp, 4]
	sub	w0, w1, w0
	add	w0, w0, 1
	str	w0, [sp, 24]
	b	.L58
.L59:
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	str	wzr, [x0]
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L58:
	adrp	x0, n
	add	x0, x0, :lo12:n
	ldr	w0, [x0]
	ldr	w1, [sp, 24]
	cmp	w1, w0
	blt	.L59
	mov	w0, 0
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE8:
	.size	_Z10avgPoolingPii, .-_Z10avgPoolingPii
	.align	2
	.global	main
	.type	main, %function
main:
.LFB9:
	.cfi_startproc
	sub	sp, sp, #288
	.cfi_def_cfa_offset 288
	stp	x29, x30, [sp, 272]
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	add	x29, sp, 272
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 264]
	mov	x1, 0
	adrp	x0, n
	add	x0, x0, :lo12:n
	mov	w1, 32
	str	w1, [x0]
	mov	w0, 7
	str	w0, [sp, 8]
	mov	w0, 23
	str	w0, [sp, 12]
	mov	w0, 89
	str	w0, [sp, 16]
	mov	w0, 26
	str	w0, [sp, 20]
	mov	w0, 282
	str	w0, [sp, 24]
	mov	w0, 254
	str	w0, [sp, 28]
	mov	w0, 27
	str	w0, [sp, 32]
	mov	w0, 5
	str	w0, [sp, 36]
	mov	w0, 83
	str	w0, [sp, 40]
	mov	w0, 273
	str	w0, [sp, 44]
	mov	w0, 574
	str	w0, [sp, 48]
	mov	w0, 905
	str	w0, [sp, 52]
	mov	w0, 354
	str	w0, [sp, 56]
	mov	w0, 657
	str	w0, [sp, 60]
	mov	w0, 935
	str	w0, [sp, 64]
	mov	w0, 264
	str	w0, [sp, 68]
	mov	w0, 639
	str	w0, [sp, 72]
	mov	w0, 459
	str	w0, [sp, 76]
	mov	w0, 29
	str	w0, [sp, 80]
	mov	w0, 68
	str	w0, [sp, 84]
	mov	w0, 929
	str	w0, [sp, 88]
	mov	w0, 756
	str	w0, [sp, 92]
	mov	w0, 452
	str	w0, [sp, 96]
	mov	w0, 279
	str	w0, [sp, 100]
	mov	w0, 58
	str	w0, [sp, 104]
	mov	w0, 87
	str	w0, [sp, 108]
	mov	w0, 96
	str	w0, [sp, 112]
	mov	w0, 36
	str	w0, [sp, 116]
	mov	w0, 39
	str	w0, [sp, 120]
	mov	w0, 28
	str	w0, [sp, 124]
	mov	w0, 1
	str	w0, [sp, 128]
	mov	w0, 290
	str	w0, [sp, 132]
	add	x1, sp, 136
	add	x0, sp, 8
	bl	_Z7arrCopyPiS_
	str	w0, [sp, 4]
	add	x0, sp, 136
	bl	_Z6revertPi
	str	w0, [sp, 4]
	str	wzr, [sp]
	b	.L62
.L63:
	ldrsw	x0, [sp]
	lsl	x0, x0, 2
	add	x1, sp, 136
	ldr	w0, [x1, x0]
	str	w0, [sp, 4]
	ldr	w0, [sp, 4]
	bl	putint
	ldr	w0, [sp]
	add	w0, w0, 1
	str	w0, [sp]
.L62:
	ldr	w0, [sp]
	cmp	w0, 31
	ble	.L63
	add	x0, sp, 136
	bl	_Z10bubblesortPi
	str	w0, [sp, 4]
	str	wzr, [sp]
	b	.L64
.L65:
	ldrsw	x0, [sp]
	lsl	x0, x0, 2
	add	x1, sp, 136
	ldr	w0, [x1, x0]
	str	w0, [sp, 4]
	ldr	w0, [sp, 4]
	bl	putint
	ldr	w0, [sp]
	add	w0, w0, 1
	str	w0, [sp]
.L64:
	ldr	w0, [sp]
	cmp	w0, 31
	ble	.L65
	add	x0, sp, 136
	bl	_Z6getMidPi
	str	w0, [sp, 4]
	ldr	w0, [sp, 4]
	bl	putint
	add	x0, sp, 136
	bl	_Z7getMostPi
	str	w0, [sp, 4]
	ldr	w0, [sp, 4]
	bl	putint
	add	x1, sp, 136
	add	x0, sp, 8
	bl	_Z7arrCopyPiS_
	str	w0, [sp, 4]
	add	x0, sp, 136
	bl	_Z10bubblesortPi
	str	w0, [sp, 4]
	str	wzr, [sp]
	b	.L66
.L67:
	ldrsw	x0, [sp]
	lsl	x0, x0, 2
	add	x1, sp, 136
	ldr	w0, [x1, x0]
	str	w0, [sp, 4]
	ldr	w0, [sp, 4]
	bl	putint
	ldr	w0, [sp]
	add	w0, w0, 1
	str	w0, [sp]
.L66:
	ldr	w0, [sp]
	cmp	w0, 31
	ble	.L67
	add	x1, sp, 136
	add	x0, sp, 8
	bl	_Z7arrCopyPiS_
	str	w0, [sp, 4]
	add	x0, sp, 136
	bl	_Z10insertsortPi
	str	w0, [sp, 4]
	str	wzr, [sp]
	b	.L68
.L69:
	ldrsw	x0, [sp]
	lsl	x0, x0, 2
	add	x1, sp, 136
	ldr	w0, [x1, x0]
	str	w0, [sp, 4]
	ldr	w0, [sp, 4]
	bl	putint
	ldr	w0, [sp]
	add	w0, w0, 1
	str	w0, [sp]
.L68:
	ldr	w0, [sp]
	cmp	w0, 31
	ble	.L69
	add	x1, sp, 136
	add	x0, sp, 8
	bl	_Z7arrCopyPiS_
	str	w0, [sp, 4]
	str	wzr, [sp]
	mov	w0, 31
	str	w0, [sp, 4]
	add	x0, sp, 136
	ldr	w2, [sp, 4]
	ldr	w1, [sp]
	bl	_Z9QuickSortPiii
	str	w0, [sp, 4]
	b	.L70
.L71:
	ldrsw	x0, [sp]
	lsl	x0, x0, 2
	add	x1, sp, 136
	ldr	w0, [x1, x0]
	str	w0, [sp, 4]
	ldr	w0, [sp, 4]
	bl	putint
	ldr	w0, [sp]
	add	w0, w0, 1
	str	w0, [sp]
.L70:
	ldr	w0, [sp]
	cmp	w0, 31
	ble	.L71
	add	x1, sp, 136
	add	x0, sp, 8
	bl	_Z7arrCopyPiS_
	str	w0, [sp, 4]
	add	x0, sp, 136
	mov	w1, 4
	bl	_Z6calSumPii
	str	w0, [sp, 4]
	str	wzr, [sp]
	b	.L72
.L73:
	ldrsw	x0, [sp]
	lsl	x0, x0, 2
	add	x1, sp, 136
	ldr	w0, [x1, x0]
	str	w0, [sp, 4]
	ldr	w0, [sp, 4]
	bl	putint
	ldr	w0, [sp]
	add	w0, w0, 1
	str	w0, [sp]
.L72:
	ldr	w0, [sp]
	cmp	w0, 31
	ble	.L73
	add	x1, sp, 136
	add	x0, sp, 8
	bl	_Z7arrCopyPiS_
	str	w0, [sp, 4]
	add	x0, sp, 136
	mov	w1, 3
	bl	_Z10avgPoolingPii
	str	w0, [sp, 4]
	str	wzr, [sp]
	b	.L74
.L75:
	ldrsw	x0, [sp]
	lsl	x0, x0, 2
	add	x1, sp, 136
	ldr	w0, [x1, x0]
	str	w0, [sp, 4]
	ldr	w0, [sp, 4]
	bl	putint
	ldr	w0, [sp]
	add	w0, w0, 1
	str	w0, [sp]
.L74:
	ldr	w0, [sp]
	cmp	w0, 31
	ble	.L75
	mov	w0, 0
	mov	w1, w0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 264]
	ldr	x2, [x0]
	subs	x3, x3, x2
	mov	x2, 0
	beq	.L77
	bl	__stack_chk_fail
.L77:
	mov	w0, w1
	ldp	x29, x30, [sp, 272]
	add	sp, sp, 288
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE9:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
