	.arch armv8-a
	.file	"65_color.cpp"
	.text
	.section	.rodata
	.align	2
	.type	_ZL4maxn, %object
	.size	_ZL4maxn, 4
_ZL4maxn:
	.word	18
	.align	2
	.type	_ZL3mod, %object
	.size	_ZL3mod, 4
_ZL3mod:
	.word	1000000007
	.global	dp
	.bss
	.align	3
	.type	dp, %object
	.size	dp, 52907904
dp:
	.zero	52907904
	.global	list
	.align	3
	.type	list, %object
	.size	list, 800
list:
	.zero	800
	.text
	.align	2
	.global	_Z5equalii
	.type	_Z5equalii, %function
_Z5equalii:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	str	w1, [sp, 8]
	ldr	w1, [sp, 12]
	ldr	w0, [sp, 8]
	cmp	w1, w0
	bne	.L2
	mov	w0, 1
	b	.L3
.L2:
	mov	w0, 0
.L3:
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z5equalii, .-_Z5equalii
	.align	2
	.global	_Z3dfsiiiiii
	.type	_Z3dfsiiiiii, %function
_Z3dfsiiiiii:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -80]!
	.cfi_def_cfa_offset 80
	.cfi_offset 29, -80
	.cfi_offset 30, -72
	mov	x29, sp
	str	x19, [sp, 16]
	.cfi_offset 19, -64
	str	w0, [sp, 60]
	str	w1, [sp, 56]
	str	w2, [sp, 52]
	str	w3, [sp, 48]
	str	w4, [sp, 44]
	str	w5, [sp, 40]
	adrp	x0, dp
	add	x4, x0, :lo12:dp
	ldrsw	x5, [sp, 40]
	ldrsw	x3, [sp, 48]
	ldrsw	x2, [sp, 44]
	ldrsw	x6, [sp, 56]
	ldrsw	x1, [sp, 52]
	ldrsw	x7, [sp, 60]
	mov	x0, x3
	lsl	x0, x0, 6
	sub	x0, x0, x3
	lsl	x0, x0, 1
	mov	x3, 13936
	movk	x3, 0xb, lsl 16
	mul	x3, x7, x3
	add	x3, x0, x3
	mov	x0, x2
	lsl	x0, x0, 3
	sub	x0, x0, x2
	add	x2, x3, x0
	mov	x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x1, x0, 6
	sub	x1, x1, x0
	lsl	x0, x1, 2
	mov	x1, x0
	add	x1, x2, x1
	mov	x0, 40824
	mul	x0, x6, x0
	add	x0, x1, x0
	add	x0, x0, x5
	ldr	w0, [x4, x0, lsl 2]
	cmn	w0, #1
	beq	.L5
	adrp	x0, dp
	add	x4, x0, :lo12:dp
	ldrsw	x5, [sp, 40]
	ldrsw	x3, [sp, 48]
	ldrsw	x2, [sp, 44]
	ldrsw	x6, [sp, 56]
	ldrsw	x1, [sp, 52]
	ldrsw	x7, [sp, 60]
	mov	x0, x3
	lsl	x0, x0, 6
	sub	x0, x0, x3
	lsl	x0, x0, 1
	mov	x3, 13936
	movk	x3, 0xb, lsl 16
	mul	x3, x7, x3
	add	x3, x0, x3
	mov	x0, x2
	lsl	x0, x0, 3
	sub	x0, x0, x2
	add	x2, x3, x0
	mov	x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x1, x0, 6
	sub	x1, x1, x0
	lsl	x0, x1, 2
	mov	x1, x0
	add	x1, x2, x1
	mov	x0, 40824
	mul	x0, x6, x0
	add	x0, x1, x0
	add	x0, x0, x5
	ldr	w0, [x4, x0, lsl 2]
	b	.L6
.L5:
	ldr	w1, [sp, 60]
	ldr	w0, [sp, 56]
	add	w1, w1, w0
	ldr	w0, [sp, 52]
	add	w1, w1, w0
	ldr	w0, [sp, 48]
	add	w1, w1, w0
	ldr	w0, [sp, 44]
	add	w0, w1, w0
	cmp	w0, 0
	bne	.L7
	mov	w0, 1
	b	.L6
