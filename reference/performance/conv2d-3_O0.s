	.arch armv8-a
	.file	"conv2d-3.cpp"
	.text
	.section	.rodata
	.align	2
	.type	_ZL1N, %object
	.size	_ZL1N, 4
_ZL1N:
	.word	2048
	.align	2
	.type	_ZL5KSIZE, %object
	.size	_ZL5KSIZE, 4
_ZL5KSIZE:
	.word	5
	.global	state
	.bss
	.align	2
	.type	state, %object
	.size	state, 4
state:
	.zero	4
	.global	repeat_factor
	.align	2
	.type	repeat_factor, %object
	.size	repeat_factor, 4
repeat_factor:
	.zero	4
	.global	N_eff
	.align	2
	.type	N_eff, %object
	.size	N_eff, 4
N_eff:
	.zero	4
	.text
	.align	2
	.global	_Z10get_randomv
	.type	_Z10get_randomv, %function
_Z10get_randomv:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	adrp	x0, state
	add	x0, x0, :lo12:state
	ldr	w0, [x0]
	negs	w1, w0
	and	w0, w0, 2047
	and	w1, w1, 2047
	csneg	w0, w0, w1, mi
	str	w0, [sp, 12]
	str	wzr, [sp, 8]
	b	.L2
.L3:
	adrp	x0, state
	add	x0, x0, :lo12:state
	ldr	w0, [x0]
	add	w1, w0, 128
	adrp	x0, state
	add	x0, x0, :lo12:state
	str	w1, [x0]
	adrp	x0, state
	add	x0, x0, :lo12:state
	ldr	w0, [x0]
	mov	w1, 32769
	movk	w1, 0x8000, lsl 16
	smull	x1, w0, w1
	lsr	x1, x1, 32
	add	w1, w0, w1
	asr	w2, w1, 15
	asr	w1, w0, 31
	sub	w2, w2, w1
	mov	w1, w2
	lsl	w1, w1, 16
	sub	w1, w1, w2
	sub	w2, w0, w1
	adrp	x0, state
	add	x0, x0, :lo12:state
	str	w2, [x0]
	ldr	w0, [sp, 8]
	add	w0, w0, 1
	str	w0, [sp, 8]
.L2:
	ldr	w1, [sp, 8]
	ldr	w0, [sp, 12]
	cmp	w1, w0
	blt	.L3
	adrp	x0, state
	add	x0, x0, :lo12:state
	ldr	w0, [x0]
	mov	w1, 32769
	movk	w1, 0x8000, lsl 16
	smull	x1, w0, w1
	lsr	x1, x1, 32
	add	w1, w0, w1
	asr	w2, w1, 15
	asr	w1, w0, 31
	sub	w2, w2, w1
	mov	w1, w2
	lsl	w1, w1, 16
	sub	w1, w1, w2
	sub	w2, w0, w1
	adrp	x0, state
	add	x0, x0, :lo12:state
	str	w2, [x0]
	adrp	x0, state
	add	x0, x0, :lo12:state
	ldr	w0, [x0]
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z10get_randomv, .-_Z10get_randomv
	.align	2
	.global	_Z3idxiii
	.type	_Z3idxiii, %function
_Z3idxiii:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	str	w1, [sp, 8]
	str	w2, [sp, 4]
	ldr	w1, [sp, 12]
	ldr	w0, [sp, 4]
	mul	w1, w1, w0
	ldr	w0, [sp, 8]
	add	w0, w1, w0
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z3idxiii, .-_Z3idxiii
	.align	2
	.global	_Z11init_matrixPi
	.type	_Z11init_matrixPi, %function
_Z11init_matrixPi:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	str	x0, [sp, 40]
	str	wzr, [sp, 56]
	b	.L8
.L15:
	str	wzr, [sp, 60]
	adrp	x0, N_eff
	add	x0, x0, :lo12:N_eff
	ldr	w0, [x0]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	mov	w1, w0
	ldr	w0, [sp, 56]
	cmp	w0, w1
	bge	.L13
	b	.L10
