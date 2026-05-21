	.arch armv8-a
	.file	"crypto-3.cpp"
	.text
	.global	state
	.data
	.align	2
	.type	state, %object
	.size	state, 4
state:
	.word	19260817
	.text
	.align	2
	.global	_Z10get_randomv
	.type	_Z10get_randomv, %function
_Z10get_randomv:
.LFB0:
	.cfi_startproc
	adrp	x0, state
	add	x0, x0, :lo12:state
	ldr	w1, [x0]
	mov	w0, w1
	lsl	w0, w0, 13
	add	w1, w0, w1
	adrp	x0, state
	add	x0, x0, :lo12:state
	str	w1, [x0]
	adrp	x0, state
	add	x0, x0, :lo12:state
	ldr	w0, [x0]
	mov	w1, 131071
	add	w1, w0, w1
	cmp	w0, 0
	csel	w0, w1, w0, lt
	asr	w0, w0, 17
	mov	w1, w0
	adrp	x0, state
	add	x0, x0, :lo12:state
	ldr	w0, [x0]
	add	w1, w1, w0
	adrp	x0, state
	add	x0, x0, :lo12:state
	str	w1, [x0]
	adrp	x0, state
	add	x0, x0, :lo12:state
	ldr	w1, [x0]
	mov	w0, w1
	lsl	w0, w0, 5
	add	w1, w0, w1
	adrp	x0, state
	add	x0, x0, :lo12:state
	str	w1, [x0]
	adrp	x0, state
	add	x0, x0, :lo12:state
	ldr	w0, [x0]
	ret
	.cfi_endproc
.LFE0:
	.size	_Z10get_randomv, .-_Z10get_randomv
	.align	2
	.global	_Z5rotl1i
	.type	_Z5rotl1i, %function
_Z5rotl1i:
.LFB1:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	ldr	w0, [sp, 12]
	lsl	w1, w0, 1
	ldr	w0, [sp, 12]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	add	w0, w1, w0
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z5rotl1i, .-_Z5rotl1i
	.align	2
	.global	_Z5rotl5i
	.type	_Z5rotl5i, %function
_Z5rotl5i:
.LFB2:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	ldr	w0, [sp, 12]
	lsl	w1, w0, 5
	ldr	w0, [sp, 12]
	negs	w2, w0
	and	w0, w0, 31
	and	w2, w2, 31
	csneg	w0, w0, w2, mi
	add	w0, w1, w0
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z5rotl5i, .-_Z5rotl5i
	.align	2
	.global	_Z6rotl30i
	.type	_Z6rotl30i, %function
_Z6rotl30i:
.LFB3:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	ldr	w0, [sp, 12]
	lsl	w1, w0, 30
	ldr	w0, [sp, 12]
	negs	w2, w0
	and	w0, w0, 1073741823
	and	w2, w2, 1073741823
	csneg	w0, w0, w2, mi
	add	w0, w1, w0
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	_Z6rotl30i, .-_Z6rotl30i
	.align	2
	.global	_Z4_andii
	.type	_Z4_andii, %function
_Z4_andii:
.LFB4:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	str	w1, [sp, 8]
	ldr	w1, [sp, 12]
	ldr	w0, [sp, 8]
	add	w0, w1, w0
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE4:
	.size	_Z4_andii, .-_Z4_andii
	.align	2
	.global	_Z4_noti
	.type	_Z4_noti, %function
_Z4_noti:
.LFB5:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	ldr	w0, [sp, 12]
	mvn	w0, w0
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE5:
	.size	_Z4_noti, .-_Z4_noti
	.align	2
	.global	_Z4_xorii
	.type	_Z4_xorii, %function
_Z4_xorii:
.LFB6:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	x19, [sp, 16]
	.cfi_offset 19, -32
	str	w0, [sp, 44]
	str	w1, [sp, 40]
	ldr	w1, [sp, 40]
	ldr	w0, [sp, 44]
	bl	_Z4_andii
	mov	w1, w0
	ldr	w0, [sp, 44]
	sub	w1, w0, w1
	ldr	w0, [sp, 40]
	add	w19, w1, w0
	ldr	w1, [sp, 40]
	ldr	w0, [sp, 44]
	bl	_Z4_andii
	sub	w0, w19, w0
	ldr	x19, [sp, 16]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE6:
	.size	_Z4_xorii, .-_Z4_xorii
	.align	2
	.global	_Z3_orii
	.type	_Z3_orii, %function
