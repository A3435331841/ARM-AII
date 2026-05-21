	.arch armv8-a
	.file	"87_many_params.cpp"
	.text
	.align	2
	.global	_Z4sortPii
	.type	_Z4sortPii, %function
_Z4sortPii:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	x0, [sp, 8]
	str	w1, [sp, 4]
	str	wzr, [sp, 20]
	b	.L2
.L6:
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	str	w0, [sp, 24]
	b	.L3
.L5:
	ldrsw	x0, [sp, 20]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w1, [x0]
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	ldr	x2, [sp, 8]
	add	x0, x2, x0
	ldr	w0, [x0]
	cmp	w1, w0
	bge	.L4
	ldrsw	x0, [sp, 20]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w0, [x0]
	str	w0, [sp, 28]
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x1, x1, x0
	ldrsw	x0, [sp, 20]
	lsl	x0, x0, 2
	ldr	x2, [sp, 8]
	add	x0, x2, x0
	ldr	w1, [x1]
	str	w1, [x0]
	ldrsw	x0, [sp, 24]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	ldr	w1, [sp, 28]
	str	w1, [x0]
.L4:
	ldr	w0, [sp, 24]
	add	w0, w0, 1
	str	w0, [sp, 24]
.L3:
	ldr	w1, [sp, 24]
	ldr	w0, [sp, 4]
	cmp	w1, w0
	blt	.L5
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	str	w0, [sp, 20]
.L2:
	ldr	w0, [sp, 4]
	sub	w0, w0, #1
	ldr	w1, [sp, 20]
	cmp	w1, w0
	blt	.L6
	nop
	nop
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z4sortPii, .-_Z4sortPii
	.align	2
	.global	_Z11param32_reciiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii
	.type	_Z11param32_reciiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii, %function
_Z11param32_reciiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #240
	.cfi_def_cfa_offset 240
	stp	x29, x30, [sp, 192]
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	add	x29, sp, 192
	str	w0, [sp, 236]
	str	w1, [sp, 232]
	str	w2, [sp, 228]
	str	w3, [sp, 224]
	str	w4, [sp, 220]
	str	w5, [sp, 216]
	str	w6, [sp, 212]
	str	w7, [sp, 208]
	ldr	w0, [sp, 236]
	cmp	w0, 0
	bne	.L8
	ldr	w0, [sp, 232]
	b	.L9
.L8:
	ldr	w0, [sp, 236]
	sub	w8, w0, #1
	ldr	w1, [sp, 232]
	ldr	w0, [sp, 228]
	add	w0, w1, w0
	mov	w1, 51217
	movk	w1, 0x1135, lsl 16
	smull	x1, w0, w1
	lsr	x1, x1, 32
	asr	w2, w1, 26
	asr	w1, w0, 31
	sub	w1, w2, w1
	mov	w2, 1
	movk	w2, 0x3b80, lsl 16
	mul	w1, w1, w2
	sub	w1, w0, w1
	str	wzr, [sp, 184]
	ldr	w0, [sp, 424]
	str	w0, [sp, 176]
	ldr	w0, [sp, 416]
	str	w0, [sp, 168]
	ldr	w0, [sp, 408]
	str	w0, [sp, 160]
	ldr	w0, [sp, 400]
	str	w0, [sp, 152]
	ldr	w0, [sp, 392]
	str	w0, [sp, 144]
	ldr	w0, [sp, 384]
	str	w0, [sp, 136]
	ldr	w0, [sp, 376]
	str	w0, [sp, 128]
	ldr	w0, [sp, 368]
	str	w0, [sp, 120]
	ldr	w0, [sp, 360]
	str	w0, [sp, 112]
	ldr	w0, [sp, 352]
	str	w0, [sp, 104]
	ldr	w0, [sp, 344]
	str	w0, [sp, 96]
	ldr	w0, [sp, 336]
	str	w0, [sp, 88]
	ldr	w0, [sp, 328]
	str	w0, [sp, 80]
	ldr	w0, [sp, 320]
	str	w0, [sp, 72]
	ldr	w0, [sp, 312]
	str	w0, [sp, 64]
	ldr	w0, [sp, 304]
	str	w0, [sp, 56]
	ldr	w0, [sp, 296]
	str	w0, [sp, 48]
	ldr	w0, [sp, 288]
	str	w0, [sp, 40]
	ldr	w0, [sp, 280]
	str	w0, [sp, 32]
	ldr	w0, [sp, 272]
	str	w0, [sp, 24]
	ldr	w0, [sp, 264]
	str	w0, [sp, 16]
	ldr	w0, [sp, 256]
	str	w0, [sp, 8]
	ldr	w0, [sp, 248]
	str	w0, [sp]
	ldr	w7, [sp, 240]
	ldr	w6, [sp, 208]
	ldr	w5, [sp, 212]
	ldr	w4, [sp, 216]
	ldr	w3, [sp, 220]
	ldr	w2, [sp, 224]
	mov	w0, w8
	bl	_Z11param32_reciiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii
	nop