.L11:
	bl	_Z10get_randomv
	mov	w1, 32769
	movk	w1, 0x8000, lsl 16
	smull	x1, w0, w1
	lsr	x1, x1, 32
	add	w1, w0, w1
	asr	w2, w1, 15
	asr	w1, w0, 31
	sub	w19, w2, w1
	mov	w1, w19
	lsl	w1, w1, 16
	sub	w1, w1, w19
	sub	w19, w0, w1
	ldr	x20, [sp, 40]
	adrp	x0, N_eff
	add	x0, x0, :lo12:N_eff
	ldr	w0, [x0]
	mov	w2, w0
	ldr	w1, [sp, 60]
	ldr	w0, [sp, 56]
	bl	_Z3idxiii
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x0, x20, x0
	str	w19, [x0]
	ldr	w0, [sp, 60]
	add	w0, w0, 1
	str	w0, [sp, 60]
.L10:
	adrp	x0, N_eff
	add	x0, x0, :lo12:N_eff
	ldr	w0, [x0]
	ldr	w1, [sp, 60]
	cmp	w1, w0
	blt	.L11
	b	.L12
.L14:
	ldr	x19, [sp, 40]
	adrp	x0, N_eff
	add	x0, x0, :lo12:N_eff
	ldr	w0, [x0]
	mov	w2, w0
	ldr	w1, [sp, 60]
	ldr	w0, [sp, 56]
	bl	_Z3idxiii
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x0, x19, x0
	mov	w1, -1
	str	w1, [x0]
	ldr	w0, [sp, 60]
	add	w0, w0, 1
	str	w0, [sp, 60]
.L13:
	adrp	x0, N_eff
	add	x0, x0, :lo12:N_eff
	ldr	w0, [x0]
	ldr	w1, [sp, 60]
	cmp	w1, w0
	blt	.L14
.L12:
	ldr	w0, [sp, 56]
	add	w0, w0, 1
	str	w0, [sp, 56]
.L8:
	adrp	x0, N_eff
	add	x0, x0, :lo12:N_eff
	ldr	w0, [x0]
	ldr	w1, [sp, 56]
	cmp	w1, w0
	blt	.L15
	nop
	nop
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z11init_matrixPi, .-_Z11init_matrixPi
	.align	2
	.global	_Z11init_kernelPi
	.type	_Z11init_kernelPi, %function
_Z11init_kernelPi:
.LFB3:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	x0, [sp, 8]
	str	wzr, [sp, 28]
	b	.L17
.L18:
	ldr	w2, [sp, 28]
	mov	w0, 21846
	movk	w0, 0x5555, lsl 16
	smull	x0, w2, w0
	lsr	x1, x0, 32
	asr	w0, w2, 31
	sub	w1, w1, w0
	mov	w0, w1
	lsl	w0, w0, 1
	add	w0, w0, w1
	sub	w1, w2, w0
	ldrsw	x0, [sp, 28]
	lsl	x0, x0, 2
	ldr	x2, [sp, 8]
	add	x0, x2, x0
	sub	w1, w1, #1
	str	w1, [x0]
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L17:
	ldr	w0, [sp, 28]
	cmp	w0, 24
	ble	.L18
	nop
	nop
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	_Z11init_kernelPi, .-_Z11init_kernelPi
	.align	2
	.global	_Z6conv2dPiS_S_
	.type	_Z6conv2dPiS_S_, %function
_Z6conv2dPiS_S_:
.LFB4:
	.cfi_startproc
	stp	x29, x30, [sp, -112]!
	.cfi_def_cfa_offset 112
	.cfi_offset 29, -112
	.cfi_offset 30, -104
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -96
	.cfi_offset 20, -88
	str	x0, [sp, 56]
	str	x1, [sp, 48]
	str	x2, [sp, 40]
	mov	w0, 2
	str	w0, [sp, 100]
	str	wzr, [sp, 76]
	b	.L20