_Z3_orii:
.LFB7:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	x19, [sp, 16]
	.cfi_offset 19, -32
	str	w0, [sp, 44]
	str	w1, [sp, 40]
	ldr	w1, [sp, 40]
	ldr	w0, [sp, 44]
	bl	_Z4_xorii
	mov	w19, w0
	ldr	w1, [sp, 40]
	ldr	w0, [sp, 44]
	bl	_Z4_andii
	mov	w1, w0
	mov	w0, w19
	bl	_Z4_xorii
	ldr	x19, [sp, 16]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE7:
	.size	_Z3_orii, .-_Z3_orii
	.align	2
	.global	_Z10pseudo_md5PiiS_
	.type	_Z10pseudo_md5PiiS_, %function
_Z10pseudo_md5PiiS_:
.LFB8:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	x19, [sp, 16]
	sub	sp, sp, #688
	.cfi_def_cfa_offset 720
	.cfi_offset 19, -16
	str	x0, [sp, 24]
	str	w1, [sp, 20]
	str	x2, [sp, 8]
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 680]
	mov	x1, 0
	mov	w0, 8961
	movk	w0, 0x6745, lsl 16
	str	w0, [sp, 36]
	mov	w0, 43913
	movk	w0, 0xefcd, lsl 16
	str	w0, [sp, 40]
	mov	w0, 56574
	movk	w0, 0x98ba, lsl 16
	str	w0, [sp, 44]
	mov	w0, 21622
	movk	w0, 0x1032, lsl 16
	str	w0, [sp, 48]
	str	wzr, [sp, 80]
	b	.L18
.L27:
	ldr	w0, [sp, 80]
	cmp	w0, 15
	bgt	.L19
	ldr	w0, [sp, 80]
	and	w0, w0, 3
	cmp	w0, 0
	bne	.L20
	ldrsw	x0, [sp, 80]
	lsl	x0, x0, 2
	add	x1, sp, 168
	mov	w2, 42104
	movk	w2, 0x76a, lsl 16
	str	w2, [x1, x0]
	b	.L21
.L20:
	ldr	w0, [sp, 80]
	negs	w1, w0
	and	w0, w0, 3
	and	w1, w1, 3
	csneg	w0, w0, w1, mi
	cmp	w0, 1
	bne	.L22
	ldrsw	x0, [sp, 80]
	lsl	x0, x0, 2
	add	x1, sp, 168
	mov	w2, 46934
	movk	w2, 0x8c7, lsl 16
	str	w2, [x1, x0]
	b	.L21
.L22:
	ldr	w0, [sp, 80]
	negs	w1, w0
	and	w0, w0, 3
	and	w1, w1, 3
	csneg	w0, w0, w1, mi
	cmp	w0, 2
	bne	.L23
	ldrsw	x0, [sp, 80]
	lsl	x0, x0, 2
	add	x1, sp, 168
	mov	w2, 28891
	movk	w2, 0x420, lsl 16
	str	w2, [x1, x0]
	b	.L21
.L23:
	ldrsw	x0, [sp, 80]
	lsl	x0, x0, 2
	add	x1, sp, 168
	mov	w2, 52974
	movk	w2, 0x1bd, lsl 16
	str	w2, [x1, x0]
.L21:
	ldrsw	x0, [sp, 80]
	lsl	x0, x0, 2
	add	x1, sp, 424
	mov	w2, 7
	str	w2, [x1, x0]
	b	.L24
.L19:
	ldr	w0, [sp, 80]
	cmp	w0, 31
	bgt	.L25
	ldrsw	x0, [sp, 80]
	lsl	x0, x0, 2
	add	x1, sp, 168
	mov	w2, 9570
	movk	w2, 0x61e, lsl 16
	str	w2, [x1, x0]
	ldrsw	x0, [sp, 80]
	lsl	x0, x0, 2
	add	x1, sp, 424
	mov	w2, 5
	str	w2, [x1, x0]
	b	.L24
.L25:
	ldr	w0, [sp, 80]
	cmp	w0, 47
	bgt	.L26
	ldrsw	x0, [sp, 80]
	lsl	x0, x0, 2
	add	x1, sp, 168
	mov	w2, 24866
	movk	w2, 0xd9d, lsl 16
	str	w2, [x1, x0]
	ldrsw	x0, [sp, 80]
	lsl	x0, x0, 2
	add	x1, sp, 424
	mov	w2, 4
	str	w2, [x1, x0]
	b	.L24
