	.arch armv8-a
	.file	"93_nested_calls.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z5func1iii
	.type	_Z5func1iii, %function
_Z5func1iii:
.LFB0:
	.cfi_startproc
	sub	w1, w1, w2
	mul	w0, w1, w0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z5func1iii, .-_Z5func1iii
	.align	2
	.p2align 4,,11
	.global	_Z5func2ii
	.type	_Z5func2ii, %function
_Z5func2ii:
.LFB1:
	.cfi_startproc
	cbz	w1, .L3
	sdiv	w2, w0, w1
	msub	w0, w2, w1, w0
.L3:
	ret
	.cfi_endproc
.LFE1:
	.size	_Z5func2ii, .-_Z5func2ii
	.align	2
	.p2align 4,,11
	.global	_Z5func3ii
	.type	_Z5func3ii, %function
_Z5func3ii:
.LFB2:
	.cfi_startproc
	add	w0, w0, w1
	add	w0, w0, 1
	ret
	.cfi_endproc
.LFE2:
	.size	_Z5func3ii, .-_Z5func3ii
	.align	2
	.p2align 4,,11
	.global	_Z5func4iii
	.type	_Z5func4iii, %function
_Z5func4iii:
.LFB3:
	.cfi_startproc
	cmp	w0, 0
	csel	w0, w1, w2, ne
	ret
	.cfi_endproc
.LFE3:
	.size	_Z5func4iii, .-_Z5func4iii
	.align	2
	.p2align 4,,11
	.global	_Z5func5i
	.type	_Z5func5i, %function
_Z5func5i:
.LFB4:
	.cfi_startproc
	neg	w0, w0
	ret
	.cfi_endproc
.LFE4:
	.size	_Z5func5i, .-_Z5func5i
	.align	2
	.p2align 4,,11
	.global	_Z5func6ii
	.type	_Z5func6ii, %function
_Z5func6ii:
.LFB5:
	.cfi_startproc
	cmp	w0, 0
	ccmp	w1, 0, 4, ne
	cset	w0, ne
	ret
	.cfi_endproc
.LFE5:
	.size	_Z5func6ii, .-_Z5func6ii
	.align	2
	.p2align 4,,11
	.global	_Z5func7i
	.type	_Z5func7i, %function
_Z5func7i:
.LFB6:
	.cfi_startproc
	cmp	w0, 0
	cset	w0, eq
	ret
	.cfi_endproc
.LFE6:
	.size	_Z5func7i, .-_Z5func7i
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB7:
	.cfi_startproc
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	adrp	x0, :got:__stack_chk_guard
	stp	x29, x30, [sp, 48]
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	add	x29, sp, 48
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	stp	x19, x20, [sp, 64]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	mov	x19, sp
	stp	x21, x22, [sp, 80]
	stp	x23, x24, [sp, 96]
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	.cfi_offset 23, -16
	.cfi_offset 24, -8
	add	x24, sp, 40
	ldr	x1, [x0]
	str	x1, [sp, 40]
	mov	x1, 0
	bl	getint
	mov	w20, w0
	bl	getint
	mov	w22, w0
	bl	getint
	mov	w23, w0
	bl	getint
	mov	w21, w0
	.p2align 3,,7
.L13:
	bl	getint
	str	w0, [x19], 4
	cmp	x24, x19
	bne	.L13
	mov	w0, 0
	cbnz	w20, .L14
	cmp	w22, 0
	cset	w0, ne
.L14:
	cbz	w23, .L15
	sdiv	w1, w0, w23
	msub	w0, w1, w23, w0
.L15:
	ldp	w6, w8, [sp, 8]
	add	w3, w0, w21
	mov	w2, 0
	ldp	w0, w10, [sp]
	cbnz	w8, .L16
	cmp	w6, 0
	cset	w2, ne
.L16:
	ldp	w1, w11, [sp, 16]
	ldp	w5, w4, [sp, 24]
	cmp	w11, 0
	csel	w7, w1, wzr, ne
	cmp	w10, 0
	csel	w2, w2, w7, ne
	add	w2, w5, w2
	add	w2, w2, 1
	cbz	w4, .L19
	sdiv	w7, w2, w4
	msub	w2, w7, w4, w2
.L19:
	ldp	w12, w7, [sp, 32]
	cmp	w7, 0
	cinc	w9, w12, eq
	cmn	w3, #1
	sub	w3, w9, w20
	madd	w2, w3, w2, w2
	csel	w2, w2, w0, eq
	cmp	w23, 0
	cset	w3, eq
	cbz	w21, .L22
	add	w21, w21, w3
	adds	w21, w21, 1
	beq	.L23
.L28:
	sdiv	w3, w22, w21
	msub	w22, w3, w21, w22
.L23:
	add	w2, w22, w2
	sub	w0, w0, w10
	madd	w2, w2, w0, w0
	cbz	w6, .L24
	sdiv	w0, w2, w6
	msub	w2, w0, w6, w2
.L24:
	sub	w1, w1, w11
	add	w1, w1, 1
	cbz	w5, .L25
	sdiv	w0, w1, w5
	msub	w1, w0, w5, w1
.L25:
	cmp	w12, 0
	neg	w0, w7
	cset	w3, eq
	sub	w4, w4, w3
	mul	w1, w1, w4
	cbz	w7, .L27
	sdiv	w3, w1, w0
	msub	w1, w3, w0, w1
.L27:
	add	w0, w20, w1
	adrp	x1, :got:__stack_chk_guard
	add	w0, w0, 1
	ldr	x1, [x1, #:got_lo12:__stack_chk_guard]
	sub	w0, w8, w0
	mul	w0, w0, w2
	ldr	x3, [sp, 40]
	ldr	x2, [x1]
	subs	x3, x3, x2
	mov	x2, 0
	bne	.L56
	ldp	x29, x30, [sp, 48]
	ldp	x19, x20, [sp, 64]
	ldp	x21, x22, [sp, 80]
	ldp	x23, x24, [sp, 96]
	add	sp, sp, 112
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L22:
	.cfi_restore_state
	add	w21, w3, 1
	b	.L28
.L56:
	bl	__stack_chk_fail
	.cfi_endproc
.LFE7:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
