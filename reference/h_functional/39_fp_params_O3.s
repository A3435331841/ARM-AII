	.arch armv8-a
	.file	"39_fp_params.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z10params_f40ffffffffffffffffffffffffffffffffffffffff
	.type	_Z10params_f40ffffffffffffffffffffffffffffffffffffffff, %function
_Z10params_f40ffffffffffffffffffffffffffffffffffffffff:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #160
	.cfi_def_cfa_offset 160
	adrp	x0, :got:__stack_chk_guard
	stp	x29, x30, [sp, 64]
	.cfi_offset 29, -96
	.cfi_offset 30, -88
	add	x29, sp, 64
	ldr	s25, [sp, 408]
	str	s0, [sp, 12]
	str	x19, [sp, 80]
	stp	d8, d9, [sp, 96]
	fcmp	s25, #0.0
	ldr	s24, [sp, 168]
	stp	d10, d11, [sp, 112]
	.cfi_offset 19, -80
	.cfi_offset 72, -64
	.cfi_offset 73, -56
	.cfi_offset 74, -48
	.cfi_offset 75, -40
	ldr	s9, [sp, 176]
	stp	d12, d13, [sp, 128]
	ldr	s10, [sp, 184]
	stp	d14, d15, [sp, 144]
	.cfi_offset 76, -32
	.cfi_offset 77, -24
	.cfi_offset 78, -16
	.cfi_offset 79, -8
	ldr	s20, [sp, 200]
	ldr	s13, [sp, 208]
	ldr	s8, [sp, 216]
	ldr	s23, [sp, 232]
	ldr	s15, [sp, 240]
	ldr	s29, [sp, 248]
	ldr	s22, [sp, 264]
	ldr	s14, [sp, 272]
	ldr	s28, [sp, 280]
	ldr	s21, [sp, 296]
	ldr	s12, [sp, 304]
	ldr	s11, [sp, 328]
	ldr	s19, [sp, 336]
	ldr	s31, [sp, 360]
	ldr	s18, [sp, 368]
	ldr	s27, [sp, 376]
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	s26, [sp, 384]
	ldr	x1, [x0]
	str	x1, [sp, 56]
	mov	x1, 0
	ldr	s30, [sp, 392]
	ldr	s17, [sp, 400]
	bne	.L11
	str	s3, [sp, 12]
	b	.L2
	.p2align 2,,3
.L12:
	ldr	s3, [sp, 320]
	fmov	s1, s2
	ldr	s2, [sp, 12]
	str	s4, [sp, 12]
	fmov	s4, s5
	fmov	s5, s6
	fmov	s6, s7
	ldr	s7, [sp, 160]
	str	s24, [sp, 160]
	fmov	s24, s9
	fmov	s9, s10
	ldr	s10, [sp, 192]
	str	s20, [sp, 192]
	fmov	s20, s13
	fmov	s13, s8
	ldr	s8, [sp, 224]
	str	s23, [sp, 224]
	fmov	s23, s15
	fmov	s15, s29
	ldr	s29, [sp, 256]
	str	s22, [sp, 256]
	fmov	s22, s14
	fmov	s14, s28
	ldr	s28, [sp, 288]
	str	s21, [sp, 288]
	fmov	s21, s12
	ldr	s12, [sp, 312]
	str	s3, [sp, 312]
	ldr	s3, [sp, 352]
	str	s31, [sp, 352]
	fmov	s31, s18
	fmov	s18, s27
	fmov	s27, s26
	fmov	s26, s30
	fmov	s30, s17
	fmov	s17, s25
	fmov	s25, s16
	str	s11, [sp, 320]
	fmov	s11, s19
	ldr	s19, [sp, 344]
	str	s3, [sp, 344]
.L2:
	fadd	s16, s0, s1
	fmov	s0, s1
	fadd	s16, s16, s2
	fcmp	s16, #0.0
	beq	.L12
	ldr	s3, [sp, 12]
.L3:
	fadd	s5, s5, s6
	fadd	s24, s24, s9
	ldr	s0, [sp, 160]
	fadd	s20, s20, s13
	fadd	s1, s1, s2
	fadd	s21, s21, s12
	fadd	s23, s23, s15
	fadd	s19, s11, s19
	fadd	s5, s5, s7
	fadd	s24, s24, s10
	fadd	s20, s20, s8
	fadd	s22, s22, s14
	fadd	s1, s1, s3
	fadd	s18, s31, s18
	fadd	s23, s23, s29
	fadd	s17, s30, s17
	fadd	s5, s5, s0
	ldr	s0, [sp, 192]
	fadd	s22, s22, s28
	add	x19, sp, 16
	fadd	s1, s1, s4
	fadd	s18, s18, s27
	fadd	s24, s24, s0
	ldr	s0, [sp, 224]
	fadd	s17, s17, s25
	mov	x1, x19
	mov	w0, 10
	fadd	s20, s20, s0
	ldr	s0, [sp, 312]
	ins	v1.s[1], v5.s[0]
	fadd	s18, s18, s26
	fadd	s17, s17, s16
	fadd	s21, s21, s0
	ldr	s0, [sp, 344]
	ins	v1.s[2], v24.s[0]
	fadd	s19, s19, s0
	ldr	s0, [sp, 256]
	stp	s18, s17, [sp, 48]
	fadd	s23, s23, s0
	ldr	s0, [sp, 288]
	ins	v1.s[3], v20.s[0]
	fadd	s22, s22, s0
	ldr	s0, [sp, 320]
	str	q1, [sp, 16]
	fadd	s21, s21, s0
	ldr	s0, [sp, 352]
	stp	s23, s22, [sp, 32]
	fadd	s19, s19, s0
	stp	s21, s19, [sp, 40]
	bl	putfarray
	adrp	x1, .LANCHOR0
	adrp	x0, :got:__stack_chk_guard
	ldrsw	x1, [x1, #:lo12:.LANCHOR0]
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 56]
	ldr	x2, [x0]
	subs	x3, x3, x2
	mov	x2, 0
	ldr	s0, [x19, x1, lsl 2]
	bne	.L13
	ldp	x29, x30, [sp, 64]
	ldr	x19, [sp, 80]
	ldp	d8, d9, [sp, 96]
	ldp	d10, d11, [sp, 112]
	ldp	d12, d13, [sp, 128]
	ldp	d14, d15, [sp, 144]
	add	sp, sp, 160
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
	.cfi_restore 19
	.cfi_restore 78
	.cfi_restore 79
	.cfi_restore 76
	.cfi_restore 77
	.cfi_restore 74
	.cfi_restore 75
	.cfi_restore 72
	.cfi_restore 73
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L11:
	.cfi_restore_state
	ldr	s0, [sp, 344]
	fmov	s16, s25
	fmov	s25, s17
	fmov	s17, s30
	fmov	s30, s26
	fmov	s26, s27
	fmov	s27, s18
	fmov	s18, s31
	ldr	s31, [sp, 352]
	str	s0, [sp, 352]
	ldr	s0, [sp, 312]
	str	s12, [sp, 312]
	fmov	s12, s21
	str	s19, [sp, 344]
	fmov	s19, s11
	ldr	s21, [sp, 288]
	str	s28, [sp, 288]
	fmov	s28, s14
	fmov	s14, s22
	ldr	s22, [sp, 256]
	str	s29, [sp, 256]
	fmov	s29, s15
	fmov	s15, s23
	ldr	s23, [sp, 224]
	str	s8, [sp, 224]
	fmov	s8, s13
	fmov	s13, s20
	ldr	s20, [sp, 192]
	str	s10, [sp, 192]
	fmov	s10, s9
	fmov	s9, s24
	ldr	s24, [sp, 160]
	str	s7, [sp, 160]
	fmov	s7, s6
	fmov	s6, s5
	fmov	s5, s4
	fmov	s4, s3
	fmov	s3, s2
	fmov	s2, s1
	ldr	s1, [sp, 12]
	ldr	s11, [sp, 320]
	str	s0, [sp, 320]
	b	.L3
