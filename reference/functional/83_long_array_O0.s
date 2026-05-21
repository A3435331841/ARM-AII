	.arch armv8-a
	.file	"83_long_array.cpp"
	.text
	.section	.rodata
	.align	2
	.type	_ZL1N, %object
	.size	_ZL1N, 4
_ZL1N:
	.word	10000
	.text
	.align	2
	.global	_Z10long_arrayi
	.type	_Z10long_arrayi, %function
_Z10long_arrayi:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	sub	sp, sp, #65536
	.cfi_def_cfa_offset 65552
	str	xzr, [sp, 1024]
	mov	x13, 54512
	sub	sp, sp, x13
	.cfi_def_cfa_offset 120064
	str	xzr, [sp, 1024]
	str	w0, [sp, 12]
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	add	x1, sp, 114688
	ldr	x2, [x0]
	str	x2, [x1, 5352]
	mov	x2, 0
	str	wzr, [sp, 24]
	b	.L2
.L3:
	ldr	w0, [sp, 24]
	mul	w2, w0, w0
	mov	w0, 26215
	movk	w0, 0x6666, lsl 16
	smull	x0, w2, w0
	lsr	x0, x0, 32
	asr	w1, w0, 2
	asr	w0, w2, 31
	sub	w1, w1, w0
	mov	w0, w1
	lsl	w0, w0, 2
	add	w0, w0, w1
	lsl	w0, w0, 1
	sub	w1, w2, w0
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	add	x2, sp, 40
	str	w1, [x2, x0]
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L2:
	ldr	w1, [sp, 24]
	mov	w0, 9999
	cmp	w1, w0
	ble	.L3
	str	wzr, [sp, 24]
	b	.L4
.L5:
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	add	x1, sp, 40
	ldr	w1, [x1, x0]
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	add	x2, sp, 40
	ldr	w0, [x2, x0]
	mul	w2, w1, w0
	mov	w0, 26215
	movk	w0, 0x6666, lsl 16
	smull	x0, w2, w0
	lsr	x0, x0, 32
	asr	w1, w0, 2
	asr	w0, w2, 31
	sub	w1, w1, w0
	mov	w0, w1
	lsl	w0, w0, 2
	add	w0, w0, w1
	lsl	w0, w0, 1
	sub	w1, w2, w0
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	add	x2, sp, 36864
	add	x2, x2, 3176
	str	w1, [x2, x0]
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L4:
	ldr	w1, [sp, 24]
	mov	w0, 9999
	cmp	w1, w0
	ble	.L5
	str	wzr, [sp, 24]
	b	.L6
.L7:
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	add	x1, sp, 36864
	add	x1, x1, 3176
	ldr	w1, [x1, x0]
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	add	x2, sp, 36864
	add	x2, x2, 3176
	ldr	w0, [x2, x0]
	mul	w1, w1, w0
	mov	w0, 34079
	movk	w0, 0x51eb, lsl 16
	smull	x0, w1, w0
	lsr	x0, x0, 32
	asr	w2, w0, 5
	asr	w0, w1, 31
	sub	w0, w2, w0
	mov	w2, 100
	mul	w0, w0, w2
	sub	w0, w1, w0
	ldrsw	x1, [sp, 24]
	lsl	x1, x1, 2
	add	x2, sp, 40
	ldr	w1, [x2, x1]
	add	w2, w0, w1
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	add	x1, sp, 77824
	add	x1, x1, 2216
	str	w2, [x1, x0]
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L6:
	ldr	w1, [sp, 24]
	mov	w0, 9999
	cmp	w1, w0
	ble	.L7
	str	wzr, [sp, 28]
	str	wzr, [sp, 24]
	b	.L8
.L18:
	ldr	w0, [sp, 24]
	cmp	w0, 9
	bgt	.L9
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	add	x1, sp, 77824
	add	x1, x1, 2216
	ldr	w1, [x1, x0]
	ldr	w0, [sp, 28]
	add	w0, w1, w0
	mov	w1, 3835
	movk	w1, 0x312a, lsl 16
	smull	x1, w0, w1
	lsr	x1, x1, 32
	asr	w2, w1, 8
	asr	w1, w0, 31
	sub	w2, w2, w1
	mov	w1, 1333
	mul	w1, w2, w1
	sub	w0, w0, w1
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	bl	putint
	b	.L10