.L30:
	str	wzr, [sp, 80]
	b	.L21
.L29:
	str	wzr, [sp, 84]
	b	.L22
.L28:
	str	wzr, [sp, 88]
	str	wzr, [sp, 92]
	b	.L23
.L27:
	str	wzr, [sp, 96]
	ldr	w1, [sp, 80]
	ldr	w0, [sp, 92]
	add	w1, w1, w0
	ldr	w0, [sp, 100]
	sub	w0, w1, w0
	str	w0, [sp, 104]
	b	.L24
.L26:
	ldr	w1, [sp, 84]
	ldr	w0, [sp, 96]
	add	w1, w1, w0
	ldr	w0, [sp, 100]
	sub	w0, w1, w0
	str	w0, [sp, 108]
	ldr	w0, [sp, 104]
	cmp	w0, 0
	blt	.L25
	adrp	x0, N_eff
	add	x0, x0, :lo12:N_eff
	ldr	w0, [x0]
	ldr	w1, [sp, 104]
	cmp	w1, w0
	bge	.L25
	ldr	w0, [sp, 108]
	cmp	w0, 0
	blt	.L25
	adrp	x0, N_eff
	add	x0, x0, :lo12:N_eff
	ldr	w0, [x0]
	ldr	w1, [sp, 108]
	cmp	w1, w0
	bge	.L25
	ldr	x19, [sp, 56]
	adrp	x0, N_eff
	add	x0, x0, :lo12:N_eff
	ldr	w0, [x0]
	mov	w2, w0
	ldr	w1, [sp, 108]
	ldr	w0, [sp, 104]
	bl	_Z3idxiii
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x0, x19, x0
	ldr	w19, [x0]
	ldr	x20, [sp, 40]
	mov	w2, 5
	ldr	w1, [sp, 96]
	ldr	w0, [sp, 92]
	bl	_Z3idxiii
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x0, x20, x0
	ldr	w0, [x0]
	mul	w0, w19, w0
	ldr	w1, [sp, 88]
	add	w0, w1, w0
	str	w0, [sp, 88]
.L25:
	ldr	w0, [sp, 96]
	add	w0, w0, 1
	str	w0, [sp, 96]
.L24:
	ldr	w0, [sp, 96]
	cmp	w0, 4
	ble	.L26
	ldr	w0, [sp, 92]
	add	w0, w0, 1
	str	w0, [sp, 92]
.L23:
	ldr	w0, [sp, 92]
	cmp	w0, 4
	ble	.L27
	ldr	w19, [sp, 88]
	ldr	x20, [sp, 48]
	adrp	x0, N_eff
	add	x0, x0, :lo12:N_eff
	ldr	w0, [x0]
	mov	w2, w0
	ldr	w1, [sp, 84]
	ldr	w0, [sp, 80]
	bl	_Z3idxiii
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x0, x20, x0
	str	w19, [x0]
	ldr	w0, [sp, 84]
	add	w0, w0, 1
	str	w0, [sp, 84]
.L22:
	adrp	x0, N_eff
	add	x0, x0, :lo12:N_eff
	ldr	w0, [x0]
	ldr	w1, [sp, 84]
	cmp	w1, w0
	blt	.L28
	ldr	w0, [sp, 80]
	add	w0, w0, 1
	str	w0, [sp, 80]
.L21:
	adrp	x0, N_eff
	add	x0, x0, :lo12:N_eff
	ldr	w0, [x0]
	ldr	w1, [sp, 80]
	cmp	w1, w0
	blt	.L29
	ldr	w0, [sp, 76]
	add	w0, w0, 1
	str	w0, [sp, 76]
