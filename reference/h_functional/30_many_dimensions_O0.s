	.arch armv8-a
	.file	"30_many_dimensions.cpp"
	.text
	.align	2
	.global	_Z3sumPiPA2_iPA2_S0_PA2_S2_PA2_S4_PA2_S6_PA2_S8_PA2_SA_PA2_SC_PA2_SE_PA2_SG_PA2_SI_PA2_SK_PA2_SM_PA2_SO_PA2_SQ_PA2_SS_PA2_SU_PA2_SW_
	.type	_Z3sumPiPA2_iPA2_S0_PA2_S2_PA2_S4_PA2_S6_PA2_S8_PA2_SA_PA2_SC_PA2_SE_PA2_SG_PA2_SI_PA2_SK_PA2_SM_PA2_SO_PA2_SQ_PA2_SS_PA2_SU_PA2_SW_, %function
_Z3sumPiPA2_iPA2_S0_PA2_S2_PA2_S4_PA2_S6_PA2_S8_PA2_SA_PA2_SC_PA2_SE_PA2_SG_PA2_SI_PA2_SK_PA2_SM_PA2_SO_PA2_SQ_PA2_SS_PA2_SU_PA2_SW_:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #64
	.cfi_def_cfa_offset 64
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
	ldr	x0, [sp, 48]
	add	x0, x0, 8
	ldr	w0, [x0]
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	ldr	w0, [x0, 4]
	add	w1, w1, w0
	ldr	x0, [sp, 32]
	add	x0, x0, 32
	ldr	w0, [x0, 8]
	add	w1, w1, w0
	ldr	x0, [sp, 24]
	ldr	w0, [x0, 24]
	add	w1, w1, w0
	ldr	x0, [sp, 16]
	add	x0, x0, 128
	ldr	w0, [x0, 100]
	add	w1, w1, w0
	ldr	x0, [sp, 8]
	ldr	w0, [x0, 56]
	add	w1, w1, w0
	ldr	x0, [sp]
	add	x0, x0, 512
	ldr	w0, [x0, 452]
	add	w1, w1, w0
	ldr	x0, [sp, 64]
	ldr	w0, [x0, 224]
	add	w1, w1, w0
	ldr	x0, [sp, 72]
	ldr	w0, [x0, 804]
	add	w1, w1, w0
	ldr	x0, [sp, 80]
	ldr	w0, [x0, 1996]
	add	w1, w1, w0
	ldr	x0, [sp, 88]
	ldr	w0, [x0, 3224]
	add	w1, w1, w0
	ldr	x0, [sp, 96]
	add	x0, x0, 16384
	ldr	w0, [x0, 10016]
	add	w1, w1, w0
	ldr	x0, [sp, 104]
	ldr	w0, [x0, 508]
	add	w1, w1, w0
	ldr	x0, [sp, 112]
	ldr	w0, [x0, 124]
	add	w1, w1, w0
	ldr	x0, [sp, 120]
	add	x0, x0, 131072
	add	x0, x0, 114688
	ldr	w0, [x0, 912]
	add	w1, w1, w0
	ldr	x0, [sp, 128]
	ldr	w0, [x0, 15956]
	add	w1, w1, w0
	ldr	x0, [sp, 136]
	add	x0, x0, 524288
	add	x0, x0, 294912
	ldr	w0, [x0, 9164]
	add	w1, w1, w0
	ldr	x0, [sp, 144]
	add	x0, x0, 278528
	ldr	w0, [x0, 3072]
	add	w0, w1, w0
	add	sp, sp, 64
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z3sumPiPA2_iPA2_S0_PA2_S2_PA2_S4_PA2_S6_PA2_S8_PA2_SA_PA2_SC_PA2_SE_PA2_SG_PA2_SI_PA2_SK_PA2_SM_PA2_SO_PA2_SQ_PA2_SS_PA2_SU_PA2_SW_, .-_Z3sumPiPA2_iPA2_S0_PA2_S2_PA2_S4_PA2_S6_PA2_S8_PA2_SA_PA2_SC_PA2_SE_PA2_SG_PA2_SI_PA2_SK_PA2_SM_PA2_SO_PA2_SQ_PA2_SS_PA2_SU_PA2_SW_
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
	sub	x13, sp, #2097152
	.cfi_def_cfa 13, 2097152
.LPSRL0:
	sub	sp, sp, 65536
	str	xzr, [sp, 1024]
	cmp	sp, x13
	b.ne	.LPSRL0
	.cfi_def_cfa_register 31
	sub	sp, sp, #192
	.cfi_def_cfa_offset 2097344
	str	xzr, [sp, 1024]
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	add	x1, sp, 2097152
	ldr	x2, [x0]
	str	x2, [x1, 184]
	mov	x2, 0
	add	x0, sp, 184
	mov	x1, 2097152
	mov	x2, x1
	mov	w1, 0
	bl	memset
	str	wzr, [sp, 104]
	str	wzr, [sp, 108]
	b	.L4
