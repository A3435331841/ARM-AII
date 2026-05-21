	.arch armv8-a
	.file	"39_fp_params.cpp"
	.text
	.global	k
	.bss
	.align	2
	.type	k, %object
	.size	k, 4
k:
	.zero	4
	.text
	.align	2
	.global	_Z10params_f40ffffffffffffffffffffffffffffffffffffffff
	.type	_Z10params_f40ffffffffffffffffffffffffffffffffffffffff, %function
_Z10params_f40ffffffffffffffffffffffffffffffffffffffff:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #352
	.cfi_def_cfa_offset 352
	stp	x29, x30, [sp, 336]
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	add	x29, sp, 336
	str	s0, [sp, 284]
	str	s1, [sp, 280]
	str	s2, [sp, 276]
	str	s3, [sp, 272]
	str	s4, [sp, 268]
	str	s5, [sp, 264]
	str	s6, [sp, 260]
	str	s7, [sp, 256]
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 328]
	mov	x1, 0
	ldr	s0, [sp, 600]
	fcmp	s0, #0.0
	beq	.L2
	ldr	s1, [sp, 284]
	ldr	s0, [sp, 280]
	fadd	s1, s1, s0
	ldr	s0, [sp, 276]
	fadd	s1, s1, s0
	ldr	s0, [sp, 272]
	fadd	s0, s1, s0
	str	s0, [sp, 288]
	ldr	s1, [sp, 268]
	ldr	s0, [sp, 264]
	fadd	s1, s1, s0
	ldr	s0, [sp, 260]
	fadd	s1, s1, s0
	ldr	s0, [sp, 256]
	fadd	s0, s1, s0
	str	s0, [sp, 292]
	ldr	s1, [sp, 352]
	ldr	s0, [sp, 360]
	fadd	s1, s1, s0
	ldr	s0, [sp, 368]
	fadd	s1, s1, s0
	ldr	s0, [sp, 376]
	fadd	s0, s1, s0
	str	s0, [sp, 296]
	ldr	s1, [sp, 384]
	ldr	s0, [sp, 392]
	fadd	s1, s1, s0
	ldr	s0, [sp, 400]
	fadd	s1, s1, s0
	ldr	s0, [sp, 408]
	fadd	s0, s1, s0
	str	s0, [sp, 300]
	ldr	s1, [sp, 416]
	ldr	s0, [sp, 424]
	fadd	s1, s1, s0
	ldr	s0, [sp, 432]
	fadd	s1, s1, s0
	ldr	s0, [sp, 440]
	fadd	s0, s1, s0
	str	s0, [sp, 304]
	ldr	s1, [sp, 448]
	ldr	s0, [sp, 456]
	fadd	s1, s1, s0
	ldr	s0, [sp, 464]
	fadd	s1, s1, s0
	ldr	s0, [sp, 472]
	fadd	s0, s1, s0
	str	s0, [sp, 308]
	ldr	s1, [sp, 480]
	ldr	s0, [sp, 488]
	fadd	s1, s1, s0
	ldr	s0, [sp, 496]
	fadd	s1, s1, s0
	ldr	s0, [sp, 504]
	fadd	s0, s1, s0
	str	s0, [sp, 312]
	ldr	s1, [sp, 512]
	ldr	s0, [sp, 520]
	fadd	s1, s1, s0
	ldr	s0, [sp, 528]
	fadd	s1, s1, s0
	ldr	s0, [sp, 536]
	fadd	s0, s1, s0
	str	s0, [sp, 316]
	ldr	s1, [sp, 544]
	ldr	s0, [sp, 552]
	fadd	s1, s1, s0
	ldr	s0, [sp, 560]
	fadd	s1, s1, s0
	ldr	s0, [sp, 568]
	fadd	s0, s1, s0
	str	s0, [sp, 320]
	ldr	s1, [sp, 576]
	ldr	s0, [sp, 584]
	fadd	s1, s1, s0
	ldr	s0, [sp, 592]
	fadd	s1, s1, s0
	ldr	s0, [sp, 600]
	fadd	s0, s1, s0
	str	s0, [sp, 324]
	add	x0, sp, 288
	mov	x1, x0
	mov	w0, 10
	bl	putfarray
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x1, sp, 288
	ldr	s0, [x1, x0]
	b	.L3
.L2:
	ldr	s1, [sp, 284]
	ldr	s0, [sp, 280]
	fadd	s1, s1, s0
	ldr	s0, [sp, 276]
	fadd	s0, s1, s0
	str	s0, [sp, 248]
	ldr	s0, [sp, 600]
	str	s0, [sp, 240]
	ldr	s0, [sp, 592]
	str	s0, [sp, 232]
	ldr	s0, [sp, 584]
	str	s0, [sp, 224]
	ldr	s0, [sp, 576]
	str	s0, [sp, 216]
	ldr	s0, [sp, 568]
	str	s0, [sp, 208]
	ldr	s0, [sp, 560]
	str	s0, [sp, 200]
	ldr	s0, [sp, 552]
	str	s0, [sp, 192]
	ldr	s0, [sp, 544]
	str	s0, [sp, 184]
	ldr	s0, [sp, 536]
	str	s0, [sp, 176]
	ldr	s0, [sp, 528]
	str	s0, [sp, 168]
	ldr	s0, [sp, 520]
	str	s0, [sp, 160]
	ldr	s0, [sp, 512]
	str	s0, [sp, 152]
	ldr	s0, [sp, 504]
	str	s0, [sp, 144]
	ldr	s0, [sp, 496]
	str	s0, [sp, 136]
	ldr	s0, [sp, 488]
	str	s0, [sp, 128]
	ldr	s0, [sp, 480]
	str	s0, [sp, 120]
	ldr	s0, [sp, 472]
	str	s0, [sp, 112]
	ldr	s0, [sp, 464]
	str	s0, [sp, 104]
	ldr	s0, [sp, 456]
	str	s0, [sp, 96]
	ldr	s0, [sp, 448]
	str	s0, [sp, 88]
	ldr	s0, [sp, 440]
	str	s0, [sp, 80]
	ldr	s0, [sp, 432]
	str	s0, [sp, 72]
	ldr	s0, [sp, 424]
	str	s0, [sp, 64]
	ldr	s0, [sp, 416]
	str	s0, [sp, 56]
	ldr	s0, [sp, 408]
	str	s0, [sp, 48]
	ldr	s0, [sp, 400]
	str	s0, [sp, 40]
	ldr	s0, [sp, 392]
	str	s0, [sp, 32]
	ldr	s0, [sp, 384]
	str	s0, [sp, 24]
	ldr	s0, [sp, 376]
	str	s0, [sp, 16]
	ldr	s0, [sp, 368]
	str	s0, [sp, 8]
	ldr	s0, [sp, 360]
	str	s0, [sp]
	ldr	s7, [sp, 352]
	ldr	s6, [sp, 256]
	ldr	s5, [sp, 260]
	ldr	s4, [sp, 264]
	ldr	s3, [sp, 268]
	ldr	s2, [sp, 272]
	ldr	s1, [sp, 276]
	ldr	s0, [sp, 280]
	bl	_Z10params_f40ffffffffffffffffffffffffffffffffffffffff
	nop
.L3:
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 328]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	beq	.L4
	bl	__stack_chk_fail
.L4:
	ldp	x29, x30, [sp, 336]
	add	sp, sp, 352
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z10params_f40ffffffffffffffffffffffffffffffffffffffff, .-_Z10params_f40ffffffffffffffffffffffffffffffffffffffff
	.align	2
	.global	_Z14params_f40_i24iiifiiifffiffififfffffifiifffffififfffiifffifiiffffiiiffffffifif
	.type	_Z14params_f40_i24iiifiiifffiffififfffffifiifffffififfffiifffifiiffffiiiffffffifif, %function