.L20:
	adrp	x0, repeat_factor
	add	x0, x0, :lo12:repeat_factor
	ldr	w0, [x0]
	ldr	w1, [sp, 76]
	cmp	w1, w0
	blt	.L30
	nop
	nop
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 112
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE4:
	.size	_Z6conv2dPiS_S_, .-_Z6conv2dPiS_S_
	.align	2
	.global	_Z9nonlinearPi
	.type	_Z9nonlinearPi, %function
_Z9nonlinearPi:
.LFB5:
	.cfi_startproc
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	str	x0, [sp, 8]
	str	wzr, [sp, 24]
	b	.L32
.L33:
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w0, [x0]
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	mul	w0, w0, w0
	str	w0, [sp, 32]
	ldr	w1, [sp, 28]
	mov	w0, w1
	lsl	w0, w0, 1
	add	w0, w0, w1
	ldr	w1, [sp, 32]
	add	w0, w1, w0
	str	w0, [sp, 36]
	ldr	w0, [sp, 36]
	sub	w0, w0, #7
	str	w0, [sp, 40]
	ldr	w0, [sp, 40]
	mov	w1, 2027
	movk	w1, 0x151d, lsl 16
	smull	x1, w0, w1
	lsr	x1, x1, 32
	asr	w2, w1, 3
	asr	w1, w0, 31
	sub	w2, w2, w1
	mov	w1, 97
	mul	w1, w2, w1
	sub	w0, w0, w1
	str	w0, [sp, 44]
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w1, [sp, 44]
	str	w1, [x0]
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L32:
	adrp	x0, N_eff
	add	x0, x0, :lo12:N_eff
	ldr	w1, [x0]
	adrp	x0, N_eff
	add	x0, x0, :lo12:N_eff
	ldr	w0, [x0]
	mul	w0, w1, w0
	ldr	w1, [sp, 24]
	cmp	w1, w0
	blt	.L33
	nop
	nop
	add	sp, sp, 48
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE5:
	.size	_Z9nonlinearPi, .-_Z9nonlinearPi
	.align	2
	.global	_Z10row_reducePi
	.type	_Z10row_reducePi, %function
_Z10row_reducePi:
.LFB6:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	str	x0, [sp, 40]
	str	wzr, [sp, 52]
	b	.L35
.L40:
	str	wzr, [sp, 56]
	str	wzr, [sp, 60]
	b	.L36
.L37:
	ldr	x19, [sp, 40]
	adrp	x0, N_eff
	add	x0, x0, :lo12:N_eff
	ldr	w0, [x0]
	mov	w2, w0
	ldr	w1, [sp, 60]
	ldr	w0, [sp, 52]
	bl	_Z3idxiii
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x0, x19, x0
	ldr	w0, [x0]
	ldr	w1, [sp, 56]
	add	w0, w1, w0
	str	w0, [sp, 56]
	ldr	w0, [sp, 60]
	add	w0, w0, 1
	str	w0, [sp, 60]
.L36:
	adrp	x0, N_eff
	add	x0, x0, :lo12:N_eff
	ldr	w0, [x0]
	ldr	w1, [sp, 60]
	cmp	w1, w0
	blt	.L37
	str	wzr, [sp, 60]
	b	.L38
.L39:
	ldr	x19, [sp, 40]
	adrp	x0, N_eff
	add	x0, x0, :lo12:N_eff
	ldr	w0, [x0]
	mov	w2, w0
	ldr	w1, [sp, 60]
	ldr	w0, [sp, 52]
	bl	_Z3idxiii
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x0, x19, x0
	ldr	w1, [x0]
	ldr	w0, [sp, 56]
	sub	w19, w1, w0
	ldr	x20, [sp, 40]
	adrp	x0, N_eff
	add	x0, x0, :lo12:N_eff
	ldr	w0, [x0]
	mov	w2, w0
	ldr	w1, [sp, 60]
	ldr	w0, [sp, 52]
	bl	_Z3idxiii
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x0, x20, x0
	str	w19, [x0]
	ldr	w0, [sp, 60]
	add	w0, w0, 1
	str	w0, [sp, 60]
