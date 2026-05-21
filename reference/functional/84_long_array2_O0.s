	.arch armv8-a
	.file	"84_long_array2.cpp"
	.text
	.global	a
	.bss
	.align	3
	.type	a, %object
	.size	a, 16384
a:
	.zero	16384
	.text
	.align	2
	.global	_Z2f1Pi
	.type	_Z2f1Pi, %function
_Z2f1Pi:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, 8]
	adrp	x0, a
	add	x0, x0, :lo12:a
	mov	w1, 4000
	str	w1, [x0, 20]
	adrp	x0, a
	add	x0, x0, :lo12:a
	mov	w1, 3
	str	w1, [x0, 16000]
	adrp	x0, a
	add	x0, x0, :lo12:a
	mov	w1, 7
	str	w1, [x0, 16380]
	adrp	x0, a
	add	x0, x0, :lo12:a
	ldr	w1, [x0, 8864]
	adrp	x0, a
	add	x0, x0, :lo12:a
	ldr	w0, [x0, 16380]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x2, [sp, 8]
	add	x0, x2, x0
	add	w1, w1, 9
	str	w1, [x0]
	adrp	x0, a
	add	x0, x0, :lo12:a
	ldr	w1, [x0, 20]
	adrp	x0, a
	add	x0, x0, :lo12:a
	sxtw	x1, w1
	ldr	w0, [x0, x1, lsl 2]
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z2f1Pi, .-_Z2f1Pi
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
	mov	x13, 32784
	sub	sp, sp, x13
	.cfi_def_cfa_offset 32800
	str	xzr, [sp, 1024]
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	add	x1, sp, 32768
	ldr	x2, [x0]
	str	x2, [x1, 8]
	mov	x2, 0
	add	x0, sp, 8
	mov	x1, 16384
	mov	x2, x1
	mov	w1, 0
	bl	memset
	mov	w0, 1
	str	w0, [sp, 4104]
	mov	w0, 2
	str	w0, [sp, 8200]
	mov	w0, 3
	str	w0, [sp, 8204]
	mov	w0, 4
	str	w0, [sp, 12296]
	mov	w0, 5
	str	w0, [sp, 12300]
	mov	w0, 6
	str	w0, [sp, 12304]
	add	x0, sp, 16384
	add	x0, x0, 8
	mov	x1, 16384
	mov	x2, x1
	mov	w1, 0
	bl	memset
	mov	w0, 1
	add	x1, sp, 16384
	str	w0, [x1, 8]
	mov	w0, 2
	add	x1, sp, 16384
	str	w0, [x1, 12]
	mov	w0, 3
	add	x1, sp, 16384
	str	w0, [x1, 24]
	mov	w0, 4
	add	x1, sp, 16384
	str	w0, [x1, 28]
	add	x0, sp, 16384
	add	x0, x0, 8
	bl	_Z2f1Pi
	bl	putint
	mov	w0, 10
	bl	putch
	add	x0, sp, 16384
	ldr	w0, [x0, 40]
	mov	w1, w0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	add	x3, sp, 32768
	ldr	x4, [x3, 8]
	ldr	x2, [x0]
	subs	x4, x4, x2
	mov	x2, 0
	beq	.L5
	bl	__stack_chk_fail
.L5:
	mov	w0, w1
	mov	x13, 32784
	add	sp, sp, x13
	.cfi_def_cfa_offset 16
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