.L7:
	str	wzr, [sp, 76]
	ldr	w0, [sp, 60]
	cmp	w0, 0
	beq	.L8
	mov	w1, 2
	ldr	w0, [sp, 40]
	bl	_Z5equalii
	mov	w1, w0
	ldr	w0, [sp, 60]
	sub	w19, w0, w1
	ldr	w0, [sp, 60]
	sub	w0, w0, #1
	mov	w5, 1
	ldr	w4, [sp, 44]
	ldr	w3, [sp, 48]
	ldr	w2, [sp, 52]
	ldr	w1, [sp, 56]
	bl	_Z3dfsiiiiii
	mul	w1, w19, w0
	ldr	w0, [sp, 76]
	add	w0, w1, w0
	mov	w1, 12185
	movk	w1, 0x44b8, lsl 16
	smull	x1, w0, w1
	lsr	x1, x1, 32
	asr	w2, w1, 28
	asr	w1, w0, 31
	sub	w2, w2, w1
	mov	w1, 51719
	movk	w1, 0x3b9a, lsl 16
	mul	w1, w2, w1
	sub	w0, w0, w1
	str	w0, [sp, 76]
.L8:
	ldr	w0, [sp, 56]
	cmp	w0, 0
	beq	.L9
	mov	w1, 3
	ldr	w0, [sp, 40]
	bl	_Z5equalii
	mov	w1, w0
	ldr	w0, [sp, 56]
	sub	w19, w0, w1
	ldr	w0, [sp, 60]
	add	w6, w0, 1
	ldr	w0, [sp, 56]
	sub	w0, w0, #1
	mov	w5, 2
	ldr	w4, [sp, 44]
	ldr	w3, [sp, 48]
	ldr	w2, [sp, 52]
	mov	w1, w0
	mov	w0, w6
	bl	_Z3dfsiiiiii
	mul	w1, w19, w0
	ldr	w0, [sp, 76]
	add	w0, w1, w0
	mov	w1, 12185
	movk	w1, 0x44b8, lsl 16
	smull	x1, w0, w1
	lsr	x1, x1, 32
	asr	w2, w1, 28
	asr	w1, w0, 31
	sub	w2, w2, w1
	mov	w1, 51719
	movk	w1, 0x3b9a, lsl 16
	mul	w1, w2, w1
	sub	w0, w0, w1
	str	w0, [sp, 76]
.L9:
	ldr	w0, [sp, 52]
	cmp	w0, 0
	beq	.L10
	mov	w1, 4
	ldr	w0, [sp, 40]
	bl	_Z5equalii
	mov	w1, w0
	ldr	w0, [sp, 52]
	sub	w19, w0, w1
	ldr	w0, [sp, 56]
	add	w1, w0, 1
	ldr	w0, [sp, 52]
	sub	w0, w0, #1
	mov	w5, 3
	ldr	w4, [sp, 44]
	ldr	w3, [sp, 48]
	mov	w2, w0
	ldr	w0, [sp, 60]
	bl	_Z3dfsiiiiii
	mul	w1, w19, w0
	ldr	w0, [sp, 76]
	add	w0, w1, w0
	mov	w1, 12185
	movk	w1, 0x44b8, lsl 16
	smull	x1, w0, w1
	lsr	x1, x1, 32
	asr	w2, w1, 28
	asr	w1, w0, 31
	sub	w2, w2, w1
	mov	w1, 51719
	movk	w1, 0x3b9a, lsl 16
	mul	w1, w2, w1
	sub	w0, w0, w1
	str	w0, [sp, 76]
.L10:
	ldr	w0, [sp, 48]
	cmp	w0, 0
	beq	.L11
	mov	w1, 5
	ldr	w0, [sp, 40]
	bl	_Z5equalii
	mov	w1, w0
	ldr	w0, [sp, 48]
	sub	w19, w0, w1
	ldr	w0, [sp, 52]
	add	w1, w0, 1
	ldr	w0, [sp, 48]
	sub	w0, w0, #1
	mov	w5, 4
	ldr	w4, [sp, 44]
	mov	w3, w0
	mov	w2, w1
	ldr	w1, [sp, 56]
	ldr	w0, [sp, 60]
	bl	_Z3dfsiiiiii
	mul	w1, w19, w0
	ldr	w0, [sp, 76]
	add	w0, w1, w0
	mov	w1, 12185
	movk	w1, 0x44b8, lsl 16
	smull	x1, w0, w1
	lsr	x1, x1, 32
	asr	w2, w1, 28
	asr	w1, w0, 31
	sub	w2, w2, w1
	mov	w1, 51719
	movk	w1, 0x3b9a, lsl 16
	mul	w1, w2, w1
	sub	w0, w0, w1
	str	w0, [sp, 76]