_Z14params_f40_i24iiifiiifffiffififfffffifiifffffififfffiifffifiiffffiiiffffffifif:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	sub	sp, sp, #544
	.cfi_def_cfa_offset 560
	str	w0, [sp, 444]
	str	w1, [sp, 440]
	str	w2, [sp, 436]
	str	s0, [sp, 432]
	str	w3, [sp, 428]
	str	w4, [sp, 424]
	str	w5, [sp, 420]
	str	s1, [sp, 416]
	str	s2, [sp, 412]
	str	s3, [sp, 408]
	str	w6, [sp, 404]
	str	s4, [sp, 400]
	str	s5, [sp, 396]
	str	w7, [sp, 392]
	str	s6, [sp, 388]
	str	s7, [sp, 384]
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 536]
	mov	x1, 0
	ldr	w0, [sp, 444]
	cmp	w0, 0
	beq	.L6
	ldr	s1, [sp, 768]
	ldr	s0, [sp, 576]
	fadd	s1, s1, s0
	ldr	s0, [sp, 920]
	fadd	s1, s1, s0
	ldr	s0, [sp, 400]
	fadd	s0, s1, s0
	str	s0, [sp, 496]
	ldr	s1, [sp, 432]
	ldr	s0, [sp, 720]
	fadd	s1, s1, s0
	ldr	s0, [sp, 600]
	fadd	s1, s1, s0
	ldr	s0, [sp, 408]
	fadd	s0, s1, s0
	str	s0, [sp, 500]
	ldr	s1, [sp, 416]
	ldr	s0, [sp, 664]
	fadd	s1, s1, s0
	ldr	s0, [sp, 760]
	fadd	s1, s1, s0
	ldr	s0, [sp, 584]
	fadd	s0, s1, s0
	str	s0, [sp, 504]
	ldr	s1, [sp, 568]
	ldr	s0, [sp, 824]
	fadd	s1, s1, s0
	ldr	s0, [sp, 752]
	fadd	s1, s1, s0
	ldr	s0, [sp, 412]
	fadd	s0, s1, s0
	str	s0, [sp, 508]
	ldr	s1, [sp, 712]
	ldr	s0, [sp, 904]
	fadd	s1, s1, s0
	ldr	s0, [sp, 864]
	fadd	s1, s1, s0
	ldr	s0, [sp, 872]
	fadd	s0, s1, s0
	str	s0, [sp, 512]
	ldr	s1, [sp, 640]
	ldr	s0, [sp, 704]
	fadd	s1, s1, s0
	ldr	s0, [sp, 880]
	fadd	s1, s1, s0
	ldr	s0, [sp, 656]
	fadd	s0, s1, s0
	str	s0, [sp, 516]
	ldr	s1, [sp, 816]
	ldr	s0, [sp, 672]
	fadd	s1, s1, s0
	ldr	s0, [sp, 888]
	fadd	s1, s1, s0
	ldr	s0, [sp, 808]
	fadd	s0, s1, s0
	str	s0, [sp, 520]
	ldr	s1, [sp, 396]
	ldr	s0, [sp, 832]
	fadd	s1, s1, s0
	ldr	s0, [sp, 384]
	fadd	s1, s1, s0
	ldr	s0, [sp, 784]
	fadd	s0, s1, s0
	str	s0, [sp, 524]
	ldr	s1, [sp, 616]
	ldr	s0, [sp, 648]
	fadd	s1, s1, s0
	ldr	s0, [sp, 728]
	fadd	s1, s1, s0
	ldr	s0, [sp, 936]
	fadd	s0, s1, s0
	str	s0, [sp, 528]
	ldr	s1, [sp, 896]
	ldr	s0, [sp, 388]
	fadd	s1, s1, s0
	ldr	s0, [sp, 592]
	fadd	s1, s1, s0
	ldr	s0, [sp, 688]
	fadd	s0, s1, s0
	str	s0, [sp, 532]
	ldr	w1, [sp, 392]
	ldr	w0, [sp, 428]
	add	w1, w1, w0
	ldr	w0, [sp, 440]
	add	w0, w1, w0
	str	w0, [sp, 464]
	ldr	w1, [sp, 840]
	ldr	w0, [sp, 424]
	add	w1, w1, w0
	ldr	w0, [sp, 420]
	add	w0, w1, w0
	str	w0, [sp, 468]
	ldr	w1, [sp, 436]
	ldr	w0, [sp, 608]
	add	w1, w1, w0
	ldr	w0, [sp, 680]
	add	w0, w1, w0
	str	w0, [sp, 472]
	ldr	w1, [sp, 744]
	ldr	w0, [sp, 624]
	add	w1, w1, w0
	ldr	w0, [sp, 792]
	add	w0, w1, w0
	str	w0, [sp, 476]
	ldr	w1, [sp, 776]
	ldr	w0, [sp, 632]
	add	w1, w1, w0
	ldr	w0, [sp, 928]
	add	w0, w1, w0
	str	w0, [sp, 480]
	ldr	w1, [sp, 912]
	ldr	w0, [sp, 800]
	add	w1, w1, w0
	ldr	w0, [sp, 696]
	add	w0, w1, w0
	str	w0, [sp, 484]
	ldr	w1, [sp, 736]
	ldr	w0, [sp, 560]
	add	w1, w1, w0
	ldr	w0, [sp, 856]
	add	w0, w1, w0
	str	w0, [sp, 488]
	ldr	w1, [sp, 848]
	ldr	w0, [sp, 404]
	add	w1, w1, w0
	ldr	w0, [sp, 444]
	add	w0, w1, w0
	str	w0, [sp, 492]
	add	x0, sp, 496
	mov	x1, x0
	mov	w0, 10
	bl	putfarray
	add	x0, sp, 464
	mov	x1, x0
	mov	w0, 8
	bl	putarray
	str	wzr, [sp, 460]
	b	.L7
.L8:
	ldrsw	x0, [sp, 460]
	lsl	x0, x0, 2
	add	x1, sp, 464
	ldr	s0, [x1, x0]
	scvtf	s1, s0
	ldrsw	x0, [sp, 460]
	lsl	x0, x0, 2
	add	x1, sp, 496
	ldr	s0, [x1, x0]
	fsub	s0, s1, s0
	fcvtzs	s0, s0
	ldrsw	x0, [sp, 460]
	lsl	x0, x0, 2
	add	x1, sp, 464
	str	s0, [x1, x0]
	ldr	w0, [sp, 460]
	add	w0, w0, 1
	str	w0, [sp, 460]
.L7:
	ldr	w0, [sp, 460]
	cmp	w0, 7
	ble	.L8
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x1, sp, 464
	ldr	s0, [x1, x0]
	scvtf	s0, s0
	b	.L9
.L6:
	ldr	s0, [sp, 936]
	str	s0, [sp, 376]
	ldr	w0, [sp, 928]
	str	w0, [sp, 368]
	ldr	s0, [sp, 920]
	str	s0, [sp, 360]
	ldr	w0, [sp, 912]
	str	w0, [sp, 352]
	ldr	s0, [sp, 904]
	str	s0, [sp, 344]
	ldr	s0, [sp, 896]
	str	s0, [sp, 336]
	ldr	s0, [sp, 888]
	str	s0, [sp, 328]
	ldr	s0, [sp, 880]
	str	s0, [sp, 320]
	ldr	s0, [sp, 872]
	str	s0, [sp, 312]
	ldr	s0, [sp, 864]
	str	s0, [sp, 304]
	ldr	w0, [sp, 856]
	str	w0, [sp, 296]
	ldr	w0, [sp, 848]
	str	w0, [sp, 288]
	ldr	w0, [sp, 840]
	str	w0, [sp, 280]
	ldr	s0, [sp, 832]
	str	s0, [sp, 272]
	ldr	s0, [sp, 824]
	str	s0, [sp, 264]
	ldr	s0, [sp, 816]
	str	s0, [sp, 256]
	ldr	s0, [sp, 808]
	str	s0, [sp, 248]
	ldr	w0, [sp, 800]
	str	w0, [sp, 240]
	ldr	w0, [sp, 792]
	str	w0, [sp, 232]
	ldr	s0, [sp, 784]
	str	s0, [sp, 224]
	ldr	w0, [sp, 776]
	str	w0, [sp, 216]
	ldr	s0, [sp, 768]
	str	s0, [sp, 208]
	ldr	s0, [sp, 760]
	str	s0, [sp, 200]
	ldr	s0, [sp, 752]
	str	s0, [sp, 192]
	ldr	w0, [sp, 744]
	str	w0, [sp, 184]
	ldr	w0, [sp, 736]
	str	w0, [sp, 176]
	ldr	s0, [sp, 728]
	str	s0, [sp, 168]
	ldr	s0, [sp, 720]
	str	s0, [sp, 160]
	ldr	s0, [sp, 712]
	str	s0, [sp, 152]
	ldr	s0, [sp, 704]
	str	s0, [sp, 144]
	ldr	w0, [sp, 696]
	str	w0, [sp, 136]
	ldr	s0, [sp, 688]
	str	s0, [sp, 128]
	ldr	w0, [sp, 680]
	str	w0, [sp, 120]
	ldr	s0, [sp, 672]
	str	s0, [sp, 112]
	ldr	s0, [sp, 664]
	str	s0, [sp, 104]
	ldr	s0, [sp, 656]
	str	s0, [sp, 96]
	ldr	s0, [sp, 648]
	str	s0, [sp, 88]
	ldr	s0, [sp, 640]
	str	s0, [sp, 80]
	ldr	w0, [sp, 632]
	str	w0, [sp, 72]
	ldr	w0, [sp, 624]
	str	w0, [sp, 64]
	ldr	s0, [sp, 616]
	str	s0, [sp, 56]
	ldr	w0, [sp, 608]
	str	w0, [sp, 48]
	ldr	s0, [sp, 600]
	str	s0, [sp, 40]
	ldr	s0, [sp, 592]
	str	s0, [sp, 32]
	ldr	s0, [sp, 584]
	str	s0, [sp, 24]
	ldr	s0, [sp, 576]
	str	s0, [sp, 16]
	ldr	s0, [sp, 568]
	str	s0, [sp, 8]
	ldr	w0, [sp, 560]
	str	w0, [sp]
	ldr	s7, [sp, 384]
	ldr	s6, [sp, 388]
	ldr	w7, [sp, 392]
	ldr	s5, [sp, 396]
	ldr	s4, [sp, 400]
	ldr	w6, [sp, 404]
	ldr	s3, [sp, 408]
	ldr	s2, [sp, 412]
	ldr	s1, [sp, 416]
	ldr	w5, [sp, 420]
	ldr	w4, [sp, 424]
	ldr	w3, [sp, 428]
	ldr	s0, [sp, 432]
	ldr	w2, [sp, 436]
	ldr	w1, [sp, 440]
	ldr	w0, [sp, 428]
	bl	_Z14params_f40_i24iiifiiifffiffififfffffifiifffffififfffiifffifiiffffiiiffffffifif
	nop
.L9:
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 536]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	beq	.L10
	bl	__stack_chk_fail
.L10:
	add	sp, sp, 544
	.cfi_def_cfa_offset 16
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z14params_f40_i24iiifiiifffiffififfffffifiifffffififfffiifffifiiffffiiiffffffifif, .-_Z14params_f40_i24iiifiiifffiffififfffffifiifffffififfffiifffifiiffffiiiffffffifif
	.align	2
	.global	_Z11params_fa40PfS_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_
	.type	_Z11params_fa40PfS_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_, %function
