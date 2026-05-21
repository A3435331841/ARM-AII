	.arch armv8-a
	.file	"93_nested_calls.cpp"
	.text
	.align	2
	.global	_Z5func1iii
	.type	_Z5func1iii, %function
_Z5func1iii:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	w0, [sp, 28]
	str	w1, [sp, 24]
	str	w2, [sp, 20]
	ldr	w0, [sp, 20]
	cmp	w0, 0
	bne	.L2
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 24]
	mul	w0, w1, w0
	b	.L3
.L2:
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 20]
	sub	w0, w1, w0
	mov	w2, 0
	mov	w1, w0
	ldr	w0, [sp, 28]
	bl	_Z5func1iii
	nop
.L3:
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z5func1iii, .-_Z5func1iii
	.align	2
	.global	_Z5func2ii
	.type	_Z5func2ii, %function
_Z5func2ii:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	w0, [sp, 28]
	str	w1, [sp, 24]
	ldr	w0, [sp, 24]
	cmp	w0, 0
	beq	.L5
	ldr	w0, [sp, 28]
	ldr	w1, [sp, 24]
	sdiv	w2, w0, w1
	ldr	w1, [sp, 24]
	mul	w1, w2, w1
	sub	w0, w0, w1
	mov	w1, 0
	bl	_Z5func2ii
	b	.L6
.L5:
	ldr	w0, [sp, 28]
.L6:
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z5func2ii, .-_Z5func2ii
	.align	2
	.global	_Z5func3ii
	.type	_Z5func3ii, %function
_Z5func3ii:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	w0, [sp, 28]
	str	w1, [sp, 24]
	ldr	w0, [sp, 24]
	cmp	w0, 0
	bne	.L8
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	b	.L9
.L8:
	ldr	w1, [sp, 28]
	ldr	w0, [sp, 24]
	add	w0, w1, w0
	mov	w1, 0
	bl	_Z5func3ii
	nop
.L9:
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z5func3ii, .-_Z5func3ii
	.align	2
	.global	_Z5func4iii
	.type	_Z5func4iii, %function
_Z5func4iii:
.LFB3:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	str	w1, [sp, 8]
	str	w2, [sp, 4]
	ldr	w0, [sp, 12]
	cmp	w0, 0
	beq	.L11
	ldr	w0, [sp, 8]
	b	.L12
.L11:
	ldr	w0, [sp, 4]
.L12:
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	_Z5func4iii, .-_Z5func4iii
	.align	2
	.global	_Z5func5i
	.type	_Z5func5i, %function
_Z5func5i:
.LFB4:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	ldr	w0, [sp, 12]
	neg	w0, w0
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE4:
	.size	_Z5func5i, .-_Z5func5i
	.align	2
	.global	_Z5func6ii
	.type	_Z5func6ii, %function
_Z5func6ii:
.LFB5:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	str	w1, [sp, 8]
	ldr	w0, [sp, 12]
	cmp	w0, 0
	beq	.L16
	ldr	w0, [sp, 8]
	cmp	w0, 0
	beq	.L16
	mov	w0, 1
	b	.L17
.L16:
	mov	w0, 0
.L17:
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE5:
	.size	_Z5func6ii, .-_Z5func6ii
	.align	2
	.global	_Z5func7i
	.type	_Z5func7i, %function
_Z5func7i:
.LFB6:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	ldr	w0, [sp, 12]
	cmp	w0, 0
	bne	.L19
	mov	w0, 1
	b	.L20
.L19:
	mov	w0, 0
.L20:
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE6:
	.size	_Z5func7i, .-_Z5func7i
	.align	2
	.global	main
	.type	main, %function
main:
.LFB7:
	.cfi_startproc
	sub	sp, sp, #144
	.cfi_def_cfa_offset 144
	stp	x29, x30, [sp, 80]
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	add	x29, sp, 80
	stp	x19, x20, [sp, 96]
	stp	x21, x22, [sp, 112]
	str	x23, [sp, 128]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	.cfi_offset 23, -16
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 72]
	mov	x1, 0
	bl	getint
	str	w0, [sp, 12]
	bl	getint
	str	w0, [sp, 16]
	bl	getint
	str	w0, [sp, 20]
	bl	getint
	str	w0, [sp, 24]
	str	wzr, [sp, 8]
	b	.L22