.L26:
	ldrsw	x0, [sp, 80]
	lsl	x0, x0, 2
	add	x1, sp, 168
	mov	w2, 8772
	movk	w2, 0x429, lsl 16
	str	w2, [x1, x0]
	ldrsw	x0, [sp, 80]
	lsl	x0, x0, 2
	add	x1, sp, 424
	mov	w2, 6
	str	w2, [x1, x0]
.L24:
	ldr	w0, [sp, 80]
	add	w0, w0, 1
	str	w0, [sp, 80]
.L18:
	ldr	w0, [sp, 80]
	cmp	w0, 63
	ble	.L27
	ldr	w0, [sp, 20]
	lsl	w0, w0, 3
	str	w0, [sp, 92]
	ldrsw	x0, [sp, 20]
	lsl	x0, x0, 2
	ldr	x1, [sp, 24]
	add	x0, x1, x0
	mov	w1, 128
	str	w1, [x0]
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	str	w0, [sp, 20]
	b	.L28
.L29:
	ldrsw	x0, [sp, 20]
	lsl	x0, x0, 2
	ldr	x1, [sp, 24]
	add	x0, x1, x0
	str	wzr, [x0]
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	str	w0, [sp, 20]
.L28:
	ldr	w0, [sp, 20]
	negs	w1, w0
	and	w0, w0, 63
	and	w1, w1, 63
	csneg	w0, w0, w1, mi
	cmp	w0, 56
	bne	.L29
	ldrsw	x0, [sp, 20]
	lsl	x0, x0, 2
	ldr	x1, [sp, 24]
	add	x0, x1, x0
	ldr	w1, [sp, 92]
	str	w1, [x0]
	mov	w0, 1
	str	w0, [sp, 80]
	b	.L30
.L31:
	ldr	w1, [sp, 20]
	ldr	w0, [sp, 80]
	add	w0, w1, w0
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 24]
	add	x0, x1, x0
	str	wzr, [x0]
	ldr	w0, [sp, 80]
	add	w0, w0, 1
	str	w0, [sp, 80]
.L30:
	ldr	w0, [sp, 80]
	cmp	w0, 3
	ble	.L31
	ldr	w0, [sp, 20]
	add	w0, w0, 4
	str	w0, [sp, 20]
	str	wzr, [sp, 84]
	b	.L32
.L43:
	str	wzr, [sp, 80]
	b	.L33
.L34:
	ldr	w1, [sp, 84]
	ldr	w0, [sp, 80]
	add	w0, w1, w0
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 24]
	add	x0, x1, x0
	ldr	w2, [x0]
	ldrsw	x0, [sp, 80]
	lsl	x0, x0, 2
	add	x1, sp, 104
	str	w2, [x1, x0]
	ldr	w0, [sp, 80]
	add	w0, w0, 1
	str	w0, [sp, 80]
.L33:
	ldr	w0, [sp, 80]
	cmp	w0, 15
	ble	.L34
	ldr	w0, [sp, 36]
	str	w0, [sp, 52]
	ldr	w0, [sp, 40]
	str	w0, [sp, 56]
	ldr	w0, [sp, 44]
	str	w0, [sp, 60]
	ldr	w0, [sp, 48]
	str	w0, [sp, 64]
	str	wzr, [sp, 80]
	b	.L35
.L42:
	ldr	w0, [sp, 80]
	cmp	w0, 15
	bgt	.L36
	ldr	w1, [sp, 60]
	ldr	w0, [sp, 56]
	bl	_Z4_andii
	mov	w19, w0
	ldr	w0, [sp, 56]
	bl	_Z4_noti
	ldr	w1, [sp, 64]
	bl	_Z4_andii
	mov	w1, w0
	mov	w0, w19
	bl	_Z3_orii
	str	w0, [sp, 68]
	ldr	w0, [sp, 80]
	str	w0, [sp, 72]
	b	.L37
.L36:
	ldr	w0, [sp, 80]
	cmp	w0, 31
	bgt	.L38
	ldr	w1, [sp, 56]
	ldr	w0, [sp, 64]
	bl	_Z4_andii
	mov	w19, w0
	ldr	w0, [sp, 64]
	bl	_Z4_noti
	ldr	w1, [sp, 60]
	bl	_Z4_andii
	mov	w1, w0
	mov	w0, w19
	bl	_Z3_orii
	str	w0, [sp, 68]
	ldr	w1, [sp, 80]
	mov	w0, w1
	lsl	w0, w0, 2
	add	w0, w0, w1
	add	w0, w0, 1
	negs	w1, w0
	and	w0, w0, 15
	and	w1, w1, 15
	csneg	w0, w0, w1, mi
	str	w0, [sp, 72]
	b	.L37