.L41:
	str	wzr, [sp, 112]
	b	.L5
.L40:
	str	wzr, [sp, 116]
	b	.L6
.L39:
	str	wzr, [sp, 120]
	b	.L7
.L38:
	str	wzr, [sp, 124]
	b	.L8
.L37:
	str	wzr, [sp, 128]
	b	.L9
.L36:
	str	wzr, [sp, 132]
	b	.L10
.L35:
	str	wzr, [sp, 136]
	b	.L11
.L34:
	str	wzr, [sp, 140]
	b	.L12
.L33:
	str	wzr, [sp, 144]
	b	.L13
.L32:
	str	wzr, [sp, 148]
	b	.L14
.L31:
	str	wzr, [sp, 152]
	b	.L15
.L30:
	str	wzr, [sp, 156]
	b	.L16
.L29:
	str	wzr, [sp, 160]
	b	.L17
.L28:
	str	wzr, [sp, 164]
	b	.L18
.L27:
	str	wzr, [sp, 168]
	b	.L19
.L26:
	str	wzr, [sp, 172]
	b	.L20
.L25:
	str	wzr, [sp, 176]
	b	.L21
.L24:
	str	wzr, [sp, 180]
	b	.L22
.L23:
	ldrsw	x0, [sp, 180]
	ldrsw	x1, [sp, 172]
	ldrsw	x2, [sp, 164]
	ldrsw	x3, [sp, 156]
	ldrsw	x4, [sp, 148]
	ldrsw	x5, [sp, 140]
	ldrsw	x6, [sp, 132]
	ldrsw	x7, [sp, 124]
	ldrsw	x8, [sp, 116]
	ldrsw	x10, [sp, 108]
	ldrsw	x9, [sp, 112]
	lsl	x10, x10, 1
	add	x9, x10, x9
	lsl	x9, x9, 1
	add	x9, x9, x8
	ldrsw	x8, [sp, 120]
	lsl	x9, x9, 1
	add	x8, x9, x8
	lsl	x8, x8, 1
	add	x8, x8, x7
	ldrsw	x7, [sp, 128]
	lsl	x8, x8, 1
	add	x7, x8, x7
	lsl	x7, x7, 1
	add	x7, x7, x6
	ldrsw	x6, [sp, 136]
	lsl	x7, x7, 1
	add	x6, x7, x6
	lsl	x6, x6, 1
	add	x6, x6, x5
	ldrsw	x5, [sp, 144]
	lsl	x6, x6, 1
	add	x5, x6, x5
	lsl	x5, x5, 1
	add	x5, x5, x4
	ldrsw	x4, [sp, 152]
	lsl	x5, x5, 1
	add	x4, x5, x4
	lsl	x4, x4, 1
	add	x4, x4, x3
	ldrsw	x3, [sp, 160]
	lsl	x4, x4, 1
	add	x3, x4, x3
	lsl	x3, x3, 1
	add	x3, x3, x2
	ldrsw	x2, [sp, 168]
	lsl	x3, x3, 1
	add	x2, x3, x2
	lsl	x2, x2, 1
	add	x2, x2, x1
	ldrsw	x1, [sp, 176]
	lsl	x2, x2, 1
	add	x1, x2, x1
	lsl	x1, x1, 1
	add	x0, x1, x0
	lsl	x0, x0, 2
	add	x1, sp, 184
	ldr	w2, [sp, 104]
	str	w2, [x1, x0]
	ldr	w0, [sp, 104]
	add	w0, w0, 1
	str	w0, [sp, 104]
	ldr	w0, [sp, 180]
	add	w0, w0, 1
	str	w0, [sp, 180]
.L22:
	ldr	w0, [sp, 180]
	cmp	w0, 1
	ble	.L23
	ldr	w0, [sp, 176]
	add	w0, w0, 1
	str	w0, [sp, 176]
.L21:
	ldr	w0, [sp, 176]
	cmp	w0, 1
	ble	.L24
	ldr	w0, [sp, 172]
	add	w0, w0, 1
	str	w0, [sp, 172]
.L20:
	ldr	w0, [sp, 172]
	cmp	w0, 1
	ble	.L25
	ldr	w0, [sp, 168]
	add	w0, w0, 1
	str	w0, [sp, 168]
.L19:
	ldr	w0, [sp, 168]
	cmp	w0, 1
	ble	.L26
	ldr	w0, [sp, 164]
	add	w0, w0, 1
	str	w0, [sp, 164]