_Z11params_fa40PfS_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	sub	sp, sp, #624
	.cfi_def_cfa_offset 640
	str	x0, [sp, 568]
	str	x1, [sp, 560]
	str	x2, [sp, 552]
	str	x3, [sp, 544]
	str	x4, [sp, 536]
	str	x5, [sp, 528]
	str	x6, [sp, 520]
	str	x7, [sp, 512]
	ldr	x0, [sp, 640]
	str	x0, [sp, 504]
	ldr	x0, [sp, 648]
	str	x0, [sp, 496]
	ldr	x0, [sp, 656]
	str	x0, [sp, 488]
	ldr	x0, [sp, 664]
	str	x0, [sp, 480]
	ldr	x0, [sp, 672]
	str	x0, [sp, 472]
	ldr	x0, [sp, 680]
	str	x0, [sp, 464]
	ldr	x0, [sp, 688]
	str	x0, [sp, 456]
	ldr	x0, [sp, 696]
	str	x0, [sp, 448]
	ldr	x0, [sp, 704]
	str	x0, [sp, 440]
	ldr	x0, [sp, 712]
	str	x0, [sp, 432]
	ldr	x0, [sp, 720]
	str	x0, [sp, 424]
	ldr	x0, [sp, 728]
	str	x0, [sp, 416]
	ldr	x0, [sp, 736]
	str	x0, [sp, 408]
	ldr	x0, [sp, 744]
	str	x0, [sp, 400]
	ldr	x0, [sp, 752]
	str	x0, [sp, 392]
	ldr	x0, [sp, 760]
	str	x0, [sp, 384]
	ldr	x0, [sp, 768]
	str	x0, [sp, 376]
	ldr	x0, [sp, 776]
	str	x0, [sp, 368]
	ldr	x0, [sp, 784]
	str	x0, [sp, 360]
	ldr	x0, [sp, 792]
	str	x0, [sp, 352]
	ldr	x0, [sp, 800]
	str	x0, [sp, 344]
	ldr	x0, [sp, 808]
	str	x0, [sp, 336]
	ldr	x0, [sp, 816]
	str	x0, [sp, 328]
	ldr	x0, [sp, 824]
	str	x0, [sp, 320]
	ldr	x0, [sp, 832]
	str	x0, [sp, 312]
	ldr	x0, [sp, 840]
	str	x0, [sp, 304]
	ldr	x0, [sp, 848]
	str	x0, [sp, 296]
	ldr	x0, [sp, 856]
	str	x0, [sp, 288]
	ldr	x0, [sp, 864]
	str	x0, [sp, 280]
	ldr	x0, [sp, 872]
	str	x0, [sp, 272]
	ldr	x0, [sp, 880]
	str	x0, [sp, 264]
	ldr	x0, [sp, 888]
	str	x0, [sp, 256]
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 616]
	mov	x1, 0
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 568]
	add	x0, x1, x0
	ldr	s1, [x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 560]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s1, s1, s0
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 552]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s1, s1, s0
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 544]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s0, s1, s0
	str	s0, [sp, 576]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 536]
	add	x0, x1, x0
	ldr	s1, [x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 528]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s1, s1, s0
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 520]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s1, s1, s0
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 512]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s0, s1, s0
	str	s0, [sp, 580]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 504]
	add	x0, x1, x0
	ldr	s1, [x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 496]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s1, s1, s0
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 488]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s1, s1, s0
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 480]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s0, s1, s0
	str	s0, [sp, 584]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 472]
	add	x0, x1, x0
	ldr	s1, [x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 464]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s1, s1, s0
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 456]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s1, s1, s0
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 448]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s0, s1, s0
	str	s0, [sp, 588]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 440]
	add	x0, x1, x0
	ldr	s1, [x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 432]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s1, s1, s0
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 424]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s1, s1, s0
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 416]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s0, s1, s0
	str	s0, [sp, 592]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 408]
	add	x0, x1, x0
	ldr	s1, [x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 400]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s1, s1, s0
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 392]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s1, s1, s0
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 384]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s0, s1, s0
	str	s0, [sp, 596]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 376]
	add	x0, x1, x0
	ldr	s1, [x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 368]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s1, s1, s0
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 360]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s1, s1, s0
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 352]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s0, s1, s0
	str	s0, [sp, 600]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 344]
	add	x0, x1, x0
	ldr	s1, [x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 336]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s1, s1, s0
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 328]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s1, s1, s0
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 320]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s0, s1, s0
	str	s0, [sp, 604]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 312]
	add	x0, x1, x0
	ldr	s1, [x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 304]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s1, s1, s0
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 296]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s1, s1, s0
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 288]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s0, s1, s0
	str	s0, [sp, 608]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 280]
	add	x0, x1, x0
	ldr	s1, [x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 272]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s1, s1, s0
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 264]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s1, s1, s0
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 256]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s0, s1, s0
	str	s0, [sp, 612]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 256]
	add	x0, x1, x0
	ldr	s0, [x0]
	fcmp	s0, #0.0
	beq	.L12
	fmov	d0, 1.0e+0
	b	.L13
.L12:
	movi	d0, #0
.L13:
	fcmp	d0, #0.0
	beq	.L14
	add	x0, sp, 576
	mov	x1, x0
	mov	w0, 10
	bl	putfarray
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x1, sp, 576
	ldr	s0, [x1, x0]
	b	.L16
.L14:
	add	x0, sp, 576
	str	x0, [sp, 248]
	ldr	x0, [sp, 256]
	str	x0, [sp, 240]
	ldr	x0, [sp, 264]
	str	x0, [sp, 232]
	ldr	x0, [sp, 272]
	str	x0, [sp, 224]
	ldr	x0, [sp, 280]
	str	x0, [sp, 216]
	ldr	x0, [sp, 288]
	str	x0, [sp, 208]
	ldr	x0, [sp, 296]
	str	x0, [sp, 200]
	ldr	x0, [sp, 304]
	str	x0, [sp, 192]
	ldr	x0, [sp, 312]
	str	x0, [sp, 184]
	ldr	x0, [sp, 320]
	str	x0, [sp, 176]
	ldr	x0, [sp, 328]
	str	x0, [sp, 168]
	ldr	x0, [sp, 336]
	str	x0, [sp, 160]
	ldr	x0, [sp, 344]
	str	x0, [sp, 152]
	ldr	x0, [sp, 352]
	str	x0, [sp, 144]
	ldr	x0, [sp, 360]
	str	x0, [sp, 136]
	ldr	x0, [sp, 368]
	str	x0, [sp, 128]
	ldr	x0, [sp, 376]
	str	x0, [sp, 120]
	ldr	x0, [sp, 384]
	str	x0, [sp, 112]
	ldr	x0, [sp, 392]
	str	x0, [sp, 104]
	ldr	x0, [sp, 400]
	str	x0, [sp, 96]
	ldr	x0, [sp, 408]
	str	x0, [sp, 88]
	ldr	x0, [sp, 416]
	str	x0, [sp, 80]
	ldr	x0, [sp, 424]
	str	x0, [sp, 72]
	ldr	x0, [sp, 432]
	str	x0, [sp, 64]
	ldr	x0, [sp, 440]
	str	x0, [sp, 56]
	ldr	x0, [sp, 448]
	str	x0, [sp, 48]
	ldr	x0, [sp, 456]
	str	x0, [sp, 40]
	ldr	x0, [sp, 464]
	str	x0, [sp, 32]
	ldr	x0, [sp, 472]
	str	x0, [sp, 24]
	ldr	x0, [sp, 480]
	str	x0, [sp, 16]
	ldr	x0, [sp, 488]
	str	x0, [sp, 8]
	ldr	x0, [sp, 496]
	str	x0, [sp]
	ldr	x7, [sp, 504]
	ldr	x6, [sp, 512]
	ldr	x5, [sp, 520]
	ldr	x4, [sp, 528]
	ldr	x3, [sp, 536]
	ldr	x2, [sp, 544]
	ldr	x1, [sp, 552]
	ldr	x0, [sp, 560]
	bl	_Z11params_fa40PfS_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_
	nop
.L16:
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 616]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	beq	.L17
	bl	__stack_chk_fail
.L17:
	add	sp, sp, 624
	.cfi_def_cfa_offset 16
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z11params_fa40PfS_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_, .-_Z11params_fa40PfS_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_
	.align	2
	.global	_Z10params_mixfPiiPffiffS0_S_iiS0_S_S_iS0_S0_fffS0_ifffS_S0_S_S_S0_ffS_iS0_S0_ffS_S_iiffS_iS0_iS_S_ffS0_iS_S0_fifS0_S0_fi
	.type	_Z10params_mixfPiiPffiffS0_S_iiS0_S_S_iS0_S0_fffS0_ifffS_S0_S_S_S0_ffS_iS0_S0_ffS_S_iiffS_iS0_iS_S_ffS0_iS_S0_fifS0_S0_fi, %function