.L38:
	ldr	w0, [sp, 80]
	cmp	w0, 47
	bgt	.L39
	ldr	w1, [sp, 64]
	ldr	w0, [sp, 60]
	bl	_Z4_xorii
	mov	w1, w0
	ldr	w0, [sp, 56]
	bl	_Z4_xorii
	str	w0, [sp, 68]
	ldr	w1, [sp, 80]
	mov	w0, w1
	lsl	w0, w0, 1
	add	w0, w0, w1
	add	w0, w0, 5
	negs	w1, w0
	and	w0, w0, 15
	and	w1, w1, 15
	csneg	w0, w0, w1, mi
	str	w0, [sp, 72]
	b	.L37
.L39:
	ldr	w0, [sp, 64]
	bl	_Z4_noti
	mov	w1, w0
	ldr	w0, [sp, 56]
	bl	_Z3_orii
	mov	w1, w0
	ldr	w0, [sp, 60]
	bl	_Z4_xorii
	str	w0, [sp, 68]
	ldr	w1, [sp, 80]
	mov	w0, w1
	lsl	w0, w0, 3
	sub	w0, w0, w1
	negs	w1, w0
	and	w0, w0, 15
	and	w1, w1, 15
	csneg	w0, w0, w1, mi
	str	w0, [sp, 72]
.L37:
	ldr	w1, [sp, 52]
	ldr	w0, [sp, 68]
	add	w1, w1, w0
	ldrsw	x0, [sp, 80]
	lsl	x0, x0, 2
	add	x2, sp, 168
	ldr	w0, [x2, x0]
	add	w1, w1, w0
	ldrsw	x0, [sp, 72]
	lsl	x0, x0, 2
	add	x2, sp, 104
	ldr	w0, [x2, x0]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldrsw	x0, [sp, 80]
	lsl	x0, x0, 2
	add	x1, sp, 424
	ldr	w0, [x1, x0]
	str	w0, [sp, 96]
	mov	w0, 1
	str	w0, [sp, 100]
	mov	w0, 1
	str	w0, [sp, 88]
	b	.L40
.L41:
	ldr	w0, [sp, 76]
	bl	_Z5rotl1i
	str	w0, [sp, 76]
	ldr	w0, [sp, 88]
	add	w0, w0, 1
	str	w0, [sp, 88]
.L40:
	ldr	w1, [sp, 88]
	ldr	w0, [sp, 96]
	cmp	w1, w0
	blt	.L41
	ldr	w1, [sp, 76]
	ldr	w0, [sp, 56]
	add	w0, w1, w0
	str	w0, [sp, 76]
	ldr	w0, [sp, 64]
	str	w0, [sp, 52]
	ldr	w0, [sp, 60]
	str	w0, [sp, 64]
	ldr	w0, [sp, 56]
	str	w0, [sp, 60]
	ldr	w0, [sp, 76]
	str	w0, [sp, 56]
	ldr	w0, [sp, 80]
	add	w0, w0, 1
	str	w0, [sp, 80]
.L35:
	ldr	w0, [sp, 80]
	cmp	w0, 63
	ble	.L42
	ldr	w1, [sp, 36]
	ldr	w0, [sp, 52]
	add	w0, w1, w0
	str	w0, [sp, 36]
	ldr	w1, [sp, 40]
	ldr	w0, [sp, 56]
	add	w0, w1, w0
	str	w0, [sp, 40]
	ldr	w1, [sp, 44]
	ldr	w0, [sp, 60]
	add	w0, w1, w0
	str	w0, [sp, 44]
	ldr	w1, [sp, 48]
	ldr	w0, [sp, 64]
	add	w0, w1, w0
	str	w0, [sp, 48]
	ldr	w0, [sp, 84]
	add	w0, w0, 64
	str	w0, [sp, 84]