.L9:
	ldp	x29, x30, [sp, 192]
	add	sp, sp, 240
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z11param32_reciiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii, .-_Z11param32_reciiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii
	.align	2
	.global	_Z11param32_arrPiS_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_
	.type	_Z11param32_arrPiS_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_, %function
_Z11param32_arrPiS_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_:
.LFB2:
	.cfi_startproc
	sub	sp, sp, #80
	.cfi_def_cfa_offset 80
	str	x0, [sp, 56]
	str	x1, [sp, 48]
	str	x2, [sp, 40]
	str	x3, [sp, 32]
	str	x4, [sp, 24]
	str	x5, [sp, 16]
	str	x6, [sp, 8]
	str	x7, [sp]
	ldr	x0, [sp, 56]
	ldr	w1, [x0]
	ldr	x0, [sp, 56]
	add	x0, x0, 4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	x0, [sp, 48]
	ldr	w1, [x0]
	ldr	w0, [sp, 76]
	add	w1, w1, w0
	ldr	x0, [sp, 48]
	add	x0, x0, 4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	x0, [sp, 40]
	ldr	w1, [x0]
	ldr	w0, [sp, 76]
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	x0, [sp, 32]
	ldr	w1, [x0]
	ldr	w0, [sp, 76]
	add	w1, w1, w0
	ldr	x0, [sp, 32]
	add	x0, x0, 4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	x0, [sp, 24]
	ldr	w1, [x0]
	ldr	w0, [sp, 76]
	add	w1, w1, w0
	ldr	x0, [sp, 24]
	add	x0, x0, 4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	x0, [sp, 16]
	ldr	w1, [x0]
	ldr	w0, [sp, 76]
	add	w1, w1, w0
	ldr	x0, [sp, 16]
	add	x0, x0, 4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	x0, [sp, 8]
	ldr	w1, [x0]
	ldr	w0, [sp, 76]
	add	w1, w1, w0
	ldr	x0, [sp, 8]
	add	x0, x0, 4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	x0, [sp]
	ldr	w1, [x0]
	ldr	w0, [sp, 76]
	add	w1, w1, w0
	ldr	x0, [sp]
	add	x0, x0, 4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	x0, [sp, 80]
	ldr	w1, [x0]
	ldr	w0, [sp, 76]
	add	w1, w1, w0
	ldr	x0, [sp, 80]
	add	x0, x0, 4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	x0, [sp, 88]
	ldr	w1, [x0]
	ldr	w0, [sp, 76]
	add	w1, w1, w0
	ldr	x0, [sp, 88]
	add	x0, x0, 4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	x0, [sp, 96]
	ldr	w1, [x0]
	ldr	w0, [sp, 76]
	add	w1, w1, w0
	ldr	x0, [sp, 96]
	add	x0, x0, 4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	x0, [sp, 104]
	ldr	w1, [x0]
	ldr	w0, [sp, 76]
	add	w1, w1, w0
	ldr	x0, [sp, 104]
	add	x0, x0, 4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	x0, [sp, 112]
	ldr	w1, [x0]
	ldr	w0, [sp, 76]
	add	w1, w1, w0
	ldr	x0, [sp, 112]
	add	x0, x0, 4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	x0, [sp, 120]
	ldr	w1, [x0]
	ldr	w0, [sp, 76]
	add	w1, w1, w0
	ldr	x0, [sp, 120]
	add	x0, x0, 4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	x0, [sp, 128]
	ldr	w1, [x0]
	ldr	w0, [sp, 76]
	add	w1, w1, w0
	ldr	x0, [sp, 128]
	add	x0, x0, 4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	x0, [sp, 136]
	ldr	w1, [x0]
	ldr	w0, [sp, 76]
	add	w1, w1, w0
	ldr	x0, [sp, 136]
	add	x0, x0, 4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	x0, [sp, 144]
	ldr	w1, [x0]
	ldr	w0, [sp, 76]
	add	w1, w1, w0
	ldr	x0, [sp, 144]
	add	x0, x0, 4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	x0, [sp, 152]
	ldr	w1, [x0]
	ldr	w0, [sp, 76]
	add	w1, w1, w0
	ldr	x0, [sp, 152]
	add	x0, x0, 4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	x0, [sp, 160]
	ldr	w1, [x0]
	ldr	w0, [sp, 76]
	add	w1, w1, w0
	ldr	x0, [sp, 160]
	add	x0, x0, 4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	x0, [sp, 168]
	ldr	w1, [x0]
	ldr	w0, [sp, 76]
	add	w1, w1, w0
	ldr	x0, [sp, 168]
	add	x0, x0, 4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	x0, [sp, 176]
	ldr	w1, [x0]
	ldr	w0, [sp, 76]
	add	w1, w1, w0
	ldr	x0, [sp, 176]
	add	x0, x0, 4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	x0, [sp, 184]
	ldr	w1, [x0]
	ldr	w0, [sp, 76]
	add	w1, w1, w0
	ldr	x0, [sp, 184]
	add	x0, x0, 4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	x0, [sp, 192]
	ldr	w1, [x0]
	ldr	w0, [sp, 76]
	add	w1, w1, w0
	ldr	x0, [sp, 192]
	add	x0, x0, 4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	x0, [sp, 200]
	ldr	w1, [x0]
	ldr	w0, [sp, 76]
	add	w1, w1, w0
	ldr	x0, [sp, 200]
	add	x0, x0, 4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	x0, [sp, 208]
	ldr	w1, [x0]
	ldr	w0, [sp, 76]
	add	w1, w1, w0
	ldr	x0, [sp, 208]
	add	x0, x0, 4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	x0, [sp, 216]
	ldr	w1, [x0]
	ldr	w0, [sp, 76]
	add	w1, w1, w0
	ldr	x0, [sp, 216]
	add	x0, x0, 4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	x0, [sp, 224]
	ldr	w1, [x0]
	ldr	w0, [sp, 76]
	add	w1, w1, w0
	ldr	x0, [sp, 224]
	add	x0, x0, 4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	x0, [sp, 232]
	ldr	w1, [x0]
	ldr	w0, [sp, 76]
	add	w1, w1, w0
	ldr	x0, [sp, 232]
	add	x0, x0, 4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	x0, [sp, 240]
	ldr	w1, [x0]
	ldr	w0, [sp, 76]
	add	w1, w1, w0
	ldr	x0, [sp, 240]
	add	x0, x0, 4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	x0, [sp, 248]
	ldr	w1, [x0]
	ldr	w0, [sp, 76]
	add	w1, w1, w0
	ldr	x0, [sp, 248]
	add	x0, x0, 4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	x0, [sp, 256]
	ldr	w1, [x0]
	ldr	w0, [sp, 76]
	add	w1, w1, w0
	ldr	x0, [sp, 256]
	add	x0, x0, 4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	x0, [sp, 264]
	ldr	w1, [x0]
	ldr	w0, [sp, 76]
	add	w1, w1, w0
	ldr	x0, [sp, 264]
	add	x0, x0, 4
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	w0, [sp, 76]
	add	sp, sp, 80
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z11param32_arrPiS_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_, .-_Z11param32_arrPiS_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_
	.align	2
	.global	_Z7param16iiiiiiiiiiiiiiii
	.type	_Z7param16iiiiiiiiiiiiiiii, %function