.L18:
	ldr	w0, [sp, 164]
	cmp	w0, 1
	ble	.L27
	ldr	w0, [sp, 160]
	add	w0, w0, 1
	str	w0, [sp, 160]
.L17:
	ldr	w0, [sp, 160]
	cmp	w0, 1
	ble	.L28
	ldr	w0, [sp, 156]
	add	w0, w0, 1
	str	w0, [sp, 156]
.L16:
	ldr	w0, [sp, 156]
	cmp	w0, 1
	ble	.L29
	ldr	w0, [sp, 152]
	add	w0, w0, 1
	str	w0, [sp, 152]
.L15:
	ldr	w0, [sp, 152]
	cmp	w0, 1
	ble	.L30
	ldr	w0, [sp, 148]
	add	w0, w0, 1
	str	w0, [sp, 148]
.L14:
	ldr	w0, [sp, 148]
	cmp	w0, 1
	ble	.L31
	ldr	w0, [sp, 144]
	add	w0, w0, 1
	str	w0, [sp, 144]
.L13:
	ldr	w0, [sp, 144]
	cmp	w0, 1
	ble	.L32
	ldr	w0, [sp, 140]
	add	w0, w0, 1
	str	w0, [sp, 140]
.L12:
	ldr	w0, [sp, 140]
	cmp	w0, 1
	ble	.L33
	ldr	w0, [sp, 136]
	add	w0, w0, 1
	str	w0, [sp, 136]
.L11:
	ldr	w0, [sp, 136]
	cmp	w0, 1
	ble	.L34
	ldr	w0, [sp, 132]
	add	w0, w0, 1
	str	w0, [sp, 132]
.L10:
	ldr	w0, [sp, 132]
	cmp	w0, 1
	ble	.L35
	ldr	w0, [sp, 128]
	add	w0, w0, 1
	str	w0, [sp, 128]
.L9:
	ldr	w0, [sp, 128]
	cmp	w0, 1
	ble	.L36
	ldr	w0, [sp, 124]
	add	w0, w0, 1
	str	w0, [sp, 124]
.L8:
	ldr	w0, [sp, 124]
	cmp	w0, 1
	ble	.L37
	ldr	w0, [sp, 120]
	add	w0, w0, 1
	str	w0, [sp, 120]
.L7:
	ldr	w0, [sp, 120]
	cmp	w0, 1
	ble	.L38
	ldr	w0, [sp, 116]
	add	w0, w0, 1
	str	w0, [sp, 116]
.L6:
	ldr	w0, [sp, 116]
	cmp	w0, 1
	ble	.L39
	ldr	w0, [sp, 112]
	add	w0, w0, 1
	str	w0, [sp, 112]
.L5:
	ldr	w0, [sp, 112]
	cmp	w0, 1
	ble	.L40
	ldr	w0, [sp, 108]
	add	w0, w0, 1
	str	w0, [sp, 108]
.L4:
	ldr	w0, [sp, 108]
	cmp	w0, 1
	ble	.L41
	add	x7, sp, 184
	add	x6, sp, 184
	add	x5, sp, 184
	add	x4, sp, 184
	add	x3, sp, 184
	add	x2, sp, 184
	add	x1, sp, 184
	add	x8, sp, 184
	add	x0, sp, 184
	str	x0, [sp, 80]
	add	x0, sp, 184
	str	x0, [sp, 72]
	add	x0, sp, 184
	str	x0, [sp, 64]
	add	x0, sp, 184
	str	x0, [sp, 56]
	add	x0, sp, 184
	str	x0, [sp, 48]
	add	x0, sp, 184
	str	x0, [sp, 40]
	add	x0, sp, 184
	str	x0, [sp, 32]
	add	x0, sp, 184
	str	x0, [sp, 24]
	add	x0, sp, 184
	str	x0, [sp, 16]
	add	x0, sp, 184
	str	x0, [sp, 8]
	add	x0, sp, 184
	str	x0, [sp]
	mov	x0, x8
	bl	_Z3sumPiPA2_iPA2_S0_PA2_S2_PA2_S4_PA2_S6_PA2_S8_PA2_SA_PA2_SC_PA2_SE_PA2_SG_PA2_SI_PA2_SK_PA2_SM_PA2_SO_PA2_SQ_PA2_SS_PA2_SU_PA2_SW_
	bl	putint
	mov	w0, 0
	mov	w1, w0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	add	x3, sp, 2097152
	ldr	x4, [x3, 184]
	ldr	x2, [x0]
	subs	x4, x4, x2
	mov	x2, 0
	beq	.L43
	bl	__stack_chk_fail
.L43:
	mov	w0, w1
	add	sp, sp, 192
	.cfi_def_cfa_offset 2097152
	add	sp, sp, 2097152
	.cfi_def_cfa_offset 0
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
