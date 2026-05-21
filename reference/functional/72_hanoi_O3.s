	.arch armv8-a
	.file	"72_hanoi.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z4moveii
	.type	_Z4moveii, %function
_Z4moveii:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	x19, [sp, 16]
	.cfi_offset 19, -16
	mov	w19, w1
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, w19
	bl	putint
	mov	w0, 44
	bl	putch
	ldr	x19, [sp, 16]
	mov	w0, 32
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	b	putch
	.cfi_endproc
.LFE0:
	.size	_Z4moveii, .-_Z4moveii
	.align	2
	.p2align 4,,11
	.global	_Z5hanoiiiii
	.type	_Z5hanoiiiii, %function
_Z5hanoiiiii:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -208]!
	.cfi_def_cfa_offset 208
	.cfi_offset 29, -208
	.cfi_offset 30, -200
	mov	x29, sp
	stp	x27, x28, [sp, 80]
	.cfi_offset 27, -128
	.cfi_offset 28, -120
	mov	w28, w1
	str	w2, [sp, 108]
	str	w3, [sp, 144]
	cmp	w0, 1
	beq	.L16
	stp	x19, x20, [sp, 16]
	.cfi_offset 20, -184
	.cfi_offset 19, -192
	cmp	w0, 2
	beq	.L6
	ldr	w1, [sp, 108]
	sub	w0, w0, #2
	str	w28, [sp, 108]
	str	w1, [sp, 132]
	str	w0, [sp, 180]
	cmp	w0, 1
	beq	.L25
.L70:
	ldr	w1, [sp, 108]
	sub	w0, w0, #1
	ldr	w27, [sp, 144]
	stp	x21, x22, [sp, 32]
	.cfi_offset 22, -168
	.cfi_offset 21, -176
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -152
	.cfi_offset 23, -160
	stp	x25, x26, [sp, 64]
	.cfi_offset 26, -136
	.cfi_offset 25, -144
	str	w1, [sp, 120]
	str	w27, [sp, 136]
	str	w0, [sp, 160]
	str	w0, [sp, 176]
	cmp	w0, 1
	beq	.L26
.L69:
	ldr	w1, [sp, 120]
	sub	w0, w0, #1
	ldr	w27, [sp, 132]
	str	w1, [sp, 116]
	str	w27, [sp, 140]
	str	w0, [sp, 164]
	str	w0, [sp, 188]
	cmp	w0, 1
	beq	.L27
.L68:
	ldr	w27, [sp, 136]
	sub	w0, w0, #1
	ldr	w1, [sp, 116]
	mov	w28, w27
	str	w1, [sp, 112]
	str	w0, [sp, 168]
.L20:
	str	w0, [sp, 184]
	cmp	w0, 1
	beq	.L28
	sub	w0, w0, #1
	str	w0, [sp, 172]
	mov	w21, w0
	ldr	w27, [sp, 112]
	ldr	w26, [sp, 140]
	mov	w25, w21
	cmp	w21, 1
	beq	.L29
.L65:
	sub	w0, w21, #1
	mov	w19, w28
	mov	w21, w0
	mov	w20, w27
	str	w0, [sp, 124]
	stp	w27, w28, [sp, 148]
	str	w25, [sp, 156]
.L22:
	mov	w24, w21
	cmp	w21, 1
	beq	.L30
	sub	w0, w21, #1
	mov	w28, w24
	mov	w24, w0
	str	w0, [sp, 128]
	stp	w20, w26, [sp, 192]
	mov	w21, w20
	mov	w27, w26
	mov	w20, w24
	cmp	w24, 1
	beq	.L31
.L67:
	mov	w25, w24
	mov	w23, w19
	mov	w22, w21
	str	w19, [sp, 200]
.L23:
	mov	w0, w20
	mov	w26, w27
	mov	w19, w22
	mov	w20, w25
	mov	w4, w0
.L15:
	mov	w3, w26
	mov	w2, w23
	mov	w1, w19
	sub	w20, w20, #1
	mov	w0, w20
	str	w4, [sp, 204]
	bl	_Z5hanoiiiii
	mov	w0, w19
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, w23
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	ldr	w4, [sp, 204]
	mov	w0, w19
	cmp	w20, 1
	beq	.L14
	mov	w19, w26
	mov	w26, w0
	b	.L15
.L30:
	mov	w21, w26
	mov	w27, w20
	str	wzr, [sp, 128]