.L32:
	ldr	w1, [sp, 84]
	ldr	w0, [sp, 20]
	cmp	w1, w0
	blt	.L43
	ldr	x0, [sp, 8]
	ldr	w1, [sp, 36]
	str	w1, [x0]
	ldr	x0, [sp, 8]
	add	x0, x0, 4
	ldr	w1, [sp, 40]
	str	w1, [x0]
	ldr	x0, [sp, 8]
	add	x0, x0, 8
	ldr	w1, [sp, 44]
	str	w1, [x0]
	ldr	x0, [sp, 8]
	add	x0, x0, 12
	ldr	w1, [sp, 48]
	str	w1, [x0]
	nop
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 680]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	beq	.L44
	bl	__stack_chk_fail
.L44:
	add	sp, sp, 688
	.cfi_def_cfa_offset 32
	ldr	x19, [sp, 16]
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE8:
	.size	_Z10pseudo_md5PiiS_, .-_Z10pseudo_md5PiiS_
	.align	2
	.global	_Z11pseudo_sha1PiiS_
	.type	_Z11pseudo_sha1PiiS_, %function
_Z11pseudo_sha1PiiS_:
.LFB9:
	.cfi_startproc
	sub	sp, sp, #464
	.cfi_def_cfa_offset 464
	stp	x29, x30, [sp, 432]
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	add	x29, sp, 432
	str	x19, [sp, 448]
	.cfi_offset 19, -16
	str	x0, [sp, 24]
	str	w1, [sp, 20]
	str	x2, [sp, 8]
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 424]
	mov	x1, 0
	mov	w0, 8961
	movk	w0, 0x6745, lsl 16
	str	w0, [sp, 40]
	mov	w0, 43913
	movk	w0, 0xefcd, lsl 16
	str	w0, [sp, 44]
	mov	w0, 56574
	movk	w0, 0x98ba, lsl 16
	str	w0, [sp, 48]
	mov	w0, 21622
	movk	w0, 0x1032, lsl 16
	str	w0, [sp, 52]
	mov	w0, 57840
	movk	w0, 0xc3d2, lsl 16
	str	w0, [sp, 56]
	ldr	w0, [sp, 20]
	str	w0, [sp, 96]
	ldrsw	x0, [sp, 20]
	lsl	x0, x0, 2
	ldr	x1, [sp, 24]
	add	x0, x1, x0
	mov	w1, 128
	str	w1, [x0]
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	str	w0, [sp, 20]
	b	.L46
.L47:
	ldrsw	x0, [sp, 20]
	lsl	x0, x0, 2
	ldr	x1, [sp, 24]
	add	x0, x1, x0
	str	wzr, [x0]
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	str	w0, [sp, 20]
.L46:
	ldr	w0, [sp, 20]
	negs	w1, w0
	and	w0, w0, 63
	and	w1, w1, 63
	csneg	w0, w0, w1, mi
	cmp	w0, 60
	bne	.L47
	ldr	w0, [sp, 96]
	mov	w1, 16777215
	add	w1, w0, w1
	cmp	w0, 0
	csel	w0, w1, w0, lt
	asr	w0, w0, 24
	ldrsw	x1, [sp, 20]
	lsl	x1, x1, 2
	ldr	x2, [sp, 24]
	add	x1, x2, x1
	negs	w2, w0
	and	w0, w0, 255
	and	w2, w2, 255
	csneg	w0, w0, w2, mi
	str	w0, [x1]
	ldr	w0, [sp, 96]
	mov	w1, 65535
	add	w1, w0, w1
	cmp	w0, 0
	csel	w0, w1, w0, lt
	asr	w0, w0, 16
	ldrsw	x1, [sp, 20]
	add	x1, x1, 1
	lsl	x1, x1, 2
	ldr	x2, [sp, 24]
	add	x1, x2, x1
	negs	w2, w0
	and	w0, w0, 255
	and	w2, w2, 255
	csneg	w0, w0, w2, mi
	str	w0, [x1]
	ldr	w0, [sp, 96]
	add	w1, w0, 255
	cmp	w0, 0
	csel	w0, w1, w0, lt
	asr	w0, w0, 8
	ldrsw	x1, [sp, 20]
	add	x1, x1, 2
	lsl	x1, x1, 2
	ldr	x2, [sp, 24]
	add	x1, x2, x1
	negs	w2, w0
	and	w0, w0, 255
	and	w2, w2, 255
	csneg	w0, w0, w2, mi
	str	w0, [x1]
	ldrsw	x0, [sp, 20]
	add	x0, x0, 3
	lsl	x0, x0, 2
	ldr	x1, [sp, 24]
	add	x1, x1, x0
	ldr	w0, [sp, 96]
	negs	w2, w0
	and	w0, w0, 255
	and	w2, w2, 255
	csneg	w0, w0, w2, mi
	str	w0, [x1]
	ldr	w0, [sp, 20]
	add	w0, w0, 4
	str	w0, [sp, 20]
	str	wzr, [sp, 88]
	add	x0, sp, 104
	mov	x1, 320
	mov	x2, x1
	mov	w1, 0
	bl	memset
	b	.L48
