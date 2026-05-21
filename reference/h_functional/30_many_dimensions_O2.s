	.arch armv8-a
	.file	"30_many_dimensions.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z3sumPiPA2_iPA2_S0_PA2_S2_PA2_S4_PA2_S6_PA2_S8_PA2_SA_PA2_SC_PA2_SE_PA2_SG_PA2_SI_PA2_SK_PA2_SM_PA2_SO_PA2_SQ_PA2_SS_PA2_SU_PA2_SW_
	.type	_Z3sumPiPA2_iPA2_S0_PA2_S2_PA2_S4_PA2_S6_PA2_S8_PA2_SA_PA2_SC_PA2_SE_PA2_SG_PA2_SI_PA2_SK_PA2_SM_PA2_SO_PA2_SQ_PA2_SS_PA2_SU_PA2_SW_, %function
_Z3sumPiPA2_iPA2_S0_PA2_S2_PA2_S4_PA2_S6_PA2_S8_PA2_SA_PA2_SC_PA2_SE_PA2_SG_PA2_SI_PA2_SK_PA2_SM_PA2_SO_PA2_SQ_PA2_SS_PA2_SU_PA2_SW_:
.LFB0:
	.cfi_startproc
	ldr	w8, [x1, 8]
	ldr	w0, [x0]
	ldr	w1, [x2, 4]
	add	w0, w0, w8
	ldr	w2, [x3, 40]
	add	w0, w0, w1
	ldr	w1, [x4, 24]
	ldp	x3, x8, [sp]
	add	w0, w0, w2
	add	w0, w0, w1
	ldr	w1, [x5, 228]
	ldp	x2, x5, [sp, 16]
	add	w0, w0, w1
	ldr	w4, [x6, 56]
	ldr	x1, [sp, 32]
	add	w0, w0, w4
	ldr	w6, [x7, 964]
	ldr	w3, [x3, 224]
	add	x4, x1, 16384
	add	w0, w0, w6
	ldr	w1, [x8, 804]
	add	w0, w0, w3
	add	w0, w0, w1
	ldr	w1, [x2, 1996]
	ldr	x8, [sp, 40]
	add	w0, w0, w1
	ldr	w1, [x5, 3224]
	ldp	x3, x5, [sp, 56]
	add	w0, w0, w1
	ldp	x2, x1, [sp, 72]
	ldr	x6, [sp, 48]
	ldr	w7, [x4, 10016]
	add	x3, x3, 245760
	ldr	w4, [x8, 508]
	ldr	w6, [x6, 124]
	add	w0, w0, w7
	add	x2, x2, 819200
	add	w0, w0, w4
	add	x1, x1, 278528
	ldr	w4, [x3, 912]
	add	w0, w0, w6
	ldr	w3, [x5, 15956]
	ldr	w2, [x2, 9164]
	add	w0, w0, w4
	ldr	w1, [x1, 3072]
	add	w0, w0, w3
	add	w0, w0, w2
	add	w0, w0, w1
	ret
	.cfi_endproc
.LFE0:
	.size	_Z3sumPiPA2_iPA2_S0_PA2_S2_PA2_S4_PA2_S6_PA2_S8_PA2_SA_PA2_SC_PA2_SE_PA2_SG_PA2_SI_PA2_SK_PA2_SM_PA2_SO_PA2_SQ_PA2_SS_PA2_SU_PA2_SW_, .-_Z3sumPiPA2_iPA2_S0_PA2_S2_PA2_S4_PA2_S6_PA2_S8_PA2_SA_PA2_SC_PA2_SE_PA2_SG_PA2_SI_PA2_SK_PA2_SM_PA2_SO_PA2_SQ_PA2_SS_PA2_SU_PA2_SW_
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -96]!
	.cfi_def_cfa_offset 96
	.cfi_offset 29, -96
	.cfi_offset 30, -88
	mov	x29, sp
	sub	x13, sp, #2097152
	.cfi_def_cfa 13, 2097152
	stp	x19, x20, [sp, 16]
	stp	x21, x22, [sp, 32]
	stp	x23, x24, [sp, 48]
	stp	x25, x26, [sp, 64]
	stp	x27, x28, [sp, 80]