.L12:
	mov	w0, w27
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, w21
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w0, w27
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, w19
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w0, w21
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, w19
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w0, w20
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, w26
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	ldr	w21, [sp, 128]
	cmp	w24, 1
	beq	.L62
	mov	w0, w20
	mov	w20, w19
	mov	w19, w0
	b	.L22
.L62:
	ldp	w27, w28, [sp, 148]
	ldr	w25, [sp, 156]
.L11:
	mov	w0, w19
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, w20
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w0, w19
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, w26
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w0, w20
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, w26
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w0, w27
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, w28
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	ldr	w21, [sp, 124]
	cmp	w25, 1
	beq	.L10
	mov	w0, w27
	mov	w25, w21
	mov	w27, w26
	mov	w26, w0
	cmp	w21, 1
	bne	.L65
.L29:
	mov	w20, w28
	mov	w19, w27
	str	wzr, [sp, 124]
	b	.L11
	.p2align 2,,3
.L14:
	mov	w20, w4
	mov	w0, w26
	bl	putint
	sub	w25, w25, #1
	mov	w0, 32
	bl	putch
	mov	w0, w23
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w0, w22
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, w27
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	cmp	w25, 1
	beq	.L66
	mov	w0, w22
	mov	w22, w23
	mov	w23, w0
	b	.L23
	.p2align 2,,3
.L66:
	ldr	w19, [sp, 200]
.L13:
	mov	w0, w23
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, w22
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w0, w23
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, w27
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w0, w22
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, w27
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w0, w21
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, w19
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	sub	w24, w24, #1
	cmp	w20, 1
	beq	.L63
	mov	w0, w21
	mov	w20, w24
	mov	w21, w27
	mov	w27, w0
	cmp	w24, 1
	bne	.L67
.L31:
	mov	w22, w19
	mov	w23, w21
	b	.L13
.L28:
	ldr	w26, [sp, 112]
	ldr	w27, [sp, 140]
	str	wzr, [sp, 172]
.L10:
	mov	w0, w26
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, w27
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w0, w26
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, w28
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w0, w27
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, w28
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	ldr	w19, [sp, 112]
	mov	w0, w19
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	w0, [sp, 140]
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	ldr	w1, [sp, 184]
	ldr	w0, [sp, 172]
	cmp	w1, 1
	beq	.L60
	str	w28, [sp, 112]
	mov	w28, w19
	b	.L20
	.p2align 2,,3
.L63:
	ldp	w20, w26, [sp, 192]
	mov	w24, w28
	b	.L12
.L60:
	mov	w27, w28
.L9:
	mov	w0, w27
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	w20, [sp, 112]
	mov	w0, w20
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w0, w27
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	w19, [sp, 140]
	mov	w0, w19
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w0, w20
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, w19
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	ldr	w20, [sp, 116]
	mov	w0, w20
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	w0, [sp, 136]
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	ldr	w1, [sp, 188]
	ldr	w0, [sp, 168]
	cmp	w1, 1
	beq	.L59
	str	w19, [sp, 116]
	str	w20, [sp, 140]
	str	w0, [sp, 188]
	cmp	w0, 1
	bne	.L68
.L27:
	ldr	w0, [sp, 136]
	ldr	w27, [sp, 116]
	str	w0, [sp, 112]
	str	wzr, [sp, 168]
	b	.L9
.L59:
	ldr	w27, [sp, 140]
.L8:
	mov	w0, w27
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	w20, [sp, 116]
	mov	w0, w20
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w0, w27
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	w19, [sp, 136]
	mov	w0, w19
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w0, w20
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, w19
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	ldr	w20, [sp, 120]
	mov	w0, w20
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	w0, [sp, 132]
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	ldr	w1, [sp, 176]
	ldr	w0, [sp, 164]
	cmp	w1, 1
	beq	.L58
	str	w19, [sp, 120]
	str	w20, [sp, 136]
	str	w0, [sp, 176]
	cmp	w0, 1
	bne	.L69
.L26:
	ldr	w0, [sp, 132]
	ldr	w27, [sp, 120]
	str	w0, [sp, 116]
	str	wzr, [sp, 164]
	b	.L8
.L57:
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 25
	.cfi_restore 26
	ldr	w28, [sp, 132]