_Z7param16iiiiiiiiiiiiiiii:
.LFB3:
	.cfi_startproc
	sub	sp, sp, #320
	.cfi_def_cfa_offset 320
	stp	x29, x30, [sp, 304]
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	add	x29, sp, 304
	str	w0, [sp, 220]
	str	w1, [sp, 216]
	str	w2, [sp, 212]
	str	w3, [sp, 208]
	str	w4, [sp, 204]
	str	w5, [sp, 200]
	str	w6, [sp, 196]
	str	w7, [sp, 192]
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 296]
	mov	x1, 0
	ldr	w0, [sp, 220]
	str	w0, [sp, 232]
	ldr	w0, [sp, 216]
	str	w0, [sp, 236]
	ldr	w0, [sp, 212]
	str	w0, [sp, 240]
	ldr	w0, [sp, 208]
	str	w0, [sp, 244]
	ldr	w0, [sp, 204]
	str	w0, [sp, 248]
	ldr	w0, [sp, 200]
	str	w0, [sp, 252]
	ldr	w0, [sp, 196]
	str	w0, [sp, 256]
	ldr	w0, [sp, 192]
	str	w0, [sp, 260]
	ldr	w0, [sp, 320]
	str	w0, [sp, 264]
	ldr	w0, [sp, 328]
	str	w0, [sp, 268]
	ldr	w0, [sp, 336]
	str	w0, [sp, 272]
	ldr	w0, [sp, 344]
	str	w0, [sp, 276]
	ldr	w0, [sp, 352]
	str	w0, [sp, 280]
	ldr	w0, [sp, 360]
	str	w0, [sp, 284]
	ldr	w0, [sp, 368]
	str	w0, [sp, 288]
	ldr	w0, [sp, 376]
	str	w0, [sp, 292]
	add	x0, sp, 232
	mov	w1, 16
	bl	_Z4sortPii
	ldr	w9, [sp, 232]
	ldr	w10, [sp, 236]
	ldr	w11, [sp, 240]
	ldr	w12, [sp, 244]
	ldr	w13, [sp, 248]
	ldr	w14, [sp, 252]
	ldr	w15, [sp, 256]
	ldr	w16, [sp, 260]
	ldr	w0, [sp, 264]
	ldr	w1, [sp, 268]
	ldr	w2, [sp, 272]
	ldr	w3, [sp, 276]
	ldr	w4, [sp, 280]
	ldr	w5, [sp, 284]
	ldr	w6, [sp, 288]
	ldr	w7, [sp, 292]
	ldr	w8, [sp, 376]
	str	w8, [sp, 184]
	ldr	w8, [sp, 368]
	str	w8, [sp, 176]
	ldr	w8, [sp, 360]
	str	w8, [sp, 168]
	ldr	w8, [sp, 352]
	str	w8, [sp, 160]
	ldr	w8, [sp, 344]
	str	w8, [sp, 152]
	ldr	w8, [sp, 336]
	str	w8, [sp, 144]
	ldr	w8, [sp, 328]
	str	w8, [sp, 136]
	ldr	w8, [sp, 320]
	str	w8, [sp, 128]
	ldr	w8, [sp, 192]
	str	w8, [sp, 120]
	ldr	w8, [sp, 196]
	str	w8, [sp, 112]
	ldr	w8, [sp, 200]
	str	w8, [sp, 104]
	ldr	w8, [sp, 204]
	str	w8, [sp, 96]
	ldr	w8, [sp, 208]
	str	w8, [sp, 88]
	ldr	w8, [sp, 212]
	str	w8, [sp, 80]
	ldr	w8, [sp, 216]
	str	w8, [sp, 72]
	ldr	w8, [sp, 220]
	str	w8, [sp, 64]
	str	w7, [sp, 56]
	str	w6, [sp, 48]
	str	w5, [sp, 40]
	str	w4, [sp, 32]
	str	w3, [sp, 24]
	str	w2, [sp, 16]
	str	w1, [sp, 8]
	str	w0, [sp]
	mov	w7, w16
	mov	w6, w15
	mov	w5, w14
	mov	w4, w13
	mov	w3, w12
	mov	w2, w11
	mov	w1, w10
	mov	w0, w9
	bl	_Z11param32_reciiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii
	mov	w1, w0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 296]
	ldr	x2, [x0]
	subs	x3, x3, x2
	mov	x2, 0
	beq	.L14
	bl	__stack_chk_fail