.LPSRL0:
	sub	sp, sp, 65536
	str	xzr, [sp, 1024]
	cmp	sp, x13
	b.ne	.LPSRL0
	.cfi_def_cfa_register 31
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
	sub	sp, sp, #352
	.cfi_def_cfa_offset 2097504
	str	xzr, [sp, 1024]
	adrp	x3, :got:__stack_chk_guard
	add	x0, sp, 344
	add	x4, sp, 2097152
	ldr	x3, [x3, #:got_lo12:__stack_chk_guard]
	str	x0, [sp, 264]
	add	x4, x4, 240
	mov	x2, 2097152
	ldr	x5, [x3]
	str	x5, [x4, 104]
	mov	x5, 0
	mov	w1, 0
	mov	x24, 4
	mov	x23, 8
	mov	x28, 12
	mov	x25, 16
	bl	memset
	mov	x21, 20
	mov	x26, 24
	mov	x27, 28
	str	xzr, [sp, 216]
.L4:
	ldr	x0, [sp, 216]
	str	xzr, [sp, 208]
	lsl	w1, w0, 17
	lsl	x0, x0, 2
	str	w1, [sp, 136]
	str	x0, [sp, 312]
.L34:
	ldr	x0, [sp, 208]
	str	xzr, [sp, 256]
	lsl	x0, x0, 1
	str	x0, [sp, 304]
	ldr	x0, [sp, 312]
	str	x0, [sp, 200]
	ldr	w0, [sp, 136]
.L32:
	ldr	x1, [sp, 200]
	lsl	x1, x1, 3
	str	x1, [sp, 192]
	add	w1, w0, 65536
	str	w1, [sp, 328]
.L30:
	ldr	x1, [sp, 192]
	lsl	x1, x1, 1
	str	x1, [sp, 296]
	add	w1, w0, 32768
	str	w1, [sp, 320]
	ldr	x1, [sp, 304]
	str	x1, [sp, 184]
.L28:
	ldr	x1, [sp, 184]
	str	w0, [sp, 124]
	add	w0, w0, 16384
	str	w0, [sp, 324]
	lsl	x1, x1, 3
	str	x1, [sp, 176]
.L26:
	ldr	x0, [sp, 176]
	str	xzr, [sp, 248]
	lsl	x0, x0, 1
	str	x0, [sp, 288]
	ldr	x0, [sp, 296]
	str	x0, [sp, 168]
	ldr	w0, [sp, 124]
	str	w0, [sp, 140]
.L24:
	ldr	x0, [sp, 168]
	str	xzr, [sp, 240]
	lsl	x0, x0, 3
	str	x0, [sp, 160]
	ldr	w0, [sp, 140]
	str	w0, [sp, 272]
.L22:
	ldr	x0, [sp, 160]
	str	xzr, [sp, 232]
	ldr	x1, [sp, 264]
	add	x0, x1, x0, lsl 10
	str	x0, [sp, 280]
	ldr	x0, [sp, 288]
	str	x0, [sp, 152]
	ldr	w0, [sp, 272]
.L20:
	ldr	x1, [sp, 152]
	str	w0, [sp, 132]
	add	w0, w0, 1024
	str	w0, [sp, 332]
	lsl	x1, x1, 2
	str	x1, [sp, 144]
.L18:
	ldr	w0, [sp, 132]
	ldr	x30, [sp, 280]
	add	w1, w0, 128
	str	w1, [sp, 128]
	add	w0, w0, 640
	ldr	x1, [sp, 144]
	str	w0, [sp, 276]
	lsl	x1, x1, 1
	str	x1, [sp, 224]
.L16:
	ldr	w22, [sp, 128]
	ldr	x0, [sp, 224]
	stp	x0, xzr, [sp, 104]
.L14:
	sub	w18, w22, #128
	ldr	x0, [sp, 104]
	lsl	x20, x0, 1
.L12:
	neg	x2, x20, lsl 7
	add	w16, w18, 16
	mov	x19, 0
.L10:
	mov	w4, w16
	sub	x17, x30, x2
	mov	x7, 0
	neg	x15, x2
	sub	x14, x24, x2
	sub	x13, x23, x2
	sub	x12, x28, x2
	sub	x11, x25, x2
	sub	x10, x21, x2
	sub	x9, x26, x2
	sub	x8, x27, x2
	sub	w0, w4, #16
	add	x3, x17, x7, lsl 6
.L5:
	add	x1, x3, x2
	add	w5, w0, 1
	add	w6, w0, 2
	add	x3, x3, 32
	str	w0, [x1, x15]
	str	w5, [x1, x14]
	add	w5, w0, 3
	str	w6, [x1, x13]
	add	w6, w0, 4
	str	w5, [x1, x12]
	add	w5, w0, 5
	str	w6, [x1, x11]
	add	w6, w0, 6
	str	w5, [x1, x10]
	add	w5, w0, 7
	str	w6, [x1, x9]
	add	w0, w0, 8
	str	w5, [x1, x8]
	cmp	w0, w4
	bne	.L5
	add	w4, w4, 16
	cbnz	x7, .L6
	mov	x7, 1
	sub	w0, w4, #16
	add	x3, x17, x7, lsl 6
	b	.L5
	.p2align 2,,3
.L6:
	sub	x2, x2, #128
	add	w16, w16, 32
	cbnz	x19, .L7
	mov	x19, x7
	b	.L10
	.p2align 2,,3
.L7:
	add	w18, w18, 64
	add	x20, x20, 2
	cmp	w18, w22
	bne	.L12
	ldp	x1, x0, [sp, 104]
	add	w22, w18, 128
	add	x0, x0, 4
	add	x1, x1, 2
	stp	x1, x0, [sp, 104]
	cmp	x0, 8
	bne	.L14
	ldr	w0, [sp, 128]
	add	x30, x30, 1024
	ldr	w1, [sp, 276]
	add	w0, w0, 256
	str	w0, [sp, 128]
	cmp	w0, w1
	bne	.L16
	ldr	x1, [sp, 144]
	ldr	w0, [sp, 132]
	add	x1, x1, 4
	str	x1, [sp, 144]
	ldr	w1, [sp, 332]
	add	w0, w0, 512
	str	w0, [sp, 132]
	cmp	w0, w1
	bne	.L18
	ldr	x2, [sp, 152]
	ldr	x0, [sp, 232]
	add	x2, x2, 2
	str	x2, [sp, 152]
	sub	x1, x0, #16
	str	x1, [sp, 232]
	ldr	w0, [sp, 132]
	cmn	x1, #32
	bne	.L20
	ldr	w1, [sp, 272]
	ldr	x0, [sp, 240]
	add	w1, w1, 2048
	str	w1, [sp, 272]
	ldr	x1, [sp, 160]
	add	x0, x0, 2
	str	x0, [sp, 240]
	add	x1, x1, 8
	str	x1, [sp, 160]
	cmp	x0, 4
	bne	.L22
	ldr	w1, [sp, 140]
	ldr	x0, [sp, 248]
	add	w1, w1, 4096
	str	w1, [sp, 140]
	ldr	x1, [sp, 168]
	add	x0, x0, 32
	str	x0, [sp, 248]
	add	x1, x1, 2
	str	x1, [sp, 168]
	cmp	x0, 64
	bne	.L24
	ldr	x1, [sp, 176]
	ldr	w0, [sp, 124]
	add	x1, x1, 8
	str	x1, [sp, 176]
	ldr	w1, [sp, 324]
	add	w0, w0, 8192
	str	w0, [sp, 124]
	cmp	w0, w1
	bne	.L26
	ldr	x0, [sp, 184]
	ldr	w1, [sp, 124]
	ldr	w2, [sp, 320]
	add	x0, x0, 2
	str	x0, [sp, 184]
	mov	w0, w1
	cmp	w1, w2
	bne	.L28
	ldr	x0, [sp, 192]
	ldr	w1, [sp, 124]
	ldr	w2, [sp, 328]
	add	x0, x0, 8
	str	x0, [sp, 192]
	mov	w0, w1
	cmp	w1, w2
	bne	.L30
	ldr	x2, [sp, 200]
	ldr	x0, [sp, 256]
	add	x2, x2, 2
	str	x2, [sp, 200]
	add	x1, x0, 2
	str	x1, [sp, 256]
	ldr	w0, [sp, 124]
	cmp	x1, 4
	bne	.L32
	ldr	x0, [sp, 208]
	ldr	w1, [sp, 136]
	add	x0, x0, 8
	str	x0, [sp, 208]
	add	w1, w1, 131072
	str	w1, [sp, 136]
	cmp	x0, 16
	bne	.L34
	ldr	x0, [sp, 216]
	add	x0, x0, 2
	str	x0, [sp, 216]
	cmp	x0, 4
	bne	.L4
	ldr	x8, [sp, 264]
	stp	x8, x8, [sp]
	mov	x3, x8
	mov	x2, x8
	mov	x1, x8
	mov	x7, x8
	mov	x6, x8
	mov	x5, x8
	mov	x4, x8
	stp	x8, x8, [sp, 16]
	mov	x0, x8
	stp	x8, x8, [sp, 32]
	stp	x8, x8, [sp, 48]
	stp	x8, x8, [sp, 64]
	str	x8, [sp, 80]
	bl	_Z3sumPiPA2_iPA2_S0_PA2_S2_PA2_S4_PA2_S6_PA2_S8_PA2_SA_PA2_SC_PA2_SE_PA2_SG_PA2_SI_PA2_SK_PA2_SM_PA2_SO_PA2_SQ_PA2_SS_PA2_SU_PA2_SW_
	bl	putint
	adrp	x0, :got:__stack_chk_guard
	add	x2, sp, 2097152
	add	x2, x2, 240
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [x2, 104]
	ldr	x1, [x0]
	subs	x3, x3, x1
	mov	x1, 0
	bne	.L38
	add	sp, sp, 352
	.cfi_remember_state
	.cfi_def_cfa_offset 2097152
	add	sp, sp, 2097152
	.cfi_def_cfa_offset 0
	mov	w0, 0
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
	ret
.L38:
	.cfi_restore_state
	bl	__stack_chk_fail
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
