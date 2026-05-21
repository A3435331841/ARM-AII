	.arch armv8-a
	.file	"71_full_conn.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z8relu_regi
	.type	_Z8relu_regi, %function
_Z8relu_regi:
.LFB0:
	.cfi_startproc
	cmp	w0, 0
	mov	w1, 127
	csel	w0, w0, wzr, ge
	cmp	w0, w1
	csel	w0, w0, w1, le
	ret
	.cfi_endproc
.LFE0:
	.size	_Z8relu_regi, .-_Z8relu_regi
	.align	2
	.p2align 4,,11
	.global	_Z5modelPA5_i
	.type	_Z5modelPA5_i, %function
_Z5modelPA5_i:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -160]!
	.cfi_def_cfa_offset 160
	.cfi_offset 29, -160
	.cfi_offset 30, -152
	mov	w12, -106
	mov	w14, -18
	mov	x29, sp
	ldp	w18, w17, [x0]
	stp	x21, x22, [sp, 32]
	mov	w4, 23
	.cfi_offset 21, -128
	.cfi_offset 22, -120
	ldp	w22, w5, [x0, 8]
	lsl	w2, w17, 6
	sub	w7, w2, w17
	mov	w3, 76
	mul	w4, w17, w4
	mov	w10, 26
	lsl	w7, w7, 1
	mul	w3, w17, w3
	mov	w6, -82
	mov	x1, x0
	madd	w10, w18, w10, w3
	ldr	w0, [x0, 16]
	madd	w7, w18, w12, w7
	mov	w3, -70
	madd	w14, w22, w14, w7
	sub	w8, w5, w5, lsl 5
	mov	w7, 85
	mul	w11, w22, w3
	add	w14, w14, w8
	ldr	w3, [x1, 20]
	madd	w4, w18, w7, w4
	stp	x19, x20, [sp, 16]
	madd	w6, w22, w6, w4
	mov	w4, -103
	sub	w14, w14, w0, lsl 3
	.cfi_offset 19, -144
	.cfi_offset 20, -136
	ldp	w16, w20, [x1, 24]
	madd	w6, w5, w4, w6
	mov	w4, -123
	sub	w2, w17, w2
	add	w10, w10, w11
	mov	w13, -23
	madd	w6, w0, w4, w6
	mov	w4, 47
	stp	x27, x28, [sp, 80]
	.cfi_offset 27, -80
	.cfi_offset 28, -72
	sub	w27, w16, w16, lsl 4
	madd	w14, w3, w4, w14
	add	w4, w17, w17, lsl 4
	mov	w15, 49
	mov	w7, 29
	stp	x23, x24, [sp, 48]
	.cfi_offset 23, -112
	.cfi_offset 24, -104
	lsl	w24, w3, 6
	ldp	w9, w23, [x1, 36]
	lsl	w12, w27, 3
	madd	w2, w18, w13, w2
	add	w6, w6, w24
	lsl	w4, w4, 2
	mov	w13, w20
	madd	w2, w22, w15, w2
	add	w6, w6, w12
	madd	w10, w5, w7, w10
	mov	w15, 81
	mov	w7, -95
	mov	w28, w23
	sub	w14, w14, w16, lsl 2
	mov	w19, 50
	stp	w9, w28, [sp, 100]
	madd	w10, w0, w7, w10
	madd	w4, w18, w15, w4
	mov	w15, 67
	str	w12, [sp, 128]
	madd	w6, w13, w19, w6
	ldr	w12, [x1, 32]
	madd	w19, w5, w19, w2
	add	w7, w3, w3, lsl 1
	ldr	w2, [sp, 100]
	madd	w14, w13, w15, w14
	mov	w9, -94
	str	w11, [sp, 140]
	mov	w11, -59
	add	w7, w10, w7, lsl 5
	mov	w23, 47
	madd	w11, w12, w11, w6
	stp	x25, x26, [sp, 64]
	.cfi_offset 25, -96
	.cfi_offset 26, -88
	madd	w9, w12, w9, w14
	mov	w14, 52
	madd	w11, w2, w23, w11
	mov	w26, -102
	mov	w23, -121
	madd	w7, w16, w14, w7
	mov	w14, -74
	madd	w4, w22, w26, w4
	mov	w10, 82
	madd	w9, w2, w23, w9
	mov	w2, 121
	madd	w4, w5, w14, w4
	mov	w23, -68
	madd	w2, w0, w2, w4
	ldr	w4, [sp, 100]
	mov	w6, -111
	madd	w7, w13, w23, w7
	mul	w10, w17, w10
	mov	w30, w16
	madd	w6, w28, w6, w11
	lsl	w16, w18, 4
	add	w11, w12, w12, lsl 2
	add	w4, w4, w4, lsl 4
	ldr	w21, [x1, 44]
	sub	w7, w7, w11
	add	w20, w0, w0, lsl 3
	lsl	w14, w28, 3
	sub	w16, w16, w18
	sub	w14, w14, w28
	add	w4, w7, w4, lsl 1
	mov	w7, -77
	add	w25, w10, w18, lsl 3
	add	w20, w19, w20, lsl 3
	add	w9, w9, w14
	mov	w19, w21
	mov	w15, -67
	madd	w16, w17, w7, w16
	add	w23, w18, w18, lsl 5
	mov	w8, -21
	mov	w14, -104
	mov	w7, 85
	mul	w21, w21, w15
	sub	w11, w3, w3, lsl 4
	add	w23, w23, w10
	mov	w15, 101
	ldr	w10, [x1, 48]
	madd	w9, w19, w8, w9
	madd	w25, w22, w14, w25
	add	w2, w2, w11
	madd	w20, w3, w7, w20
	mov	w7, -116
	stp	w11, w21, [sp, 132]
	mov	w11, w19
	mov	w19, 67
	madd	w25, w5, w15, w25
	add	w6, w6, w21
	madd	w25, w0, w7, w25
	madd	w23, w22, w19, w23
	mov	w19, -106
	ldp	w28, w7, [x1, 52]
	sub	w8, w3, w24
	str	w7, [sp, 96]
	madd	w6, w10, w19, w6
	add	w25, w25, w8
	add	w19, w13, w13, lsl 1
	mov	w8, 55
	str	w13, [sp, 120]
	ldr	w13, [sp, 104]
	add	w20, w20, w27, lsl 1
	ldr	w7, [x1, 60]
	madd	w2, w30, w8, w2
	ldr	w27, [sp, 96]
	mov	w21, -34
	str	w10, [sp, 108]
	mov	w14, 102
	str	w7, [sp, 116]
	sub	w7, w10, w10, lsl 4
	mov	w10, w30
	mov	w30, -75
	madd	w21, w13, w21, w4
	ldr	w13, [sp, 120]
	madd	w6, w28, w30, w6
	add	w4, w22, w22, lsl 5
	madd	w6, w27, w26, w6
	ldr	w26, [sp, 108]
	madd	w14, w11, w14, w21
	add	w19, w20, w19, lsl 2
	madd	w15, w13, w15, w2
	ldr	w2, [sp, 100]
	add	w20, w26, w26, lsl 1
	add	w4, w16, w4, lsl 1
	sub	w25, w25, w10, lsl 4
	str	w28, [sp, 112]
	add	w20, w14, w20, lsl 1
	mov	w14, -90
	sub	w21, w2, w2, lsl 5
	lsl	w2, w5, 4
	madd	w4, w5, w14, w4
	sub	w2, w2, w5
	ldr	w14, [sp, 104]
	add	w7, w9, w7, lsl 2
	add	w2, w23, w2, lsl 1
	add	w9, w24, w3
	sub	w2, w2, w0, lsl 1
	mov	w30, 125
	lsl	w27, w14, 6
	mov	w14, -70
	add	w2, w2, w9
	ldr	w9, [sp, 112]
	madd	w25, w13, w14, w25
	ldr	w14, [sp, 96]
	mov	w23, -43
	str	w10, [sp, 124]
	ldr	w10, [sp, 116]
	mul	w28, w12, w30
	mov	w26, 105
	mov	w30, -13
	madd	w23, w9, w23, w7
	lsl	w24, w21, 1
	sub	w7, w0, w0, lsl 2
	mov	w21, -42
	madd	w15, w12, w30, w15
	add	w16, w10, w10, lsl 4
	madd	w26, w14, w26, w23
	add	w7, w4, w7, lsl 1
	madd	w21, w10, w21, w26
	ldr	w4, [sp, 104]
	ldp	w26, w14, [sp, 96]
	add	w19, w19, w28
	add	w15, w15, w24
	add	w4, w27, w4
	add	w15, w15, w27
	mov	w30, -117
	ldr	w27, [sp, 112]
	mov	w23, 27
	str	w24, [sp, 148]
	lsl	w24, w16, 1
	mov	w16, w24
	add	w6, w6, w24
	ldr	w24, [x1, 64]
	madd	w19, w14, w30, w19
	mov	w14, -38
	str	w24, [sp, 120]
	mov	w24, 87
	ldr	w9, [sp, 128]
	madd	w14, w27, w14, w20
	ldr	w20, [sp, 120]
	mov	w30, -39
	madd	w23, w26, w23, w14
	add	w25, w25, w28
	sub	w2, w2, w9
	mov	w28, 110
	ldr	w9, [x1, 68]
	mul	w24, w20, w24
	sub	w19, w19, w4
	madd	w6, w20, w30, w6
	mov	w30, 114
	str	w24, [sp, 128]
	mov	w24, w20
	ldr	w20, [sp, 132]
	madd	w15, w11, w30, w15
	str	w16, [sp, 144]
	madd	w23, w10, w28, w23
	ldr	w4, [sp, 124]
	mov	w30, -13
	ldr	w26, [sp, 136]
	add	w7, w7, w20, lsl 1
	stp	w27, w10, [sp, 112]
	madd	w2, w13, w30, w2
	ldr	w10, [sp, 100]
	add	w19, w19, w26
	ldr	w26, [sp, 128]
	mov	w30, 75
	sub	w7, w7, w4, lsl 3
	lsl	w16, w17, 3
	add	w21, w21, w26
	ldr	w26, [sp, 108]
	madd	w25, w10, w30, w25
	mov	w30, 38
	sub	w16, w16, w17
	str	w11, [sp, 120]
	mov	w20, -29
	add	w14, w9, w9, lsl 6
	madd	w15, w26, w30, w15
	mov	w30, 116
	mov	w26, 42
	madd	w20, w18, w20, w16
	madd	w23, w24, w30, w23
	mov	w30, -21
	mul	w17, w17, w26
	ldr	w16, [sp, 104]
	madd	w15, w27, w30, w15
	mov	w30, 39
	sub	w27, w11, w11, lsl 2
	ldr	w11, [sp, 96]
	madd	w23, w9, w30, w23
	mov	w30, 81
	add	w6, w6, w14
	mov	w10, w24
	madd	w7, w13, w30, w7
	mov	w30, 67
	ldp	w4, w14, [x1, 72]
	madd	w18, w18, w30, w17
	lsl	w17, w11, 3
	mov	w30, 125
	sub	w17, w17, w11
	ldr	w11, [sp, 108]
	add	w24, w16, w16, lsl 5
	add	w26, w12, w12, lsl 3
	mov	w16, 113
	add	w17, w15, w17, lsl 4
	add	w24, w25, w24, lsl 1
	mov	w25, 41
	madd	w19, w11, w30, w19
	ldr	w11, [sp, 112]
	mov	w30, 29
	mov	w15, -123
	madd	w22, w22, w25, w18
	add	w27, w24, w27, lsl 5
	madd	w21, w9, w30, w21
	mov	w30, 47
	madd	w19, w11, w28, w19
	ldr	w11, [sp, 100]
	madd	w6, w4, w30, w6
	add	w2, w2, w26, lsl 1
	madd	w16, w14, w16, w6
	mov	w24, -92
	lsl	w6, w12, 1
	add	w18, w11, w11, lsl 2
	stp	w6, w26, [sp, 152]
	madd	w22, w5, w15, w22
	ldr	w26, [sp, 140]
	add	w2, w2, w18
	str	w12, [sp, 140]
	madd	w22, w0, w24, w22
	ldr	w12, [sp, 104]
	mov	w24, 104
	ldr	w11, [sp, 96]
	mov	w25, -106
	add	w20, w20, w26
	sub	w26, w4, w4, lsl 6
	madd	w21, w4, w25, w21
	add	w23, w23, w26
	madd	w24, w12, w24, w2
	ldr	w12, [sp, 116]
	sub	w25, w14, w14, lsl 5
	sub	w26, w11, w11, lsl 5
	mov	w30, 114
	ldr	w11, [sp, 108]
	add	w21, w21, w25
	mov	w25, 38
	madd	w17, w12, w30, w17
	ldr	w2, [sp, 100]
	mov	w30, -90
	mov	w18, -101
	madd	w25, w5, w25, w20
	add	w7, w7, w6
	madd	w18, w11, w18, w27
	add	w19, w19, w26
	ldr	w27, [sp, 112]
	madd	w0, w0, w30, w25
	mov	w26, -110
	lsl	w25, w10, 3
	sub	w25, w25, w10
	ldr	w6, [x1, 84]
	ldr	w8, [x1, 80]
	madd	w2, w2, w26, w7
	ldr	w5, [x1, 88]
	mov	w30, -114
	ldr	w7, [x1, 92]
	add	w3, w3, w3, lsl 2
	ldr	w11, [sp, 120]
	madd	w18, w27, w30, w18
	str	w10, [sp, 120]
	mov	w30, -95
	str	w25, [sp, 136]
	mov	w15, -99
	ldp	w25, w10, [sp, 104]
	add	w3, w22, w3, lsl 1
	mov	w22, -123
	madd	w15, w14, w15, w23
	mul	w28, w8, w28
	lsl	w23, w6, 4
	madd	w2, w25, w30, w2
	sub	w25, w10, w10, lsl 3
	mov	w10, w25
	madd	w19, w12, w22, w19
	mov	w25, w12
	add	w12, w8, w8, lsl 6
	add	w15, w15, w12
	mov	w20, -119
	ldr	w12, [sp, 96]
	sub	w23, w23, w6
	madd	w20, w11, w20, w24
	sub	w21, w21, w28
	add	w16, w16, w28
	mov	w28, 59
	add	w23, w15, w23, lsl 3
	ldr	w15, [sp, 136]
	madd	w18, w12, w28, w18
	add	w20, w20, w10
	ldr	w12, [sp, 132]
	mov	w30, 47
	str	w10, [sp, 132]
	add	w17, w17, w15, lsl 4
	ldr	w10, [sp, 120]
	madd	w16, w6, w30, w16
	ldr	w15, [sp, 108]
	mov	w30, 83
	mov	w24, -100
	madd	w28, w11, w28, w2
	add	w0, w0, w12
	mov	w22, -22
	madd	w19, w10, w30, w19
	mov	w30, 52
	ldr	w12, [sp, 124]
	madd	w24, w6, w24, w21
	madd	w28, w15, w30, w28
	mov	w30, w27
	lsl	w15, w27, 4
	madd	w22, w5, w22, w24
	sub	w15, w15, w30
	mov	w24, w30
	mov	w30, -77
	lsl	w21, w7, 2
	add	w27, w21, w7
	sub	w16, w16, w5, lsl 2
	madd	w3, w12, w30, w3
	mov	w30, -75
	str	w25, [sp, 116]
	add	w25, w25, w25, lsl 1
	madd	w22, w7, w30, w22
	mov	w30, 71
	add	w16, w16, w27, lsl 4
	sub	w0, w0, w12, lsl 5
	ldr	w27, [sp, 152]
	mov	w26, 122
	ldr	w12, [sp, 140]
	madd	w20, w24, w30, w20
	add	w18, w18, w25, lsl 2
	add	w28, w28, w15
	mov	w30, 75
	add	w15, w10, w10, lsl 2
	ldr	w2, [x1, 96]
	madd	w26, w9, w26, w19
	add	w18, w18, w15
	mov	w1, 11
	add	w15, w27, w12
	mov	w19, -10
	ldr	w12, [sp, 96]
	madd	w3, w13, w30, w3
	mov	w30, -23
	madd	w1, w4, w1, w26
	madd	w19, w9, w19, w17
	mov	w17, 107
	madd	w1, w14, w30, w1
	mov	w27, -125
	mov	w30, -39
	madd	w20, w12, w17, w20
	mov	w17, 37
	str	w24, [sp, 112]
	madd	w23, w5, w30, w23
	sub	w21, w7, w21
	madd	w24, w2, w27, w22
	mov	w22, -95
	madd	w0, w13, w17, w0
	mov	w17, 55
	add	w3, w3, w15, lsl 5
	madd	w15, w9, w22, w18
	mov	w22, 46
	madd	w28, w12, w17, w28
	add	w21, w23, w21, lsl 1
	ldr	w12, [sp, 116]
	madd	w27, w2, w22, w16
	mov	w22, 94
	ldr	w18, [sp, 156]
	add	w30, w20, w25, lsl 3
	madd	w22, w2, w22, w21
	add	w16, w12, w12, lsl 5
	mov	w21, w10
	str	w10, [sp, 120]
	ldp	w10, w12, [sp, 96]
	add	w0, w0, w18, lsl 2
	mov	w26, -47
	mov	w18, 116
	mov	w20, -51
	mov	w17, -93
	madd	w1, w8, w26, w1
	sub	w16, w28, w16
	madd	w15, w4, w18, w15
	ldr	w18, [sp, 148]
	madd	w20, w12, w20, w3
	ldr	w12, [sp, 104]
	ldr	w28, [sp, 136]
	madd	w15, w14, w17, w15
	sub	w19, w19, w4, lsl 4
	add	w0, w0, w18
	mov	w23, 109
	lsl	w18, w8, 4
	sub	w18, w18, w8
	mov	w25, -50
	sub	w1, w1, w6, lsl 5
	madd	w20, w12, w23, w20
	add	w16, w16, w28, lsl 1
	add	w15, w15, w18
	mov	w28, 82
	mov	w23, -117
	mov	w18, -125
	madd	w19, w14, w25, w19
	mov	w13, 95
	madd	w30, w21, w28, w30
	madd	w1, w5, w23, w1
	sub	w26, w8, w8, lsl 3
	madd	w0, w12, w18, w0
	mov	w21, -46
	mov	w28, 118
	mov	w18, -74
	madd	w1, w7, w13, w1
	mov	w3, 58
	madd	w1, w2, w28, w1
	add	w26, w19, w26, lsl 4
	madd	w18, w11, w18, w20
	mov	w19, 67
	madd	w0, w11, w21, w0
	sub	w23, w9, w9, lsl 2
	ldp	w11, w28, [sp, 108]
	madd	w3, w9, w3, w16
	madd	w3, w4, w19, w3
	mov	w19, -70
	add	w23, w30, w23, lsl 5
	cmp	w24, 0
	madd	w0, w11, w19, w0
	ldr	w11, [sp, 132]
	mov	w19, -73
	csel	w24, w24, wzr, ge
	add	w18, w18, w11
	mov	w11, 37
	cmp	w24, 127
	mov	w17, 127
	madd	w0, w28, w11, w0
	csel	w24, w24, w17, le
	madd	w0, w10, w19, w0
	mov	w19, -116
	cmp	w27, 0
	mov	w13, 86
	madd	w26, w6, w19, w26
	mov	w19, -104
	csel	w27, w27, wzr, ge
	mov	w16, -79
	madd	w23, w4, w19, w23
	mov	w19, -121
	mov	w20, -122
	madd	w3, w14, w13, w3
	madd	w23, w14, w19, w23
	ldr	w19, [sp, 144]
	cmp	w27, w17
	madd	w3, w8, w16, w3
	sub	w0, w0, w19
	mov	w19, 67
	madd	w20, w28, w20, w18
	csel	w27, w27, w17, le
	mov	w21, -54
	cmp	w22, 0
	mov	w12, 79
	madd	w20, w10, w19, w20
	csel	w22, w22, wzr, ge
	add	w16, w6, w6, lsl 1
	mov	w11, 49
	mov	w19, 82
	madd	w12, w6, w12, w15
	cmp	w22, w17
	madd	w26, w5, w21, w26
	csel	w22, w22, w17, le
	mul	w15, w7, w11
	add	w13, w5, w5, lsl 1
	madd	w19, w7, w19, w26
	lsl	w11, w2, 5
	ldr	w26, [sp, 128]
	cmp	w1, 0
	add	w16, w3, w16, lsl 4
	mov	w18, -72
	ldr	w3, [sp, 116]
	add	w13, w12, w13
	ldr	w21, [sp, 120]
	sub	w12, w2, w11
	csel	w1, w1, wzr, ge
	madd	w18, w2, w18, w19
	cmp	w1, w17
	add	w13, w13, w15
	sub	w0, w0, w26
	mov	w19, -13
	mov	w26, 47
	csel	w1, w1, w17, le
	mov	w10, 22
	adds	w12, w13, w12, lsl 2
	add	w13, w8, w8, lsl 6
	madd	w16, w5, w19, w16
	madd	w3, w3, w26, w20
	add	w23, w23, w13
	mov	w19, -75
	mov	w13, -68
	madd	w3, w21, w10, w3
	mov	w10, 97
	madd	w0, w9, w19, w0
	mov	w19, 39
	madd	w3, w9, w13, w3
	mov	w9, 38
	mov	w13, 77
	mul	w27, w27, w19
	madd	w3, w4, w9, w3
	sub	w9, w7, w7, lsl 4
	add	w16, w16, w9
	mov	w9, 71
	madd	w27, w24, w13, w27
	csel	w12, w12, wzr, pl
	madd	w4, w4, w9, w0
	mov	w0, 29
	mov	w9, -77
	madd	w10, w6, w10, w23
	madd	w0, w14, w0, w3
	mov	w3, 83
	madd	w4, w14, w9, w4
	add	w27, w27, w22, lsl 7
	mov	w9, 46
	madd	w10, w5, w3, w10
	sub	w27, w27, w22
	cmp	w12, w17
	madd	w10, w7, w9, w10
	mov	w9, -106
	csel	w12, w12, w17, le
	cmp	w18, 0
	madd	w1, w1, w9, w27
	mov	w9, 115
	sub	w12, w12, w12, lsl 2
	add	w11, w11, w2
	add	w1, w1, w12
	mov	w12, 53
	madd	w0, w8, w9, w0
	csel	w18, w18, wzr, ge
	madd	w8, w8, w12, w4
	mov	w4, -121
	cmp	w18, w17
	mov	w13, -84
	madd	w0, w6, w4, w0
	mov	w4, 37
	csel	w18, w18, w17, le
	adds	w11, w16, w11, lsl 1
	madd	w6, w6, w4, w8
	mov	w4, -103
	csel	w11, w11, wzr, pl
	add	w3, w5, w5, lsl 3
	madd	w10, w2, w13, w10
	cmp	w11, w17
	madd	w5, w5, w4, w6
	mov	w4, -13
	csel	w11, w11, w17, le
	add	w1, w1, w18, lsl 5
	add	w3, w0, w3, lsl 2
	mov	w0, -114
	madd	w7, w7, w4, w5
	cmp	w10, 0
	mov	w4, -95
	madd	w0, w2, w0, w7
	csel	w10, w10, wzr, ge
	sub	w3, w3, w15
	madd	w11, w11, w4, w1
	cmp	w10, w17
	mov	w1, 85
	csel	w10, w10, w17, le
	cmp	w0, 0
	madd	w2, w2, w1, w3
	csel	w0, w0, wzr, ge
	cmp	w0, w17
	mov	w1, -23
	csel	w0, w0, w17, le
	cmp	w2, 0
	csel	w2, w2, wzr, ge
	madd	w10, w10, w25, w11
	cmp	w2, w17
	csel	w2, w2, w17, le
	madd	w0, w0, w1, w10
	mov	w1, 46
	ldp	x19, x20, [sp, 16]
	madd	w2, w2, w1, w0
	ldp	x21, x22, [sp, 32]
	cmp	w2, 0
	cset	w0, gt
	ldp	x23, x24, [sp, 48]
	ldp	x25, x26, [sp, 64]
	ldp	x27, x28, [sp, 80]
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
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z5modelPA5_i, .-_Z5modelPA5_i
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB2:
	.cfi_startproc
	sub	sp, sp, #176
	.cfi_def_cfa_offset 176
	adrp	x0, :got:__stack_chk_guard
	stp	x29, x30, [sp, 112]
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	add	x29, sp, 112
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 104]
	mov	x1, 0
	bl	getint
	cmp	w0, 0
	ble	.L7
	stp	x21, x22, [sp, 144]
	.cfi_offset 22, -24
	.cfi_offset 21, -32
	add	x21, sp, 100
	mov	w22, w0
	str	x23, [sp, 160]
	.cfi_offset 23, -16
	mov	x23, sp
	stp	x19, x20, [sp, 128]
	.cfi_offset 20, -40
	.cfi_offset 19, -48
	.p2align 3,,7