.L59:
	ldr	w0, [sp, 40]
	str	w0, [sp, 60]
	ldr	w0, [sp, 44]
	str	w0, [sp, 64]
	ldr	w0, [sp, 48]
	str	w0, [sp, 68]
	ldr	w0, [sp, 52]
	str	w0, [sp, 72]
	ldr	w0, [sp, 56]
	str	w0, [sp, 76]
	str	wzr, [sp, 92]
	b	.L49
.L50:
	ldr	w0, [sp, 92]
	lsl	w1, w0, 2
	ldr	w0, [sp, 88]
	add	w0, w1, w0
	sxtw	x0, w0
	lsl	x0, x0, 2
	ldr	x1, [sp, 24]
	add	x0, x1, x0
	ldr	w0, [x0]
	lsl	w1, w0, 8
	ldr	w0, [sp, 92]
	lsl	w2, w0, 2
	ldr	w0, [sp, 88]
	add	w0, w2, w0
	sxtw	x0, w0
	add	x0, x0, 1
	lsl	x0, x0, 2
	ldr	x2, [sp, 24]
	add	x0, x2, x0
	ldr	w0, [x0]
	add	w0, w1, w0
	lsl	w1, w0, 8
	ldr	w0, [sp, 92]
	lsl	w2, w0, 2
	ldr	w0, [sp, 88]
	add	w0, w2, w0
	sxtw	x0, w0
	add	x0, x0, 2
	lsl	x0, x0, 2
	ldr	x2, [sp, 24]
	add	x0, x2, x0
	ldr	w0, [x0]
	add	w0, w1, w0
	lsl	w1, w0, 8
	ldr	w0, [sp, 92]
	lsl	w2, w0, 2
	ldr	w0, [sp, 88]
	add	w0, w2, w0
	sxtw	x0, w0
	add	x0, x0, 3
	lsl	x0, x0, 2
	ldr	x2, [sp, 24]
	add	x0, x2, x0
	ldr	w0, [x0]
	add	w2, w1, w0
	ldrsw	x0, [sp, 92]
	lsl	x0, x0, 2
	add	x1, sp, 104
	str	w2, [x1, x0]
	ldr	w0, [sp, 92]
	add	w0, w0, 1
	str	w0, [sp, 92]
.L49:
	ldr	w0, [sp, 92]
	cmp	w0, 15
	ble	.L50
	b	.L51
.L52:
	ldr	w0, [sp, 92]
	sub	w0, w0, #3
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x1, sp, 104
	ldr	w2, [x1, x0]
	ldr	w0, [sp, 92]
	sub	w0, w0, #8
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x1, sp, 104
	ldr	w0, [x1, x0]
	mov	w1, w0
	mov	w0, w2
	bl	_Z4_xorii
	mov	w2, w0
	ldr	w0, [sp, 92]
	sub	w0, w0, #14
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x1, sp, 104
	ldr	w0, [x1, x0]
	mov	w1, w0
	mov	w0, w2
	bl	_Z4_xorii
	mov	w2, w0
	ldr	w0, [sp, 92]
	sub	w0, w0, #16
	sxtw	x0, w0
	lsl	x0, x0, 2
	add	x1, sp, 104
	ldr	w0, [x1, x0]
	mov	w1, w0
	mov	w0, w2
	bl	_Z4_xorii
	bl	_Z5rotl1i
	mov	w2, w0
	ldrsw	x0, [sp, 92]
	lsl	x0, x0, 2
	add	x1, sp, 104
	str	w2, [x1, x0]
	ldr	w0, [sp, 92]
	add	w0, w0, 1
	str	w0, [sp, 92]
.L51:
	ldr	w0, [sp, 92]
	cmp	w0, 79
	ble	.L52
	str	wzr, [sp, 92]
	b	.L53