.L14:
	mov	w0, w1
	ldp	x29, x30, [sp, 304]
	add	sp, sp, 320
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	_Z7param16iiiiiiiiiiiiiiii, .-_Z7param16iiiiiiiiiiiiiiii
	.align	2
	.global	main
	.type	main, %function
main:
.LFB4:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	sub	sp, sp, #528
	.cfi_def_cfa_offset 544
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 520]
	mov	x1, 0
	bl	getint
	str	w0, [sp, 200]
	bl	getint
	str	w0, [sp, 204]
	bl	getint
	str	w0, [sp, 208]
	bl	getint
	str	w0, [sp, 212]
	bl	getint
	str	w0, [sp, 216]
	bl	getint
	str	w0, [sp, 220]
	bl	getint
	str	w0, [sp, 224]
	bl	getint
	str	w0, [sp, 228]
	bl	getint
	str	w0, [sp, 232]
	bl	getint
	str	w0, [sp, 236]
	bl	getint
	str	w0, [sp, 240]
	bl	getint
	str	w0, [sp, 244]
	bl	getint
	str	w0, [sp, 248]
	bl	getint
	str	w0, [sp, 252]
	bl	getint
	str	w0, [sp, 256]
	bl	getint
	str	w0, [sp, 260]
	add	x0, sp, 264
	movi	v0.4s, 0
	stp	q0, q0, [x0]
	stp	q0, q0, [x0, 32]
	stp	q0, q0, [x0, 64]
	stp	q0, q0, [x0, 96]
	stp	q0, q0, [x0, 128]
	stp	q0, q0, [x0, 160]
	stp	q0, q0, [x0, 192]
	stp	q0, q0, [x0, 224]
	mov	w0, 8848
	str	w0, [sp, 268]
	ldr	w0, [sp, 260]
	str	w0, [sp, 56]
	ldr	w0, [sp, 256]
	str	w0, [sp, 48]
	ldr	w0, [sp, 252]
	str	w0, [sp, 40]
	ldr	w0, [sp, 248]
	str	w0, [sp, 32]
	ldr	w0, [sp, 244]
	str	w0, [sp, 24]
	ldr	w0, [sp, 240]
	str	w0, [sp, 16]
	ldr	w0, [sp, 236]
	str	w0, [sp, 8]
	ldr	w0, [sp, 232]
	str	w0, [sp]
	ldr	w7, [sp, 228]
	ldr	w6, [sp, 224]
	ldr	w5, [sp, 220]
	ldr	w4, [sp, 216]
	ldr	w3, [sp, 212]
	ldr	w2, [sp, 208]
	ldr	w1, [sp, 204]
	ldr	w0, [sp, 200]
	bl	_Z7param16iiiiiiiiiiiiiiii
	str	w0, [sp, 264]
	mov	w0, 1
	str	w0, [sp, 196]
	b	.L16