.L6:
	mov	w0, w28
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	w19, [sp, 108]
	mov	w0, w19
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w0, w28
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	w0, [sp, 144]
	mov	w28, w19
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
.L16:
	mov	w0, w28
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	w0, [sp, 144]
	bl	putint
	mov	w0, 44
	bl	putch
	ldp	x27, x28, [sp, 80]
	mov	w0, 32
	ldp	x29, x30, [sp], 208
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 27
	.cfi_restore 28
	.cfi_def_cfa_offset 0
	b	putch
.L58:
	.cfi_def_cfa_offset 208
	.cfi_offset 19, -192
	.cfi_offset 20, -184
	.cfi_offset 21, -176
	.cfi_offset 22, -168
	.cfi_offset 23, -160
	.cfi_offset 24, -152
	.cfi_offset 25, -144
	.cfi_offset 26, -136
	.cfi_offset 27, -128
	.cfi_offset 28, -120
	.cfi_offset 29, -208
	.cfi_offset 30, -200
	ldp	x21, x22, [sp, 32]
	.cfi_restore 22
	.cfi_restore 21
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
	ldp	x25, x26, [sp, 64]
	.cfi_restore 26
	.cfi_restore 25
	ldr	w27, [sp, 136]
.L7:
	mov	w0, w27
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	w20, [sp, 120]
	mov	w0, w20
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w0, w27
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	w19, [sp, 132]
	mov	w0, w19
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w0, w20
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, w19
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	ldr	w20, [sp, 108]
	mov	w0, w20
	bl	putint
	mov	w0, 32
	bl	putch
	ldr	w0, [sp, 144]
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	ldr	w1, [sp, 180]
	ldr	w0, [sp, 160]
	cmp	w1, 1
	beq	.L57
	str	w19, [sp, 108]
	str	w20, [sp, 132]
	str	w0, [sp, 180]
	cmp	w0, 1
	bne	.L70
.L25:
	ldr	w0, [sp, 144]
	ldr	w27, [sp, 108]
	str	w0, [sp, 120]
	str	wzr, [sp, 160]
	b	.L7
	.cfi_endproc
.LFE1:
	.size	_Z5hanoiiiii, .-_Z5hanoiiiii
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -80]!
	.cfi_def_cfa_offset 80
	.cfi_offset 29, -80
	.cfi_offset 30, -72
	mov	x29, sp
	bl	getint
	cmp	w0, 0
	ble	.L82
	str	x25, [sp, 64]
	.cfi_offset 25, -16
	mov	w25, w0
	stp	x19, x20, [sp, 16]
	.cfi_offset 20, -56
	.cfi_offset 19, -64
	stp	x21, x22, [sp, 32]
	.cfi_offset 22, -40
	.cfi_offset 21, -48
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -24
	.cfi_offset 23, -32
	.p2align 3,,7
.L74:
	bl	getint
	mov	w23, w0
	cmp	w0, 1
	beq	.L78
	sub	w22, w0, #1
	mov	w23, 2
	cmp	w22, 1
	beq	.L75
	mov	w24, w22
	mov	w22, w23
	mov	w23, 1
.L79:
	mov	w19, w24
	mov	w20, w23
	mov	w21, 3
.L77:
	mov	w1, w20
	mov	w3, w21
	mov	w2, w22
	sub	w19, w19, #1
	mov	w0, w19
	bl	_Z5hanoiiiii
	mov	w0, w20
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, w22
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w1, w20
	cmp	w19, 1
	beq	.L76
	mov	w20, w21
	mov	w21, w1
	b	.L77
	.p2align 2,,3
.L76:
	mov	w0, w21
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, w22
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w0, w23
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, 3
	bl	putint
	mov	w0, 44
	bl	putch
	sub	w24, w24, #1
	mov	w0, 32
	bl	putch
	cmp	w24, 1
	beq	.L75
	mov	w1, w23
	mov	w23, w22
	mov	w22, w1
	b	.L79
	.p2align 2,,3
.L75:
	mov	w0, w22
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, w23
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w0, w22
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, 3
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
.L78:
	mov	w0, w23
	bl	putint
	mov	w0, 32
	bl	putch
	mov	w0, 3
	bl	putint
	mov	w0, 44
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w0, 10
	bl	putch
	subs	w25, w25, #1
	bne	.L74
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
	ldp	x21, x22, [sp, 32]
	.cfi_restore 22
	.cfi_restore 21
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
	ldr	x25, [sp, 64]
	.cfi_restore 25
.L82:
	mov	w0, 0
	ldp	x29, x30, [sp], 80
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