.L9:
	ldr	w0, [sp, 24]
	cmp	w0, 19
	bgt	.L11
	mov	w0, 5000
	str	w0, [sp, 32]
	b	.L12
.L13:
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	add	x1, sp, 77824
	add	x1, x1, 2216
	ldr	w1, [x1, x0]
	ldr	w0, [sp, 28]
	add	w1, w1, w0
	ldrsw	x0, [sp, 32]
	lsl	x0, x0, 2
	add	x2, sp, 40
	ldr	w0, [x2, x0]
	sub	w0, w1, w0
	str	w0, [sp, 28]
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L12:
	ldr	w1, [sp, 32]
	mov	w0, 9999
	cmp	w1, w0
	ble	.L13
	ldr	w0, [sp, 28]
	bl	putint
	b	.L10
.L11:
	ldr	w0, [sp, 24]
	cmp	w0, 29
	bgt	.L14
	mov	w0, 5000
	str	w0, [sp, 36]
	b	.L15
.L17:
	ldr	w0, [sp, 36]
	cmp	w0, 2233
	ble	.L16
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	add	x1, sp, 36864
	add	x1, x1, 3176
	ldr	w1, [x1, x0]
	ldr	w0, [sp, 28]
	add	w1, w1, w0
	ldrsw	x0, [sp, 36]
	lsl	x0, x0, 2
	add	x2, sp, 40
	ldr	w0, [x2, x0]
	sub	w0, w1, w0
	str	w0, [sp, 28]
	ldr	w0, [sp, 36]
	add	w0, w0, 1
	str	w0, [sp, 36]
	b	.L15
.L16:
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	add	x1, sp, 40
	ldr	w1, [x1, x0]
	ldr	w0, [sp, 28]
	add	w1, w1, w0
	ldrsw	x0, [sp, 36]
	lsl	x0, x0, 2
	add	x2, sp, 77824
	add	x2, x2, 2216
	ldr	w0, [x2, x0]
	add	w0, w1, w0
	mov	w1, 19047
	movk	w1, 0x13a9, lsl 16
	smull	x1, w0, w1
	lsr	x1, x1, 32
	asr	w2, w1, 10
	asr	w1, w0, 31
	sub	w2, w2, w1
	mov	w1, 13333
	mul	w1, w2, w1
	sub	w0, w0, w1
	str	w0, [sp, 28]
	ldr	w0, [sp, 36]
	add	w0, w0, 2
	str	w0, [sp, 36]
.L15:
	ldr	w1, [sp, 36]
	mov	w0, 9999
	cmp	w1, w0
	ble	.L17
	ldr	w0, [sp, 28]
	bl	putint
	b	.L10
.L14:
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	add	x1, sp, 77824
	add	x1, x1, 2216
	ldr	w1, [x1, x0]
	ldr	w0, [sp, 12]
	mul	w1, w1, w0
	ldr	w0, [sp, 28]
	add	w0, w1, w0
	mov	w1, 27117
	movk	w1, 0x53e5, lsl 16
	smull	x1, w0, w1
	lsr	x1, x1, 32
	asr	w2, w1, 15
	asr	w1, w0, 31
	sub	w2, w2, w1
	mov	w1, 34452
	movk	w1, 0x1, lsl 16
	mul	w1, w2, w1
	sub	w0, w0, w1
	str	w0, [sp, 28]
.L10:
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L8:
	ldr	w1, [sp, 24]
	mov	w0, 9999
	cmp	w1, w0
	ble	.L18
	ldr	w0, [sp, 28]
	mov	w1, w0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	add	x3, sp, 114688
	ldr	x4, [x3, 5352]
	ldr	x2, [x0]
	subs	x4, x4, x2
	mov	x2, 0
	beq	.L20
	bl	__stack_chk_fail
.L20:
	mov	w0, w1
	add	sp, sp, 1264
	.cfi_def_cfa_offset 118800
	add	sp, sp, 118784
	.cfi_def_cfa_offset 16
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z10long_arrayi, .-_Z10long_arrayi
	.align	2
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	mov	w0, 9
	bl	_Z10long_arrayi
	nop
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