.L17:
	ldr	w0, [sp, 196]
	sub	w0, w0, #1
	sxtw	x0, w0
	lsl	x0, x0, 3
	add	x1, sp, 268
	ldr	w0, [x1, x0]
	sub	w2, w0, #1
	ldrsw	x0, [sp, 196]
	lsl	x0, x0, 3
	add	x1, sp, 264
	str	w2, [x1, x0]
	ldr	w0, [sp, 196]
	sub	w0, w0, #1
	sxtw	x0, w0
	lsl	x0, x0, 3
	add	x1, sp, 264
	ldr	w0, [x1, x0]
	sub	w2, w0, #2
	ldrsw	x0, [sp, 196]
	lsl	x0, x0, 3
	add	x1, sp, 268
	str	w2, [x1, x0]
	ldr	w0, [sp, 196]
	add	w0, w0, 1
	str	w0, [sp, 196]
.L16:
	ldr	w0, [sp, 196]
	cmp	w0, 31
	ble	.L17
	add	x0, sp, 264
	add	x7, x0, 56
	add	x0, sp, 264
	add	x6, x0, 48
	add	x0, sp, 264
	add	x5, x0, 40
	add	x0, sp, 264
	add	x4, x0, 32
	add	x0, sp, 264
	add	x3, x0, 24
	add	x0, sp, 264
	add	x2, x0, 16
	add	x0, sp, 264
	add	x1, x0, 8
	add	x8, sp, 264
	add	x0, sp, 264
	add	x0, x0, 248
	str	x0, [sp, 184]
	add	x0, sp, 264
	add	x0, x0, 240
	str	x0, [sp, 176]
	add	x0, sp, 264
	add	x0, x0, 232
	str	x0, [sp, 168]
	add	x0, sp, 264
	add	x0, x0, 224
	str	x0, [sp, 160]
	add	x0, sp, 264
	add	x0, x0, 216
	str	x0, [sp, 152]
	add	x0, sp, 264
	add	x0, x0, 208
	str	x0, [sp, 144]
	add	x0, sp, 264
	add	x0, x0, 200
	str	x0, [sp, 136]
	add	x0, sp, 264
	add	x0, x0, 192
	str	x0, [sp, 128]
	add	x0, sp, 264
	add	x0, x0, 184
	str	x0, [sp, 120]
	add	x0, sp, 264
	add	x0, x0, 176
	str	x0, [sp, 112]
	add	x0, sp, 264
	add	x0, x0, 168
	str	x0, [sp, 104]
	add	x0, sp, 264
	add	x0, x0, 160
	str	x0, [sp, 96]
	add	x0, sp, 264
	add	x0, x0, 152
	str	x0, [sp, 88]
	add	x0, sp, 264
	add	x0, x0, 144
	str	x0, [sp, 80]
	add	x0, sp, 264
	add	x0, x0, 136
	str	x0, [sp, 72]
	add	x0, sp, 264
	add	x0, x0, 128
	str	x0, [sp, 64]
	add	x0, sp, 264
	add	x0, x0, 120
	str	x0, [sp, 56]
	add	x0, sp, 264
	add	x0, x0, 112
	str	x0, [sp, 48]
	add	x0, sp, 264
	add	x0, x0, 104
	str	x0, [sp, 40]
	add	x0, sp, 264
	add	x0, x0, 96
	str	x0, [sp, 32]
	add	x0, sp, 264
	add	x0, x0, 88
	str	x0, [sp, 24]
	add	x0, sp, 264
	add	x0, x0, 80
	str	x0, [sp, 16]
	add	x0, sp, 264
	add	x0, x0, 72
	str	x0, [sp, 8]
	add	x0, sp, 264
	add	x0, x0, 64
	str	x0, [sp]
	mov	x0, x8
	bl	_Z11param32_arrPiS_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_
	bl	putint
	mov	w0, 10
	bl	putch
	mov	w0, 0
	mov	w1, w0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 520]
	ldr	x2, [x0]
	subs	x3, x3, x2
	mov	x2, 0
	beq	.L19
	bl	__stack_chk_fail
.L19:
	mov	w0, w1
	add	sp, sp, 528
	.cfi_def_cfa_offset 16
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
