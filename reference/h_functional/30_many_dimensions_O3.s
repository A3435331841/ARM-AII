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
	sub	sp, sp, #368
	.cfi_def_cfa_offset 2097520
	str	xzr, [sp, 1024]
	adrp	x3, :got:__stack_chk_guard
	add	x0, sp, 352
	add	x4, sp, 2097152
	ldr	x3, [x3, #:got_lo12:__stack_chk_guard]
	str	x0, [sp, 336]
	add	x4, x4, 352
	mov	x2, 2097152
	ldr	x5, [x3]
	str	x5, [x4, 8]
	mov	x5, 0
	mov	w1, 0
	bl	memset
	str	wzr, [sp, 140]
	str	xzr, [sp, 264]
.L4:
	ldr	w0, [sp, 140]
	str	wzr, [sp, 144]
	lsl	w0, w0, 18
	str	w0, [sp, 108]
	ldr	x0, [sp, 264]
	lsl	x0, x0, 1
	str	x0, [sp, 256]
.L26:
	ldr	x0, [sp, 256]
	str	wzr, [sp, 272]
	lsl	x0, x0, 1
	str	x0, [sp, 248]
	ldr	w0, [sp, 108]
	str	w0, [sp, 112]
.L24:
	ldr	x0, [sp, 248]
	str	wzr, [sp, 276]
	lsl	x0, x0, 1
	str	x0, [sp, 240]
	ldr	w0, [sp, 112]
	str	w0, [sp, 116]
.L22:
	ldr	x0, [sp, 240]
	str	wzr, [sp, 280]
	lsl	x0, x0, 1
	stp	x0, xzr, [sp, 224]
	ldr	w0, [sp, 116]
	str	w0, [sp, 120]
.L20:
	ldr	x0, [sp, 224]
	str	wzr, [sp, 284]
	lsl	x0, x0, 1
	str	x0, [sp, 216]
	ldr	w0, [sp, 120]
	str	w0, [sp, 124]
.L18:
	ldr	x0, [sp, 216]
	str	wzr, [sp, 288]
	lsl	x0, x0, 1
	str	x0, [sp, 208]
	ldr	x0, [sp, 232]
	str	x0, [sp, 200]
	ldr	w0, [sp, 124]
	str	w0, [sp, 128]
.L16:
	ldr	x0, [sp, 208]
	str	xzr, [sp, 192]
	str	wzr, [sp, 292]
	lsl	x0, x0, 1
	str	x0, [sp, 176]
	ldr	x0, [sp, 336]
	str	x0, [sp, 184]
	ldr	x0, [sp, 200]
	lsl	x0, x0, 2
	str	x0, [sp, 320]
	ldr	w0, [sp, 128]
	str	w0, [sp, 132]
.L14:
	ldr	x0, [sp, 176]
	str	wzr, [sp, 296]
	ldr	x1, [sp, 192]
	lsl	x0, x0, 1
	str	x0, [sp, 168]
	ldr	x0, [sp, 320]
	str	x0, [sp, 160]
	ldr	w0, [sp, 132]
	str	w0, [sp, 136]
	ldr	x0, [sp, 184]
	add	x0, x0, x1
	str	x0, [sp, 344]
.L12:
	ldr	w0, [sp, 136]
	str	wzr, [sp, 300]
	add	w0, w0, 256
	str	w0, [sp, 148]
	ldr	x0, [sp, 168]
	lsl	x0, x0, 1
	str	x0, [sp, 152]
	ldr	x0, [sp, 160]
	neg	x1, x0, lsl 10
	lsl	x0, x0, 10
	str	x0, [sp, 312]
	str	x1, [sp, 328]
.L10:
	ldr	x0, [sp, 152]
	mov	x7, 0
	ldr	x1, [sp, 344]
	ldr	w8, [sp, 148]
	ldr	x10, [sp, 312]
	add	x0, x1, x0, lsl 10
	ldr	x9, [sp, 328]
	str	x0, [sp, 304]
.L8:
	ldr	x1, [sp, 304]
	add	x30, x10, 16
	add	x28, x10, 32
	add	x27, x10, 48
	add	x26, x10, 64
	add	x25, x10, 80
	add	x2, x1, x7, lsl 10
	add	x1, x10, 320
	str	x1, [sp, 56]
	add	x1, x10, 336
	str	x1, [sp, 64]
	add	x1, x10, 352
	str	x1, [sp, 72]
	add	x1, x10, 368
	str	x1, [sp, 80]
	add	x1, x10, 384
	str	x1, [sp, 88]
	add	x1, x10, 400
	str	x1, [sp, 96]
	add	x1, x10, 416
	str	x1, [sp, 8]
	add	x1, x10, 432
	str	x1, [sp, 16]
	add	x1, x10, 448
	str	x1, [sp, 24]
	add	x1, x10, 464
	add	x24, x10, 96
	add	x23, x10, 112
	add	x22, x10, 128
	add	x21, x10, 144
	add	x20, x10, 160
	add	x19, x10, 176
	add	x18, x10, 192
	add	x17, x10, 208
	add	x16, x10, 224
	add	x15, x10, 240
	add	x14, x10, 256
	add	x13, x10, 272
	add	x12, x10, 288
	add	x11, x10, 304
	str	x1, [sp, 32]
	add	x1, x10, 480
	sub	w0, w8, #256
	str	x1, [sp, 40]
	add	x1, x10, 496
	str	x1, [sp, 48]
	str	w0, [sp, 104]
.L5:
	ldr	w6, [sp, 104]
	fmov	d16, x6
	add	w0, w6, 4
	add	w3, w6, 5
	fmov	s7, w0
	ins	v16.d[1], x7
	add	w0, w6, 8
	add	w4, w6, 1
	ins	v7.s[1], w3
	fmov	s6, w0
	add	w3, w6, 13
	add	w0, w6, 12
	fmov	s5, w0
	add	w0, w6, 16
	ins	v16.s[1], w4
	fmov	s4, w0
	ins	v5.s[1], w3
	add	w0, w6, 20
	add	w3, w6, 21
	fmov	s3, w0
	add	w1, w6, 9
	add	w4, w6, 2
	add	w0, w6, 24
	ins	v3.s[1], w3
	fmov	s2, w0
	add	w3, w6, 25
	add	w5, w6, 6
	add	w0, w6, 28
	ins	v6.s[1], w1
	ins	v16.s[2], w4
	add	w1, w6, 17
	ins	v2.s[1], w3
	fmov	s1, w0
	add	w3, w6, 29
	add	w4, w6, 3
	add	w0, w6, 32
	ins	v4.s[1], w1
	ins	v7.s[2], w5
	add	w1, w6, 10
	ins	v1.s[1], w3
	fmov	s0, w0
	add	w3, w6, 33
	ins	v16.s[3], w4
	add	w5, w6, 7
	add	w0, w6, 36
	add	w4, w6, 22
	ins	v6.s[2], w1
	ins	v0.s[1], w3
	add	w1, w6, 14
	add	w3, w6, 37
	fmov	s30, w0
	ins	v7.s[3], w5
	add	w0, w6, 40
	add	w5, w6, 11
	ins	v5.s[2], w1
	ins	v3.s[2], w4
	add	w1, w6, 18
	add	w4, w6, 26
	ins	v30.s[1], w3
	fmov	s29, w0
	add	w3, w6, 41
	add	w0, w6, 44
	ins	v6.s[3], w5
	ins	v4.s[2], w1
	add	w5, w6, 15
	ins	v2.s[2], w4
	ins	v29.s[1], w3
	add	w4, w6, 30
	add	w3, w6, 45
	fmov	s28, w0
	add	w0, w6, 48
	fmov	s27, w0
	add	w0, w6, 52
	ins	v5.s[3], w5
	ins	v1.s[2], w4
	add	w5, w6, 19
	add	w4, w6, 34
	ins	v28.s[1], w3
	fmov	s26, w0
	add	w3, w6, 49
	add	w0, w6, 56
	fmov	s25, w0
	add	w0, w6, 60
	ins	v4.s[3], w5
	ins	v0.s[2], w4
	add	w5, w6, 23
	add	w4, w6, 38
	ins	v27.s[1], w3
	fmov	s24, w0
	add	w3, w6, 53
	add	w0, w6, 64
	fmov	s23, w0
	add	w0, w6, 68
	ins	v3.s[3], w5
	ins	v30.s[2], w4
	add	w5, w6, 27
	add	w4, w6, 42
	ins	v26.s[1], w3
	fmov	s22, w0
	add	w3, w6, 57
	add	w0, w6, 72
	fmov	s21, w0
	add	w0, w6, 76
	ins	v2.s[3], w5
	ins	v29.s[2], w4
	add	w5, w6, 31
	add	w4, w6, 46
	ins	v25.s[1], w3
	fmov	s20, w0
	add	w3, w6, 61
	add	w0, w6, 80
	add	x1, x2, x9
	fmov	s19, w0
	add	w0, w6, 84
	ins	v1.s[3], w5
	ins	v28.s[2], w4
	add	w5, w6, 35
	add	w4, w6, 50
	ins	v24.s[1], w3
	fmov	s18, w0
	add	w3, w6, 65
	add	w0, w6, 88
	fmov	s17, w0
	add	w0, w6, 92
	ins	v0.s[3], w5
	ins	v27.s[2], w4
	add	w5, w6, 39
	add	w4, w6, 54
	ins	v23.s[1], w3
	add	w3, w6, 69
	str	q16, [x1, x10]
	fmov	s16, w0
	add	w0, w6, 96
	str	q7, [x1, x30]
	fmov	s7, w0
	add	w0, w6, 100
	ins	v30.s[3], w5
	ins	v26.s[2], w4
	add	w5, w6, 43
	add	w4, w6, 58
	ins	v22.s[1], w3
	add	w3, w6, 73
	str	q6, [x1, x28]
	fmov	s6, w0
	add	w0, w6, 104
	str	q5, [x1, x27]
	fmov	s5, w0
	add	w0, w6, 108
	ins	v29.s[3], w5
	ins	v25.s[2], w4
	add	w5, w6, 47
	add	w4, w6, 62
	ins	v21.s[1], w3
	add	w3, w6, 77
	str	q4, [x1, x26]
	fmov	s4, w0
	add	w0, w6, 112
	str	q3, [x1, x25]
	fmov	s3, w0
	add	w0, w6, 116
	ins	v28.s[3], w5
	ins	v24.s[2], w4
	add	w5, w6, 51
	add	w4, w6, 66
	ins	v20.s[1], w3
	add	w3, w6, 81
	str	q2, [x1, x24]
	fmov	s2, w0
	add	w0, w6, 120
	str	q1, [x1, x23]
	fmov	s1, w0
	add	w0, w6, 124
	ins	v27.s[3], w5
	ins	v23.s[2], w4
	add	w5, w6, 55
	add	w4, w6, 70
	ins	v19.s[1], w3
	add	w3, w6, 85
	str	q0, [x1, x22]
	fmov	s0, w0
	mov	w0, w6
	add	w6, w6, 59
	ins	v26.s[3], w5
	ins	v22.s[2], w4
	add	w5, w0, 74
	add	w4, w0, 89
	ins	v18.s[1], w3
	ins	v25.s[3], w6
	add	w3, w0, 63
	add	w6, w0, 78
	ins	v21.s[2], w5
	ins	v17.s[1], w4
	add	w5, w0, 93
	add	w4, w0, 67
	ins	v24.s[3], w3
	ins	v20.s[2], w6
	add	w3, w0, 82
	add	w6, w0, 97
	str	q30, [x1, x21]
	ins	v16.s[1], w5
	ins	v23.s[3], w4
	add	w5, w0, 71
	add	w4, w0, 86
	ins	v19.s[2], w3
	ins	v7.s[1], w6
	add	w3, w0, 101
	add	w6, w0, 75
	str	q29, [x1, x20]
	ins	v22.s[3], w5
	str	q28, [x1, x19]
	add	w5, w0, 90
	ins	v18.s[2], w4
	ins	v6.s[1], w3
	add	w4, w0, 105
	add	w3, w0, 79
	ins	v21.s[3], w6
	add	w6, w0, 94
	str	q27, [x1, x18]
	ins	v17.s[2], w5
	str	q26, [x1, x17]
	add	w5, w0, 109
	ins	v5.s[1], w4
	ins	v20.s[3], w3
	add	w4, w0, 83
	add	w3, w0, 98
	ins	v16.s[2], w6
	add	w6, w0, 113
	str	q25, [x1, x16]
	ins	v4.s[1], w5
	str	q24, [x1, x15]
	add	w5, w0, 87
	ins	v19.s[3], w4
	ins	v7.s[2], w3
	add	w4, w0, 102
	add	w3, w0, 117
	ins	v3.s[1], w6
	add	w6, w0, 91
	str	q23, [x1, x14]
	ins	v18.s[3], w5
	str	w0, [sp, 104]
	ins	v6.s[2], w4
	ldr	x0, [sp, 56]
	str	q22, [x1, x13]
	ins	v2.s[1], w3
	str	q21, [x1, x12]
	ins	v17.s[3], w6
	add	x2, x2, 512
	str	q20, [x1, x11]
	str	q19, [x1, x0]
	ldr	w0, [sp, 104]
	str	w0, [sp, 104]
	add	w5, w0, 106
	add	w4, w0, 121
	add	w3, w0, 95
	ldr	x0, [sp, 64]
	ins	v5.s[2], w5
	ins	v1.s[1], w4
	ins	v16.s[3], w3
	str	q18, [x1, x0]
	ldr	w0, [sp, 104]
	str	w0, [sp, 104]
	add	w5, w0, 125
	add	w4, w0, 99
	add	w6, w0, 110
	ldr	x0, [sp, 72]
	ins	v0.s[1], w5
	ins	v7.s[3], w4
	ins	v4.s[2], w6
	str	q17, [x1, x0]
	ldr	w0, [sp, 104]
	add	w3, w0, 114
	add	w5, w0, 103
	add	w4, w0, 118
	ins	v3.s[2], w3
	ins	v6.s[3], w5
	add	w3, w0, 107
	add	w5, w0, 122
	ins	v2.s[2], w4
	add	w4, w0, 111
	ins	v5.s[3], w3
	ins	v1.s[2], w5
	add	w3, w0, 126
	add	w5, w0, 115
	ins	v4.s[3], w4
	add	w4, w0, 119
	ins	v0.s[2], w3
	ins	v3.s[3], w5
	ins	v2.s[3], w4
	add	w3, w0, 123
	add	w5, w0, 127
	add	w4, w0, 128
	ldr	x0, [sp, 80]
	ins	v1.s[3], w3
	ins	v0.s[3], w5
	str	w4, [sp, 104]
	str	q16, [x1, x0]
	ldr	x0, [sp, 88]
	str	q7, [x1, x0]
	ldr	x0, [sp, 96]
	str	q6, [x1, x0]
	ldr	x0, [sp, 8]
	str	q5, [x1, x0]
	ldr	x0, [sp, 16]
	str	q4, [x1, x0]
	ldr	x0, [sp, 24]
	str	q3, [x1, x0]
	ldr	x0, [sp, 32]
	str	q2, [x1, x0]
	ldr	x0, [sp, 40]
	str	q1, [x1, x0]
	ldr	x0, [sp, 48]
	str	q0, [x1, x0]
	cmp	w4, w8
	bne	.L5
	add	w8, w8, 256
	sub	x9, x9, #1024
	add	x10, x10, 1024
	cbnz	x7, .L6
	mov	x7, 1
	b	.L8
.L6:
	ldr	w0, [sp, 148]
	add	w0, w0, 512
	str	w0, [sp, 148]
	ldr	x0, [sp, 152]
	add	x0, x0, 2
	str	x0, [sp, 152]
	ldr	w0, [sp, 300]
	cbnz	w0, .L7
	str	w7, [sp, 300]
	b	.L10
.L7:
	ldr	w0, [sp, 136]
	add	w0, w0, 1024
	str	w0, [sp, 136]
	ldr	x0, [sp, 160]
	add	x0, x0, 4
	str	x0, [sp, 160]
	ldr	x0, [sp, 168]
	add	x0, x0, 2
	str	x0, [sp, 168]
	ldr	w0, [sp, 296]
	cbnz	w0, .L9
	str	w7, [sp, 296]
	b	.L12
.L9:
	ldr	w0, [sp, 132]
	add	w0, w0, 2048
	str	w0, [sp, 132]
	ldr	x0, [sp, 176]
	add	x0, x0, 2
	str	x0, [sp, 176]
	ldr	x0, [sp, 184]
	add	x0, x0, 8192
	str	x0, [sp, 184]
	ldr	x0, [sp, 192]
	sub	x0, x0, #8192
	str	x0, [sp, 192]
	ldr	w0, [sp, 292]
	cbnz	w0, .L11
	str	w7, [sp, 292]
	b	.L14
.L11:
	ldr	w0, [sp, 128]
	add	w0, w0, 4096
	str	w0, [sp, 128]
	ldr	x0, [sp, 200]
	add	x0, x0, 4
	str	x0, [sp, 200]
	ldr	x0, [sp, 208]
	add	x0, x0, 2
	str	x0, [sp, 208]
	ldr	w0, [sp, 288]
	cbnz	w0, .L13
	str	w7, [sp, 288]
	b	.L16
.L13:
	ldr	w0, [sp, 124]
	add	w0, w0, 8192
	str	w0, [sp, 124]
	ldr	x0, [sp, 216]
	add	x0, x0, 2
	str	x0, [sp, 216]
	ldr	w0, [sp, 284]
	cbnz	w0, .L15
	str	w7, [sp, 284]
	b	.L18
.L15:
	ldr	w0, [sp, 120]
	add	w0, w0, 16384
	str	w0, [sp, 120]
	ldr	x0, [sp, 224]
	add	x0, x0, 2
	str	x0, [sp, 224]
	ldr	x0, [sp, 232]
	add	x0, x0, 16
	str	x0, [sp, 232]
	ldr	w0, [sp, 280]
	cbnz	w0, .L17
	str	w7, [sp, 280]
	b	.L20
.L17:
	ldr	w0, [sp, 116]
	add	w0, w0, 32768
	str	w0, [sp, 116]
	ldr	x0, [sp, 240]
	add	x0, x0, 2
	str	x0, [sp, 240]
	ldr	w0, [sp, 276]
	cbnz	w0, .L19
	str	w7, [sp, 276]
	b	.L22
.L19:
	ldr	w0, [sp, 112]
	add	w0, w0, 65536
	str	w0, [sp, 112]
	ldr	x0, [sp, 248]
	add	x0, x0, 2
	str	x0, [sp, 248]
	ldr	w0, [sp, 272]
	cbnz	w0, .L21
	mov	w0, 1
	str	w0, [sp, 272]
	b	.L24
.L21:
	ldr	w0, [sp, 108]
	add	w0, w0, 131072
	str	w0, [sp, 108]
	ldr	x0, [sp, 256]
	add	x0, x0, 2
	str	x0, [sp, 256]
	ldr	w0, [sp, 144]
	cbnz	w0, .L23
	mov	w0, 1
	str	w0, [sp, 144]
	b	.L26
.L23:
	ldr	x0, [sp, 264]
	add	x0, x0, 2
	str	x0, [sp, 264]
	ldr	w0, [sp, 140]
	cbnz	w0, .L25
	ldr	w0, [sp, 144]
	str	w0, [sp, 140]
	b	.L4
.L25:
	ldr	w2, [sp, 360]
	ldr	w0, [sp, 352]
	ldr	w1, [sp, 356]
	add	w0, w0, w2
	ldr	w2, [sp, 392]
	add	w0, w0, w1
	ldr	w1, [sp, 376]
	add	w0, w0, w2
	ldr	w2, [sp, 580]
	add	w0, w0, w1
	ldr	w1, [sp, 408]
	add	w0, w0, w2
	ldr	w2, [sp, 1316]
	add	w0, w0, w1
	ldr	w1, [sp, 576]
	add	w0, w0, w2
	ldr	w2, [sp, 1156]
	add	w0, w0, w1
	ldr	w1, [sp, 2348]
	add	w0, w0, w2
	ldr	w2, [sp, 3576]
	add	w0, w0, w1
	mov	x1, 16736
	add	x1, sp, x1
	add	w0, w0, w2
	ldr	w2, [sp, 860]
	ldr	w1, [x1, 10016]
	add	w0, w0, w1
	ldr	w1, [sp, 476]
	add	w0, w0, w2
	add	x2, sp, 245760
	add	x2, x2, 352
	add	w0, w0, w1
	ldr	w1, [sp, 16308]
	ldr	w2, [x2, 912]
	add	w0, w0, w2
	add	x2, sp, 819200
	add	w0, w0, w1
	add	x1, sp, 278528
	add	x2, x2, 352
	add	x1, x1, 352
	ldr	w2, [x2, 9164]
	ldr	w1, [x1, 3072]
	add	w0, w0, w2
	add	w0, w0, w1
	bl	putint
	adrp	x0, :got:__stack_chk_guard
	add	x2, sp, 2097152
	add	x2, x2, 352
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [x2, 8]
	ldr	x1, [x0]
	subs	x3, x3, x1
	mov	x1, 0
	bne	.L30
	add	sp, sp, 368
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
.L30:
	.cfi_restore_state
	bl	__stack_chk_fail
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