_Z10params_mixfPiiPffiffS0_S_iiS0_S_S_iS0_S0_fffS0_ifffS_S0_S_S_S0_ffS_iS0_S0_ffS_S_iiffS_iS0_iS_S_ffS0_iS_S0_fifS0_S0_fi:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	sub	sp, sp, #768
	.cfi_def_cfa_offset 784
	str	s0, [sp, 668]
	str	x0, [sp, 656]
	str	w1, [sp, 664]
	str	x2, [sp, 648]
	str	s1, [sp, 644]
	str	w3, [sp, 640]
	str	s2, [sp, 636]
	str	s3, [sp, 632]
	str	x4, [sp, 624]
	str	x5, [sp, 616]
	str	w6, [sp, 612]
	str	w7, [sp, 608]
	str	s4, [sp, 564]
	str	s5, [sp, 560]
	str	s6, [sp, 556]
	str	s7, [sp, 552]
	ldr	x0, [sp, 784]
	str	x0, [sp, 600]
	ldr	x0, [sp, 792]
	str	x0, [sp, 592]
	ldr	x0, [sp, 800]
	str	x0, [sp, 584]
	ldr	x0, [sp, 816]
	str	x0, [sp, 576]
	ldr	x0, [sp, 824]
	str	x0, [sp, 568]
	ldr	x0, [sp, 832]
	str	x0, [sp, 544]
	ldr	x0, [sp, 864]
	str	x0, [sp, 536]
	ldr	x0, [sp, 872]
	str	x0, [sp, 528]
	ldr	x0, [sp, 880]
	str	x0, [sp, 520]
	ldr	x0, [sp, 888]
	str	x0, [sp, 512]
	ldr	x0, [sp, 896]
	str	x0, [sp, 504]
	ldr	x0, [sp, 920]
	str	x0, [sp, 496]
	ldr	x0, [sp, 936]
	str	x0, [sp, 488]
	ldr	x0, [sp, 944]
	str	x0, [sp, 480]
	ldr	x0, [sp, 968]
	str	x0, [sp, 472]
	ldr	x0, [sp, 976]
	str	x0, [sp, 464]
	ldr	x0, [sp, 1016]
	str	x0, [sp, 456]
	ldr	x0, [sp, 1032]
	str	x0, [sp, 448]
	ldr	x0, [sp, 1048]
	str	x0, [sp, 440]
	ldr	x0, [sp, 1056]
	str	x0, [sp, 432]
	ldr	x0, [sp, 1080]
	str	x0, [sp, 424]
	ldr	x0, [sp, 1096]
	str	x0, [sp, 416]
	ldr	x0, [sp, 1104]
	str	x0, [sp, 408]
	ldr	x0, [sp, 1136]
	str	x0, [sp, 400]
	ldr	x0, [sp, 1144]
	str	x0, [sp, 392]
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 760]
	mov	x1, 0
	add	x0, sp, 512
	stp	xzr, xzr, [x0, 168]
	add	x0, sp, 512
	stp	xzr, xzr, [x0, 184]
	str	xzr, [sp, 712]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 648]
	add	x0, x1, x0
	ldr	s1, [x0]
	ldr	s0, [sp, 668]
	fadd	s1, s1, s0
	ldr	s0, [sp, 644]
	fadd	s1, s1, s0
	ldr	s0, [sp, 636]
	fadd	s0, s1, s0
	str	s0, [sp, 680]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 624]
	add	x0, x1, x0
	ldr	s1, [x0]
	ldr	s0, [sp, 632]
	fadd	s1, s1, s0
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 600]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s1, s1, s0
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 576]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s0, s1, s0
	str	s0, [sp, 684]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 568]
	add	x0, x1, x0
	ldr	s1, [x0]
	ldr	s0, [sp, 564]
	fadd	s1, s1, s0
	ldr	s0, [sp, 560]
	fadd	s1, s1, s0
	ldr	s0, [sp, 556]
	fadd	s0, s1, s0
	str	s0, [sp, 688]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 544]
	add	x0, x1, x0
	ldr	s1, [x0]
	ldr	s0, [sp, 552]
	fadd	s1, s1, s0
	ldr	s0, [sp, 848]
	fadd	s1, s1, s0
	ldr	s0, [sp, 856]
	fadd	s0, s1, s0
	str	s0, [sp, 692]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 528]
	add	x0, x1, x0
	ldr	s1, [x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 504]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s1, s1, s0
	ldr	s0, [sp, 904]
	fadd	s1, s1, s0
	ldr	s0, [sp, 912]
	fadd	s0, s1, s0
	str	s0, [sp, 696]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 488]
	add	x0, x1, x0
	ldr	s1, [x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 480]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s1, s1, s0
	ldr	s0, [sp, 952]
	fadd	s1, s1, s0
	ldr	s0, [sp, 960]
	fadd	s0, s1, s0
	str	s0, [sp, 700]
	ldr	s1, [sp, 1000]
	ldr	s0, [sp, 1008]
	fadd	s1, s1, s0
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 448]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s1, s1, s0
	ldr	s0, [sp, 1064]
	fadd	s0, s1, s0
	str	s0, [sp, 704]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 424]
	add	x0, x1, x0
	ldr	s1, [x0]
	ldr	s0, [sp, 1072]
	fadd	s1, s1, s0
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 408]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s1, s1, s0
	ldr	s0, [sp, 1112]
	fadd	s0, s1, s0
	str	s0, [sp, 708]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 400]
	add	x0, x1, x0
	ldr	s1, [x0]
	ldr	s0, [sp, 1128]
	fadd	s1, s1, s0
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 392]
	add	x0, x1, x0
	ldr	s0, [x0]
	fadd	s1, s1, s0
	ldr	s0, [sp, 1152]
	fadd	s0, s1, s0
	str	s0, [sp, 712]
	add	x0, sp, 512
	stp	xzr, xzr, [x0, 208]
	add	x0, sp, 512
	stp	xzr, xzr, [x0, 224]
	str	xzr, [sp, 752]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 656]
	add	x0, x1, x0
	ldr	w1, [x0]
	ldr	w0, [sp, 664]
	add	w1, w1, w0
	ldr	w0, [sp, 640]
	add	w0, w1, w0
	str	w0, [sp, 720]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 616]
	add	x0, x1, x0
	ldr	w1, [x0]
	ldr	w0, [sp, 612]
	add	w1, w1, w0
	ldr	w0, [sp, 608]
	add	w0, w1, w0
	str	w0, [sp, 724]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 592]
	add	x0, x1, x0
	ldr	w1, [x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x2, [sp, 584]
	add	x0, x2, x0
	ldr	w0, [x0]
	add	w1, w1, w0
	ldr	w0, [sp, 808]
	add	w0, w1, w0
	str	w0, [sp, 728]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 536]
	add	x0, x1, x0
	ldr	w1, [x0]
	ldr	w0, [sp, 840]
	add	w1, w1, w0
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x2, [sp, 520]
	add	x0, x2, x0
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 732]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 512]
	add	x0, x1, x0
	ldr	w1, [x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x2, [sp, 496]
	add	x0, x2, x0
	ldr	w0, [x0]
	add	w1, w1, w0
	ldr	w0, [sp, 928]
	add	w0, w1, w0
	str	w0, [sp, 736]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 472]
	add	x0, x1, x0
	ldr	w1, [x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x2, [sp, 464]
	add	x0, x2, x0
	ldr	w0, [x0]
	add	w1, w1, w0
	ldr	w0, [sp, 984]
	add	w0, w1, w0
	str	w0, [sp, 740]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 456]
	add	x0, x1, x0
	ldr	w1, [x0]
	ldr	w0, [sp, 992]
	add	w1, w1, w0
	ldr	w0, [sp, 1024]
	add	w0, w1, w0
	str	w0, [sp, 744]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 440]
	add	x0, x1, x0
	ldr	w1, [x0]
	ldr	w0, [sp, 1040]
	add	w1, w1, w0
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x2, [sp, 432]
	add	x0, x2, x0
	ldr	w0, [x0]
	add	w0, w1, w0
	str	w0, [sp, 748]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 416]
	add	x0, x1, x0
	ldr	w1, [x0]
	ldr	w0, [sp, 1088]
	add	w1, w1, w0
	ldr	w0, [sp, 1120]
	add	w1, w1, w0
	ldr	w0, [sp, 1160]
	add	w0, w1, w0
	str	w0, [sp, 752]
	ldr	w0, [sp, 1160]
	cmp	w0, 0
	beq	.L19
	add	x0, sp, 680
	mov	x1, x0
	mov	w0, 10
	bl	putfarray
	add	x0, sp, 720
	mov	x1, x0
	mov	w0, 10
	bl	putarray
	str	wzr, [sp, 676]
	b	.L20
.L21:
	ldrsw	x0, [sp, 676]
	lsl	x0, x0, 2
	add	x1, sp, 720
	ldr	s0, [x1, x0]
	scvtf	s1, s0
	ldrsw	x0, [sp, 676]
	lsl	x0, x0, 2
	add	x1, sp, 680
	ldr	s0, [x1, x0]
	fsub	s0, s1, s0
	fcvtzs	s0, s0
	ldrsw	x0, [sp, 676]
	lsl	x0, x0, 2
	add	x1, sp, 720
	str	s0, [x1, x0]
	ldr	w0, [sp, 676]
	add	w0, w0, 1
	str	w0, [sp, 676]
.L20:
	ldr	w0, [sp, 676]
	cmp	w0, 9
	ble	.L21
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x1, sp, 720
	ldr	s0, [x1, x0]
	scvtf	s1, s0
	ldr	s0, [sp, 712]
	fmul	s0, s1, s0
	fcvtzs	w0, s0
	b	.L23
.L19:
	ldr	s0, [sp, 1160]
	scvtf	s0, s0
	ldr	s1, [sp, 1152]
	fcvtzs	s1, s1
	add	x1, sp, 680
	add	x8, sp, 720
	str	s1, [sp, 376]
	str	s0, [sp, 368]
	ldr	x0, [sp, 392]
	str	x0, [sp, 360]
	ldr	x0, [sp, 400]
	str	x0, [sp, 352]
	ldr	s0, [sp, 1128]
	str	s0, [sp, 344]
	ldr	w0, [sp, 1120]
	str	w0, [sp, 336]
	ldr	s0, [sp, 1112]
	str	s0, [sp, 328]
	ldr	x0, [sp, 408]
	str	x0, [sp, 320]
	ldr	x0, [sp, 416]
	str	x0, [sp, 312]
	ldr	w0, [sp, 1088]
	str	w0, [sp, 304]
	ldr	x0, [sp, 424]
	str	x0, [sp, 296]
	ldr	s0, [sp, 1072]
	str	s0, [sp, 288]
	ldr	s0, [sp, 1064]
	str	s0, [sp, 280]
	ldr	x0, [sp, 432]
	str	x0, [sp, 272]
	ldr	x0, [sp, 440]
	str	x0, [sp, 264]
	ldr	w0, [sp, 1040]
	str	w0, [sp, 256]
	ldr	x0, [sp, 448]
	str	x0, [sp, 248]
	ldr	w0, [sp, 1024]
	str	w0, [sp, 240]
	ldr	x0, [sp, 456]
	str	x0, [sp, 232]
	ldr	s0, [sp, 1008]
	str	s0, [sp, 224]
	ldr	s0, [sp, 1000]
	str	s0, [sp, 216]
	ldr	w0, [sp, 992]
	str	w0, [sp, 208]
	ldr	w0, [sp, 984]
	str	w0, [sp, 200]
	ldr	x0, [sp, 464]
	str	x0, [sp, 192]
	ldr	x0, [sp, 472]
	str	x0, [sp, 184]
	ldr	s0, [sp, 960]
	str	s0, [sp, 176]
	ldr	s0, [sp, 952]
	str	s0, [sp, 168]
	ldr	x0, [sp, 480]
	str	x0, [sp, 160]
	ldr	x0, [sp, 488]
	str	x0, [sp, 152]
	ldr	w0, [sp, 928]
	str	w0, [sp, 144]
	ldr	x0, [sp, 496]
	str	x0, [sp, 136]
	ldr	s0, [sp, 912]
	str	s0, [sp, 128]
	ldr	s0, [sp, 904]
	str	s0, [sp, 120]
	ldr	x0, [sp, 504]
	str	x0, [sp, 112]
	ldr	x0, [sp, 512]
	str	x0, [sp, 104]
	ldr	x0, [sp, 520]
	str	x0, [sp, 96]
	ldr	x0, [sp, 528]
	str	x0, [sp, 88]
	ldr	x0, [sp, 536]
	str	x0, [sp, 80]
	ldr	s0, [sp, 856]
	str	s0, [sp, 72]
	ldr	s0, [sp, 848]
	str	s0, [sp, 64]
	ldr	w0, [sp, 840]
	str	w0, [sp, 56]
	ldr	x0, [sp, 544]
	str	x0, [sp, 48]
	ldr	x0, [sp, 568]
	str	x0, [sp, 40]
	ldr	x0, [sp, 576]
	str	x0, [sp, 32]
	ldr	w0, [sp, 808]
	str	w0, [sp, 24]
	ldr	x0, [sp, 584]
	str	x0, [sp, 16]
	ldr	x0, [sp, 592]
	str	x0, [sp, 8]
	ldr	x0, [sp, 600]
	str	x0, [sp]
	ldr	s7, [sp, 552]
	ldr	s6, [sp, 556]
	ldr	s5, [sp, 560]
	ldr	s4, [sp, 564]
	ldr	w7, [sp, 608]
	ldr	w6, [sp, 612]
	ldr	x5, [sp, 616]
	ldr	x4, [sp, 624]
	ldr	s3, [sp, 632]
	ldr	s2, [sp, 636]
	ldr	w3, [sp, 640]
	ldr	s1, [sp, 644]
	mov	x2, x1
	ldr	w1, [sp, 664]
	mov	x0, x8
	ldr	s0, [sp, 668]
	bl	_Z10params_mixfPiiPffiffS0_S_iiS0_S_S_iS0_S0_fffS0_ifffS_S0_S_S_S0_ffS_iS0_S0_ffS_S_iiffS_iS0_iS_S_ffS0_iS_S0_fifS0_S0_fi
	nop