.L23:
	bl	getint
	mov	w2, w0
	ldrsw	x0, [sp, 8]
	lsl	x0, x0, 2
	add	x1, sp, 32
	str	w2, [x1, x0]
	ldr	w0, [sp, 8]
	add	w0, w0, 1
	str	w0, [sp, 8]
.L22:
	ldr	w0, [sp, 8]
	cmp	w0, 9
	ble	.L23
	ldr	w0, [sp, 12]
	bl	_Z5func7i
	mov	w19, w0
	ldr	w0, [sp, 16]
	bl	_Z5func5i
	mov	w1, w0
	mov	w0, w19
	bl	_Z5func6ii
	ldr	w1, [sp, 20]
	bl	_Z5func2ii
	ldr	w1, [sp, 24]
	bl	_Z5func3ii
	bl	_Z5func5i
	mov	w21, w0
	ldr	w19, [sp, 32]
	ldr	w0, [sp, 36]
	bl	_Z5func5i
	mov	w22, w0
	ldr	w20, [sp, 40]
	ldr	w0, [sp, 44]
	bl	_Z5func7i
	mov	w1, w0
	mov	w0, w20
	bl	_Z5func6ii
	mov	w23, w0
	ldr	w20, [sp, 48]
	ldr	w0, [sp, 52]
	bl	_Z5func7i
	mov	w1, w0
	mov	w0, w20
	bl	_Z5func2ii
	mov	w2, w0
	mov	w1, w23
	mov	w0, w22
	bl	_Z5func4iii
	mov	w2, w0
	ldr	w0, [sp, 56]
	mov	w1, w0
	mov	w0, w2
	bl	_Z5func3ii
	mov	w2, w0
	ldr	w0, [sp, 60]
	mov	w1, w0
	mov	w0, w2
	bl	_Z5func2ii
	mov	w22, w0
	ldr	w20, [sp, 64]
	ldr	w0, [sp, 68]
	bl	_Z5func7i
	mov	w1, w0
	mov	w0, w20
	bl	_Z5func3ii
	ldr	w2, [sp, 12]
	mov	w1, w0
	mov	w0, w22
	bl	_Z5func1iii
	mov	w2, w0
	mov	w1, w19
	mov	w0, w21
	bl	_Z5func4iii
	mov	w19, w0
	ldr	w0, [sp, 20]
	bl	_Z5func7i
	ldr	w1, [sp, 24]
	bl	_Z5func3ii
	mov	w1, w0
	ldr	w0, [sp, 16]
	bl	_Z5func2ii
	mov	w1, w0
	mov	w0, w19
	bl	_Z5func3ii
	mov	w3, w0
	ldr	w0, [sp, 32]
	ldr	w1, [sp, 36]
	mov	w2, w1
	mov	w1, w0
	mov	w0, w3
	bl	_Z5func1iii
	mov	w2, w0
	ldr	w0, [sp, 40]
	mov	w1, w0
	mov	w0, w2
	bl	_Z5func2ii
	mov	w21, w0
	ldr	w19, [sp, 44]
	ldr	w20, [sp, 48]
	ldr	w0, [sp, 52]
	bl	_Z5func5i
	mov	w1, w0
	mov	w0, w20
	bl	_Z5func3ii
	mov	w20, w0
	ldr	w0, [sp, 56]
	bl	_Z5func5i
	mov	w1, w0
	mov	w0, w20
	bl	_Z5func2ii
	mov	w22, w0
	ldr	w20, [sp, 60]
	ldr	w0, [sp, 64]
	bl	_Z5func7i
	mov	w2, w0
	mov	w1, w20
	mov	w0, w22
	bl	_Z5func1iii
	mov	w20, w0
	ldr	w0, [sp, 68]
	bl	_Z5func5i
	mov	w1, w0
	mov	w0, w20
	bl	_Z5func2ii
	ldr	w1, [sp, 12]
	bl	_Z5func3ii
	mov	w2, w0
	mov	w1, w19
	mov	w0, w21
	bl	_Z5func1iii
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	mov	w1, w0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 72]
	ldr	x2, [x0]
	subs	x3, x3, x2
	mov	x2, 0
	beq	.L25
	bl	__stack_chk_fail
.L25:
	mov	w0, w1
	ldp	x19, x20, [sp, 96]
	ldp	x21, x22, [sp, 112]
	ldr	x23, [sp, 128]
	ldp	x29, x30, [sp, 80]
	add	sp, sp, 144
	.cfi_restore 29
	.cfi_restore 30
	.cfi_restore 23
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE7:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