.L58:
	ldr	w0, [sp, 92]
	cmp	w0, 19
	bgt	.L54
	ldr	w1, [sp, 68]
	ldr	w0, [sp, 64]
	bl	_Z4_andii
	mov	w19, w0
	ldr	w0, [sp, 64]
	bl	_Z4_noti
	ldr	w1, [sp, 72]
	bl	_Z4_andii
	mov	w1, w0
	mov	w0, w19
	bl	_Z3_orii
	str	w0, [sp, 80]
	mov	w0, 31129
	movk	w0, 0x5a82, lsl 16
	str	w0, [sp, 84]
	b	.L55
.L54:
	ldr	w0, [sp, 92]
	cmp	w0, 39
	bgt	.L56
	ldr	w1, [sp, 68]
	ldr	w0, [sp, 64]
	bl	_Z4_xorii
	ldr	w1, [sp, 72]
	bl	_Z4_xorii
	str	w0, [sp, 80]
	mov	w0, 60289
	movk	w0, 0x6ed9, lsl 16
	str	w0, [sp, 84]
	b	.L55
.L56:
	ldr	w0, [sp, 92]
	cmp	w0, 59
	bgt	.L57
	ldr	w1, [sp, 68]
	ldr	w0, [sp, 64]
	bl	_Z4_andii
	mov	w19, w0
	ldr	w1, [sp, 72]
	ldr	w0, [sp, 64]
	bl	_Z4_andii
	mov	w1, w0
	mov	w0, w19
	bl	_Z3_orii
	mov	w19, w0
	ldr	w1, [sp, 72]
	ldr	w0, [sp, 68]
	bl	_Z4_andii
	mov	w1, w0
	mov	w0, w19
	bl	_Z3_orii
	str	w0, [sp, 80]
	mov	w0, 48348
	movk	w0, 0x8f1b, lsl 16
	str	w0, [sp, 84]
	b	.L55
.L57:
	ldr	w0, [sp, 92]
	cmp	w0, 79
	bgt	.L55
	ldr	w1, [sp, 68]
	ldr	w0, [sp, 64]
	bl	_Z4_xorii
	ldr	w1, [sp, 72]
	bl	_Z4_xorii
	str	w0, [sp, 80]
	mov	w0, 49414
	movk	w0, 0xca62, lsl 16
	str	w0, [sp, 84]
.L55:
	ldr	w0, [sp, 60]
	bl	_Z5rotl5i
	mov	w1, w0
	ldr	w0, [sp, 80]
	add	w1, w1, w0
	ldr	w0, [sp, 76]
	add	w1, w1, w0
	ldr	w0, [sp, 84]
	add	w1, w1, w0
	ldrsw	x0, [sp, 92]
	lsl	x0, x0, 2
	add	x2, sp, 104
	ldr	w0, [x2, x0]
	add	w0, w1, w0
	str	w0, [sp, 100]
	ldr	w0, [sp, 72]
	str	w0, [sp, 76]
	ldr	w0, [sp, 68]
	str	w0, [sp, 72]
	ldr	w0, [sp, 64]
	bl	_Z6rotl30i
	str	w0, [sp, 68]
	ldr	w0, [sp, 60]
	str	w0, [sp, 64]
	ldr	w0, [sp, 100]
	str	w0, [sp, 60]
	ldr	w0, [sp, 92]
	add	w0, w0, 1
	str	w0, [sp, 92]
.L53:
	ldr	w0, [sp, 92]
	cmp	w0, 79
	ble	.L58
	ldr	w1, [sp, 40]
	ldr	w0, [sp, 60]
	add	w0, w1, w0
	str	w0, [sp, 40]
	ldr	w1, [sp, 44]
	ldr	w0, [sp, 64]
	add	w0, w1, w0
	str	w0, [sp, 44]
	ldr	w1, [sp, 48]
	ldr	w0, [sp, 68]
	add	w0, w1, w0
	str	w0, [sp, 48]
	ldr	w1, [sp, 52]
	ldr	w0, [sp, 72]
	add	w0, w1, w0
	str	w0, [sp, 52]
	ldr	w1, [sp, 56]
	ldr	w0, [sp, 76]
	add	w0, w1, w0
	str	w0, [sp, 56]
	ldr	w0, [sp, 88]
	add	w0, w0, 64
	str	w0, [sp, 88]