.L6:
	mov	x20, x23
.L12:
	mov	x19, 0
.L8:
	bl	getint
	str	w0, [x20, x19, lsl 2]
	add	x19, x19, 1
	cmp	x19, 5
	bne	.L8
	add	x20, x20, 20
	cmp	x20, x21
	bne	.L12
	mov	x0, x23
	bl	_Z5modelPA5_i
	cbz	w0, .L10
	mov	w0, 99
	bl	putch
	mov	w0, 97
	bl	putch
	mov	w0, 116
	bl	putch
	mov	w0, 10
	bl	putch
.L11:
	subs	w22, w22, #1
	bne	.L6
	ldp	x19, x20, [sp, 128]
	.cfi_restore 20
	.cfi_restore 19
	ldp	x21, x22, [sp, 144]
	.cfi_restore 22
	.cfi_restore 21
	ldr	x23, [sp, 160]
	.cfi_restore 23
.L7:
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 104]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L23
	mov	w0, 0
	ldp	x29, x30, [sp, 112]
	add	sp, sp, 176
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L10:
	.cfi_def_cfa_offset 176
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	.cfi_offset 23, -16
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	w0, 100
	bl	putch
	mov	w0, 111
	bl	putch
	mov	w0, 103
	bl	putch
	mov	w0, 10
	bl	putch
	b	.L11
.L23:
	.cfi_restore 19
	.cfi_restore 20
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 23
	stp	x19, x20, [sp, 128]
	.cfi_offset 20, -40
	.cfi_offset 19, -48
	stp	x21, x22, [sp, 144]
	.cfi_offset 22, -24
	.cfi_offset 21, -32
	str	x23, [sp, 160]
	.cfi_offset 23, -16
	bl	__stack_chk_fail
	.cfi_endproc
.LFE2:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