.L23:
	mov	w1, w0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 760]
	ldr	x2, [x0]
	subs	x3, x3, x2
	mov	x2, 0
	beq	.L24
	bl	__stack_chk_fail
.L24:
	mov	w0, w1
	add	sp, sp, 768
	.cfi_def_cfa_offset 16
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	_Z10params_mixfPiiPffiffS0_S_iiS0_S_S_iS0_S0_fffS0_ifffS_S0_S_S_S0_ffS_iS0_S0_ffS_S_iiffS_iS0_iS_S_ffS0_iS_S0_fifS0_S0_fi, .-_Z10params_mixfPiiPffiffS0_S_iiS0_S_S_iS0_S0_fffS0_ifffS_S0_S_S_S0_ffS_iS0_S0_ffS_S_iiffS_iS0_iS_S_ffS0_iS_S0_fifS0_S0_fi
	.align	2
	.global	main
	.type	main, %function
main:
.LFB4:
	.cfi_startproc
	stp	x29, x30, [sp, -144]!
	.cfi_def_cfa_offset 144
	.cfi_offset 29, -144
	.cfi_offset 30, -136
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	stp	x21, x22, [sp, 32]
	stp	x23, x24, [sp, 48]
	str	x25, [sp, 64]
	stp	d8, d9, [sp, 80]
	stp	d10, d11, [sp, 96]
	stp	d12, d13, [sp, 112]
	stp	d14, d15, [sp, 128]
	sub	sp, sp, #1216
	.cfi_def_cfa_offset 1360
	.cfi_offset 19, -128
	.cfi_offset 20, -120
	.cfi_offset 21, -112
	.cfi_offset 22, -104
	.cfi_offset 23, -96
	.cfi_offset 24, -88
	.cfi_offset 25, -80
	.cfi_offset 72, -64
	.cfi_offset 73, -56
	.cfi_offset 74, -48
	.cfi_offset 75, -40
	.cfi_offset 76, -32
	.cfi_offset 77, -24
	.cfi_offset 78, -16
	.cfi_offset 79, -8
	str	xzr, [sp, 1024]
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 1208]
	mov	x1, 0
	bl	getint
	mov	w1, w0
	adrp	x0, k
	add	x0, x0, :lo12:k
	str	w1, [x0]
	str	wzr, [sp, 420]
	b	.L26
.L27:
	add	x2, sp, 728
	ldrsw	x1, [sp, 420]
	mov	x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x2, x0
	bl	getfarray
	ldr	w0, [sp, 420]
	add	w0, w0, 1
	str	w0, [sp, 420]
.L26:
	ldr	w0, [sp, 420]
	cmp	w0, 39
	ble	.L27
	str	wzr, [sp, 420]
	b	.L28
.L29:
	add	x2, sp, 440
	ldrsw	x1, [sp, 420]
	mov	x0, x1
	lsl	x0, x0, 1
	add	x0, x0, x1
	lsl	x0, x0, 2
	add	x0, x2, x0
	bl	getarray
	ldr	w0, [sp, 420]
	add	w0, w0, 1
	str	w0, [sp, 420]
