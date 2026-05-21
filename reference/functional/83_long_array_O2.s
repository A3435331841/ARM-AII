	.arch armv8-a
	.file	"83_long_array.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z10long_arrayi
	.type	_Z10long_arrayi, %function
_Z10long_arrayi:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -96]!
	.cfi_def_cfa_offset 96
	.cfi_offset 29, -96
	.cfi_offset 30, -88
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	stp	x21, x22, [sp, 32]
	stp	x23, x24, [sp, 48]
	stp	x25, x26, [sp, 64]
	stp	x27, x28, [sp, 80]
	sub	sp, sp, #65536
	.cfi_def_cfa_offset 65632
	.cfi_offset 19, -80
	.cfi_offset 20, -72
	.cfi_offset 21, -64
	.cfi_offset 22, -56
	.cfi_offset 23, -48
	.cfi_offset 24, -40
	.cfi_offset 25, -32
	.cfi_offset 26, -24
	.cfi_offset 27, -16
	.cfi_offset 28, -8
	str	xzr, [sp, 1024]
	mov	x13, 54480
	sub	sp, sp, x13
	.cfi_def_cfa_offset 120112
	str	xzr, [sp, 1024]
	adrp	x1, :got:__stack_chk_guard
	add	x20, sp, 8
	add	x4, sp, 114688
	ldr	x1, [x1, #:got_lo12:__stack_chk_guard]
	mov	w5, 52429
	mov	x3, x20
	mov	w21, w0
	mov	w2, 0
	ldr	x0, [x1]
	str	x0, [x4, 5320]
	mov	x0, 0
	movk	w5, 0xcccc, lsl 16
	mov	w4, 10000
	.p2align 3,,7
.L2:
	mul	w0, w2, w2
	add	w2, w2, 1
	umull	x1, w0, w5
	lsr	x1, x1, 35
	add	w1, w1, w1, lsl 2
	sub	w1, w0, w1, lsl 1
	str	w1, [x3], 4
	cmp	w2, w4
	bne	.L2
	mov	x4, 40008
	mov	w5, 52429
	add	x22, sp, x4
	mov	x0, 1
	movk	w5, 0xcccc, lsl 16
	mov	x4, 10001
	.p2align 3,,7
.L3:
	lsl	x1, x0, 2
	add	x0, x0, 1
	add	x2, x20, x1
	add	x3, x22, x1
	ldr	w2, [x2, -4]
	mul	w2, w2, w2
	umull	x1, w2, w5
	lsr	x1, x1, 35
	add	w1, w1, w1, lsl 2
	sub	w1, w2, w1, lsl 1
	str	w1, [x3, -4]
	cmp	x0, x4
	bne	.L3
	add	x24, sp, 77824
	mov	w7, 34079
	add	x24, x24, 2184
	mov	x0, 1
	movk	w7, 0x51eb, lsl 16
	mov	w6, 100
	mov	x5, 10001
	.p2align 3,,7
.L4:
	lsl	x1, x0, 2
	add	x0, x0, 1
	add	x3, x22, x1
	add	x4, x20, x1
	add	x2, x24, x1
	ldr	w3, [x3, -4]
	ldr	w4, [x4, -4]
	mul	w3, w3, w3
	umull	x1, w3, w7
	lsr	x1, x1, 37
	msub	w1, w1, w6, w3
	add	w1, w1, w4
	str	w1, [x2, -4]
	cmp	x0, x5
	bne	.L4
	mov	w28, 27117
	mov	w27, 34452
	mov	x3, 40000
	mov	x26, 1
	add	x23, x20, x3
	mov	w25, 0
	mov	w19, 0
	movk	w28, 0x53e5, lsl 16
	movk	w27, 0x1, lsl 16
	b	.L12
	.p2align 2,,3
.L13:
	add	w25, w25, 1
	add	x26, x26, 1
.L12:
	cmp	w25, 9
	bls	.L23
	cmp	w25, 19
	ble	.L24
	cmp	w25, 29
	ble	.L25
	add	x0, x24, x26, lsl 2
	mov	x2, 10000
	ldr	w1, [x0, -4]
	madd	w1, w21, w1, w19
	smull	x19, w1, w28
	asr	x19, x19, 47
	sub	w19, w19, w1, asr 31
	msub	w19, w19, w27, w1
	cmp	x26, x2
	bne	.L13
	adrp	x0, :got:__stack_chk_guard
	add	x2, sp, 114688
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [x2, 5320]
	ldr	x1, [x0]
	subs	x3, x3, x1
	mov	x1, 0
	bne	.L26
	add	sp, sp, 1232
	.cfi_remember_state
	.cfi_def_cfa_offset 118880
	add	sp, sp, 118784
	.cfi_def_cfa_offset 96
	mov	w0, w19
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x25, x26, [sp, 64]
	ldp	x27, x28, [sp, 80]
	ldp	x29, x30, [sp], 96
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 27
	.cfi_restore 28
	.cfi_restore 25
	.cfi_restore 26
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L25:
	.cfi_restore_state
	add	x1, x22, x26, lsl 2
	mov	x0, 20000
	add	x0, x20, x0
	ldr	w2, [x1, -4]
	.p2align 3,,7
.L10:
	ldr	w1, [x0], 4
	add	w19, w2, w19
	sub	w19, w19, w1
	cmp	x23, x0
	bne	.L10
	mov	w0, w19
	bl	putint
	b	.L13
.L24:
	add	x1, x24, x26, lsl 2
	mov	x2, 20000
	add	x0, x20, x2
	ldr	w2, [x1, -4]
	.p2align 3,,7
.L8:
	ldr	w1, [x0], 4
	add	w19, w2, w19
	sub	w19, w19, w1
	cmp	x23, x0
	bne	.L8
	mov	w0, w19
	bl	putint
	b	.L13
.L23:
	add	x0, x24, x26, lsl 2
	mov	w2, 3835
	movk	w2, 0x312a, lsl 16
	mov	w1, 1333
	ldr	w0, [x0, -4]
	add	w0, w19, w0
	smull	x19, w0, w2
	asr	x19, x19, 40
	sub	w19, w19, w0, asr 31
	msub	w19, w19, w1, w0
	mov	w0, w19
	bl	putint
	b	.L13
.L26:
	bl	__stack_chk_fail
	.cfi_endproc
.LFE0:
	.size	_Z10long_arrayi, .-_Z10long_arrayi
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	mov	w0, 9
	b	_Z10long_arrayi
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