.L13:
	bl	__stack_chk_fail
	.cfi_endproc
.LFE0:
	.size	_Z10params_f40ffffffffffffffffffffffffffffffffffffffff, .-_Z10params_f40ffffffffffffffffffffffffffffffffffffffff
	.align	2
	.p2align 4,,11
	.global	_Z14params_f40_i24iiifiiifffiffififfffffifiifffffififfffiifffifiiffffiiiffffffifif
	.type	_Z14params_f40_i24iiifiiifffiffififfffffifiifffffififfffiifffifiiffffiiiffffffifif, %function
_Z14params_f40_i24iiifiiifffiffififfffffifiifffffififfffiifffifiiffffiiiffffffifif:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	adrp	x12, :got:__stack_chk_guard
	stp	x29, x30, [sp, 80]
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	add	x29, sp, 80
	ldr	x12, [x12, #:got_lo12:__stack_chk_guard]
	str	x19, [sp, 96]
	str	d8, [sp, 104]
	.cfi_offset 19, -16
	.cfi_offset 72, -8
	ldr	x15, [x12]
	str	x15, [sp, 72]
	mov	x15, 0
	ldr	w10, [sp, 112]
	ldr	w18, [sp, 160]
	ldr	w9, [sp, 176]
	ldr	w11, [sp, 184]
	ldr	w16, [sp, 232]
	ldr	w30, [sp, 248]
	ldr	w17, [sp, 288]
	ldr	w14, [sp, 296]
	ldr	w13, [sp, 344]
	ldr	w8, [sp, 352]
	ldr	w12, [sp, 400]
	ldr	w15, [sp, 408]
	ldr	s18, [sp, 120]
	ldr	s17, [sp, 128]
	ldr	s23, [sp, 136]
	ldr	s20, [sp, 192]
	ldr	s26, [sp, 208]
	ldr	s19, [sp, 224]
	ldr	s16, [sp, 264]
	ldr	s21, [sp, 304]
	ldr	s29, [sp, 312]
	ldr	s22, [sp, 360]
	ldr	s25, [sp, 376]
	ldr	s24, [sp, 384]
	ldr	s31, [sp, 416]
	ldr	w19, [sp, 480]
	ldr	s27, [sp, 424]
	ldr	s30, [sp, 432]
	ldr	s28, [sp, 440]
	cbnz	w0, .L19
	.p2align 3,,7
.L17:
	mov	w0, w3
	cbz	w0, .L17
.L19:
	ldr	s8, [sp, 320]
	fadd	s18, s18, s25
	fadd	s5, s5, s24
	add	w3, w3, w7
	ldr	w7, [sp, 392]
	add	w1, w3, w1
	fadd	s17, s17, s8
	ldr	s8, [sp, 272]
	fadd	s18, s18, s21
	add	w4, w4, w7
	fadd	s5, s5, s7
	ldr	s7, [sp, 200]
	fadd	s0, s0, s8
	ldr	s8, [sp, 456]
	ldr	w7, [sp, 328]
	add	w5, w4, w5
	fadd	s18, s18, s2
	ldr	s2, [sp, 336]
	fadd	s16, s16, s8
	ldr	s8, [sp, 256]
	add	w11, w11, w7
	ldr	w7, [sp, 464]
	fadd	s5, s5, s2
	ldr	s2, [sp, 280]
	fadd	s20, s20, s8
	ldr	s8, [sp, 216]
	fadd	s16, s16, s31
	add	w7, w8, w7
	add	w7, w7, w30
	add	w3, w2, w18
	fadd	s1, s1, s8
	ldr	s8, [sp, 368]
	fadd	s20, s20, s30
	add	w3, w3, w16
	fadd	s16, s16, s27
	add	w2, w9, w14
	fadd	s19, s19, s8
	ldr	s8, [sp, 472]
	fadd	s1, s1, s29
	add	w6, w6, w12
	fadd	s20, s20, s26
	add	w2, w2, w13
	fadd	s17, s17, s8
	ldr	s8, [sp, 152]
	fadd	s19, s19, s28
	add	w6, w6, w0
	mov	w0, 10
	fadd	s0, s0, s8
	fadd	s17, s17, s4
	ins	v16.s[1], v20.s[0]
	fadd	s19, s19, s22
	fadd	s4, s0, s3
	fmov	s0, w1
	add	w1, w11, w19
	fmov	s3, w1
	ins	v0.s[1], w5
	add	w1, w10, w17
	ins	v3.s[1], w7
	add	w1, w1, w15
	ins	v17.s[1], v4.s[0]
	mov	x19, sp
	fadd	s4, s1, s23
	ldr	s1, [sp, 168]
	ins	v0.s[2], w3
	ins	v16.s[2], v19.s[0]
	fadd	s1, s1, s7
	ldr	s7, [sp, 448]
	ins	v17.s[2], v4.s[0]
	ins	v3.s[2], w1
	ins	v0.s[3], w2
	fadd	s6, s6, s7
	add	x1, sp, 32
	fadd	s1, s1, s2
	ldr	s2, [sp, 144]
	ins	v16.s[3], v5.s[0]
	ins	v3.s[3], w6
	fadd	s6, s6, s2
	ldr	s2, [sp, 488]
	ins	v17.s[3], v18.s[0]
	fadd	s1, s1, s2
	ldr	s2, [sp, 240]
	stp	q0, q3, [sp]
	fadd	s6, s6, s2
	stp	q17, q16, [sp, 32]
	stp	s1, s6, [sp, 64]
	bl	putfarray
	mov	x1, x19
	mov	w0, 8
	bl	putarray
	ldp	q1, q0, [sp]
	adrp	x1, .LANCHOR0
	ldp	q3, q2, [sp, 32]
	adrp	x0, :got:__stack_chk_guard
	scvtf	v1.4s, v1.4s
	ldrsw	x1, [x1, #:lo12:.LANCHOR0]
	scvtf	v0.4s, v0.4s
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	fsub	v1.4s, v1.4s, v3.4s
	fsub	v0.4s, v0.4s, v2.4s
	fcvtzs	v1.4s, v1.4s
	fcvtzs	v0.4s, v0.4s
	stp	q1, q0, [sp]
	ldr	x3, [sp, 72]
	ldr	x2, [x0]
	subs	x3, x3, x2
	mov	x2, 0
	ldr	s0, [x19, x1, lsl 2]
	scvtf	s0, s0
	bne	.L20
	ldp	x29, x30, [sp, 80]
	ldr	x19, [sp, 96]
	ldr	d8, [sp, 104]
	add	sp, sp, 112
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
	.cfi_restore 19
	.cfi_restore 72
	.cfi_def_cfa_offset 0
	ret
.L20:
	.cfi_restore_state
	bl	__stack_chk_fail
	.cfi_endproc
.LFE1:
	.size	_Z14params_f40_i24iiifiiifffiffififfffffifiifffffififfffiifffifiiffffiiiffffffifif, .-_Z14params_f40_i24iiifiiifffiffififfffffifiifffffififfffiifffifiiffffiiiffffffifif
	.align	2
	.p2align 4,,11
	.global	_Z11params_fa40PfS_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_
	.type	_Z11params_fa40PfS_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_, %function
_Z11params_fa40PfS_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -96]!
	.cfi_def_cfa_offset 96
	.cfi_offset 29, -96
	.cfi_offset 30, -88
	mov	x8, x1
	mov	x1, x2
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	adrp	x9, :got:__stack_chk_guard
	stp	x21, x22, [sp, 32]
	stp	x23, x24, [sp, 48]
	stp	x25, x26, [sp, 64]
	stp	x27, x28, [sp, 80]
	sub	sp, sp, #416
	.cfi_def_cfa_offset 512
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
	add	x2, sp, 512
	mov	x27, x4
	mov	x4, x5
	mov	x5, x6
	mov	x6, x7
	add	x7, sp, 544
	add	x10, sp, 576
	add	x15, sp, 640
	ldp	x28, x26, [x2]
	ldp	x25, x24, [x2, 16]
	ldp	x21, x2, [x7, 16]
	str	x2, [sp, 264]
	ldp	x20, x19, [x10]
	mov	x2, x3
	ldp	x30, x18, [x10, 16]
	ldr	x3, [sp, 624]
	ldr	x10, [sp, 632]
	ldp	x23, x22, [x7]
	ldr	x17, [sp, 608]
	ldr	x16, [sp, 616]
	stp	x3, x10, [sp, 272]
	ldp	x11, x12, [x15]
	stp	x11, x12, [sp, 288]
	ldp	x13, x14, [x15, 16]
	stp	x13, x14, [sp, 304]
	ldr	x15, [sp, 672]
	ldr	x3, [sp, 696]
	stp	x15, x3, [sp, 320]
	add	x3, sp, 680
	ldr	x11, [sp, 728]
	ldp	x15, x14, [x3]
	ldp	x13, x12, [x3, 24]
	ldr	x3, [sp, 752]
	stp	x11, x3, [sp, 344]
	ldr	x3, [sp, 760]
	str	x3, [sp, 360]
	adrp	x3, .LANCHOR0
	ldr	x9, [x9, #:got_lo12:__stack_chk_guard]
	ldrsw	x3, [x3, #:lo12:.LANCHOR0]
	ldr	x10, [sp, 720]
	str	x10, [sp, 336]
	ldr	x11, [sp, 736]
	ldr	x7, [x9]
	str	x7, [sp, 408]
	mov	x7, 0
	ldr	s1, [x8, x3, lsl 2]
	ldr	s3, [x0, x3, lsl 2]
	ldr	x10, [sp, 744]
	ldr	s17, [x27, x3, lsl 2]
	fadd	s3, s3, s1
	ldr	s2, [x4, x3, lsl 2]
	ldr	s1, [x19, x3, lsl 2]
	ldr	s0, [x20, x3, lsl 2]
	fadd	s17, s17, s2
	ldr	s16, [x17, x3, lsl 2]
	ldr	s2, [x16, x3, lsl 2]
	ldr	x7, [sp, 272]
	fadd	s0, s0, s1
	ldr	s1, [x5, x3, lsl 2]
	fadd	s16, s16, s2
	ldr	x9, [sp, 288]
	fadd	s17, s17, s1
	ldr	s1, [x7, x3, lsl 2]
	ldr	x7, [sp, 280]
	fadd	s16, s16, s1
	ldr	s1, [x6, x3, lsl 2]
	ldr	s6, [x9, x3, lsl 2]
	ldr	x9, [sp, 296]
	fadd	s17, s17, s1
	ldr	s2, [x26, x3, lsl 2]
	ldr	s7, [x28, x3, lsl 2]
	ldr	s1, [x7, x3, lsl 2]
	ldr	x7, [sp, 304]
	fadd	s7, s7, s2
	ldr	s4, [x1, x3, lsl 2]
	fadd	s16, s16, s1
	ldr	s2, [x9, x3, lsl 2]
	ldr	s18, [x7, x3, lsl 2]
	ldr	x7, [sp, 312]
	fadd	s3, s3, s4
	fadd	s6, s6, s2
	ldr	s4, [x30, x3, lsl 2]
	ldr	s2, [x25, x3, lsl 2]
	ldr	s5, [x2, x3, lsl 2]
	fadd	s0, s0, s4
	ldr	s1, [x15, x3, lsl 2]
	fadd	s7, s7, s2
	ldr	s2, [x7, x3, lsl 2]
	ldr	x7, [sp, 320]
	fadd	s3, s3, s5
	ldr	s5, [x18, x3, lsl 2]
	fadd	s6, s6, s18
	ldr	s4, [x24, x3, lsl 2]
	ldr	s18, [x14, x3, lsl 2]
	fadd	s0, s0, s5
	ldr	s5, [x7, x3, lsl 2]
	ldr	x7, [sp, 328]
	fadd	s7, s7, s4
	fadd	s5, s5, s1
	ldr	s4, [x23, x3, lsl 2]
	ldr	x0, [sp, 264]
	fadd	s6, s6, s2
	ins	v3.s[1], v17.s[0]
	ldr	s1, [x22, x3, lsl 2]
	fadd	s5, s5, s18
	ldr	s19, [x7, x3, lsl 2]
	ldr	s18, [x0, x3, lsl 2]
	ldr	x0, [sp, 336]
	fadd	s4, s4, s1
	ldr	s22, [x21, x3, lsl 2]
	fadd	s5, s5, s19
	ldr	s2, [x13, x3, lsl 2]
	ldr	s17, [x0, x3, lsl 2]
	ldr	s21, [x12, x3, lsl 2]
	fadd	s4, s4, s22
	ldr	s1, [x11, x3, lsl 2]
	ldr	s20, [x10, x3, lsl 2]
	ldr	x0, [sp, 344]
	fadd	s2, s2, s21
	ldr	x7, [sp, 352]
	fadd	s1, s1, s20
	ins	v0.s[1], v16.s[0]
	ins	v3.s[2], v7.s[0]
	ldr	s7, [x0, x3, lsl 2]
	ldr	s16, [x7, x3, lsl 2]
	fadd	s4, s4, s18
	ldr	x0, [sp, 360]
	fadd	s2, s2, s17
	ins	v0.s[2], v6.s[0]
	fadd	s1, s1, s16
	ins	v3.s[3], v4.s[0]
	ldr	s6, [x0, x3, lsl 2]
	fadd	s2, s2, s7
	ins	v0.s[3], v5.s[0]
	fadd	s1, s1, s6
	fcmp	s6, #0.0
	str	s2, [sp, 400]
	stp	q3, q0, [sp, 368]
	str	s1, [sp, 404]
	beq	.L26
	add	x19, sp, 368
	mov	w0, 10
	mov	x1, x19
	bl	putfarray
	adrp	x0, .LANCHOR0
	ldrsw	x0, [x0, #:lo12:.LANCHOR0]
	ldr	s0, [x19, x0, lsl 2]
.L21:
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 408]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L28
	add	sp, sp, 416
	.cfi_remember_state
	.cfi_def_cfa_offset 96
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
	.p2align 2,,3
.L26:
	.cfi_restore_state
	ldr	x9, [sp, 264]
	stp	x9, x20, [sp, 48]
	mov	x0, x8
	ldr	x9, [sp, 272]
	str	x9, [sp, 104]
	ldr	x9, [sp, 280]
	str	x9, [sp, 112]
	ldr	x9, [sp, 288]
	str	x9, [sp, 120]
	ldr	x9, [sp, 296]
	str	x9, [sp, 128]
	ldr	x9, [sp, 304]
	str	x9, [sp, 136]
	ldr	x9, [sp, 312]
	str	x9, [sp, 144]
	ldr	x9, [sp, 320]
	stp	x26, x25, [sp]
	add	x8, sp, 368
	stp	x24, x23, [sp, 16]
	mov	x7, x28
	mov	x3, x27
	stp	x22, x21, [sp, 32]
	stp	x19, x30, [sp, 64]
	stp	x18, x17, [sp, 80]
	str	x16, [sp, 96]
	str	x9, [sp, 152]
	stp	x15, x14, [sp, 160]
	ldr	x9, [sp, 328]
	stp	x9, x13, [sp, 176]
	ldr	x9, [sp, 336]
	str	x9, [sp, 200]
	ldr	x9, [sp, 344]
	str	x9, [sp, 208]
	ldr	x9, [sp, 352]
	str	x9, [sp, 232]
	ldr	x9, [sp, 360]
	str	x12, [sp, 192]
	stp	x11, x10, [sp, 216]
	str	x9, [sp, 240]
	str	x8, [sp, 248]
	bl	_Z11params_fa40PfS_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_
	b	.L21
.L28:
	bl	__stack_chk_fail
	.cfi_endproc
.LFE2:
	.size	_Z11params_fa40PfS_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_, .-_Z11params_fa40PfS_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_
	.align	2
	.p2align 4,,11
	.global	_Z10params_mixfPiiPffiffS0_S_iiS0_S_S_iS0_S0_fffS0_ifffS_S0_S_S_S0_ffS_iS0_S0_ffS_S_iiffS_iS0_iS_S_ffS0_iS_S0_fifS0_S0_fi
	.type	_Z10params_mixfPiiPffiffS0_S_iiS0_S_S_iS0_S0_fffS0_ifffS_S0_S_S_S0_ffS_iS0_S0_ffS_S_iiffS_iS0_iS_S_ffS0_iS_S0_fifS0_S0_fi, %function
_Z10params_mixfPiiPffiffS0_S_iiS0_S_S_iS0_S0_fffS0_ifffS_S0_S_S_S0_ffS_iS0_S0_ffS_S_iiffS_iS0_iS_S_ffS0_iS_S0_fifS0_S0_fi:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -160]!
	.cfi_def_cfa_offset 160
	.cfi_offset 29, -160
	.cfi_offset 30, -152
	adrp	x17, .LANCHOR0
	adrp	x13, :got:__stack_chk_guard
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	stp	x21, x22, [sp, 32]
	stp	x23, x24, [sp, 48]
	stp	x25, x26, [sp, 64]
	stp	x27, x28, [sp, 80]
	stp	d8, d9, [sp, 96]
	stp	d10, d11, [sp, 112]
	stp	d12, d13, [sp, 128]
	str	d14, [sp, 144]
	sub	sp, sp, #544
	.cfi_def_cfa_offset 704
	.cfi_offset 19, -144
	.cfi_offset 20, -136
	.cfi_offset 21, -128
	.cfi_offset 22, -120
	.cfi_offset 23, -112
	.cfi_offset 24, -104
	.cfi_offset 25, -96
	.cfi_offset 26, -88
	.cfi_offset 27, -80
	.cfi_offset 28, -72
	.cfi_offset 72, -64
	.cfi_offset 73, -56
	.cfi_offset 74, -48
	.cfi_offset 75, -40
	.cfi_offset 76, -32
	.cfi_offset 77, -24
	.cfi_offset 78, -16
	add	x8, sp, 712
	ldr	x27, [sp, 752]
	ldp	x9, x26, [x8, 24]
	stp	x9, x27, [sp, 416]
	ldr	s25, [sp, 768]
	ldp	x11, x10, [x8]
	ldr	x8, [sp, 784]
	ldr	x12, [sp, 704]
	ldr	s24, [sp, 776]
	str	x8, [sp, 392]
	ldr	x16, [sp, 808]
	ldr	x14, [sp, 792]
	mov	x28, x16
	ldrsw	x8, [x17, #:lo12:.LANCHOR0]
	stp	x14, x16, [sp, 432]
	ldr	s26, [sp, 824]
	ldr	x16, [sp, 816]
	ldr	x24, [sp, 856]
	ldr	x23, [sp, 864]
	ldr	s16, [x14, x8, lsl 2]
	ldr	s12, [x16, x8, lsl 2]
	ldr	x13, [x13, #:got_lo12:__stack_chk_guard]
	ldr	x15, [sp, 800]
	fadd	s16, s16, s12
	ldr	x17, [sp, 1000]
	str	x15, [sp, 400]
	ldr	s19, [x23, x8, lsl 2]
	ldr	s12, [x4, x8, lsl 2]
	fadd	s16, s16, s26
	ldr	s18, [x24, x8, lsl 2]
	ldr	s17, [x2, x8, lsl 2]
	ldr	x2, [x13]
	str	x2, [sp, 536]
	mov	x2, 0
	fadd	s20, s3, s12
	ldr	s11, [sp, 832]
	fadd	s18, s18, s19
	ldr	s10, [sp, 872]
	ldr	x25, [sp, 840]
	fadd	s17, s0, s17
	ldr	s9, [sp, 880]
	fadd	s16, s16, s11
	ldr	x22, [sp, 888]
	fadd	s18, s18, s10
	ldr	x21, [sp, 896]
	fadd	s17, s17, s1
	ldr	s8, [sp, 920]
	ldr	s31, [sp, 928]
	fadd	s18, s18, s9
	ldr	x20, [sp, 936]
	fadd	s17, s17, s2
	ldr	x19, [sp, 952]
	fadd	s13, s8, s31
	ldr	x15, [sp, 1024]
	str	wzr, [sp, 484]
	ldr	s12, [x17, x8, lsl 2]
	ldr	s29, [sp, 992]
	ldr	s22, [x12, x8, lsl 2]
	ldr	s21, [x19, x8, lsl 2]
	fadd	s12, s29, s12
	ldr	s19, [x15, x8, lsl 2]
	ldr	x2, [sp, 1016]
	fadd	s20, s20, s22
	str	x2, [sp, 408]
	fadd	s13, s13, s21
	ldr	w2, [x0, x8, lsl 2]
	fadd	s12, s12, s19
	ldr	w0, [x5, x8, lsl 2]
	ldr	s21, [x9, x8, lsl 2]
	add	w2, w1, w2
	ldr	s19, [x26, x8, lsl 2]
	add	w0, w6, w0
	add	w2, w2, w3
	ldr	w28, [x28, x8, lsl 2]
	ldr	w9, [x22, x8, lsl 2]
	fadd	s20, s20, s21
	fadd	s22, s4, s19
	fmov	s19, w2
	ldr	w2, [x25, x8, lsl 2]
	ldr	s21, [x27, x8, lsl 2]
	add	w27, w0, w7
	ldr	w0, [x21, x8, lsl 2]
	add	w2, w28, w2
	ldr	s14, [sp, 848]
	ins	v19.s[1], w27
	ins	v16.s[1], v18.s[0]
	add	w0, w9, w0
	fmov	s18, w2
	ldr	w9, [sp, 904]
	ldr	w2, [x10, x8, lsl 2]
	fadd	s21, s7, s21
	ldr	w28, [x11, x8, lsl 2]
	add	w0, w0, w9
	add	v18.2s, v18.2s, v14.2s
	ldr	w9, [sp, 728]
	ldr	x14, [sp, 1056]
	add	w28, w28, w2
	add	w28, w28, w9
	ldr	w27, [x20, x8, lsl 2]
	ins	v17.s[1], v20.s[0]
	str	wzr, [sp, 532]
	ins	v18.s[1], w0
	ins	v19.s[2], w28
	ldr	s20, [x14, x8, lsl 2]
	fadd	s22, s22, s5
	ldr	x30, [sp, 968]
	fadd	s21, s21, s25
	ldr	x18, [sp, 976]
	fadd	s22, s22, s6
	ldr	s30, [sp, 984]
	ldr	s28, [sp, 1032]
	fadd	s21, s21, s24
	ldr	s27, [sp, 1048]
	ldr	x13, [sp, 1064]
	fadd	s13, s13, s30
	ldr	s23, [sp, 1072]
	fadd	s20, s27, s20
	ldp	x0, x28, [sp, 392]
	fadd	s12, s12, s28
	ins	v16.s[2], v13.s[0]
	ldr	w9, [sp, 760]
	ins	v17.s[2], v22.s[0]
	ldr	s13, [x13, x8, lsl 2]
	ldr	w2, [x0, x8, lsl 2]
	fadd	s20, s20, s13
	ldr	w0, [sp, 912]
	add	w2, w9, w2
	ldr	w9, [sp, 960]
	add	w27, w0, w27
	ldr	w0, [sp, 944]
	ldr	w28, [x28, x8, lsl 2]
	fadd	s20, s20, s23
	ins	v16.s[3], v12.s[0]
	add	w27, w27, w0
	ldr	w0, [x30, x8, lsl 2]
	add	w2, w2, w28
	ins	v18.s[2], w27
	ldr	w27, [x18, x8, lsl 2]
	add	w0, w9, w0
	ldr	w9, [sp, 1008]
	add	w0, w0, w27
	ins	v19.s[3], w2
	ldr	x27, [sp, 408]
	ins	v18.s[3], w0
	ins	v17.s[3], v21.s[0]
	ldr	w2, [sp, 1040]
	ldr	w0, [sp, 1080]
	ldr	w8, [x27, x8, lsl 2]
	str	s20, [sp, 480]
	add	w8, w9, w8
	stp	q17, q16, [sp, 448]
	add	w8, w8, w2
	add	w8, w8, w0
	str	w8, [sp, 528]
	stp	q19, q18, [sp, 496]
	cbnz	w0, .L34
	ldr	w8, [sp, 904]
	fcvtzs	s23, s23
	str	w8, [sp, 200]
	add	x2, sp, 448
	ldr	w8, [sp, 912]
	str	w8, [sp, 208]
	ldr	w8, [sp, 944]
	str	w8, [sp, 240]
	ldr	w8, [sp, 960]
	str	w8, [sp, 256]
	ldr	w8, [sp, 1008]
	str	w8, [sp, 304]
	ldr	x8, [sp, 408]
	str	x8, [sp, 312]
	ldr	w0, [sp, 848]
	ldr	w8, [sp, 1040]
	str	x25, [sp, 136]
	str	w0, [sp, 144]
	add	x0, sp, 496
	stp	x24, x23, [sp, 152]
	stp	x22, x21, [sp, 184]
	str	x20, [sp, 232]
	str	x19, [sp, 248]
	stp	x30, x18, [sp, 264]
	str	x17, [sp, 296]
	str	x15, [sp, 320]
	str	w8, [sp, 336]
	stp	x14, x13, [sp, 352]
	str	wzr, [sp, 368]
	str	s23, [sp, 376]
	str	s11, [sp, 128]
	str	s10, [sp, 168]
	ldr	w8, [sp, 728]
	str	w8, [sp, 24]
	ldr	x8, [sp, 416]
	str	x8, [sp, 32]
	ldr	x8, [sp, 424]
	str	x8, [sp, 48]
	ldr	w8, [sp, 760]
	str	w8, [sp, 56]
	ldr	x8, [sp, 392]
	str	x8, [sp, 80]
	ldr	x8, [sp, 432]
	str	x8, [sp, 88]
	ldr	x8, [sp, 400]
	str	x8, [sp, 96]
	ldr	x8, [sp, 440]
	str	x12, [sp]
	stp	x11, x10, [sp, 8]
	str	x26, [sp, 40]
	str	s25, [sp, 64]
	str	s24, [sp, 72]
	str	x8, [sp, 104]
	str	x16, [sp, 112]
	str	s26, [sp, 120]
	str	s9, [sp, 176]
	str	s8, [sp, 216]
	str	s31, [sp, 224]
	str	s30, [sp, 280]
	str	s29, [sp, 288]
	str	s28, [sp, 328]
	str	s27, [sp, 344]
	bl	_Z10params_mixfPiiPffiffS0_S_iiS0_S_S_iS0_S0_fffS0_ifffS_S0_S_S_S0_ffS_iS0_S0_ffS_S_iiffS_iS0_iS_S_ffS0_iS_S0_fifS0_S0_fi
.L29:
	adrp	x1, :got:__stack_chk_guard
	ldr	x1, [x1, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 536]
	ldr	x2, [x1]
	subs	x3, x3, x2
	mov	x2, 0
	bne	.L35
	add	sp, sp, 544
	.cfi_remember_state
	.cfi_def_cfa_offset 160
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x25, x26, [sp, 64]
	ldp	x27, x28, [sp, 80]
	ldp	d8, d9, [sp, 96]
	ldp	d10, d11, [sp, 112]
	ldp	d12, d13, [sp, 128]
	ldr	d14, [sp, 144]
	ldp	x29, x30, [sp], 160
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
	.cfi_restore 78
	.cfi_restore 76
	.cfi_restore 77
	.cfi_restore 74
	.cfi_restore 75
	.cfi_restore 72
	.cfi_restore 73
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L34:
	.cfi_restore_state
	add	x1, sp, 448
	add	x19, sp, 496
	mov	w0, 10
	bl	putfarray
	mov	w0, 10
	mov	x1, x19
	bl	putarray
	ldp	q1, q0, [sp, 496]
	adrp	x0, .LANCHOR0
	ldr	d2, [sp, 528]
	ldp	q3, q4, [sp, 448]
	scvtf	v2.2s, v2.2s
	ldr	d5, [sp, 480]
	scvtf	v1.4s, v1.4s
	ldrsw	x0, [x0, #:lo12:.LANCHOR0]
	scvtf	v0.4s, v0.4s
	fsub	v2.2s, v2.2s, v5.2s
	fsub	v1.4s, v1.4s, v3.4s
	ldr	s3, [sp, 480]
	fsub	v0.4s, v0.4s, v4.4s
	fcvtzs	v2.2s, v2.2s
	fcvtzs	v1.4s, v1.4s
	fcvtzs	v0.4s, v0.4s
	str	d2, [sp, 528]
	stp	q1, q0, [sp, 496]
	ldr	s0, [x19, x0, lsl 2]
	scvtf	s0, s0
	fmul	s0, s0, s3
	fcvtzs	w0, s0
	b	.L29
.L35:
	bl	__stack_chk_fail
	.cfi_endproc
.LFE3:
	.size	_Z10params_mixfPiiPffiffS0_S_iiS0_S_S_iS0_S0_fffS0_ifffS_S0_S_S_S0_ffS_iS0_S0_ffS_S_iiffS_iS0_iS_S_ffS0_iS_S0_fifS0_S0_fi, .-_Z10params_mixfPiiPffiffS0_S_iiS0_S_S_iS0_S0_fffS0_ifffS_S0_S_S_S0_ffS_iS0_S0_ffS_S_iiffS_iS0_iS_S_ffS0_iS_S0_fifS0_S0_fi
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB4:
	.cfi_startproc
	stp	x29, x30, [sp, -128]!
	.cfi_def_cfa_offset 128
	.cfi_offset 29, -128
	.cfi_offset 30, -120
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	stp	x21, x22, [sp, 32]
	stp	x23, x24, [sp, 48]
	stp	x25, x26, [sp, 64]
	stp	x27, x28, [sp, 80]
	stp	d8, d9, [sp, 96]
	str	d10, [sp, 112]
	sub	sp, sp, #1248
	.cfi_def_cfa_offset 1376
	.cfi_offset 19, -112
	.cfi_offset 20, -104
	.cfi_offset 21, -96
	.cfi_offset 22, -88
	.cfi_offset 23, -80
	.cfi_offset 24, -72
	.cfi_offset 25, -64
	.cfi_offset 26, -56
	.cfi_offset 27, -48
	.cfi_offset 28, -40
	.cfi_offset 72, -32
	.cfi_offset 73, -24
	.cfi_offset 74, -16
	str	xzr, [sp, 1024]
	adrp	x0, :got:__stack_chk_guard
	add	x19, sp, 760
	add	x21, sp, 1240
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	mov	x20, x19
	ldr	x1, [x0]
	str	x1, [sp, 1240]
	mov	x1, 0
	bl	getint
	adrp	x1, .LANCHOR0
	str	w0, [x1, #:lo12:.LANCHOR0]
	.p2align 3,,7
.L37:
	mov	x0, x20
	add	x20, x20, 12
	bl	getfarray
	cmp	x20, x21
	bne	.L37
	add	x20, sp, 472
	mov	x21, x20
	.p2align 3,,7
.L38:
	mov	x0, x21
	add	x21, x21, 12
	bl	getarray
	cmp	x19, x21
	bne	.L38
	adrp	x0, .LANCHOR0
	add	x14, sp, 820
	str	x14, [sp, 416]
	add	x22, sp, 844
	ldrsw	x0, [x0, #:lo12:.LANCHOR0]
	add	x23, sp, 832
	add	x2, x0, 114
	add	x1, x0, 111
	add	x13, x0, 108
	add	x16, x0, 105
	add	x9, x0, 102
	add	x10, x0, 99
	add	x11, x0, 96
	add	x12, x0, 93
	add	x15, x0, 90
	add	x8, x0, 87
	add	x7, x0, 84
	add	x6, x0, 81
	add	x5, x0, 78
	add	x4, x0, 75
	add	x17, x0, 117
	add	x3, x0, 72
	ldr	s2, [x19, x2, lsl 2]
	add	x24, x0, 42
	ldr	s3, [x19, x1, lsl 2]
	add	x21, x0, 39
	ldr	s4, [x19, x13, lsl 2]
	add	x18, x0, 36
	ldr	s5, [x19, x16, lsl 2]
	add	x16, x0, 30
	ldr	s6, [x19, x9, lsl 2]
	add	x26, x0, 69
	ldr	s7, [x19, x10, lsl 2]
	add	x10, x0, 51
	ldr	s8, [x19, x11, lsl 2]
	add	x11, x0, 48
	ldr	s9, [x19, x12, lsl 2]
	add	x12, x0, 45
	ldr	s10, [x19, x15, lsl 2]
	add	x15, x0, 27
	ldr	s16, [x19, x8, lsl 2]
	add	x8, x0, 24
	ldr	s17, [x19, x7, lsl 2]
	add	x2, x0, 66
	ldr	s18, [x19, x6, lsl 2]
	add	x1, x0, 63
	ldr	s20, [x19, x5, lsl 2]
	add	x13, x0, 60
	ldr	s19, [x19, x4, lsl 2]
	add	x25, x0, 57
	ldr	s0, [x19, x3, lsl 2]
	add	x9, x0, 54
	ldr	s1, [x19, x17, lsl 2]
	add	x17, x0, 33
	str	s19, [sp, 136]
	add	x7, x0, 21
	str	s20, [sp, 144]
	add	x6, x0, 18
	str	s18, [sp, 152]
	add	x5, x0, 15
	str	s17, [sp, 160]
	add	x4, x0, 12
	str	s16, [sp, 168]
	add	x3, x0, 9
	str	s10, [sp, 176]
	str	s9, [sp, 184]
	str	s8, [sp, 192]
	str	s7, [sp, 200]
	str	s6, [sp, 208]
	str	s5, [sp, 216]
	str	s4, [sp, 224]
	str	s3, [sp, 232]
	str	s2, [sp, 240]
	str	s1, [sp, 248]
	str	s0, [sp, 128]
	ldr	s17, [x19, x17, lsl 2]
	ldr	s20, [x19, x16, lsl 2]
	ldr	s19, [x19, x15, lsl 2]
	ldr	s18, [x19, x8, lsl 2]
	ldr	s8, [x19, x12, lsl 2]
	add	x12, sp, 1072
	ldr	s9, [x19, x24, lsl 2]
	ldr	s10, [x19, x21, lsl 2]
	ldr	s16, [x19, x18, lsl 2]
	ldr	s6, [x19, x10, lsl 2]
	add	x10, sp, 1120
	ldr	s7, [x19, x11, lsl 2]
	add	x11, sp, 1108
	ldr	s0, [x19, x26, lsl 2]
	ldr	s1, [x19, x2, lsl 2]
	add	x2, x0, 6
	ldr	s2, [x19, x1, lsl 2]
	add	x1, x0, 3
	ldr	s3, [x19, x13, lsl 2]
	add	x13, sp, 1168
	ldr	s4, [x19, x25, lsl 2]
	add	x25, sp, 1012
	ldr	s5, [x19, x9, lsl 2]
	add	x9, sp, 1156
	stp	x12, x11, [sp, 392]
	str	x10, [sp, 408]
	stp	x9, x13, [sp, 448]
	str	s18, [sp]
	str	s19, [sp, 8]
	str	s20, [sp, 16]
	str	s17, [sp, 24]
	str	s16, [sp, 32]
	str	s10, [sp, 40]
	str	s9, [sp, 48]
	str	s8, [sp, 56]
	str	s7, [sp, 64]
	str	s6, [sp, 72]
	str	s5, [sp, 80]
	str	s4, [sp, 88]
	str	s3, [sp, 96]
	str	s2, [sp, 104]
	str	s1, [sp, 112]
	str	s0, [sp, 120]
	ldr	s7, [x19, x7, lsl 2]
	ldr	s6, [x19, x6, lsl 2]
	ldr	s5, [x19, x5, lsl 2]
	ldr	s4, [x19, x4, lsl 2]
	ldr	s3, [x19, x3, lsl 2]
	ldr	s2, [x19, x2, lsl 2]
	ldr	s1, [x19, x1, lsl 2]
	ldr	s0, [x19, x0, lsl 2]
	bl	_Z10params_f40ffffffffffffffffffffffffffffffffffffffff
	fmov	s10, s0
	adrp	x0, .LANCHOR0
	ldrsw	x4, [x0, #:lo12:.LANCHOR0]
	add	x8, x4, 105
	add	x24, x4, 9
	add	x0, x4, 87
	add	x3, x4, 54
	add	x6, x4, 66
	add	x1, x4, 6
	add	x2, x4, 51
	add	x21, x4, 108
	add	x5, x4, 78
	add	x7, x4, 57
	add	x17, x4, 39
	ldr	s1, [x19, x8, lsl 2]
	add	x8, x4, 72
	add	x16, x4, 45
	ldr	s9, [x19, x0, lsl 2]
	add	x18, x4, 42
	ldr	w0, [x20, x24, lsl 2]
	add	x26, x4, 60
	ldr	s6, [x19, x6, lsl 2]
	add	x15, x4, 63
	ldr	s2, [x19, x1, lsl 2]
	add	x28, x4, 81
	ldr	s3, [x19, x2, lsl 2]
	add	x27, x4, 93
	ldr	s4, [x19, x21, lsl 2]
	add	x21, x4, 102
	ldr	s5, [x19, x5, lsl 2]
	add	x5, x4, 15
	ldr	s7, [x19, x7, lsl 2]
	ldr	s8, [x19, x3, lsl 2]
	ldr	s16, [x19, x17, lsl 2]
	ldr	s0, [x19, x8, lsl 2]
	add	x8, x4, 30
	str	w0, [sp, 280]
	ldr	w0, [x20, x16, lsl 2]
	str	w0, [sp, 352]
	ldr	w0, [x20, x18, lsl 2]
	str	w0, [sp, 368]
	ldr	w0, [x20, x26, lsl 2]
	str	w0, [sp, 296]
	ldr	w0, [x20, x15, lsl 2]
	str	w0, [sp, 288]
	add	x0, x4, 48
	str	s16, [sp, 264]
	str	s9, [sp, 272]
	str	s8, [sp, 304]
	str	s7, [sp, 312]
	str	s6, [sp, 320]
	str	s5, [sp, 328]
	str	s4, [sp, 336]
	str	s3, [sp, 344]
	str	s2, [sp, 360]
	str	s1, [sp, 376]
	str	s0, [sp, 256]
	ldr	s8, [x19, x15, lsl 2]
	add	x15, x4, 117
	ldr	w2, [x20, x2, lsl 2]
	ldr	s4, [x19, x18, lsl 2]
	add	x18, x4, 36
	ldr	s6, [x19, x5, lsl 2]
	ldr	s0, [x19, x28, lsl 2]
	ldr	w28, [x20, x3, lsl 2]
	add	x3, x4, 3
	ldr	s7, [x19, x0, lsl 2]
	ldr	w0, [x20, x0, lsl 2]
	ldr	s1, [x19, x27, lsl 2]
	add	x27, x4, 27
	ldr	s3, [x19, x8, lsl 2]
	ldr	s5, [x19, x21, lsl 2]
	add	x21, x4, 33
	ldr	s9, [x19, x15, lsl 2]
	add	x15, x4, 24
	ldr	s2, [x19, x4, lsl 2]
	str	w2, [sp, 136]
	add	x2, x4, 18
	str	w28, [sp, 176]
	str	w0, [sp, 240]
	str	s9, [sp, 128]
	str	s8, [sp, 144]
	str	s7, [sp, 152]
	str	s6, [sp, 160]
	str	s5, [sp, 168]
	str	s4, [sp, 192]
	str	s3, [sp, 200]
	str	s2, [sp, 208]
	str	s1, [sp, 224]
	ldr	w0, [x20, x21, lsl 2]
	str	w0, [sp, 232]
	ldr	w0, [x20, x18, lsl 2]
	str	w0, [sp, 216]
	ldr	w0, [x20, x27, lsl 2]
	str	w0, [sp, 184]
	add	x0, x4, 69
	str	s0, [sp, 248]
	ldr	w28, [x20, x15, lsl 2]
	ldr	s4, [x19, x26, lsl 2]
	add	x26, x4, 75
	ldr	s16, [x19, x18, lsl 2]
	add	x18, x4, 96
	ldr	s8, [x19, x21, lsl 2]
	add	x21, x4, 99
	ldr	s0, [x19, x26, lsl 2]
	add	x26, x4, 114
	ldr	w17, [x20, x17, lsl 2]
	ldr	w7, [x20, x7, lsl 2]
	ldr	s9, [x19, x3, lsl 2]
	ldr	s1, [x19, x27, lsl 2]
	add	x27, sp, 964
	ldr	s6, [x19, x2, lsl 2]
	ldr	s2, [x19, x0, lsl 2]
	ldr	s3, [x19, x21, lsl 2]
	add	x21, x4, 21
	ldr	s5, [x19, x18, lsl 2]
	ldr	w18, [x20, x8, lsl 2]
	add	x8, x4, 12
	ldr	s7, [x19, x26, lsl 2]
	add	x26, x4, 90
	str	w7, [sp]
	str	w18, [sp, 64]
	add	x18, x4, 111
	str	w17, [sp, 72]
	add	x17, x4, 84
	str	w28, [sp, 120]
	add	x28, sp, 952
	str	s16, [sp, 8]
	str	s9, [sp, 16]
	str	s8, [sp, 24]
	str	s7, [sp, 32]
	str	s6, [sp, 40]
	str	s5, [sp, 56]
	str	s4, [sp, 80]
	str	s3, [sp, 88]
	str	s2, [sp, 96]
	str	s1, [sp, 104]
	str	s0, [sp, 112]
	ldr	w7, [x20, x21, lsl 2]
	str	w7, [sp, 48]
	ldr	s7, [x19, x26, lsl 2]
	add	x26, sp, 1000
	ldr	w7, [x20, x4, lsl 2]
	ldr	w6, [x20, x6, lsl 2]
	ldr	w4, [x20, x8, lsl 2]
	ldr	w5, [x20, x5, lsl 2]
	ldr	w3, [x20, x3, lsl 2]
	ldr	w2, [x20, x2, lsl 2]
	ldr	w1, [x20, x1, lsl 2]
	ldr	w0, [x20, x0, lsl 2]
	ldr	s4, [x19, x24, lsl 2]
	add	x24, sp, 904
	ldr	s3, [x19, x21, lsl 2]
	add	x21, sp, 856
	ldr	s2, [x19, x16, lsl 2]
	ldr	s1, [x19, x15, lsl 2]
	ldr	s6, [x19, x18, lsl 2]
	ldr	s5, [x19, x17, lsl 2]
	ldr	s0, [x19, x8, lsl 2]
	bl	_Z14params_f40_i24iiifiiifffiffififfffffifiifffffififfffiifffifiiffffiiiffffffifif
	str	x21, [sp]
	add	x4, sp, 1180
	str	x4, [sp, 216]
	add	x4, sp, 1144
	str	x4, [sp, 192]
	add	x4, sp, 1132
	str	x4, [sp, 184]
	add	x4, sp, 1096
	str	x4, [sp, 160]
	add	x4, sp, 1084
	str	x4, [sp, 152]
	add	x4, sp, 1060
	str	x4, [sp, 136]
	add	x4, sp, 1048
	str	x4, [sp, 128]
	add	x4, sp, 1036
	str	x4, [sp, 120]
	add	x4, sp, 1024
	add	x1, sp, 772
	ldp	x12, x11, [sp, 392]
	str	x24, [sp, 32]
	ldp	x10, x14, [sp, 408]
	stp	x28, x27, [sp, 64]
	fmov	s9, s0
	ldp	x9, x13, [sp, 448]
	stp	x26, x25, [sp, 96]
	add	x8, sp, 1228
	str	x4, [sp, 112]
	add	x4, sp, 988
	str	x12, [sp, 144]
	add	x0, sp, 1216
	stp	x11, x10, [sp, 168]
	add	x2, sp, 1204
	add	x3, sp, 1192
	stp	x9, x13, [sp, 200]
	mov	x5, x14
	mov	x7, x22
	stp	x13, x9, [sp, 392]
	mov	x6, x23
	stp	x11, x12, [sp, 416]
	stp	x1, x14, [sp, 432]
	str	x4, [sp, 88]
	add	x4, sp, 976
	str	x4, [sp, 80]
	add	x4, sp, 940
	str	x4, [sp, 56]
	add	x4, sp, 928
	str	x4, [sp, 48]
	add	x4, sp, 916
	str	x4, [sp, 40]
	add	x4, sp, 892
	str	x4, [sp, 24]
	add	x4, sp, 880
	str	x4, [sp, 16]
	add	x4, sp, 868
	str	x4, [sp, 8]
	add	x4, sp, 808
	stp	x3, x2, [sp, 224]
	add	x3, sp, 796
	add	x2, sp, 784
	stp	x0, x8, [sp, 240]
	mov	x0, x19
	bl	_Z11params_fa40PfS_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_
	adrp	x0, .LANCHOR0
	add	x3, sp, 748
	ldp	x9, x10, [sp, 400]
	fmov	s8, s0
	ldrsw	x8, [x0, #:lo12:.LANCHOR0]
	add	x0, sp, 484
	ldp	x11, x12, [sp, 416]
	add	x4, x8, 96
	add	x2, x8, 93
	add	x15, x8, 105
	add	x16, x8, 84
	add	x7, x8, 81
	add	x6, x8, 75
	ldr	s2, [x19, x4, lsl 2]
	add	x4, x8, 63
	ldr	s3, [x19, x2, lsl 2]
	add	x2, x8, 60
	add	x14, x8, 6
	ldr	s1, [x19, x15, lsl 2]
	add	x15, x8, 9
	ldr	w30, [x20, x4, lsl 2]
	add	x18, x8, 72
	ldr	w1, [x20, x2, lsl 2]
	add	x17, x8, 69
	ldr	s4, [x19, x16, lsl 2]
	add	x16, x8, 66
	ldr	s5, [x19, x7, lsl 2]
	add	x7, x8, 54
	ldr	s6, [x19, x6, lsl 2]
	add	x6, x8, 42
	stp	x0, x10, [sp, 312]
	add	x0, sp, 736
	add	x10, x8, 15
	str	w1, [sp, 240]
	str	x12, [sp, 248]
	add	x12, x8, 27
	str	w30, [sp, 256]
	add	x30, x8, 30
	str	x0, [sp, 264]
	add	x0, sp, 700
	str	x0, [sp, 232]
	str	x3, [sp, 272]
	str	x11, [sp, 296]
	add	x11, x8, 51
	str	x9, [sp, 352]
	add	x9, x8, 12
	str	s6, [sp, 224]
	str	s5, [sp, 280]
	str	s4, [sp, 288]
	str	s3, [sp, 328]
	str	s2, [sp, 344]
	ldr	w3, [x20, x14, lsl 2]
	str	w3, [sp, 336]
	ldr	x1, [sp, 432]
	ldr	x5, [sp, 440]
	mov	x2, x1
	ldr	x13, [sp, 392]
	str	x13, [sp, 360]
	add	x1, x8, 57
	mov	x4, x5
	ldr	w0, [x20, x15, lsl 2]
	add	x5, x8, 45
	str	w0, [sp, 376]
	add	x13, x8, 3
	str	s1, [sp, 368]
	ldr	w0, [x20, x8, lsl 2]
	str	w0, [sp, 304]
	ldr	w0, [x20, x6, lsl 2]
	ldr	s0, [x19, x18, lsl 2]
	add	x18, x8, 33
	ldr	s4, [x19, x7, lsl 2]
	ldr	s1, [x19, x17, lsl 2]
	add	x17, x8, 24
	ldr	s2, [x19, x16, lsl 2]
	add	x16, x8, 39
	ldr	s6, [x19, x6, lsl 2]
	ldr	w6, [x20, x11, lsl 2]
	add	x11, sp, 556
	ldr	s3, [x19, x1, lsl 2]
	ldr	w1, [x20, x7, lsl 2]
	add	x7, sp, 664
	ldr	s5, [x19, x5, lsl 2]
	add	x5, sp, 652
	str	w0, [sp, 144]
	add	x0, sp, 628
	str	x0, [sp, 136]
	add	x0, sp, 616
	str	x0, [sp, 104]
	add	x0, sp, 604
	str	s6, [sp, 64]
	str	s5, [sp, 72]
	str	x28, [sp, 88]
	str	x0, [sp, 96]
	add	x0, sp, 592
	str	x0, [sp, 80]
	mov	x0, x20
	str	x27, [sp, 112]
	str	s4, [sp, 120]
	str	s3, [sp, 128]
	stp	x26, x25, [sp, 152]
	add	x26, sp, 544
	str	s2, [sp, 168]
	str	s1, [sp, 176]
	stp	x5, x7, [sp, 184]
	add	x5, sp, 508
	ldr	w7, [x20, x12, lsl 2]
	str	x24, [sp, 48]
	str	w7, [sp, 56]
	str	w6, [sp, 200]
	str	w1, [sp, 208]
	str	s0, [sp, 216]
	ldr	w7, [x20, x10, lsl 2]
	ldr	w1, [x20, x13, lsl 2]
	ldr	w6, [x20, x9, lsl 2]
	ldr	w10, [x20, x17, lsl 2]
	ldr	s0, [x19, x8, lsl 2]
	ldr	s4, [x19, x12, lsl 2]
	ldr	s2, [x19, x15, lsl 2]
	ldr	s1, [x19, x14, lsl 2]
	ldr	s3, [x19, x9, lsl 2]
	ldr	s7, [x19, x16, lsl 2]
	ldr	s6, [x19, x18, lsl 2]
	ldr	s5, [x19, x30, lsl 2]
	stp	x23, x26, [sp]
	str	x11, [sp, 16]
	str	w10, [sp, 24]
	stp	x22, x21, [sp, 32]
	bl	_Z10params_mixfPiiPffiffS0_S_iiS0_S_S_iS0_S0_fffS0_ifffS_S0_S_S_S0_ffS_iS0_S0_ffS_S_iiffS_iS0_iS_S_ffS0_iS_S0_fifS0_S0_fi
	fmov	s0, s10
	mov	w19, w0
	bl	putfloat
	mov	w0, 10
	bl	putch
	fmov	s0, s9
	bl	putfloat
	mov	w0, 10
	bl	putch
	fmov	s0, s8
	bl	putfloat
	mov	w0, 10
	bl	putch
	mov	w0, w19
	bl	putint
	mov	w0, 10
	bl	putch
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 1240]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L43
	add	sp, sp, 1248
	.cfi_remember_state
	.cfi_def_cfa_offset 128
	mov	w0, 0
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x25, x26, [sp, 64]
	ldp	x27, x28, [sp, 80]
	ldp	d8, d9, [sp, 96]
	ldr	d10, [sp, 112]
	ldp	x29, x30, [sp], 128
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
	.cfi_restore 74
	.cfi_restore 72
	.cfi_restore 73
	.cfi_def_cfa_offset 0
	ret
.L43:
	.cfi_restore_state
	bl	__stack_chk_fail
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.global	k
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	k, %object
	.size	k, 4
k:
	.zero	4
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
