	.arch armv8-a
	.file	"32_many_params3.cpp"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z4funciiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii
	.type	_Z4funciiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii, %function
_Z4funciiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -208]!
	.cfi_def_cfa_offset 208
	.cfi_offset 29, -208
	.cfi_offset 30, -200
	mov	w9, w4
	mov	w12, w3
	mov	x29, sp
	ldr	w5, [sp, 1128]
	ldr	w4, [sp, 648]
	ldr	w10, [sp, 1200]
	ldr	w6, [sp, 848]
	ldr	w15, [sp, 336]
	mul	w4, w4, w5
	ldr	w8, [sp, 448]
	ldr	w30, [sp, 456]
	ldr	w13, [sp, 1136]
	ldr	w11, [sp, 1232]
	ldr	w16, [sp, 256]
	ldr	w2, [sp, 304]
	ldr	w3, [sp, 696]
	ldr	w0, [sp, 856]
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -192
	.cfi_offset 20, -184
	mul	w20, w6, w10
	ldr	w19, [sp, 536]
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -176
	.cfi_offset 22, -168
	ldr	w21, [sp, 1040]
	stp	x23, x24, [sp, 48]
	mul	w0, w7, w0
	stp	x25, x26, [sp, 64]
	.cfi_offset 23, -160
	.cfi_offset 24, -152
	.cfi_offset 25, -144
	.cfi_offset 26, -136
	ldr	w25, [sp, 224]
	stp	x27, x28, [sp, 80]
	.cfi_offset 27, -128
	.cfi_offset 28, -120
	ldr	w27, [sp, 232]
	ldr	w28, [sp, 632]
	str	w4, [sp, 120]
	ldr	w6, [sp, 1256]
	ldr	w4, [sp, 1640]
	ldr	w5, [sp, 1960]
	ldr	w17, [sp, 1448]
	mul	w2, w6, w2
	ldr	w6, [sp, 1080]
	str	w2, [sp, 160]
	ldr	w2, [sp, 1624]
	ldr	w18, [sp, 1888]
	ldr	w24, [sp, 1896]
	ldr	w22, [sp, 1864]
	mul	w2, w6, w2
	ldr	w23, [sp, 2168]
	ldr	w26, [sp, 1856]
	ldr	w6, [sp, 1872]
	mul	w2, w2, w4
	ldr	w4, [sp, 1808]
	mul	w3, w2, w3
	ldr	w2, [sp, 2000]
	str	w3, [sp, 140]
	ldr	w3, [sp, 1928]
	add	w14, w2, w5, lsl 1
	str	w14, [sp, 128]
	ldr	w14, [sp, 2224]
	mul	w10, w4, w3
	ldr	w3, [sp, 2176]
	ldr	w4, [sp, 2184]
	str	w10, [sp, 136]
	ldr	w10, [sp, 2160]
	mul	w17, w17, w3
	ldr	w3, [sp, 1616]
	mul	w4, w8, w4
	ldr	w8, [sp, 504]
	str	w17, [sp, 184]
	ldr	w17, [sp, 2248]
	mul	w3, w8, w3
	mul	w8, w4, w14
	str	w8, [sp, 104]
	ldr	w8, [sp, 264]
	mul	w3, w3, w8
	mul	w18, w3, w18
	ldr	w3, [sp, 2376]
	str	w18, [sp, 196]
	ldr	w18, [sp, 2408]
	mul	w3, w11, w3
	mul	w11, w1, w18
	str	w11, [sp, 112]
	ldr	w11, [sp, 2088]
	ldr	w8, [sp, 2424]
	ldr	w4, [sp, 2504]
	ldr	w5, [sp, 3352]
	mul	w1, w8, w11
	ldr	w8, [sp, 488]
	ldr	w11, [sp, 344]
	mul	w3, w3, w8
	ldr	w8, [sp, 1824]
	mul	w11, w11, w4
	ldr	w4, [sp, 3280]
	str	w11, [sp, 108]
	ldr	w11, [sp, 3864]
	mul	w8, w1, w8
	stp	w8, w3, [sp, 152]
	mul	w18, w18, w4
	ldr	w3, [sp, 2808]
	ldr	w8, [sp, 3120]
	mul	w3, w3, w13
	ldr	w13, [sp, 3072]
	mul	w3, w3, w15
	ldr	w15, [sp, 1784]
	mul	w3, w3, w22
	ldr	w22, [sp, 3256]
	mul	w1, w15, w22
	ldr	w15, [sp, 2320]
	ldr	w22, [sp, 3368]
	mul	w15, w15, w4
	mul	w4, w5, w8
	ldr	w8, [sp, 3912]
	ldr	w5, [sp, 3552]
	mul	w22, w22, w21
	stp	w22, w15, [sp, 188]
	ldr	w22, [sp, 3744]
	mul	w4, w4, w17
	mul	w8, w8, w19
	str	w4, [sp, 164]
	ldr	w4, [sp, 3608]
	ldr	w19, [sp, 2304]
	mul	w8, w8, w4
	ldr	w4, [sp, 3944]
	mul	w8, w8, w19
	ldr	w19, [sp, 3880]
	mul	w4, w13, w4
	mul	w8, w8, w5
	ldr	w5, [sp, 3904]
	mul	w26, w4, w26
	mul	w8, w8, w23
	ldr	w23, [sp, 1384]
	mul	w19, w19, w23
	mul	w23, w5, w25
	str	w19, [sp, 148]
	str	w23, [sp, 116]
	ldr	w25, [sp, 3976]
	ldr	w5, [sp, 4016]
	ldr	w13, [sp, 4040]
	ldr	w23, [sp, 4376]
	mul	w1, w1, w25
	ldr	w25, [sp, 1728]
	ldr	w17, [sp, 4120]
	ldr	w4, [sp, 4584]
	ldr	w19, [sp, 4248]
	mul	w5, w5, w25
	ldr	w25, [sp, 2312]
	mul	w28, w1, w28
	ldr	w1, [sp, 4288]
	mul	w6, w6, w4
	mul	w15, w25, w13
	ldr	w25, [sp, 4096]
	ldr	w13, [sp, 4152]
	mul	w22, w22, w1
	ldr	w1, [sp, 4504]
	mul	w3, w3, w25
	ldr	w25, [sp, 3160]
	mul	w13, w13, w30
	ldr	w30, [sp, 4424]
	mul	w15, w15, w25
	ldr	w25, [sp, 4128]
	mul	w30, w30, w23
	ldr	w23, [sp, 3240]
	mul	w2, w13, w2
	str	w2, [sp, 132]
	mul	w25, w25, w11
	ldr	w11, [sp, 4536]
	mul	w23, w23, w1
	ldr	w1, [sp, 4552]
	ldr	w2, [sp, 4512]
	str	w25, [sp, 204]
	mul	w17, w11, w17
	ldr	w11, [sp, 3888]
	ldr	w25, [sp, 4416]
	mul	w11, w1, w11
	ldr	w1, [sp, 4672]
	stp	w11, w23, [sp, 176]
	ldr	w11, [sp, 1160]
	ldr	w23, [sp, 1616]
	mul	w4, w4, w11
	ldr	w11, [sp, 608]
	mul	w2, w23, w2
	str	w2, [sp, 168]
	ldr	w2, [sp, 4688]
	mul	w11, w11, w1
	str	w11, [sp, 172]
	ldr	w23, [sp, 832]
	mul	w16, w2, w16
	ldr	w2, [sp, 2024]
	ldr	w11, [sp, 4032]
	ldr	w1, [sp, 4792]
	mul	w4, w4, w23
	ldr	w23, [sp, 4816]
	mul	w10, w10, w1
	mul	w4, w4, w2
	ldr	w2, [sp, 4776]
	mul	w10, w10, w24
	mul	w7, w7, w2
	ldr	w2, [sp, 3384]
	mul	w4, w4, w11
	ldr	w11, [sp, 2872]
	mul	w7, w7, w19
	str	w7, [sp, 200]
	mul	w1, w1, w2
	ldr	w7, [sp, 376]
	ldr	w2, [sp, 888]
	mul	w1, w1, w11
	ldr	w11, [sp, 5000]
	mul	w4, w4, w7
	ldr	w7, [sp, 1368]
	mul	w2, w2, w23
	str	w2, [sp, 124]
	ldr	w2, [sp, 4904]
	mul	w1, w1, w14
	mul	w10, w10, w7
	ldr	w7, [sp, 1848]
	ldr	w14, [sp, 3296]
	str	w1, [sp, 144]
	mul	w2, w7, w2
	ldr	w7, [sp, 4896]
	mul	w14, w14, w7
	ldr	w7, [sp, 1288]
	mul	w14, w14, w21
	ldr	w21, [sp, 4392]
	mul	w2, w2, w7
	ldr	w7, [sp, 5144]
	mul	w2, w2, w21
	ldr	w21, [sp, 5128]
	mul	w0, w0, w21
	mul	w21, w20, w7
	ldr	w7, [sp, 5120]
	ldr	w20, [sp, 5408]
	mul	w2, w2, w19
	mul	w0, w0, w24
	ldr	w24, [sp, 5320]
	mul	w20, w20, w7
	ldr	w7, [sp, 1304]
	mul	w2, w2, w7
	ldr	w7, [sp, 5432]
	mul	w25, w7, w25
	ldr	w7, [sp, 2320]
	mul	w0, w0, w7
	ldr	w7, [sp, 4544]
	mul	w20, w20, w7
	ldr	w7, [sp, 5488]
	mul	w7, w18, w7
	ldr	w18, [sp, 688]
	ldr	w1, [sp, 5232]
	ldr	w13, [sp, 4368]
	mul	w18, w18, w1
	ldr	w1, [sp, 3592]
	mul	w0, w0, w1
	ldr	w1, [sp, 5432]
	mul	w20, w20, w1
	ldr	w1, [sp, 1752]
	mul	w7, w7, w1
	ldr	w1, [sp, 4712]
	mul	w18, w18, w1
	ldr	w1, [sp, 1704]
	mul	w2, w2, w1
	ldr	w1, [sp, 848]
	madd	w20, w20, w1, w13
	ldr	w13, [sp, 4808]
	madd	w8, w8, w11, w20
	ldr	w20, [sp, 4768]
	ldr	w1, [sp, 104]
	madd	w8, w13, w20, w8
	ldr	w13, [sp, 4056]
	mul	w7, w7, w13
	ldr	w13, [sp, 2232]
	add	w8, w8, w13
	ldr	w13, [sp, 800]
	mul	w18, w18, w13
	ldr	w13, [sp, 936]
	mul	w2, w2, w13
	ldr	w13, [sp, 2840]
	mul	w20, w24, w13
	ldr	w13, [sp, 3056]
	madd	w6, w6, w13, w8
	ldr	w8, [sp, 2384]
	ldr	w13, [sp, 3272]
	madd	w6, w13, w8, w6
	ldr	w13, [sp, 1008]
	ldr	w8, [sp, 1352]
	madd	w6, w13, w8, w6
	ldr	w13, [sp, 5512]
	ldr	w8, [sp, 5376]
	mul	w2, w2, w13
	ldr	w13, [sp, 1600]
	add	w6, w6, w13
	ldr	w13, [sp, 3472]
	mul	w2, w2, w27
	mul	w8, w13, w8
	ldr	w13, [sp, 2776]
	madd	w6, w1, w13, w6
	ldr	w13, [sp, 1560]
	ldr	w1, [sp, 108]
	add	w6, w6, w13
	ldr	w13, [sp, 3528]
	add	w6, w6, w13
	ldr	w13, [sp, 624]
	add	w6, w6, w13
	ldr	w13, [sp, 1840]
	madd	w6, w1, w13, w6
	ldr	w13, [sp, 3464]
	ldr	w1, [sp, 5392]
	madd	w6, w13, w1, w6
	ldr	w13, [sp, 4656]
	ldr	w1, [sp, 112]
	madd	w10, w10, w13, w6
	ldr	w13, [sp, 1000]
	ldr	w6, [sp, 1512]
	add	w10, w10, w13
	ldr	w13, [sp, 4128]
	add	w10, w10, w13
	ldr	w13, [sp, 2256]
	add	w10, w10, w13
	ldr	w13, [sp, 768]
	madd	w5, w5, w13, w10
	ldr	w13, [sp, 4520]
	madd	w5, w13, w6, w5
	ldr	w13, [sp, 2448]
	ldr	w6, [sp, 3160]
	madd	w5, w1, w13, w5
	ldr	w13, [sp, 3368]
	ldr	w1, [sp, 116]
	madd	w5, w13, w9, w5
	ldr	w13, [sp, 704]
	madd	w5, w13, w6, w5
	ldr	w13, [sp, 4960]
	add	w5, w5, w13
	ldr	w13, [sp, 5408]
	add	w5, w5, w13
	ldr	w13, [sp, 2680]
	add	w5, w5, w13
	ldr	w13, [sp, 2336]
	madd	w5, w1, w13, w5
	ldr	w1, [sp, 328]
	ldr	w13, [sp, 1784]
	madd	w5, w13, w1, w5
	ldr	w1, [sp, 656]
	ldr	w13, [sp, 1408]
	madd	w5, w13, w1, w5
	ldr	w13, [sp, 488]
	ldr	w1, [sp, 1272]
	madd	w5, w13, w1, w5
	ldr	w13, [sp, 4392]
	add	w5, w5, w13
	ldr	w13, [sp, 1064]
	add	w5, w5, w13
	ldr	w13, [sp, 3000]
	add	w5, w5, w13
	ldr	w13, [sp, 1032]
	madd	w19, w19, w13, w5
	ldr	w13, [sp, 1520]
	add	w19, w19, w13
	ldr	w13, [sp, 2424]
	madd	w30, w30, w13, w19
	ldr	w13, [sp, 5208]
	add	w30, w30, w13
	ldr	w13, [sp, 2448]
	madd	w0, w0, w24, w30
	add	w0, w0, w13
	ldr	w13, [sp, 3712]
	ldr	w30, [sp, 3480]
	ldr	w5, [sp, 120]
	madd	w0, w13, w30, w0
	ldr	w13, [sp, 2936]
	ldr	w30, [sp, 2488]
	add	w0, w0, w13
	ldr	w13, [sp, 1520]
	add	w0, w0, w6
	ldr	w6, [sp, 124]
	add	w0, w0, w13
	ldr	w13, [sp, 5488]
	add	w0, w0, w13
	ldr	w13, [sp, 560]
	madd	w0, w13, w30, w0
	ldr	w13, [sp, 3680]
	ldr	w30, [sp, 3176]
	add	w0, w0, w13
	ldr	w13, [sp, 880]
	madd	w0, w13, w30, w0
	ldr	w13, [sp, 2232]
	madd	w0, w5, w12, w0
	ldr	w30, [sp, 3168]
	ldr	w5, [sp, 128]
	add	w0, w0, w13
	ldr	w13, [sp, 4112]
	add	w0, w0, w13
	ldr	w13, [sp, 360]
	madd	w0, w13, w30, w0
	ldr	w13, [sp, 2688]
	add	w0, w0, w13
	ldr	w13, [sp, 4864]
	madd	w0, w11, w13, w0
	ldr	w13, [sp, 2800]
	madd	w22, w22, w13, w0
	ldr	w13, [sp, 752]
	add	w22, w22, w13
	ldr	w13, [sp, 4872]
	madd	w0, w6, w13, w22
	ldr	w6, [sp, 944]
	add	w0, w0, w6
	ldr	w6, [sp, 3432]
	add	w0, w0, w6
	ldr	w6, [sp, 1776]
	add	w0, w5, w0
	ldr	w5, [sp, 5344]
	madd	w0, w5, w6, w0
	ldr	w5, [sp, 2208]
	madd	w7, w7, w5, w0
	ldr	w5, [sp, 1472]
	ldr	w0, [sp, 132]
	add	w7, w7, w5
	ldr	w5, [sp, 1440]
	madd	w18, w18, w5, w7
	ldr	w5, [sp, 5504]
	madd	w21, w21, w23, w18
	add	w21, w21, w5
	ldr	w5, [sp, 880]
	madd	w13, w0, w5, w21
	ldr	w5, [sp, 2328]
	ldr	w6, [sp, 4352]
	add	w13, w13, w27
	ldr	w10, [sp, 136]
	ldr	w1, [sp, 144]
	madd	w4, w4, w5, w13
	ldr	w5, [sp, 5336]
	add	w4, w4, w5
	ldr	w5, [sp, 2400]
	add	w4, w4, w5
	ldr	w5, [sp, 4264]
	madd	w4, w5, w6, w4
	ldr	w5, [sp, 4856]
	ldr	w6, [sp, 4680]
	madd	w2, w2, w5, w4
	ldr	w5, [sp, 1184]
	ldr	w4, [sp, 140]
	madd	w2, w5, w6, w2
	ldr	w5, [sp, 2576]
	ldr	w6, [sp, 5384]
	add	w2, w2, w5
	ldr	w5, [sp, 4472]
	madd	w0, w10, w5, w2
	ldr	w5, [sp, 2496]
	add	w0, w0, w5
	ldr	w5, [sp, 5488]
	add	w0, w0, w5
	ldr	w5, [sp, 1072]
	add	w0, w0, w5
	ldr	w5, [sp, 3264]
	madd	w0, w5, w6, w0
	ldr	w5, [sp, 5352]
	ldr	w6, [sp, 2120]
	add	w0, w0, w5
	ldr	w5, [sp, 504]
	add	w0, w0, w5
	ldr	w5, [sp, 2136]
	add	w0, w0, w12
	add	w0, w0, w5
	ldr	w5, [sp, 4456]
	add	w0, w0, w5
	ldr	w5, [sp, 4192]
	add	w0, w0, w5
	ldr	w5, [sp, 1128]
	add	w0, w0, w5
	ldr	w5, [sp, 712]
	add	w0, w0, w5
	ldr	w5, [sp, 1616]
	add	w0, w0, w5
	ldr	w5, [sp, 2528]
	madd	w0, w4, w5, w0
	ldr	w5, [sp, 4096]
	madd	w0, w1, w5, w0
	ldr	w5, [sp, 3840]
	madd	w0, w5, w6, w0
	ldr	w5, [sp, 1080]
	add	w0, w0, w5
	ldr	w5, [sp, 1408]
	ldr	w6, [sp, 2024]
	ldr	w19, [sp, 148]
	madd	w0, w5, w6, w0
	ldr	w6, [sp, 392]
	ldr	w5, [sp, 2272]
	madd	w0, w5, w6, w0
	ldr	w5, [sp, 3976]
	ldr	w6, [sp, 3752]
	add	w0, w0, w5
	ldr	w5, [sp, 3400]
	add	w0, w0, w5
	ldr	w5, [sp, 4320]
	add	w0, w0, w5
	ldr	w5, [sp, 5304]
	add	w0, w0, w5
	ldr	w5, [sp, 4976]
	madd	w17, w17, w5, w0
	ldr	w5, [sp, 680]
	madd	w17, w5, w6, w17
	ldr	w5, [sp, 3632]
	ldr	w6, [sp, 472]
	add	w17, w17, w5
	ldr	w5, [sp, 3256]
	madd	w16, w16, w5, w17
	ldr	w5, [sp, 5384]
	add	w16, w16, w5
	ldr	w5, [sp, 3544]
	add	w16, w16, w5
	ldr	w5, [sp, 3600]
	madd	w15, w15, w5, w16
	ldr	w5, [sp, 4192]
	madd	w0, w3, w5, w15
	ldr	w5, [sp, 4568]
	add	w0, w0, w5
	ldr	w5, [sp, 3880]
	add	w0, w0, w5
	ldr	w5, [sp, 5240]
	madd	w0, w5, w6, w0
	ldr	w5, [sp, 3400]
	ldr	w6, [sp, 2608]
	add	w0, w0, w5
	ldr	w5, [sp, 5080]
	madd	w0, w5, w6, w0
	ldr	w5, [sp, 3848]
	ldr	w6, [sp, 3960]
	madd	w25, w25, w5, w0
	ldr	w5, [sp, 1384]
	madd	w0, w19, w5, w25
	ldr	w5, [sp, 2680]
	madd	w0, w5, w6, w0
	ldr	w5, [sp, 5128]
	ldr	w6, [sp, 5288]
	madd	w0, w5, w6, w0
	ldr	w5, [sp, 3544]
	add	w0, w0, w5
	ldr	w5, [sp, 2288]
	ldr	w6, [sp, 1432]
	ldr	w3, [sp, 156]
	madd	w0, w5, w6, w0
	ldr	w5, [sp, 2880]
	ldr	w6, [sp, 5008]
	add	w0, w0, w5
	ldr	w5, [sp, 1416]
	add	w0, w0, w5
	ldr	w5, [sp, 4712]
	add	w0, w0, w5
	ldr	w5, [sp, 3112]
	add	w0, w0, w5
	ldr	w5, [sp, 1656]
	add	w0, w0, w5
	ldr	w5, [sp, 1224]
	add	w0, w0, w5
	ldr	w5, [sp, 992]
	madd	w0, w5, w6, w0
	ldr	w5, [sp, 1608]
	ldr	w6, [sp, 2944]
	add	w0, w0, w5
	ldr	w5, [sp, 3296]
	add	w0, w0, w5
	ldr	w5, [sp, 320]
	madd	w20, w20, w5, w0
	ldr	w5, [sp, 1880]
	ldr	w0, [sp, 152]
	add	w20, w20, w5
	ldr	w5, [sp, 872]
	add	w20, w20, w5
	ldr	w5, [sp, 5416]
	madd	w20, w5, w6, w20
	ldr	w5, [sp, 3936]
	ldr	w6, [sp, 5248]
	madd	w0, w0, w5, w20
	ldr	w5, [sp, 4336]
	madd	w0, w5, w6, w0
	ldr	w5, [sp, 2464]
	add	w0, w0, w5
	ldr	w5, [sp, 3664]
	madd	w0, w3, w24, w0
	ldr	w3, [sp, 4000]
	madd	w0, w3, w5, w0
	ldr	w3, [sp, 376]
	ldr	w5, [sp, 2464]
	add	w0, w0, w3
	ldr	w3, [sp, 768]
	add	w0, w0, w3
	ldr	w3, [sp, 1936]
	add	w0, w0, w3
	ldr	w3, [sp, 1504]
	add	w0, w0, w3
	ldr	w3, [sp, 4464]
	add	w0, w0, w3
	ldr	w3, [sp, 2088]
	madd	w0, w3, w5, w0
	ldr	w3, [sp, 4928]
	add	w0, w0, w3
	ldr	w3, [sp, 4656]
	ldr	w5, [sp, 3616]
	ldp	w2, w4, [sp, 160]
	ldr	w1, [sp, 172]
	madd	w0, w3, w5, w0
	ldr	w3, [sp, 2768]
	ldr	w5, [sp, 552]
	add	w0, w0, w3
	ldr	w3, [sp, 4648]
	add	w0, w0, w3
	ldr	w3, [sp, 4304]
	add	w0, w0, w3
	ldr	w3, [sp, 1648]
	madd	w0, w28, w3, w0
	ldr	w3, [sp, 3704]
	madd	w0, w3, w5, w0
	ldr	w3, [sp, 1824]
	ldr	w5, [sp, 4592]
	madd	w0, w3, w5, w0
	ldr	w3, [sp, 1816]
	ldr	w5, [sp, 2368]
	add	w0, w0, w3
	ldr	w3, [sp, 864]
	madd	w0, w2, w3, w0
	ldr	w3, [sp, 4544]
	ldr	w2, [sp, 168]
	madd	w0, w3, w5, w0
	ldr	w3, [sp, 1968]
	madd	w0, w4, w3, w0
	ldr	w3, [sp, 384]
	ldr	w4, [sp, 3816]
	madd	w0, w3, w4, w0
	ldr	w3, [sp, 4184]
	madd	w0, w2, w3, w0
	ldr	w2, [sp, 3808]
	ldr	w3, [sp, 3312]
	add	w0, w0, w23
	add	w0, w0, w2
	ldr	w2, [sp, 3064]
	add	w0, w0, w2
	ldr	w2, [sp, 1728]
	madd	w0, w2, w3, w0
	ldr	w2, [sp, 3784]
	madd	w14, w14, w2, w0
	ldr	w2, [sp, 5216]
	add	w14, w14, w2
	ldr	w2, [sp, 4464]
	madd	w0, w26, w2, w14
	ldr	w2, [sp, 5240]
	madd	w0, w1, w2, w0
	ldr	w1, [sp, 4776]
	madd	w11, w11, w1, w0
	ldr	w1, [sp, 4968]
	add	w11, w11, w1
	ldr	w1, [sp, 4832]
	ldp	w0, w23, [sp, 176]
	add	w11, w11, w1
	ldr	w1, [sp, 2984]
	ldr	w2, [sp, 520]
	add	w11, w11, w1
	ldr	w1, [sp, 5184]
	ldp	w17, w22, [sp, 184]
	madd	w0, w0, w1, w11
	ldr	w1, [sp, 4376]
	add	w0, w0, w1
	ldr	w1, [sp, 3896]
	add	w0, w0, w1
	ldr	w1, [sp, 920]
	add	w0, w0, w1
	ldr	w1, [sp, 3368]
	add	w0, w0, w1
	ldr	w1, [sp, 4368]
	add	w0, w0, w1
	ldr	w1, [sp, 2864]
	madd	w0, w1, w2, w0
	ldr	w1, [sp, 2328]
	ldr	w2, [sp, 5048]
	madd	w8, w8, w1, w0
	ldr	w1, [sp, 5496]
	ldr	w0, [sp, 768]
	madd	w0, w0, w1, w8
	ldr	w1, [sp, 2400]
	madd	w0, w1, w2, w0
	ldr	w2, [sp, 1744]
	ldr	w1, [sp, 1792]
	madd	w0, w1, w2, w0
	ldr	w1, [sp, 3272]
	ldr	w2, [sp, 1904]
	add	w0, w0, w1
	ldr	w1, [sp, 3296]
	madd	w0, w23, w1, w0
	ldr	w1, [sp, 384]
	madd	w0, w1, w2, w0
	ldr	w1, [sp, 3936]
	add	w0, w0, w1
	ldr	w1, [sp, 4192]
	madd	w0, w1, w2, w0
	ldr	w1, [sp, 5528]
	madd	w0, w17, w1, w0
	ldr	w1, [sp, 1200]
	add	w0, w0, w1
	ldr	w1, [sp, 4752]
	madd	w0, w22, w1, w0
	ldr	w1, [sp, 3712]
	madd	w0, w9, w1, w0
	ldr	w1, [sp, 4840]
	ldr	w2, [sp, 216]
	ldp	w15, w18, [sp, 192]
	ldp	w7, w25, [sp, 200]
	madd	w0, w1, w2, w0
	ldr	w1, [sp, 3360]
	ldr	w2, [sp, 4240]
	ldp	x19, x20, [sp, 16]
	madd	w0, w15, w1, w0
	ldr	w1, [sp, 240]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	madd	w0, w18, w1, w0
	ldr	w1, [sp, 5296]
	add	w0, w0, w1
	ldr	w1, [sp, 2832]
	add	w0, w0, w1
	ldr	w1, [sp, 1296]
	madd	w0, w7, w1, w0
	ldr	w1, [sp, 4224]
	madd	w0, w25, w27, w0
	ldp	x25, x26, [sp, 64]
	add	w0, w0, w1
	ldr	w1, [sp, 1256]
	ldp	x27, x28, [sp, 80]
	add	w0, w0, w1
	ldr	w1, [sp, 808]
	madd	w0, w1, w2, w0
	ldr	w1, [sp, 2104]
	add	w0, w0, w1
	ldr	w1, [sp, 2616]
	add	w0, w0, w1
	ldr	w1, [sp, 3224]
	add	w0, w0, w1
	ldr	w1, [sp, 1912]
	ldp	x29, x30, [sp], 208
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
	add	w0, w0, w1
	ret
	.cfi_endproc
.LFE0:
	.size	_Z4funciiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii, .-_Z4funciiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	mov	w0, 10373
	movk	w0, 0x1, lsl 16
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