.L38:
	adrp	x0, N_eff
	add	x0, x0, :lo12:N_eff
	ldr	w0, [x0]
	ldr	w1, [sp, 60]
	cmp	w1, w0
	blt	.L39
	ldr	w0, [sp, 52]
	add	w0, w0, 1
	str	w0, [sp, 52]
.L35:
	adrp	x0, N_eff
	add	x0, x0, :lo12:N_eff
	ldr	w0, [x0]
	ldr	w1, [sp, 52]
	cmp	w1, w0
	blt	.L40
	nop
	nop
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE6:
	.size	_Z10row_reducePi, .-_Z10row_reducePi
	.align	2
	.global	_Z8checksumPi
	.type	_Z8checksumPi, %function
_Z8checksumPi:
.LFB7:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	x0, [sp, 8]
	str	wzr, [sp, 24]
	str	wzr, [sp, 28]
	b	.L42
.L43:
	ldrsw	x0, [sp, 28]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w0, [x0]
	ldr	w1, [sp, 24]
	add	w0, w1, w0
	str	w0, [sp, 24]
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L42:
	adrp	x0, N_eff
	add	x0, x0, :lo12:N_eff
	ldr	w1, [x0]
	adrp	x0, N_eff
	add	x0, x0, :lo12:N_eff
	ldr	w0, [x0]
	mul	w0, w1, w0
	ldr	w1, [sp, 28]
	cmp	w1, w0
	blt	.L43
	ldr	w0, [sp, 24]
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE7:
	.size	_Z8checksumPi, .-_Z8checksumPi
	.global	In
	.bss
	.align	3
	.type	In, %object
	.size	In, 16777216
In:
	.zero	16777216
	.global	Out
	.align	3
	.type	Out, %object
	.size	Out, 16777216
Out:
	.zero	16777216
	.global	K
	.align	3
	.type	K, %object
	.size	K, 100
K:
	.zero	100
	.text
	.align	2
	.global	main
	.type	main, %function
main:
.LFB8:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	bl	getint
	mov	w1, w0
	adrp	x0, state
	add	x0, x0, :lo12:state
	str	w1, [x0]
	bl	getint
	mov	w1, w0
	adrp	x0, repeat_factor
	add	x0, x0, :lo12:repeat_factor
	str	w1, [x0]
	adrp	x0, state
	add	x0, x0, :lo12:state
	ldr	w2, [x0]
	mov	w0, 8177
	movk	w0, 0x7fc0, lsl 16
	smull	x0, w2, w0
	lsr	x0, x0, 32
	asr	w1, w0, 8
	asr	w0, w2, 31
	sub	w1, w1, w0
	mov	w0, w1
	lsl	w0, w0, 9
	add	w0, w0, w1
	sub	w1, w2, w0
	add	w1, w1, 64
	adrp	x0, N_eff
	add	x0, x0, :lo12:N_eff
	str	w1, [x0]
	bl	starttime
	adrp	x0, In
	add	x0, x0, :lo12:In
	bl	_Z11init_matrixPi
	adrp	x0, K
	add	x0, x0, :lo12:K
	bl	_Z11init_kernelPi
	adrp	x0, K
	add	x2, x0, :lo12:K
	adrp	x0, Out
	add	x1, x0, :lo12:Out
	adrp	x0, In
	add	x0, x0, :lo12:In
	bl	_Z6conv2dPiS_S_
	adrp	x0, Out
	add	x0, x0, :lo12:Out
	bl	_Z9nonlinearPi
	adrp	x0, Out
	add	x0, x0, :lo12:Out
	bl	_Z10row_reducePi
	adrp	x0, Out
	add	x0, x0, :lo12:Out
	bl	_Z8checksumPi
	str	w0, [sp, 28]
	bl	stoptime
	ldr	w0, [sp, 28]
	bl	putint
	mov	w0, 10
	bl	putch
	mov	w0, 0
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE8:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
