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
	mov	x13, 54496
	sub	sp, sp, x13
	.cfi_def_cfa_offset 120128
	str	xzr, [sp, 1024]
	adrp	x1, :got:__stack_chk_guard
	add	x3, sp, 114688
	mov	w22, w0
	ldr	x1, [x1, #:got_lo12:__stack_chk_guard]
	adrp	x0, .LC0
	add	x3, x3, 16
	add	x4, sp, 16
	ldr	q2, [x0, #:lo12:.LC0]
	ldr	x0, [x1]
	str	x0, [x3, 5320]
	mov	x0, 0
	adrp	x0, .LC1
	mov	x3, 40000
	movi	v6.4s, 0x4
	mov	x2, x4
	movi	v5.4s, 0xa
	add	x28, x4, x3
	ldr	q3, [x0, #:lo12:.LC1]
	mov	x0, x4
	.p2align 3,,7
.L2:
	mov	v0.16b, v2.16b
	add	v2.4s, v2.4s, v6.4s
	mul	v0.4s, v0.4s, v0.4s
	smull	v1.2d, v0.2s, v3.2s
	smull2	v4.2d, v0.4s, v3.4s
	uzp2	v1.4s, v1.4s, v4.4s
	sshr	v1.4s, v1.4s, 2
	mls	v0.4s, v1.4s, v5.4s
	str	q0, [x0], 16
	cmp	x0, x28
	bne	.L2
	adrp	x0, .LC1
	mov	x3, x28
	movi	v4.4s, 0xa
	mov	x1, x4
	ldr	q2, [x0, #:lo12:.LC1]
	mov	x0, x28
	.p2align 3,,7
.L3:
	ldr	q0, [x1], 16
	mul	v0.4s, v0.4s, v0.4s
	smull	v1.2d, v0.2s, v2.2s
	smull2	v3.2d, v0.4s, v2.4s
	uzp2	v1.4s, v1.4s, v3.4s
	sshr	v1.4s, v1.4s, 2
	mls	v0.4s, v1.4s, v4.4s
	str	q0, [x3], 16
	cmp	x1, x28
	bne	.L3
	mov	x1, 40000
	add	x24, sp, 77824
	add	x3, x28, x1
	adrp	x1, .LC2
	movi	v5.4s, 0x64
	add	x24, x24, 2192
	ldr	q2, [x1, #:lo12:.LC2]
	mov	x1, x24
	.p2align 3,,7
.L4:
	ldr	q0, [x0], 16
	ldr	q3, [x2], 16
	mul	v0.4s, v0.4s, v0.4s
	smull	v1.2d, v0.2s, v2.2s
	smull2	v4.2d, v0.4s, v2.4s
	uzp2	v1.4s, v1.4s, v4.4s
	sshr	v1.4s, v1.4s, 5
	mls	v0.4s, v1.4s, v5.4s
	add	v0.4s, v0.4s, v3.4s
	str	q0, [x1], 16
	cmp	x0, x3
	bne	.L4
	mov	w27, 27117
	mov	w26, 34452
	mov	x21, 1
	mov	w20, 0
	mov	w19, 0
	movk	w27, 0x53e5, lsl 16
	movk	w26, 0x1, lsl 16
	mov	x25, 10000
	mov	x23, 20000
	b	.L12
	.p2align 2,,3
.L13:
	add	w20, w20, 1
	add	x21, x21, 1
.L12:
	cmp	w20, 9
	bls	.L23
	cmp	w20, 19
	ble	.L24
	cmp	w20, 29
	ble	.L25
	add	x1, x24, x21, lsl 2
	ldr	w1, [x1, -4]
	madd	w1, w22, w1, w19
	smull	x19, w1, w27
	asr	x19, x19, 47
	sub	w19, w19, w1, asr 31
	msub	w19, w19, w26, w1
	cmp	x21, x25
	bne	.L13
	adrp	x0, :got:__stack_chk_guard
	add	x2, sp, 114688
	add	x2, x2, 16
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [x2, 5320]
	ldr	x1, [x0]
	subs	x3, x3, x1
	mov	x1, 0
	bne	.L26
	add	sp, sp, 1248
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
	add	x1, x28, x21, lsl 2
	add	x0, x4, x23
	movi	v0.4s, 0
	ldr	s2, [x1, -4]
	dup	v2.4s, v2.s[0]
	.p2align 3,,7
.L10:
	add	v0.4s, v2.4s, v0.4s
	ldr	q1, [x0], 16
	sub	v0.4s, v0.4s, v1.4s
	cmp	x0, x28
	bne	.L10
	addv	s0, v0.4s
	str	x4, [sp, 8]
	fmov	w0, s0
	add	w19, w19, w0
	mov	w0, w19
	bl	putint
	ldr	x4, [sp, 8]
	b	.L13
.L24:
	add	x1, x24, x21, lsl 2
	add	x0, x4, x23
	movi	v0.4s, 0
	ldr	s2, [x1, -4]
	dup	v2.4s, v2.s[0]
	.p2align 3,,7
.L8:
	add	v0.4s, v2.4s, v0.4s
	ldr	q1, [x0], 16
	sub	v0.4s, v0.4s, v1.4s
	cmp	x0, x28
	bne	.L8
	addv	s0, v0.4s
	str	x4, [sp, 8]
	fmov	w0, s0
	add	w19, w19, w0
	mov	w0, w19
	bl	putint
	ldr	x4, [sp, 8]
	b	.L13
.L23:
	add	x0, x24, x21, lsl 2
	mov	w2, 3835
	movk	w2, 0x312a, lsl 16
	mov	w1, 1333
	str	x4, [sp, 8]
	ldr	w0, [x0, -4]
	add	w0, w19, w0
	smull	x19, w0, w2
	asr	x19, x19, 40
	sub	w19, w19, w0, asr 31
	msub	w19, w19, w1, w0
	mov	w0, w19
	bl	putint
	ldr	x4, [sp, 8]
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
	.section	.rodata.cst16,"aM",@progbits,16
	.align	4
.LC0:
	.word	0
	.word	1
	.word	2
	.word	3
	.align	4
.LC1:
	.word	1717986919
	.word	1717986919
	.word	1717986919
	.word	1717986919
	.align	4
.LC2:
	.word	1374389535
	.word	1374389535
	.word	1374389535
	.word	1374389535
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
