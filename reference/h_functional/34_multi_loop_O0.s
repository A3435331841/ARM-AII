	.arch armv8-a
	.file	"34_multi_loop.cpp"
	.text
	.align	2
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #64
	.cfi_def_cfa_offset 64
	str	wzr, [sp]
	str	wzr, [sp, 4]
	b	.L2
.L31:
	str	wzr, [sp, 8]
	b	.L3
.L30:
	str	wzr, [sp, 12]
	b	.L4
.L29:
	str	wzr, [sp, 16]
	b	.L5
.L28:
	str	wzr, [sp, 20]
	b	.L6
.L27:
	str	wzr, [sp, 24]
	b	.L7
.L26:
	str	wzr, [sp, 28]
	b	.L8
.L25:
	str	wzr, [sp, 32]
	b	.L9
.L24:
	str	wzr, [sp, 36]
	b	.L10
.L23:
	str	wzr, [sp, 40]
	b	.L11
.L22:
	str	wzr, [sp, 44]
	b	.L12
.L21:
	str	wzr, [sp, 48]
	b	.L13
.L20:
	str	wzr, [sp, 52]
	b	.L14
.L19:
	str	wzr, [sp, 56]
	b	.L15
.L18:
	str	wzr, [sp, 60]
	b	.L16
.L17:
	ldr	w0, [sp]
	add	w0, w0, 3
	mov	w1, 1313
	movk	w1, 0x8334, lsl 16
	smull	x1, w0, w1
	lsr	x1, x1, 32
	add	w1, w0, w1
	asr	w2, w1, 9
	asr	w1, w0, 31
	sub	w2, w2, w1
	mov	w1, 999
	mul	w1, w2, w1
	sub	w0, w0, w1
	str	w0, [sp]
	ldr	w0, [sp, 60]
	add	w0, w0, 3
	str	w0, [sp, 60]
.L16:
	ldr	w0, [sp, 60]
	cmp	w0, 5
	ble	.L17
	ldr	w0, [sp, 56]
	add	w0, w0, 1
	str	w0, [sp, 56]
.L15:
	ldr	w0, [sp, 56]
	cmp	w0, 2
	ble	.L18
	ldr	w0, [sp, 52]
	add	w0, w0, 2
	str	w0, [sp, 52]
.L14:
	ldr	w0, [sp, 52]
	cmp	w0, 4
	ble	.L19
	ldr	w0, [sp, 48]
	add	w0, w0, 2
	str	w0, [sp, 48]
.L13:
	ldr	w0, [sp, 48]
	cmp	w0, 4
	ble	.L20
	ldr	w0, [sp, 44]
	add	w0, w0, 2
	str	w0, [sp, 44]
.L12:
	ldr	w0, [sp, 44]
	cmp	w0, 1
	ble	.L21
	ldr	w0, [sp, 40]
	add	w0, w0, 1
	str	w0, [sp, 40]
.L11:
	ldr	w0, [sp, 40]
	cmp	w0, 2
	ble	.L22
	ldr	w0, [sp, 36]
	add	w0, w0, 1
	str	w0, [sp, 36]
.L10:
	ldr	w0, [sp, 36]
	cmp	w0, 4
	ble	.L23
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L9:
	ldr	w0, [sp, 32]
	cmp	w0, 4
	ble	.L24
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L8:
	ldr	w0, [sp, 28]
	cmp	w0, 5
	ble	.L25
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L7:
	ldr	w0, [sp, 24]
	cmp	w0, 3
	ble	.L26
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	str	w0, [sp, 20]
.L6:
	ldr	w0, [sp, 20]
	cmp	w0, 4
	ble	.L27
	ldr	w0, [sp, 16]
	add	w0, w0, 1
	str	w0, [sp, 16]
.L5:
	ldr	w0, [sp, 16]
	cmp	w0, 2
	ble	.L28
	ldr	w0, [sp, 12]
	add	w0, w0, 1
	str	w0, [sp, 12]
.L4:
	ldr	w0, [sp, 12]
	cmp	w0, 1
	ble	.L29
	ldr	w0, [sp, 8]
	add	w0, w0, 1
	str	w0, [sp, 8]
.L3:
	ldr	w0, [sp, 8]
	cmp	w0, 0
	ble	.L30
	ldr	w0, [sp, 4]
	add	w0, w0, 1
	str	w0, [sp, 4]
.L2:
	ldr	w0, [sp, 4]
	cmp	w0, 0
	ble	.L31
	ldr	w0, [sp]
	add	sp, sp, 64
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