.L28:
	ldr	w0, [sp, 420]
	cmp	w0, 23
	ble	.L29
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s0, [x1, x0]
	str	s0, [sp, 384]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 3
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s1, [x1, x0]
	str	s1, [sp, 388]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 6
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s2, [x1, x0]
	str	s2, [sp, 392]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 9
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s3, [x1, x0]
	str	s3, [sp, 396]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 12
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s4, [x1, x0]
	str	s4, [sp, 400]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 15
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s5, [x1, x0]
	str	s5, [sp, 404]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 18
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s6, [x1, x0]
	str	s6, [sp, 408]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 21
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s7, [x1, x0]
	str	s7, [sp, 412]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 24
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s7, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 27
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s8, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 30
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s9, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 33
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s10, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 36
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s11, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 39
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s12, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 42
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s13, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 45
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s14, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 48
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s15, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 51
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s16, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 54
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s17, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 57
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s18, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 60
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s19, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 63
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s20, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 66
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s21, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 69
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s22, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 72
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s23, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 75
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s24, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 78
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s25, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 81
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s26, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 84
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s27, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 87
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s28, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 90
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s29, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 93
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s30, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 96
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s31, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 99
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s6, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 102
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s5, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 105
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s4, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 108
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s3, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 111
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s2, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 114
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s1, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 117
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s0, [x1, x0]
	str	s0, [sp, 248]
	str	s1, [sp, 240]
	str	s2, [sp, 232]
	str	s3, [sp, 224]
	str	s4, [sp, 216]
	str	s5, [sp, 208]
	str	s6, [sp, 200]
	str	s31, [sp, 192]
	str	s30, [sp, 184]
	str	s29, [sp, 176]
	str	s28, [sp, 168]
	str	s27, [sp, 160]
	str	s26, [sp, 152]
	str	s25, [sp, 144]
	str	s24, [sp, 136]
	str	s23, [sp, 128]
	str	s22, [sp, 120]
	str	s21, [sp, 112]
	str	s20, [sp, 104]
	str	s19, [sp, 96]
	str	s18, [sp, 88]
	str	s17, [sp, 80]
	str	s16, [sp, 72]
	str	s15, [sp, 64]
	str	s14, [sp, 56]
	str	s13, [sp, 48]
	str	s12, [sp, 40]
	str	s11, [sp, 32]
	str	s10, [sp, 24]
	str	s9, [sp, 16]
	str	s8, [sp, 8]
	str	s7, [sp]
	ldr	s7, [sp, 412]
	ldr	s6, [sp, 408]
	ldr	s5, [sp, 404]
	ldr	s4, [sp, 400]
	ldr	s3, [sp, 396]
	ldr	s2, [sp, 392]
	ldr	s1, [sp, 388]
	ldr	s0, [sp, 384]
	bl	_Z10params_f40ffffffffffffffffffffffffffffffffffffffff
	str	s0, [sp, 424]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 69
	lsl	x0, x0, 2
	add	x1, sp, 440
	ldr	w18, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 6
	lsl	x0, x0, 2
	add	x1, sp, 440
	ldr	w19, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 18
	lsl	x0, x0, 2
	add	x1, sp, 440
	ldr	w20, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 12
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s0, [x1, x0]
	str	s0, [sp, 384]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 3
	lsl	x0, x0, 2
	add	x1, sp, 440
	ldr	w21, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 12
	lsl	x0, x0, 2
	add	x1, sp, 440
	ldr	w22, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 15
	lsl	x0, x0, 2
	add	x1, sp, 440
	ldr	w23, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 24
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s1, [x1, x0]
	str	s1, [sp, 388]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 45
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s2, [x1, x0]
	str	s2, [sp, 392]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 21
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s3, [x1, x0]
	str	s3, [sp, 396]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 66
	lsl	x0, x0, 2
	add	x1, sp, 440
	ldr	w24, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 9
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s4, [x1, x0]
	str	s4, [sp, 400]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 84
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s5, [x1, x0]
	str	s5, [sp, 404]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x1, sp, 440
	ldr	w25, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 111
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s6, [x1, x0]
	str	s6, [sp, 408]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 57
	lsl	x0, x0, 2
	add	x1, sp, 440
	ldr	w0, [x1, x0]
	adrp	x1, k
	add	x1, x1, :lo12:k
	ldr	w1, [x1]
	sxtw	x1, w1
	add	x1, x1, 90
	lsl	x1, x1, 2
	add	x2, sp, 728
	ldr	s7, [x2, x1]
	str	s7, [sp, 412]
	adrp	x1, k
	add	x1, x1, :lo12:k
	ldr	w1, [x1]
	sxtw	x1, w1
	add	x1, x1, 36
	lsl	x1, x1, 2
	add	x2, sp, 728
	ldr	s7, [x2, x1]
	adrp	x1, k
	add	x1, x1, :lo12:k
	ldr	w1, [x1]
	sxtw	x1, w1
	add	x1, x1, 3
	lsl	x1, x1, 2
	add	x2, sp, 728
	ldr	s8, [x2, x1]
	adrp	x1, k
	add	x1, x1, :lo12:k
	ldr	w1, [x1]
	sxtw	x1, w1
	add	x1, x1, 33
	lsl	x1, x1, 2
	add	x2, sp, 728
	ldr	s9, [x2, x1]
	adrp	x1, k
	add	x1, x1, :lo12:k
	ldr	w1, [x1]
	sxtw	x1, w1
	add	x1, x1, 114
	lsl	x1, x1, 2
	add	x2, sp, 728
	ldr	s10, [x2, x1]
	adrp	x1, k
	add	x1, x1, :lo12:k
	ldr	w1, [x1]
	sxtw	x1, w1
	add	x1, x1, 18
	lsl	x1, x1, 2
	add	x2, sp, 728
	ldr	s11, [x2, x1]
	adrp	x1, k
	add	x1, x1, :lo12:k
	ldr	w1, [x1]
	sxtw	x1, w1
	add	x1, x1, 21
	lsl	x1, x1, 2
	add	x2, sp, 440
	ldr	w1, [x2, x1]
	adrp	x2, k
	add	x2, x2, :lo12:k
	ldr	w2, [x2]
	sxtw	x2, w2
	add	x2, x2, 96
	lsl	x2, x2, 2
	add	x3, sp, 728
	ldr	s12, [x3, x2]
	adrp	x2, k
	add	x2, x2, :lo12:k
	ldr	w2, [x2]
	sxtw	x2, w2
	add	x2, x2, 30
	lsl	x2, x2, 2
	add	x3, sp, 440
	ldr	w2, [x3, x2]
	adrp	x3, k
	add	x3, x3, :lo12:k
	ldr	w3, [x3]
	sxtw	x3, w3
	add	x3, x3, 39
	lsl	x3, x3, 2
	add	x4, sp, 440
	ldr	w3, [x4, x3]
	adrp	x4, k
	add	x4, x4, :lo12:k
	ldr	w4, [x4]
	sxtw	x4, w4
	add	x4, x4, 60
	lsl	x4, x4, 2
	add	x5, sp, 728
	ldr	s13, [x5, x4]
	adrp	x4, k
	add	x4, x4, :lo12:k
	ldr	w4, [x4]
	sxtw	x4, w4
	add	x4, x4, 99
	lsl	x4, x4, 2
	add	x5, sp, 728
	ldr	s14, [x5, x4]
	adrp	x4, k
	add	x4, x4, :lo12:k
	ldr	w4, [x4]
	sxtw	x4, w4
	add	x4, x4, 69
	lsl	x4, x4, 2
	add	x5, sp, 728
	ldr	s15, [x5, x4]
	adrp	x4, k
	add	x4, x4, :lo12:k
	ldr	w4, [x4]
	sxtw	x4, w4
	add	x4, x4, 27
	lsl	x4, x4, 2
	add	x5, sp, 728
	ldr	s16, [x5, x4]
	adrp	x4, k
	add	x4, x4, :lo12:k
	ldr	w4, [x4]
	sxtw	x4, w4
	add	x4, x4, 75
	lsl	x4, x4, 2
	add	x5, sp, 728
	ldr	s17, [x5, x4]
	adrp	x4, k
	add	x4, x4, :lo12:k
	ldr	w4, [x4]
	sxtw	x4, w4
	add	x4, x4, 24
	lsl	x4, x4, 2
	add	x5, sp, 440
	ldr	w4, [x5, x4]
	adrp	x5, k
	add	x5, x5, :lo12:k
	ldr	w5, [x5]
	sxtw	x5, w5
	add	x5, x5, 117
	lsl	x5, x5, 2
	add	x6, sp, 728
	ldr	s18, [x6, x5]
	adrp	x5, k
	add	x5, x5, :lo12:k
	ldr	w5, [x5]
	sxtw	x5, w5
	add	x5, x5, 51
	lsl	x5, x5, 2
	add	x6, sp, 440
	ldr	w5, [x6, x5]
	adrp	x6, k
	add	x6, x6, :lo12:k
	ldr	w6, [x6]
	sxtw	x6, w6
	add	x6, x6, 63
	lsl	x6, x6, 2
	add	x7, sp, 728
	ldr	s19, [x7, x6]
	adrp	x6, k
	add	x6, x6, :lo12:k
	ldr	w6, [x6]
	sxtw	x6, w6
	add	x6, x6, 48
	lsl	x6, x6, 2
	add	x7, sp, 728
	ldr	s20, [x7, x6]
	adrp	x6, k
	add	x6, x6, :lo12:k
	ldr	w6, [x6]
	sxtw	x6, w6
	add	x6, x6, 15
	lsl	x6, x6, 2
	add	x7, sp, 728
	ldr	s21, [x7, x6]
	adrp	x6, k
	add	x6, x6, :lo12:k
	ldr	w6, [x6]
	sxtw	x6, w6
	add	x6, x6, 102
	lsl	x6, x6, 2
	add	x7, sp, 728
	ldr	s22, [x7, x6]
	adrp	x6, k
	add	x6, x6, :lo12:k
	ldr	w6, [x6]
	sxtw	x6, w6
	add	x6, x6, 54
	lsl	x6, x6, 2
	add	x7, sp, 440
	ldr	w6, [x7, x6]
	adrp	x7, k
	add	x7, x7, :lo12:k
	ldr	w7, [x7]
	sxtw	x7, w7
	add	x7, x7, 27
	lsl	x7, x7, 2
	add	x8, sp, 440
	ldr	w7, [x8, x7]
	adrp	x8, k
	add	x8, x8, :lo12:k
	ldr	w8, [x8]
	sxtw	x8, w8
	add	x8, x8, 42
	lsl	x8, x8, 2
	add	x9, sp, 728
	ldr	s23, [x9, x8]
	adrp	x8, k
	add	x8, x8, :lo12:k
	ldr	w8, [x8]
	sxtw	x8, w8
	add	x8, x8, 30
	lsl	x8, x8, 2
	add	x9, sp, 728
	ldr	s24, [x9, x8]
	adrp	x8, k
	add	x8, x8, :lo12:k
	ldr	w8, [x8]
	sxtw	x8, w8
	lsl	x8, x8, 2
	add	x9, sp, 728
	ldr	s25, [x9, x8]
	adrp	x8, k
	add	x8, x8, :lo12:k
	ldr	w8, [x8]
	sxtw	x8, w8
	add	x8, x8, 36
	lsl	x8, x8, 2
	add	x9, sp, 440
	ldr	w8, [x9, x8]
	adrp	x9, k
	add	x9, x9, :lo12:k
	ldr	w9, [x9]
	sxtw	x9, w9
	add	x9, x9, 93
	lsl	x9, x9, 2
	add	x10, sp, 728
	ldr	s26, [x10, x9]
	adrp	x9, k
	add	x9, x9, :lo12:k
	ldr	w9, [x9]
	sxtw	x9, w9
	add	x9, x9, 33
	lsl	x9, x9, 2
	add	x10, sp, 440
	ldr	w9, [x10, x9]
	adrp	x10, k
	add	x10, x10, :lo12:k
	ldr	w10, [x10]
	sxtw	x10, w10
	add	x10, x10, 48
	lsl	x10, x10, 2
	add	x11, sp, 440
	ldr	w10, [x11, x10]
	adrp	x11, k
	add	x11, x11, :lo12:k
	ldr	w11, [x11]
	sxtw	x11, w11
	add	x11, x11, 81
	lsl	x11, x11, 2
	add	x12, sp, 728
	ldr	s27, [x12, x11]
	adrp	x11, k
	add	x11, x11, :lo12:k
	ldr	w11, [x11]
	sxtw	x11, w11
	add	x11, x11, 72
	lsl	x11, x11, 2
	add	x12, sp, 728
	ldr	s28, [x12, x11]
	adrp	x11, k
	add	x11, x11, :lo12:k
	ldr	w11, [x11]
	sxtw	x11, w11
	add	x11, x11, 39
	lsl	x11, x11, 2
	add	x12, sp, 728
	ldr	s29, [x12, x11]
	adrp	x11, k
	add	x11, x11, :lo12:k
	ldr	w11, [x11]
	sxtw	x11, w11
	add	x11, x11, 87
	lsl	x11, x11, 2
	add	x12, sp, 728
	ldr	s30, [x12, x11]
	adrp	x11, k
	add	x11, x11, :lo12:k
	ldr	w11, [x11]
	sxtw	x11, w11
	add	x11, x11, 9
	lsl	x11, x11, 2
	add	x12, sp, 440
	ldr	w11, [x12, x11]
	adrp	x12, k
	add	x12, x12, :lo12:k
	ldr	w12, [x12]
	sxtw	x12, w12
	add	x12, x12, 63
	lsl	x12, x12, 2
	add	x13, sp, 440
	ldr	w12, [x13, x12]
	adrp	x13, k
	add	x13, x13, :lo12:k
	ldr	w13, [x13]
	sxtw	x13, w13
	add	x13, x13, 60
	lsl	x13, x13, 2
	add	x14, sp, 440
	ldr	w13, [x14, x13]
	adrp	x14, k
	add	x14, x14, :lo12:k
	ldr	w14, [x14]
	sxtw	x14, w14
	add	x14, x14, 54
	lsl	x14, x14, 2
	add	x15, sp, 728
	ldr	s31, [x15, x14]
	adrp	x14, k
	add	x14, x14, :lo12:k
	ldr	w14, [x14]
	sxtw	x14, w14
	add	x14, x14, 57
	lsl	x14, x14, 2
	add	x15, sp, 728
	ldr	s6, [x15, x14]
	adrp	x14, k
	add	x14, x14, :lo12:k
	ldr	w14, [x14]
	sxtw	x14, w14
	add	x14, x14, 66
	lsl	x14, x14, 2
	add	x15, sp, 728
	ldr	s5, [x15, x14]
	adrp	x14, k
	add	x14, x14, :lo12:k
	ldr	w14, [x14]
	sxtw	x14, w14
	add	x14, x14, 78
	lsl	x14, x14, 2
	add	x15, sp, 728
	ldr	s4, [x15, x14]
	adrp	x14, k
	add	x14, x14, :lo12:k
	ldr	w14, [x14]
	sxtw	x14, w14
	add	x14, x14, 108
	lsl	x14, x14, 2
	add	x15, sp, 728
	ldr	s3, [x15, x14]
	adrp	x14, k
	add	x14, x14, :lo12:k
	ldr	w14, [x14]
	sxtw	x14, w14
	add	x14, x14, 51
	lsl	x14, x14, 2
	add	x15, sp, 728
	ldr	s2, [x15, x14]
	adrp	x14, k
	add	x14, x14, :lo12:k
	ldr	w14, [x14]
	sxtw	x14, w14
	add	x14, x14, 45
	lsl	x14, x14, 2
	add	x15, sp, 440
	ldr	w14, [x15, x14]
	adrp	x15, k
	add	x15, x15, :lo12:k
	ldr	w15, [x15]
	sxtw	x15, w15
	add	x15, x15, 6
	lsl	x15, x15, 2
	add	x16, sp, 728
	ldr	s1, [x16, x15]
	adrp	x15, k
	add	x15, x15, :lo12:k
	ldr	w15, [x15]
	sxtw	x15, w15
	add	x15, x15, 42
	lsl	x15, x15, 2
	add	x16, sp, 440
	ldr	w15, [x16, x15]
	adrp	x16, k
	add	x16, x16, :lo12:k
	ldr	w16, [x16]
	sxtw	x16, w16
	add	x16, x16, 105
	lsl	x16, x16, 2
	add	x17, sp, 728
	ldr	s0, [x17, x16]
	str	s0, [sp, 376]
	str	w15, [sp, 368]
	str	s1, [sp, 360]
	str	w14, [sp, 352]
	str	s2, [sp, 344]
	str	s3, [sp, 336]
	str	s4, [sp, 328]
	str	s5, [sp, 320]
	str	s6, [sp, 312]
	str	s31, [sp, 304]
	str	w13, [sp, 296]
	str	w12, [sp, 288]
	str	w11, [sp, 280]
	str	s30, [sp, 272]
	str	s29, [sp, 264]
	str	s28, [sp, 256]
	str	s27, [sp, 248]
	str	w10, [sp, 240]
	str	w9, [sp, 232]
	str	s26, [sp, 224]
	str	w8, [sp, 216]
	str	s25, [sp, 208]
	str	s24, [sp, 200]
	str	s23, [sp, 192]
	str	w7, [sp, 184]
	str	w6, [sp, 176]
	str	s22, [sp, 168]
	str	s21, [sp, 160]
	str	s20, [sp, 152]
	str	s19, [sp, 144]
	str	w5, [sp, 136]
	str	s18, [sp, 128]
	str	w4, [sp, 120]
	str	s17, [sp, 112]
	str	s16, [sp, 104]
	str	s15, [sp, 96]
	str	s14, [sp, 88]
	str	s13, [sp, 80]
	str	w3, [sp, 72]
	str	w2, [sp, 64]
	str	s12, [sp, 56]
	str	w1, [sp, 48]
	str	s11, [sp, 40]
	str	s10, [sp, 32]
	str	s9, [sp, 24]
	str	s8, [sp, 16]
	str	s7, [sp, 8]
	str	w0, [sp]
	ldr	s7, [sp, 412]
	ldr	s6, [sp, 408]
	mov	w7, w25
	ldr	s5, [sp, 404]
	ldr	s4, [sp, 400]
	mov	w6, w24
	ldr	s3, [sp, 396]
	ldr	s2, [sp, 392]
	ldr	s1, [sp, 388]
	mov	w5, w23
	mov	w4, w22
	mov	w3, w21
	ldr	s0, [sp, 384]
	mov	w2, w20
	mov	w1, w19
	mov	w0, w18
	bl	_Z14params_f40_i24iiifiiifffiffififfffffifiifffffififfffiifffifiiffffiiiffffffifif
	str	s0, [sp, 428]
	add	x0, sp, 728
	add	x7, x0, 84
	add	x0, sp, 728
	add	x6, x0, 72
	add	x0, sp, 728
	add	x5, x0, 60
	add	x0, sp, 728
	add	x4, x0, 48
	add	x0, sp, 728
	add	x3, x0, 36
	add	x0, sp, 728
	add	x2, x0, 24
	add	x0, sp, 728
	add	x1, x0, 12
	add	x8, sp, 728
	add	x0, sp, 728
	add	x0, x0, 468
	str	x0, [sp, 248]
	add	x0, sp, 728
	add	x0, x0, 456
	str	x0, [sp, 240]
	add	x0, sp, 728
	add	x0, x0, 444
	str	x0, [sp, 232]
	add	x0, sp, 728
	add	x0, x0, 432
	str	x0, [sp, 224]
	add	x0, sp, 728
	add	x0, x0, 420
	str	x0, [sp, 216]
	add	x0, sp, 728
	add	x0, x0, 408
	str	x0, [sp, 208]
	add	x0, sp, 728
	add	x0, x0, 396
	str	x0, [sp, 200]
	add	x0, sp, 728
	add	x0, x0, 384
	str	x0, [sp, 192]
	add	x0, sp, 728
	add	x0, x0, 372
	str	x0, [sp, 184]
	add	x0, sp, 728
	add	x0, x0, 360
	str	x0, [sp, 176]
	add	x0, sp, 728
	add	x0, x0, 348
	str	x0, [sp, 168]
	add	x0, sp, 728
	add	x0, x0, 336
	str	x0, [sp, 160]
	add	x0, sp, 728
	add	x0, x0, 324
	str	x0, [sp, 152]
	add	x0, sp, 728
	add	x0, x0, 312
	str	x0, [sp, 144]
	add	x0, sp, 728
	add	x0, x0, 300
	str	x0, [sp, 136]
	add	x0, sp, 728
	add	x0, x0, 288
	str	x0, [sp, 128]
	add	x0, sp, 728
	add	x0, x0, 276
	str	x0, [sp, 120]
	add	x0, sp, 728
	add	x0, x0, 264
	str	x0, [sp, 112]
	add	x0, sp, 728
	add	x0, x0, 252
	str	x0, [sp, 104]
	add	x0, sp, 728
	add	x0, x0, 240
	str	x0, [sp, 96]
	add	x0, sp, 728
	add	x0, x0, 228
	str	x0, [sp, 88]
	add	x0, sp, 728
	add	x0, x0, 216
	str	x0, [sp, 80]
	add	x0, sp, 728
	add	x0, x0, 204
	str	x0, [sp, 72]
	add	x0, sp, 728
	add	x0, x0, 192
	str	x0, [sp, 64]
	add	x0, sp, 728
	add	x0, x0, 180
	str	x0, [sp, 56]
	add	x0, sp, 728
	add	x0, x0, 168
	str	x0, [sp, 48]
	add	x0, sp, 728
	add	x0, x0, 156
	str	x0, [sp, 40]
	add	x0, sp, 728
	add	x0, x0, 144
	str	x0, [sp, 32]
	add	x0, sp, 728
	add	x0, x0, 132
	str	x0, [sp, 24]
	add	x0, sp, 728
	add	x0, x0, 120
	str	x0, [sp, 16]
	add	x0, sp, 728
	add	x0, x0, 108
	str	x0, [sp, 8]
	add	x0, sp, 728
	add	x0, x0, 96
	str	x0, [sp]
	mov	x0, x8
	bl	_Z11params_fa40PfS_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_S_
	str	s0, [sp, 432]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s13, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 3
	lsl	x0, x0, 2
	add	x1, sp, 440
	ldr	w11, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 6
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s14, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 6
	lsl	x0, x0, 2
	add	x1, sp, 440
	ldr	w13, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 9
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s15, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 12
	lsl	x0, x0, 2
	add	x1, sp, 728
	ldr	s16, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 12
	lsl	x0, x0, 2
	add	x1, sp, 440
	ldr	w16, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 15
	lsl	x0, x0, 2
	add	x1, sp, 440
	ldr	w17, [x1, x0]
	adrp	x0, k
	add	x0, x0, :lo12:k
	ldr	w0, [x0]
	sxtw	x0, w0
	add	x0, x0, 24
	lsl	x0, x0, 2
	add	x1, sp, 440
	ldr	w0, [x1, x0]
	adrp	x1, k
	add	x1, x1, :lo12:k
	ldr	w1, [x1]
	sxtw	x1, w1
	add	x1, x1, 27
	lsl	x1, x1, 2
	add	x2, sp, 728
	ldr	s17, [x2, x1]
	adrp	x1, k
	add	x1, x1, :lo12:k
	ldr	w1, [x1]
	sxtw	x1, w1
	add	x1, x1, 30
	lsl	x1, x1, 2
	add	x2, sp, 728
	ldr	s18, [x2, x1]
	adrp	x1, k
	add	x1, x1, :lo12:k
	ldr	w1, [x1]
	sxtw	x1, w1
	add	x1, x1, 33
	lsl	x1, x1, 2
	add	x2, sp, 728
	ldr	s19, [x2, x1]
	adrp	x1, k
	add	x1, x1, :lo12:k
	ldr	w1, [x1]
	sxtw	x1, w1
	add	x1, x1, 27
	lsl	x1, x1, 2
	add	x2, sp, 440
	ldr	w1, [x2, x1]
	adrp	x2, k
	add	x2, x2, :lo12:k
	ldr	w2, [x2]
	sxtw	x2, w2
	add	x2, x2, 39
	lsl	x2, x2, 2
	add	x3, sp, 728
	ldr	s20, [x3, x2]
	adrp	x2, k
	add	x2, x2, :lo12:k
	ldr	w2, [x2]
	sxtw	x2, w2
	add	x2, x2, 42
	lsl	x2, x2, 2
	add	x3, sp, 728
	ldr	s0, [x3, x2]
	adrp	x2, k
	add	x2, x2, :lo12:k
	ldr	w2, [x2]
	sxtw	x2, w2
	add	x2, x2, 45
	lsl	x2, x2, 2
	add	x3, sp, 728
	ldr	s1, [x3, x2]
	adrp	x2, k
	add	x2, x2, :lo12:k
	ldr	w2, [x2]
	sxtw	x2, w2
	add	x2, x2, 54
	lsl	x2, x2, 2
	add	x3, sp, 728
	ldr	s2, [x3, x2]
	adrp	x2, k
	add	x2, x2, :lo12:k
	ldr	w2, [x2]
	sxtw	x2, w2
	add	x2, x2, 57
	lsl	x2, x2, 2
	add	x3, sp, 728
	ldr	s3, [x3, x2]
	adrp	x2, k
	add	x2, x2, :lo12:k
	ldr	w2, [x2]
	sxtw	x2, w2
	add	x2, x2, 42
	lsl	x2, x2, 2
	add	x3, sp, 440
	ldr	w2, [x3, x2]
	adrp	x3, k
	add	x3, x3, :lo12:k
	ldr	w3, [x3]
	sxtw	x3, w3
	add	x3, x3, 66
	lsl	x3, x3, 2
	add	x4, sp, 728
	ldr	s4, [x4, x3]
	adrp	x3, k
	add	x3, x3, :lo12:k
	ldr	w3, [x3]
	sxtw	x3, w3
	add	x3, x3, 69
	lsl	x3, x3, 2
	add	x4, sp, 728
	ldr	s5, [x4, x3]
	adrp	x3, k
	add	x3, x3, :lo12:k
	ldr	w3, [x3]
	sxtw	x3, w3
	add	x3, x3, 51
	lsl	x3, x3, 2
	add	x4, sp, 440
	ldr	w3, [x4, x3]
	adrp	x4, k
	add	x4, x4, :lo12:k
	ldr	w4, [x4]
	sxtw	x4, w4
	add	x4, x4, 54
	lsl	x4, x4, 2
	add	x5, sp, 440
	ldr	w4, [x5, x4]
	adrp	x5, k
	add	x5, x5, :lo12:k
	ldr	w5, [x5]
	sxtw	x5, w5
	add	x5, x5, 72
	lsl	x5, x5, 2
	add	x6, sp, 728
	ldr	s6, [x6, x5]
	adrp	x5, k
	add	x5, x5, :lo12:k
	ldr	w5, [x5]
	sxtw	x5, w5
	add	x5, x5, 75
	lsl	x5, x5, 2
	add	x6, sp, 728
	ldr	s7, [x6, x5]
	adrp	x5, k
	add	x5, x5, :lo12:k
	ldr	w5, [x5]
	sxtw	x5, w5
	add	x5, x5, 60
	lsl	x5, x5, 2
	add	x6, sp, 440
	ldr	w5, [x6, x5]
	adrp	x6, k
	add	x6, x6, :lo12:k
	ldr	w6, [x6]
	sxtw	x6, w6
	add	x6, x6, 63
	lsl	x6, x6, 2
	add	x7, sp, 440
	ldr	w6, [x7, x6]
	adrp	x7, k
	add	x7, x7, :lo12:k
	ldr	w7, [x7]
	sxtw	x7, w7
	add	x7, x7, 81
	lsl	x7, x7, 2
	add	x8, sp, 728
	ldr	s8, [x8, x7]
	adrp	x7, k
	add	x7, x7, :lo12:k
	ldr	w7, [x7]
	sxtw	x7, w7
	add	x7, x7, 84
	lsl	x7, x7, 2
	add	x8, sp, 728
	ldr	s9, [x8, x7]
	adrp	x7, k
	add	x7, x7, :lo12:k
	ldr	w7, [x7]
	sxtw	x7, w7
	lsl	x7, x7, 2
	add	x8, sp, 440
	ldr	w7, [x8, x7]
	adrp	x8, k
	add	x8, x8, :lo12:k
	ldr	w8, [x8]
	sxtw	x8, w8
	add	x8, x8, 93
	lsl	x8, x8, 2
	add	x9, sp, 728
	ldr	s10, [x9, x8]
	adrp	x8, k
	add	x8, x8, :lo12:k
	ldr	w8, [x8]
	sxtw	x8, w8
	add	x8, x8, 6
	lsl	x8, x8, 2
	add	x9, sp, 440
	ldr	w8, [x9, x8]
	adrp	x9, k
	add	x9, x9, :lo12:k
	ldr	w9, [x9]
	sxtw	x9, w9
	add	x9, x9, 96
	lsl	x9, x9, 2
	add	x10, sp, 728
	ldr	s11, [x10, x9]
	adrp	x9, k
	add	x9, x9, :lo12:k
	ldr	w9, [x9]
	sxtw	x9, w9
	add	x9, x9, 105
	lsl	x9, x9, 2
	add	x10, sp, 728
	ldr	s12, [x10, x9]
	adrp	x9, k
	add	x9, x9, :lo12:k
	ldr	w9, [x9]
	sxtw	x9, w9
	add	x9, x9, 9
	lsl	x9, x9, 2
	add	x10, sp, 440
	ldr	w9, [x10, x9]
	add	x10, sp, 440
	add	x15, x10, 36
	add	x10, sp, 728
	add	x14, x10, 60
	add	x10, sp, 728
	add	x12, x10, 12
	add	x10, sp, 440
	str	w9, [sp, 376]
	str	s12, [sp, 368]
	add	x9, sp, 728
	add	x9, x9, 408
	str	x9, [sp, 360]
	add	x9, sp, 728
	add	x9, x9, 396
	str	x9, [sp, 352]
	str	s11, [sp, 344]
	str	w8, [sp, 336]
	str	s10, [sp, 328]
	add	x8, sp, 728
	add	x8, x8, 360
	str	x8, [sp, 320]
	add	x8, sp, 440
	add	x8, x8, 12
	str	x8, [sp, 312]
	str	w7, [sp, 304]
	add	x7, sp, 728
	add	x7, x7, 348
	str	x7, [sp, 296]
	str	s9, [sp, 288]
	str	s8, [sp, 280]
	add	x7, sp, 440
	add	x7, x7, 276
	str	x7, [sp, 272]
	add	x7, sp, 440
	add	x7, x7, 264
	str	x7, [sp, 264]
	str	w6, [sp, 256]
	add	x6, sp, 728
	add	x6, x6, 312
	str	x6, [sp, 248]
	str	w5, [sp, 240]
	add	x5, sp, 440
	add	x5, x5, 228
	str	x5, [sp, 232]
	str	s7, [sp, 224]
	str	s6, [sp, 216]
	str	w4, [sp, 208]
	str	w3, [sp, 200]
	add	x3, sp, 440
	add	x3, x3, 192
	str	x3, [sp, 192]
	add	x3, sp, 440
	add	x3, x3, 180
	str	x3, [sp, 184]
	str	s5, [sp, 176]
	str	s4, [sp, 168]
	add	x3, sp, 728
	add	x3, x3, 252
	str	x3, [sp, 160]
	add	x3, sp, 728
	add	x3, x3, 240
	str	x3, [sp, 152]
	str	w2, [sp, 144]
	add	x2, sp, 440
	add	x2, x2, 156
	str	x2, [sp, 136]
	str	s3, [sp, 128]
	str	s2, [sp, 120]
	add	x2, sp, 728
	add	x2, x2, 204
	str	x2, [sp, 112]
	add	x2, sp, 440
	add	x2, x2, 144
	str	x2, [sp, 104]
	add	x2, sp, 440
	add	x2, x2, 132
	str	x2, [sp, 96]
	add	x2, sp, 728
	add	x2, x2, 192
	str	x2, [sp, 88]
	add	x2, sp, 440
	add	x2, x2, 120
	str	x2, [sp, 80]
	str	s1, [sp, 72]
	str	s0, [sp, 64]
	str	w1, [sp, 56]
	add	x1, sp, 728
	add	x1, x1, 144
	str	x1, [sp, 48]
	add	x1, sp, 728
	add	x1, x1, 96
	str	x1, [sp, 40]
	add	x1, sp, 728
	add	x1, x1, 84
	str	x1, [sp, 32]
	str	w0, [sp, 24]
	add	x0, sp, 440
	add	x0, x0, 84
	str	x0, [sp, 16]
	add	x0, sp, 440
	add	x0, x0, 72
	str	x0, [sp, 8]
	add	x0, sp, 728
	add	x0, x0, 72
	str	x0, [sp]
	fmov	s7, s20
	fmov	s6, s19
	fmov	s5, s18
	fmov	s4, s17
	mov	w7, w17
	mov	w6, w16
	mov	x5, x15
	mov	x4, x14
	fmov	s3, s16
	fmov	s2, s15
	mov	w3, w13
	fmov	s1, s14
	mov	x2, x12
	mov	w1, w11
	mov	x0, x10
	fmov	s0, s13
	bl	_Z10params_mixfPiiPffiffS0_S_iiS0_S_S_iS0_S0_fffS0_ifffS_S0_S_S_S0_ffS_iS0_S0_ffS_S_iiffS_iS0_iS_S_ffS0_iS_S0_fifS0_S0_fi
	str	w0, [sp, 436]
	ldr	s0, [sp, 424]
	bl	putfloat
	mov	w0, 10
	bl	putch
	ldr	s0, [sp, 428]
	bl	putfloat
	mov	w0, 10
	bl	putch
	ldr	s0, [sp, 432]
	bl	putfloat
	mov	w0, 10
	bl	putch
	ldr	w0, [sp, 436]
	bl	putint
	mov	w0, 10
	bl	putch
	mov	w0, 0
	mov	w1, w0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 1208]
	ldr	x2, [x0]
	subs	x3, x3, x2
	mov	x2, 0
	beq	.L31
	bl	__stack_chk_fail
.L31:
	mov	w0, w1
	add	sp, sp, 1216
	.cfi_def_cfa_offset 144
	ldp	d8, d9, [sp, 80]
	ldp	d10, d11, [sp, 96]
	ldp	d12, d13, [sp, 112]
	ldp	d14, d15, [sp, 128]
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldr	x25, [sp, 64]
	ldp	x29, x30, [sp], 144
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 25
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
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
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