.L11:
	ldr	w0, [sp, 44]
	cmp	w0, 0
	beq	.L12
	ldr	w0, [sp, 48]
	add	w1, w0, 1
	ldr	w0, [sp, 44]
	sub	w0, w0, #1
	mov	w5, 5
	mov	w4, w0
	mov	w3, w1
	ldr	w2, [sp, 52]
	ldr	w1, [sp, 56]
	ldr	w0, [sp, 60]
	bl	_Z3dfsiiiiii
	mov	w1, w0
	ldr	w0, [sp, 44]
	mul	w1, w1, w0
	ldr	w0, [sp, 76]
	add	w0, w1, w0
	mov	w1, 12185
	movk	w1, 0x44b8, lsl 16
	smull	x1, w0, w1
	lsr	x1, x1, 32
	asr	w2, w1, 28
	asr	w1, w0, 31
	sub	w2, w2, w1
	mov	w1, 51719
	movk	w1, 0x3b9a, lsl 16
	mul	w1, w2, w1
	sub	w0, w0, w1
	str	w0, [sp, 76]
.L12:
	ldr	w0, [sp, 76]
	mov	w1, 12185
	movk	w1, 0x44b8, lsl 16
	smull	x1, w0, w1
	lsr	x1, x1, 32
	asr	w2, w1, 28
	asr	w1, w0, 31
	sub	w2, w2, w1
	mov	w1, 51719
	movk	w1, 0x3b9a, lsl 16
	mul	w1, w2, w1
	sub	w2, w0, w1
	adrp	x0, dp
	add	x5, x0, :lo12:dp
	ldrsw	x6, [sp, 40]
	ldrsw	x4, [sp, 48]
	ldrsw	x3, [sp, 44]
	ldrsw	x7, [sp, 56]
	ldrsw	x1, [sp, 52]
	ldrsw	x8, [sp, 60]
	mov	x0, x4
	lsl	x0, x0, 6
	sub	x0, x0, x4
	lsl	x0, x0, 1
	mov	x4, 13936
	movk	x4, 0xb, lsl 16
	mul	x4, x8, x4
	add	x4, x0, x4
	mov	x0, x3
	lsl	x0, x0, 3
	sub	x0, x0, x3
	add	x3, x4, x0
	mov	x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x1, x0, 6
	sub	x1, x1, x0
	lsl	x0, x1, 2
	mov	x1, x0
	add	x1, x3, x1
	mov	x0, 40824
	mul	x0, x7, x0
	add	x0, x1, x0
	add	x0, x0, x6
	str	w2, [x5, x0, lsl 2]
	adrp	x0, dp
	add	x4, x0, :lo12:dp
	ldrsw	x5, [sp, 40]
	ldrsw	x3, [sp, 48]
	ldrsw	x2, [sp, 44]
	ldrsw	x6, [sp, 56]
	ldrsw	x1, [sp, 52]
	ldrsw	x7, [sp, 60]
	mov	x0, x3
	lsl	x0, x0, 6
	sub	x0, x0, x3
	lsl	x0, x0, 1
	mov	x3, 13936
	movk	x3, 0xb, lsl 16
	mul	x3, x7, x3
	add	x3, x0, x3
	mov	x0, x2
	lsl	x0, x0, 3
	sub	x0, x0, x2
	add	x2, x3, x0
	mov	x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x1, x0, 6
	sub	x1, x1, x0
	lsl	x0, x1, 2
	mov	x1, x0
	add	x1, x2, x1
	mov	x0, 40824
	mul	x0, x6, x0
	add	x0, x1, x0
	add	x0, x0, x5
	ldr	w0, [x4, x0, lsl 2]
.L6:
	ldr	x19, [sp, 16]
	ldp	x29, x30, [sp], 80
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z3dfsiiiiii, .-_Z3dfsiiiiii
	.global	cns
	.bss
	.align	3
	.type	cns, %object
	.size	cns, 80
cns:
	.zero	80
	.text
	.align	2
	.global	main
	.type	main, %function
main:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	bl	getint
	str	w0, [sp, 40]
	str	wzr, [sp, 16]
	b	.L14
.L25:
	str	wzr, [sp, 20]
	b	.L15
.L24:
	str	wzr, [sp, 24]
	b	.L16
.L23:
	str	wzr, [sp, 28]
	b	.L17
.L22:
	str	wzr, [sp, 32]
	b	.L18
.L21:
	str	wzr, [sp, 36]
	b	.L19
.L20:
	adrp	x0, dp
	add	x4, x0, :lo12:dp
	ldrsw	x5, [sp, 36]
	ldrsw	x3, [sp, 28]
	ldrsw	x2, [sp, 32]
	ldrsw	x6, [sp, 20]
	ldrsw	x1, [sp, 24]
	ldrsw	x7, [sp, 16]
	mov	x0, x3
	lsl	x0, x0, 6
	sub	x0, x0, x3
	lsl	x0, x0, 1
	mov	x3, 13936
	movk	x3, 0xb, lsl 16
	mul	x3, x7, x3
	add	x3, x0, x3
	mov	x0, x2
	lsl	x0, x0, 3
	sub	x0, x0, x2
	add	x2, x3, x0
	mov	x0, x1
	lsl	x0, x0, 3
	add	x0, x0, x1
	lsl	x1, x0, 6
	sub	x1, x1, x0
	lsl	x0, x1, 2
	mov	x1, x0
	add	x1, x2, x1
	mov	x0, 40824
	mul	x0, x6, x0
	add	x0, x1, x0
	add	x0, x0, x5
	mov	w1, -1
	str	w1, [x4, x0, lsl 2]
	ldr	w0, [sp, 36]
	add	w0, w0, 1
	str	w0, [sp, 36]
.L19:
	ldr	w0, [sp, 36]
	cmp	w0, 6
	ble	.L20
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L18:
	ldr	w0, [sp, 32]
	cmp	w0, 17
	ble	.L21
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L17:
	ldr	w0, [sp, 28]
	cmp	w0, 17
	ble	.L22
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L16:
	ldr	w0, [sp, 24]
	cmp	w0, 17
	ble	.L23
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	str	w0, [sp, 20]
.L15:
	ldr	w0, [sp, 20]
	cmp	w0, 17
	ble	.L24
	ldr	w0, [sp, 16]
	add	w0, w0, 1
	str	w0, [sp, 16]
.L14:
	ldr	w0, [sp, 16]
	cmp	w0, 17
	ble	.L25
	str	wzr, [sp, 16]
	b	.L26
.L27:
	bl	getint
	mov	w2, w0
	adrp	x0, list
	add	x0, x0, :lo12:list
	ldrsw	x1, [sp, 16]
	str	w2, [x0, x1, lsl 2]
	adrp	x0, list
	add	x0, x0, :lo12:list
	ldrsw	x1, [sp, 16]
	ldr	w1, [x0, x1, lsl 2]
	adrp	x0, cns
	add	x0, x0, :lo12:cns
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	adrp	x1, list
	add	x1, x1, :lo12:list
	ldrsw	x2, [sp, 16]
	ldr	w1, [x1, x2, lsl 2]
	add	w2, w0, 1
	adrp	x0, cns
	add	x0, x0, :lo12:cns
	sxtw	x1, w1
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 16]
	add	w0, w0, 1
	str	w0, [sp, 16]
.L26:
	ldr	w1, [sp, 16]
	ldr	w0, [sp, 40]
	cmp	w1, w0
	blt	.L27
	adrp	x0, cns
	add	x0, x0, :lo12:cns
	ldr	w6, [x0, 4]
	adrp	x0, cns
	add	x0, x0, :lo12:cns
	ldr	w1, [x0, 8]
	adrp	x0, cns
	add	x0, x0, :lo12:cns
	ldr	w2, [x0, 12]
	adrp	x0, cns
	add	x0, x0, :lo12:cns
	ldr	w3, [x0, 16]
	adrp	x0, cns
	add	x0, x0, :lo12:cns
	ldr	w0, [x0, 20]
	mov	w5, 0
	mov	w4, w0
	mov	w0, w6
	bl	_Z3dfsiiiiii
	str	w0, [sp, 44]
	ldr	w0, [sp, 44]
	bl	putint
	ldr	w0, [sp, 44]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