.L48:
	ldr	w1, [sp, 88]
	ldr	w0, [sp, 20]
	cmp	w1, w0
	blt	.L59
	ldr	x0, [sp, 8]
	ldr	w1, [sp, 40]
	str	w1, [x0]
	ldr	x0, [sp, 8]
	add	x0, x0, 4
	ldr	w1, [sp, 44]
	str	w1, [x0]
	ldr	x0, [sp, 8]
	add	x0, x0, 8
	ldr	w1, [sp, 48]
	str	w1, [x0]
	ldr	x0, [sp, 8]
	add	x0, x0, 12
	ldr	w1, [sp, 52]
	str	w1, [x0]
	ldr	x0, [sp, 8]
	add	x0, x0, 16
	ldr	w1, [sp, 56]
	str	w1, [x0]
	nop
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 424]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	beq	.L60
	bl	__stack_chk_fail
.L60:
	ldr	x19, [sp, 448]
	ldp	x29, x30, [sp, 432]
	add	sp, sp, 464
	.cfi_restore 29
	.cfi_restore 30
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE9:
	.size	_Z11pseudo_sha1PiiS_, .-_Z11pseudo_sha1PiiS_
	.global	buffer
	.bss
	.align	3
	.type	buffer, %object
	.size	buffer, 131072
buffer:
	.zero	131072
	.text
	.align	2
	.global	main
	.type	main, %function
main:
.LFB10:
	.cfi_startproc
	sub	sp, sp, #96
	.cfi_def_cfa_offset 96
	stp	x29, x30, [sp, 80]
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	add	x29, sp, 80
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 72]
	mov	x1, 0
	mov	w0, 12
	str	w0, [sp, 8]
	str	wzr, [sp, 16]
	stp	xzr, xzr, [sp, 24]
	str	wzr, [sp, 40]
	bl	getint
	mov	w1, w0
	adrp	x0, state
	add	x0, x0, :lo12:state
	str	w1, [x0]
	bl	getint
	str	w0, [sp, 8]
	bl	starttime
	str	wzr, [sp, 48]
	str	wzr, [sp, 52]
	str	wzr, [sp, 56]
	str	wzr, [sp, 60]
	str	wzr, [sp, 64]
	b	.L62
.L67:
	mov	w0, 32000
	str	w0, [sp, 20]
	str	wzr, [sp, 12]
	b	.L63
.L64:
	bl	_Z10get_randomv
	negs	w1, w0
	and	w0, w0, 255
	and	w1, w1, 255
	csneg	w2, w0, w1, mi
	adrp	x0, buffer
	add	x0, x0, :lo12:buffer
	ldrsw	x1, [sp, 12]
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 12]
	add	w0, w0, 1
	str	w0, [sp, 12]
.L63:
	ldr	w1, [sp, 12]
	ldr	w0, [sp, 20]
	cmp	w1, w0
	blt	.L64
	add	x0, sp, 24
	mov	x2, x0
	ldr	w1, [sp, 20]
	adrp	x0, buffer
	add	x0, x0, :lo12:buffer
	bl	_Z10pseudo_md5PiiS_
	str	wzr, [sp, 12]
	b	.L65
.L66:
	ldrsw	x0, [sp, 12]
	lsl	x0, x0, 2
	add	x1, sp, 48
	ldr	w2, [x1, x0]
	ldrsw	x0, [sp, 12]
	lsl	x0, x0, 2
	add	x1, sp, 24
	ldr	w0, [x1, x0]
	mov	w1, w0
	mov	w0, w2
	bl	_Z4_xorii
	mov	w2, w0
	ldrsw	x0, [sp, 12]
	lsl	x0, x0, 2
	add	x1, sp, 48
	str	w2, [x1, x0]
	ldr	w0, [sp, 12]
	add	w0, w0, 1
	str	w0, [sp, 12]
.L65:
	ldr	w0, [sp, 12]
	cmp	w0, 4
	ble	.L66
	ldr	w0, [sp, 8]
	sub	w0, w0, #1
	str	w0, [sp, 8]
.L62:
	ldr	w0, [sp, 8]
	cmp	w0, 0
	bgt	.L67
	bl	stoptime
	add	x0, sp, 48
	mov	x1, x0
	mov	w0, 5
	bl	putarray
	mov	w0, 0
	mov	w1, w0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 72]
	ldr	x2, [x0]
	subs	x3, x3, x2
	mov	x2, 0
	beq	.L69
	bl	__stack_chk_fail
.L69:
	mov	w0, w1
	ldp	x29, x30, [sp, 80]
	add	sp, sp, 96
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE10:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
