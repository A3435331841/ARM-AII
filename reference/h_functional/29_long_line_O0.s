	.arch armv8-a
	.file	"29_long_line.cpp"
	.text
	.align	2
	.global	_Z3fibi
	.type	_Z3fibi, %function
_Z3fibi:
.LFB0:
	.cfi_startproc
	mov	x12, 4544
	sub	sp, sp, x12
	.cfi_def_cfa_offset 4544
	stp	x29, x30, [sp]
	.cfi_offset 29, -4544
	.cfi_offset 30, -4536
	mov	x29, sp
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	cmp	w0, 2
	bgt	.L2
	mov	w0, 1
	b	.L3
.L2:
	mov	w0, 1
	str	w0, [sp, 4400]
	ldr	w0, [sp, 4400]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 44]
	ldr	w0, [sp, 44]
	cmp	w0, 0
	bge	.L4
	ldr	w0, [sp, 44]
	neg	w0, w0
	str	w0, [sp, 44]
.L4:
	ldr	w0, [sp, 4400]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4400]
	ldr	w0, [sp, 4400]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 48]
	ldr	w0, [sp, 48]
	cmp	w0, 0
	bge	.L5
	ldr	w0, [sp, 48]
	neg	w0, w0
	str	w0, [sp, 48]
.L5:
	ldr	w0, [sp, 4400]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4400]
	ldr	w0, [sp, 4400]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 52]
	ldr	w0, [sp, 52]
	cmp	w0, 0
	bge	.L6
	ldr	w0, [sp, 52]
	neg	w0, w0
	str	w0, [sp, 52]
.L6:
	ldr	w0, [sp, 4400]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4400]
	ldr	w0, [sp, 4400]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 56]
	ldr	w0, [sp, 56]
	cmp	w0, 0
	bge	.L7
	ldr	w0, [sp, 56]
	neg	w0, w0
	str	w0, [sp, 56]
.L7:
	ldr	w0, [sp, 4400]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4400]
	ldr	w0, [sp, 4400]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 60]
	ldr	w0, [sp, 60]
	cmp	w0, 0
	bge	.L8
	ldr	w0, [sp, 60]
	neg	w0, w0
	str	w0, [sp, 60]
.L8:
	ldr	w0, [sp, 4400]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4400]
	ldr	w0, [sp, 4400]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 64]
	ldr	w0, [sp, 64]
	cmp	w0, 0
	bge	.L9
	ldr	w0, [sp, 64]
	neg	w0, w0
	str	w0, [sp, 64]
.L9:
	ldr	w0, [sp, 4400]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4400]
	ldr	w0, [sp, 4400]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 68]
	ldr	w0, [sp, 68]
	cmp	w0, 0
	bge	.L10
	ldr	w0, [sp, 68]
	neg	w0, w0
	str	w0, [sp, 68]
.L10:
	ldr	w0, [sp, 4400]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4400]
	ldr	w0, [sp, 4400]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 72]
	ldr	w0, [sp, 72]
	cmp	w0, 0
	bge	.L11
	ldr	w0, [sp, 72]
	neg	w0, w0
	str	w0, [sp, 72]
.L11:
	ldr	w0, [sp, 4400]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4400]
	ldr	w0, [sp, 4400]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 76]
	ldr	w0, [sp, 76]
	cmp	w0, 0
	bge	.L12
	ldr	w0, [sp, 76]
	neg	w0, w0
	str	w0, [sp, 76]
.L12:
	ldr	w0, [sp, 4400]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4400]
	ldr	w0, [sp, 4400]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 80]
	ldr	w0, [sp, 80]
	cmp	w0, 0
	bge	.L13
	ldr	w0, [sp, 80]
	neg	w0, w0
	str	w0, [sp, 80]
.L13:
	ldr	w0, [sp, 4400]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4400]
	ldr	w0, [sp, 4400]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 84]
	ldr	w0, [sp, 84]
	cmp	w0, 0
	bge	.L14
	ldr	w0, [sp, 84]
	neg	w0, w0
	str	w0, [sp, 84]
.L14:
	ldr	w0, [sp, 4400]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4400]
	ldr	w0, [sp, 4400]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 88]
	ldr	w0, [sp, 88]
	cmp	w0, 0
	bge	.L15
	ldr	w0, [sp, 88]
	neg	w0, w0
	str	w0, [sp, 88]
.L15:
	ldr	w0, [sp, 4400]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4400]
	ldr	w0, [sp, 4400]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 92]
	ldr	w0, [sp, 92]
	cmp	w0, 0
	bge	.L16
	ldr	w0, [sp, 92]
	neg	w0, w0
	str	w0, [sp, 92]
.L16:
	ldr	w0, [sp, 4400]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4400]
	ldr	w0, [sp, 4400]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 96]
	ldr	w0, [sp, 96]
	cmp	w0, 0
	bge	.L17
	ldr	w0, [sp, 96]
	neg	w0, w0
	str	w0, [sp, 96]
.L17:
	ldr	w0, [sp, 4400]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4400]
	ldr	w0, [sp, 4400]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 100]
	ldr	w0, [sp, 100]
	cmp	w0, 0
	bge	.L18
	ldr	w0, [sp, 100]
	neg	w0, w0
	str	w0, [sp, 100]
.L18:
	ldr	w0, [sp, 4400]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4400]
	ldr	w0, [sp, 4400]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 104]
	ldr	w0, [sp, 104]
	cmp	w0, 0
	bge	.L19
	ldr	w0, [sp, 104]
	neg	w0, w0
	str	w0, [sp, 104]
.L19:
	ldr	w0, [sp, 4400]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4400]
	ldr	w0, [sp, 44]
	cmp	w0, 0
	bne	.L20
	mov	w0, 1
	str	w0, [sp, 108]
	b	.L21
.L20:
	str	wzr, [sp, 108]
.L21:
	ldr	w0, [sp, 48]
	cmp	w0, 0
	bne	.L22
	mov	w0, 1
	str	w0, [sp, 112]
	b	.L23
.L22:
	str	wzr, [sp, 112]
.L23:
	ldr	w0, [sp, 52]
	cmp	w0, 0
	bne	.L24
	mov	w0, 1
	str	w0, [sp, 116]
	b	.L25
.L24:
	str	wzr, [sp, 116]
.L25:
	ldr	w0, [sp, 56]
	cmp	w0, 0
	bne	.L26
	mov	w0, 1
	str	w0, [sp, 120]
	b	.L27
.L26:
	str	wzr, [sp, 120]
.L27:
	ldr	w0, [sp, 60]
	cmp	w0, 0
	bne	.L28
	mov	w0, 1
	str	w0, [sp, 124]
	b	.L29
.L28:
	str	wzr, [sp, 124]
.L29:
	ldr	w0, [sp, 64]
	cmp	w0, 0
	bne	.L30
	mov	w0, 1
	str	w0, [sp, 128]
	b	.L31
.L30:
	str	wzr, [sp, 128]
.L31:
	ldr	w0, [sp, 68]
	cmp	w0, 0
	bne	.L32
	mov	w0, 1
	str	w0, [sp, 132]
	b	.L33
.L32:
	str	wzr, [sp, 132]
.L33:
	ldr	w0, [sp, 72]
	cmp	w0, 0
	bne	.L34
	mov	w0, 1
	str	w0, [sp, 136]
	b	.L35
.L34:
	str	wzr, [sp, 136]
.L35:
	ldr	w0, [sp, 76]
	cmp	w0, 0
	bne	.L36
	mov	w0, 1
	str	w0, [sp, 140]
	b	.L37
.L36:
	str	wzr, [sp, 140]
.L37:
	ldr	w0, [sp, 80]
	cmp	w0, 0
	bne	.L38
	mov	w0, 1
	str	w0, [sp, 144]
	b	.L39
.L38:
	str	wzr, [sp, 144]
.L39:
	ldr	w0, [sp, 84]
	cmp	w0, 0
	bne	.L40
	mov	w0, 1
	str	w0, [sp, 148]
	b	.L41
.L40:
	str	wzr, [sp, 148]
.L41:
	ldr	w0, [sp, 88]
	cmp	w0, 0
	bne	.L42
	mov	w0, 1
	str	w0, [sp, 152]
	b	.L43
.L42:
	str	wzr, [sp, 152]
.L43:
	ldr	w0, [sp, 92]
	cmp	w0, 0
	bne	.L44
	mov	w0, 1
	str	w0, [sp, 156]
	b	.L45
.L44:
	str	wzr, [sp, 156]
.L45:
	ldr	w0, [sp, 96]
	cmp	w0, 0
	bne	.L46
	mov	w0, 1
	str	w0, [sp, 160]
	b	.L47
.L46:
	str	wzr, [sp, 160]
.L47:
	ldr	w0, [sp, 100]
	cmp	w0, 0
	bne	.L48
	mov	w0, 1
	str	w0, [sp, 164]
	b	.L49
.L48:
	str	wzr, [sp, 164]
.L49:
	ldr	w0, [sp, 104]
	cmp	w0, 0
	bne	.L50
	mov	w0, 1
	str	w0, [sp, 168]
	b	.L51
.L50:
	str	wzr, [sp, 168]
.L51:
	str	wzr, [sp, 4404]
	ldr	w0, [sp, 4404]
	lsl	w0, w0, 1
	ldr	w1, [sp, 168]
	add	w0, w1, w0
	str	w0, [sp, 4404]
	ldr	w0, [sp, 4404]
	lsl	w0, w0, 1
	ldr	w1, [sp, 164]
	add	w0, w1, w0
	str	w0, [sp, 4404]
	ldr	w0, [sp, 4404]
	lsl	w0, w0, 1
	ldr	w1, [sp, 160]
	add	w0, w1, w0
	str	w0, [sp, 4404]
	ldr	w0, [sp, 4404]
	lsl	w0, w0, 1
	ldr	w1, [sp, 156]
	add	w0, w1, w0
	str	w0, [sp, 4404]
	ldr	w0, [sp, 4404]
	lsl	w0, w0, 1
	ldr	w1, [sp, 152]
	add	w0, w1, w0
	str	w0, [sp, 4404]
	ldr	w0, [sp, 4404]
	lsl	w0, w0, 1
	ldr	w1, [sp, 148]
	add	w0, w1, w0
	str	w0, [sp, 4404]
	ldr	w0, [sp, 4404]
	lsl	w0, w0, 1
	ldr	w1, [sp, 144]
	add	w0, w1, w0
	str	w0, [sp, 4404]
	ldr	w0, [sp, 4404]
	lsl	w0, w0, 1
	ldr	w1, [sp, 140]
	add	w0, w1, w0
	str	w0, [sp, 4404]
	ldr	w0, [sp, 4404]
	lsl	w0, w0, 1
	ldr	w1, [sp, 136]
	add	w0, w1, w0
	str	w0, [sp, 4404]
	ldr	w0, [sp, 4404]
	lsl	w0, w0, 1
	ldr	w1, [sp, 132]
	add	w0, w1, w0
	str	w0, [sp, 4404]
	ldr	w0, [sp, 4404]
	lsl	w0, w0, 1
	ldr	w1, [sp, 128]
	add	w0, w1, w0
	str	w0, [sp, 4404]
	ldr	w0, [sp, 4404]
	lsl	w0, w0, 1
	ldr	w1, [sp, 124]
	add	w0, w1, w0
	str	w0, [sp, 4404]
	ldr	w0, [sp, 4404]
	lsl	w0, w0, 1
	ldr	w1, [sp, 120]
	add	w0, w1, w0
	str	w0, [sp, 4404]
	ldr	w0, [sp, 4404]
	lsl	w0, w0, 1
	ldr	w1, [sp, 116]
	add	w0, w1, w0
	str	w0, [sp, 4404]
	ldr	w0, [sp, 4404]
	lsl	w0, w0, 1
	ldr	w1, [sp, 112]
	add	w0, w1, w0
	str	w0, [sp, 4404]
	ldr	w0, [sp, 4404]
	lsl	w0, w0, 1
	ldr	w1, [sp, 108]
	add	w0, w1, w0
	str	w0, [sp, 4404]
	ldr	w0, [sp, 4404]
	str	w0, [sp, 4408]
	ldr	w0, [sp, 4408]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 172]
	ldr	w0, [sp, 172]
	cmp	w0, 0
	bge	.L52
	ldr	w0, [sp, 172]
	neg	w0, w0
	str	w0, [sp, 172]
.L52:
	ldr	w0, [sp, 4408]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4408]
	ldr	w0, [sp, 4408]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 176]
	ldr	w0, [sp, 176]
	cmp	w0, 0
	bge	.L53
	ldr	w0, [sp, 176]
	neg	w0, w0
	str	w0, [sp, 176]
.L53:
	ldr	w0, [sp, 4408]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4408]
	ldr	w0, [sp, 4408]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 180]
	ldr	w0, [sp, 180]
	cmp	w0, 0
	bge	.L54
	ldr	w0, [sp, 180]
	neg	w0, w0
	str	w0, [sp, 180]
.L54:
	ldr	w0, [sp, 4408]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4408]
	ldr	w0, [sp, 4408]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 184]
	ldr	w0, [sp, 184]
	cmp	w0, 0
	bge	.L55
	ldr	w0, [sp, 184]
	neg	w0, w0
	str	w0, [sp, 184]
.L55:
	ldr	w0, [sp, 4408]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4408]
	ldr	w0, [sp, 4408]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 188]
	ldr	w0, [sp, 188]
	cmp	w0, 0
	bge	.L56
	ldr	w0, [sp, 188]
	neg	w0, w0
	str	w0, [sp, 188]
.L56:
	ldr	w0, [sp, 4408]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4408]
	ldr	w0, [sp, 4408]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 192]
	ldr	w0, [sp, 192]
	cmp	w0, 0
	bge	.L57
	ldr	w0, [sp, 192]
	neg	w0, w0
	str	w0, [sp, 192]
.L57:
	ldr	w0, [sp, 4408]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4408]
	ldr	w0, [sp, 4408]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 196]
	ldr	w0, [sp, 196]
	cmp	w0, 0
	bge	.L58
	ldr	w0, [sp, 196]
	neg	w0, w0
	str	w0, [sp, 196]
.L58:
	ldr	w0, [sp, 4408]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4408]
	ldr	w0, [sp, 4408]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 200]
	ldr	w0, [sp, 200]
	cmp	w0, 0
	bge	.L59
	ldr	w0, [sp, 200]
	neg	w0, w0
	str	w0, [sp, 200]
.L59:
	ldr	w0, [sp, 4408]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4408]
	ldr	w0, [sp, 4408]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 204]
	ldr	w0, [sp, 204]
	cmp	w0, 0
	bge	.L60
	ldr	w0, [sp, 204]
	neg	w0, w0
	str	w0, [sp, 204]
.L60:
	ldr	w0, [sp, 4408]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4408]
	ldr	w0, [sp, 4408]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 208]
	ldr	w0, [sp, 208]
	cmp	w0, 0
	bge	.L61
	ldr	w0, [sp, 208]
	neg	w0, w0
	str	w0, [sp, 208]
.L61:
	ldr	w0, [sp, 4408]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4408]
	ldr	w0, [sp, 4408]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 212]
	ldr	w0, [sp, 212]
	cmp	w0, 0
	bge	.L62
	ldr	w0, [sp, 212]
	neg	w0, w0
	str	w0, [sp, 212]
.L62:
	ldr	w0, [sp, 4408]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4408]
	ldr	w0, [sp, 4408]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 216]
	ldr	w0, [sp, 216]
	cmp	w0, 0
	bge	.L63
	ldr	w0, [sp, 216]
	neg	w0, w0
	str	w0, [sp, 216]
.L63:
	ldr	w0, [sp, 4408]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4408]
	ldr	w0, [sp, 4408]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 220]
	ldr	w0, [sp, 220]
	cmp	w0, 0
	bge	.L64
	ldr	w0, [sp, 220]
	neg	w0, w0
	str	w0, [sp, 220]
.L64:
	ldr	w0, [sp, 4408]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4408]
	ldr	w0, [sp, 4408]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 224]
	ldr	w0, [sp, 224]
	cmp	w0, 0
	bge	.L65
	ldr	w0, [sp, 224]
	neg	w0, w0
	str	w0, [sp, 224]
.L65:
	ldr	w0, [sp, 4408]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4408]
	ldr	w0, [sp, 4408]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 228]
	ldr	w0, [sp, 228]
	cmp	w0, 0
	bge	.L66
	ldr	w0, [sp, 228]
	neg	w0, w0
	str	w0, [sp, 228]
.L66:
	ldr	w0, [sp, 4408]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4408]
	ldr	w0, [sp, 4408]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 232]
	ldr	w0, [sp, 232]
	cmp	w0, 0
	bge	.L67
	ldr	w0, [sp, 232]
	neg	w0, w0
	str	w0, [sp, 232]
.L67:
	ldr	w0, [sp, 4408]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4408]
	mov	w0, 1
	str	w0, [sp, 4412]
	ldr	w0, [sp, 4412]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 236]
	ldr	w0, [sp, 236]
	cmp	w0, 0
	bge	.L68
	ldr	w0, [sp, 236]
	neg	w0, w0
	str	w0, [sp, 236]
.L68:
	ldr	w0, [sp, 4412]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4412]
	ldr	w0, [sp, 4412]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 240]
	ldr	w0, [sp, 240]
	cmp	w0, 0
	bge	.L69
	ldr	w0, [sp, 240]
	neg	w0, w0
	str	w0, [sp, 240]
.L69:
	ldr	w0, [sp, 4412]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4412]
	ldr	w0, [sp, 4412]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 244]
	ldr	w0, [sp, 244]
	cmp	w0, 0
	bge	.L70
	ldr	w0, [sp, 244]
	neg	w0, w0
	str	w0, [sp, 244]
.L70:
	ldr	w0, [sp, 4412]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4412]
	ldr	w0, [sp, 4412]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 248]
	ldr	w0, [sp, 248]
	cmp	w0, 0
	bge	.L71
	ldr	w0, [sp, 248]
	neg	w0, w0
	str	w0, [sp, 248]
.L71:
	ldr	w0, [sp, 4412]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4412]
	ldr	w0, [sp, 4412]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 252]
	ldr	w0, [sp, 252]
	cmp	w0, 0
	bge	.L72
	ldr	w0, [sp, 252]
	neg	w0, w0
	str	w0, [sp, 252]
.L72:
	ldr	w0, [sp, 4412]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4412]
	ldr	w0, [sp, 4412]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 256]
	ldr	w0, [sp, 256]
	cmp	w0, 0
	bge	.L73
	ldr	w0, [sp, 256]
	neg	w0, w0
	str	w0, [sp, 256]
.L73:
	ldr	w0, [sp, 4412]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4412]
	ldr	w0, [sp, 4412]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 260]
	ldr	w0, [sp, 260]
	cmp	w0, 0
	bge	.L74
	ldr	w0, [sp, 260]
	neg	w0, w0
	str	w0, [sp, 260]
.L74:
	ldr	w0, [sp, 4412]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4412]
	ldr	w0, [sp, 4412]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 264]
	ldr	w0, [sp, 264]
	cmp	w0, 0
	bge	.L75
	ldr	w0, [sp, 264]
	neg	w0, w0
	str	w0, [sp, 264]
.L75:
	ldr	w0, [sp, 4412]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4412]
	ldr	w0, [sp, 4412]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 268]
	ldr	w0, [sp, 268]
	cmp	w0, 0
	bge	.L76
	ldr	w0, [sp, 268]
	neg	w0, w0
	str	w0, [sp, 268]
.L76:
	ldr	w0, [sp, 4412]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4412]
	ldr	w0, [sp, 4412]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 272]
	ldr	w0, [sp, 272]
	cmp	w0, 0
	bge	.L77
	ldr	w0, [sp, 272]
	neg	w0, w0
	str	w0, [sp, 272]
.L77:
	ldr	w0, [sp, 4412]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4412]
	ldr	w0, [sp, 4412]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 276]
	ldr	w0, [sp, 276]
	cmp	w0, 0
	bge	.L78
	ldr	w0, [sp, 276]
	neg	w0, w0
	str	w0, [sp, 276]
.L78:
	ldr	w0, [sp, 4412]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4412]
	ldr	w0, [sp, 4412]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 280]
	ldr	w0, [sp, 280]
	cmp	w0, 0
	bge	.L79
	ldr	w0, [sp, 280]
	neg	w0, w0
	str	w0, [sp, 280]
.L79:
	ldr	w0, [sp, 4412]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4412]
	ldr	w0, [sp, 4412]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 284]
	ldr	w0, [sp, 284]
	cmp	w0, 0
	bge	.L80
	ldr	w0, [sp, 284]
	neg	w0, w0
	str	w0, [sp, 284]
.L80:
	ldr	w0, [sp, 4412]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4412]
	ldr	w0, [sp, 4412]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 288]
	ldr	w0, [sp, 288]
	cmp	w0, 0
	bge	.L81
	ldr	w0, [sp, 288]
	neg	w0, w0
	str	w0, [sp, 288]
.L81:
	ldr	w0, [sp, 4412]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4412]
	ldr	w0, [sp, 4412]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 292]
	ldr	w0, [sp, 292]
	cmp	w0, 0
	bge	.L82
	ldr	w0, [sp, 292]
	neg	w0, w0
	str	w0, [sp, 292]
.L82:
	ldr	w0, [sp, 4412]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4412]
	ldr	w0, [sp, 4412]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 296]
	ldr	w0, [sp, 296]
	cmp	w0, 0
	bge	.L83
	ldr	w0, [sp, 296]
	neg	w0, w0
	str	w0, [sp, 296]
.L83:
	ldr	w0, [sp, 4412]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4412]
	ldr	w0, [sp, 172]
	cmp	w0, 0
	bne	.L84
	ldr	w0, [sp, 236]
	cmp	w0, 0
	beq	.L85
.L84:
	mov	w0, 1
	str	w0, [sp, 428]
	b	.L86
.L85:
	str	wzr, [sp, 428]
.L86:
	ldr	w0, [sp, 172]
	cmp	w0, 0
	beq	.L87
	ldr	w0, [sp, 236]
	cmp	w0, 0
	beq	.L87
	mov	w0, 1
	str	w0, [sp, 432]
	b	.L88
.L87:
	str	wzr, [sp, 432]
.L88:
	ldr	w0, [sp, 432]
	cmp	w0, 0
	bne	.L89
	mov	w0, 1
	str	w0, [sp, 436]
	b	.L90
.L89:
	str	wzr, [sp, 436]
.L90:
	ldr	w0, [sp, 428]
	cmp	w0, 0
	beq	.L91
	ldr	w0, [sp, 436]
	cmp	w0, 0
	beq	.L91
	mov	w0, 1
	str	w0, [sp, 424]
	b	.L92
.L91:
	str	wzr, [sp, 424]
.L92:
	ldr	w0, [sp, 424]
	cmp	w0, 0
	beq	.L93
	mov	w0, 1
	str	w0, [sp, 440]
	b	.L94
.L93:
	str	wzr, [sp, 440]
.L94:
	str	wzr, [sp, 4416]
	ldr	w0, [sp, 4416]
	cmp	w0, 0
	bne	.L95
	mov	w0, 1
	str	w0, [sp, 444]
	b	.L96
.L95:
	str	wzr, [sp, 444]
.L96:
	ldr	w0, [sp, 440]
	cmp	w0, 0
	beq	.L97
	ldr	w0, [sp, 444]
	cmp	w0, 0
	beq	.L97
	mov	w0, 1
	str	w0, [sp, 360]
	b	.L98
.L97:
	str	wzr, [sp, 360]
.L98:
	ldr	w0, [sp, 172]
	cmp	w0, 0
	beq	.L99
	ldr	w0, [sp, 236]
	cmp	w0, 0
	beq	.L99
	mov	w0, 1
	str	w0, [sp, 448]
	b	.L2235
.L99:
	str	wzr, [sp, 448]
.L2235:
	str	wzr, [sp, 4420]
	ldr	w0, [sp, 448]
	cmp	w0, 0
	bne	.L101
	ldr	w0, [sp, 4420]
	cmp	w0, 0
	beq	.L102
.L101:
	mov	w0, 1
	str	w0, [sp, 300]
	b	.L103
.L102:
	str	wzr, [sp, 300]
.L103:
	ldr	w0, [sp, 176]
	cmp	w0, 0
	bne	.L104
	ldr	w0, [sp, 240]
	cmp	w0, 0
	beq	.L105
.L104:
	mov	w0, 1
	str	w0, [sp, 456]
	b	.L106
.L105:
	str	wzr, [sp, 456]
.L106:
	ldr	w0, [sp, 176]
	cmp	w0, 0
	beq	.L107
	ldr	w0, [sp, 240]
	cmp	w0, 0
	beq	.L107
	mov	w0, 1
	str	w0, [sp, 460]
	b	.L108
.L107:
	str	wzr, [sp, 460]
.L108:
	ldr	w0, [sp, 460]
	cmp	w0, 0
	bne	.L109
	mov	w0, 1
	str	w0, [sp, 464]
	b	.L110
.L109:
	str	wzr, [sp, 464]
.L110:
	ldr	w0, [sp, 456]
	cmp	w0, 0
	beq	.L111
	ldr	w0, [sp, 464]
	cmp	w0, 0
	beq	.L111
	mov	w0, 1
	str	w0, [sp, 452]
	b	.L112
.L111:
	str	wzr, [sp, 452]
.L112:
	ldr	w0, [sp, 452]
	cmp	w0, 0
	bne	.L113
	ldr	w0, [sp, 300]
	cmp	w0, 0
	beq	.L114
.L113:
	mov	w0, 1
	str	w0, [sp, 468]
	b	.L115
.L114:
	str	wzr, [sp, 468]
.L115:
	ldr	w0, [sp, 452]
	cmp	w0, 0
	beq	.L116
	ldr	w0, [sp, 300]
	cmp	w0, 0
	beq	.L116
	mov	w0, 1
	str	w0, [sp, 472]
	b	.L117
.L116:
	str	wzr, [sp, 472]
.L117:
	ldr	w0, [sp, 472]
	cmp	w0, 0
	bne	.L118
	mov	w0, 1
	str	w0, [sp, 476]
	b	.L119
.L118:
	str	wzr, [sp, 476]
.L119:
	ldr	w0, [sp, 468]
	cmp	w0, 0
	beq	.L120
	ldr	w0, [sp, 476]
	cmp	w0, 0
	beq	.L120
	mov	w0, 1
	str	w0, [sp, 364]
	b	.L121
.L120:
	str	wzr, [sp, 364]
.L121:
	ldr	w0, [sp, 176]
	cmp	w0, 0
	beq	.L122
	ldr	w0, [sp, 240]
	cmp	w0, 0
	beq	.L122
	mov	w0, 1
	str	w0, [sp, 480]
	b	.L123
.L122:
	str	wzr, [sp, 480]
.L123:
	ldr	w0, [sp, 452]
	cmp	w0, 0
	beq	.L124
	ldr	w0, [sp, 300]
	cmp	w0, 0
	beq	.L124
	mov	w0, 1
	str	w0, [sp, 484]
	b	.L125
.L124:
	str	wzr, [sp, 484]
.L125:
	ldr	w0, [sp, 480]
	cmp	w0, 0
	bne	.L126
	ldr	w0, [sp, 484]
	cmp	w0, 0
	beq	.L127
.L126:
	mov	w0, 1
	str	w0, [sp, 304]
	b	.L128
.L127:
	str	wzr, [sp, 304]
.L128:
	ldr	w0, [sp, 180]
	cmp	w0, 0
	bne	.L129
	ldr	w0, [sp, 244]
	cmp	w0, 0
	beq	.L130
.L129:
	mov	w0, 1
	str	w0, [sp, 492]
	b	.L131
.L130:
	str	wzr, [sp, 492]
.L131:
	ldr	w0, [sp, 180]
	cmp	w0, 0
	beq	.L132
	ldr	w0, [sp, 244]
	cmp	w0, 0
	beq	.L132
	mov	w0, 1
	str	w0, [sp, 496]
	b	.L133
.L132:
	str	wzr, [sp, 496]
.L133:
	ldr	w0, [sp, 496]
	cmp	w0, 0
	bne	.L134
	mov	w0, 1
	str	w0, [sp, 500]
	b	.L135
.L134:
	str	wzr, [sp, 500]
.L135:
	ldr	w0, [sp, 492]
	cmp	w0, 0
	beq	.L136
	ldr	w0, [sp, 500]
	cmp	w0, 0
	beq	.L136
	mov	w0, 1
	str	w0, [sp, 488]
	b	.L137
.L136:
	str	wzr, [sp, 488]
.L137:
	ldr	w0, [sp, 488]
	cmp	w0, 0
	bne	.L138
	ldr	w0, [sp, 304]
	cmp	w0, 0
	beq	.L139
.L138:
	mov	w0, 1
	str	w0, [sp, 504]
	b	.L140
.L139:
	str	wzr, [sp, 504]
.L140:
	ldr	w0, [sp, 488]
	cmp	w0, 0
	beq	.L141
	ldr	w0, [sp, 304]
	cmp	w0, 0
	beq	.L141
	mov	w0, 1
	str	w0, [sp, 508]
	b	.L142
.L141:
	str	wzr, [sp, 508]
.L142:
	ldr	w0, [sp, 508]
	cmp	w0, 0
	bne	.L143
	mov	w0, 1
	str	w0, [sp, 512]
	b	.L144
.L143:
	str	wzr, [sp, 512]
.L144:
	ldr	w0, [sp, 504]
	cmp	w0, 0
	beq	.L145
	ldr	w0, [sp, 512]
	cmp	w0, 0
	beq	.L145
	mov	w0, 1
	str	w0, [sp, 368]
	b	.L146
.L145:
	str	wzr, [sp, 368]
.L146:
	ldr	w0, [sp, 180]
	cmp	w0, 0
	beq	.L147
	ldr	w0, [sp, 244]
	cmp	w0, 0
	beq	.L147
	mov	w0, 1
	str	w0, [sp, 516]
	b	.L148
.L147:
	str	wzr, [sp, 516]
.L148:
	ldr	w0, [sp, 488]
	cmp	w0, 0
	beq	.L149
	ldr	w0, [sp, 304]
	cmp	w0, 0
	beq	.L149
	mov	w0, 1
	str	w0, [sp, 520]
	b	.L150
.L149:
	str	wzr, [sp, 520]
.L150:
	ldr	w0, [sp, 516]
	cmp	w0, 0
	bne	.L151
	ldr	w0, [sp, 520]
	cmp	w0, 0
	beq	.L152
.L151:
	mov	w0, 1
	str	w0, [sp, 308]
	b	.L153
.L152:
	str	wzr, [sp, 308]
.L153:
	ldr	w0, [sp, 184]
	cmp	w0, 0
	bne	.L154
	ldr	w0, [sp, 248]
	cmp	w0, 0
	beq	.L155
.L154:
	mov	w0, 1
	str	w0, [sp, 528]
	b	.L156
.L155:
	str	wzr, [sp, 528]
.L156:
	ldr	w0, [sp, 184]
	cmp	w0, 0
	beq	.L157
	ldr	w0, [sp, 248]
	cmp	w0, 0
	beq	.L157
	mov	w0, 1
	str	w0, [sp, 532]
	b	.L158
.L157:
	str	wzr, [sp, 532]
.L158:
	ldr	w0, [sp, 532]
	cmp	w0, 0
	bne	.L159
	mov	w0, 1
	str	w0, [sp, 536]
	b	.L160
.L159:
	str	wzr, [sp, 536]
.L160:
	ldr	w0, [sp, 528]
	cmp	w0, 0
	beq	.L161
	ldr	w0, [sp, 536]
	cmp	w0, 0
	beq	.L161
	mov	w0, 1
	str	w0, [sp, 524]
	b	.L162
.L161:
	str	wzr, [sp, 524]
.L162:
	ldr	w0, [sp, 524]
	cmp	w0, 0
	bne	.L163
	ldr	w0, [sp, 308]
	cmp	w0, 0
	beq	.L164
.L163:
	mov	w0, 1
	str	w0, [sp, 540]
	b	.L165
.L164:
	str	wzr, [sp, 540]
.L165:
	ldr	w0, [sp, 524]
	cmp	w0, 0
	beq	.L166
	ldr	w0, [sp, 308]
	cmp	w0, 0
	beq	.L166
	mov	w0, 1
	str	w0, [sp, 544]
	b	.L167
.L166:
	str	wzr, [sp, 544]
.L167:
	ldr	w0, [sp, 544]
	cmp	w0, 0
	bne	.L168
	mov	w0, 1
	str	w0, [sp, 548]
	b	.L169
.L168:
	str	wzr, [sp, 548]
.L169:
	ldr	w0, [sp, 540]
	cmp	w0, 0
	beq	.L170
	ldr	w0, [sp, 548]
	cmp	w0, 0
	beq	.L170
	mov	w0, 1
	str	w0, [sp, 372]
	b	.L171
.L170:
	str	wzr, [sp, 372]
.L171:
	ldr	w0, [sp, 184]
	cmp	w0, 0
	beq	.L172
	ldr	w0, [sp, 248]
	cmp	w0, 0
	beq	.L172
	mov	w0, 1
	str	w0, [sp, 552]
	b	.L173
.L172:
	str	wzr, [sp, 552]
.L173:
	ldr	w0, [sp, 524]
	cmp	w0, 0
	beq	.L174
	ldr	w0, [sp, 308]
	cmp	w0, 0
	beq	.L174
	mov	w0, 1
	str	w0, [sp, 556]
	b	.L175
.L174:
	str	wzr, [sp, 556]
.L175:
	ldr	w0, [sp, 552]
	cmp	w0, 0
	bne	.L176
	ldr	w0, [sp, 556]
	cmp	w0, 0
	beq	.L177
.L176:
	mov	w0, 1
	str	w0, [sp, 312]
	b	.L178
.L177:
	str	wzr, [sp, 312]
.L178:
	ldr	w0, [sp, 188]
	cmp	w0, 0
	bne	.L179
	ldr	w0, [sp, 252]
	cmp	w0, 0
	beq	.L180
.L179:
	mov	w0, 1
	str	w0, [sp, 564]
	b	.L181
.L180:
	str	wzr, [sp, 564]
.L181:
	ldr	w0, [sp, 188]
	cmp	w0, 0
	beq	.L182
	ldr	w0, [sp, 252]
	cmp	w0, 0
	beq	.L182
	mov	w0, 1
	str	w0, [sp, 568]
	b	.L183
.L182:
	str	wzr, [sp, 568]
.L183:
	ldr	w0, [sp, 568]
	cmp	w0, 0
	bne	.L184
	mov	w0, 1
	str	w0, [sp, 572]
	b	.L185
.L184:
	str	wzr, [sp, 572]
.L185:
	ldr	w0, [sp, 564]
	cmp	w0, 0
	beq	.L186
	ldr	w0, [sp, 572]
	cmp	w0, 0
	beq	.L186
	mov	w0, 1
	str	w0, [sp, 560]
	b	.L187
.L186:
	str	wzr, [sp, 560]
.L187:
	ldr	w0, [sp, 560]
	cmp	w0, 0
	bne	.L188
	ldr	w0, [sp, 312]
	cmp	w0, 0
	beq	.L189
.L188:
	mov	w0, 1
	str	w0, [sp, 576]
	b	.L190
.L189:
	str	wzr, [sp, 576]
.L190:
	ldr	w0, [sp, 560]
	cmp	w0, 0
	beq	.L191
	ldr	w0, [sp, 312]
	cmp	w0, 0
	beq	.L191
	mov	w0, 1
	str	w0, [sp, 580]
	b	.L192
.L191:
	str	wzr, [sp, 580]
.L192:
	ldr	w0, [sp, 580]
	cmp	w0, 0
	bne	.L193
	mov	w0, 1
	str	w0, [sp, 584]
	b	.L194
.L193:
	str	wzr, [sp, 584]
.L194:
	ldr	w0, [sp, 576]
	cmp	w0, 0
	beq	.L195
	ldr	w0, [sp, 584]
	cmp	w0, 0
	beq	.L195
	mov	w0, 1
	str	w0, [sp, 376]
	b	.L196
.L195:
	str	wzr, [sp, 376]
.L196:
	ldr	w0, [sp, 188]
	cmp	w0, 0
	beq	.L197
	ldr	w0, [sp, 252]
	cmp	w0, 0
	beq	.L197
	mov	w0, 1
	str	w0, [sp, 588]
	b	.L198
.L197:
	str	wzr, [sp, 588]
.L198:
	ldr	w0, [sp, 560]
	cmp	w0, 0
	beq	.L199
	ldr	w0, [sp, 312]
	cmp	w0, 0
	beq	.L199
	mov	w0, 1
	str	w0, [sp, 592]
	b	.L200
.L199:
	str	wzr, [sp, 592]
.L200:
	ldr	w0, [sp, 588]
	cmp	w0, 0
	bne	.L201
	ldr	w0, [sp, 592]
	cmp	w0, 0
	beq	.L202
.L201:
	mov	w0, 1
	str	w0, [sp, 316]
	b	.L203
.L202:
	str	wzr, [sp, 316]
.L203:
	ldr	w0, [sp, 192]
	cmp	w0, 0
	bne	.L204
	ldr	w0, [sp, 256]
	cmp	w0, 0
	beq	.L205
.L204:
	mov	w0, 1
	str	w0, [sp, 600]
	b	.L206
.L205:
	str	wzr, [sp, 600]
.L206:
	ldr	w0, [sp, 192]
	cmp	w0, 0
	beq	.L207
	ldr	w0, [sp, 256]
	cmp	w0, 0
	beq	.L207
	mov	w0, 1
	str	w0, [sp, 604]
	b	.L208
.L207:
	str	wzr, [sp, 604]
.L208:
	ldr	w0, [sp, 604]
	cmp	w0, 0
	bne	.L209
	mov	w0, 1
	str	w0, [sp, 608]
	b	.L210
.L209:
	str	wzr, [sp, 608]
.L210:
	ldr	w0, [sp, 600]
	cmp	w0, 0
	beq	.L211
	ldr	w0, [sp, 608]
	cmp	w0, 0
	beq	.L211
	mov	w0, 1
	str	w0, [sp, 596]
	b	.L212
.L211:
	str	wzr, [sp, 596]
.L212:
	ldr	w0, [sp, 596]
	cmp	w0, 0
	bne	.L213
	ldr	w0, [sp, 316]
	cmp	w0, 0
	beq	.L214
.L213:
	mov	w0, 1
	str	w0, [sp, 612]
	b	.L215
.L214:
	str	wzr, [sp, 612]
.L215:
	ldr	w0, [sp, 596]
	cmp	w0, 0
	beq	.L216
	ldr	w0, [sp, 316]
	cmp	w0, 0
	beq	.L216
	mov	w0, 1
	str	w0, [sp, 616]
	b	.L217
.L216:
	str	wzr, [sp, 616]
.L217:
	ldr	w0, [sp, 616]
	cmp	w0, 0
	bne	.L218
	mov	w0, 1
	str	w0, [sp, 620]
	b	.L219
.L218:
	str	wzr, [sp, 620]
.L219:
	ldr	w0, [sp, 612]
	cmp	w0, 0
	beq	.L220
	ldr	w0, [sp, 620]
	cmp	w0, 0
	beq	.L220
	mov	w0, 1
	str	w0, [sp, 380]
	b	.L221
.L220:
	str	wzr, [sp, 380]
.L221:
	ldr	w0, [sp, 192]
	cmp	w0, 0
	beq	.L222
	ldr	w0, [sp, 256]
	cmp	w0, 0
	beq	.L222
	mov	w0, 1
	str	w0, [sp, 624]
	b	.L223
.L222:
	str	wzr, [sp, 624]
.L223:
	ldr	w0, [sp, 596]
	cmp	w0, 0
	beq	.L224
	ldr	w0, [sp, 316]
	cmp	w0, 0
	beq	.L224
	mov	w0, 1
	str	w0, [sp, 628]
	b	.L225
.L224:
	str	wzr, [sp, 628]
.L225:
	ldr	w0, [sp, 624]
	cmp	w0, 0
	bne	.L226
	ldr	w0, [sp, 628]
	cmp	w0, 0
	beq	.L227
.L226:
	mov	w0, 1
	str	w0, [sp, 320]
	b	.L228
.L227:
	str	wzr, [sp, 320]
.L228:
	ldr	w0, [sp, 196]
	cmp	w0, 0
	bne	.L229
	ldr	w0, [sp, 260]
	cmp	w0, 0
	beq	.L230
.L229:
	mov	w0, 1
	str	w0, [sp, 636]
	b	.L231
.L230:
	str	wzr, [sp, 636]
.L231:
	ldr	w0, [sp, 196]
	cmp	w0, 0
	beq	.L232
	ldr	w0, [sp, 260]
	cmp	w0, 0
	beq	.L232
	mov	w0, 1
	str	w0, [sp, 640]
	b	.L233
.L232:
	str	wzr, [sp, 640]
.L233:
	ldr	w0, [sp, 640]
	cmp	w0, 0
	bne	.L234
	mov	w0, 1
	str	w0, [sp, 644]
	b	.L235
.L234:
	str	wzr, [sp, 644]
.L235:
	ldr	w0, [sp, 636]
	cmp	w0, 0
	beq	.L236
	ldr	w0, [sp, 644]
	cmp	w0, 0
	beq	.L236
	mov	w0, 1
	str	w0, [sp, 632]
	b	.L237
.L236:
	str	wzr, [sp, 632]
.L237:
	ldr	w0, [sp, 632]
	cmp	w0, 0
	bne	.L238
	ldr	w0, [sp, 320]
	cmp	w0, 0
	beq	.L239
.L238:
	mov	w0, 1
	str	w0, [sp, 648]
	b	.L240
.L239:
	str	wzr, [sp, 648]
.L240:
	ldr	w0, [sp, 632]
	cmp	w0, 0
	beq	.L241
	ldr	w0, [sp, 320]
	cmp	w0, 0
	beq	.L241
	mov	w0, 1
	str	w0, [sp, 652]
	b	.L242
.L241:
	str	wzr, [sp, 652]
.L242:
	ldr	w0, [sp, 652]
	cmp	w0, 0
	bne	.L243
	mov	w0, 1
	str	w0, [sp, 656]
	b	.L244
.L243:
	str	wzr, [sp, 656]
.L244:
	ldr	w0, [sp, 648]
	cmp	w0, 0
	beq	.L245
	ldr	w0, [sp, 656]
	cmp	w0, 0
	beq	.L245
	mov	w0, 1
	str	w0, [sp, 384]
	b	.L246
.L245:
	str	wzr, [sp, 384]
.L246:
	ldr	w0, [sp, 196]
	cmp	w0, 0
	beq	.L247
	ldr	w0, [sp, 260]
	cmp	w0, 0
	beq	.L247
	mov	w0, 1
	str	w0, [sp, 660]
	b	.L248
.L247:
	str	wzr, [sp, 660]
.L248:
	ldr	w0, [sp, 632]
	cmp	w0, 0
	beq	.L249
	ldr	w0, [sp, 320]
	cmp	w0, 0
	beq	.L249
	mov	w0, 1
	str	w0, [sp, 664]
	b	.L250
.L249:
	str	wzr, [sp, 664]
.L250:
	ldr	w0, [sp, 660]
	cmp	w0, 0
	bne	.L251
	ldr	w0, [sp, 664]
	cmp	w0, 0
	beq	.L252
.L251:
	mov	w0, 1
	str	w0, [sp, 324]
	b	.L253
.L252:
	str	wzr, [sp, 324]
.L253:
	ldr	w0, [sp, 200]
	cmp	w0, 0
	bne	.L254
	ldr	w0, [sp, 264]
	cmp	w0, 0
	beq	.L255
.L254:
	mov	w0, 1
	str	w0, [sp, 672]
	b	.L256
.L255:
	str	wzr, [sp, 672]
.L256:
	ldr	w0, [sp, 200]
	cmp	w0, 0
	beq	.L257
	ldr	w0, [sp, 264]
	cmp	w0, 0
	beq	.L257
	mov	w0, 1
	str	w0, [sp, 676]
	b	.L258
.L257:
	str	wzr, [sp, 676]
.L258:
	ldr	w0, [sp, 676]
	cmp	w0, 0
	bne	.L259
	mov	w0, 1
	str	w0, [sp, 680]
	b	.L260
.L259:
	str	wzr, [sp, 680]
.L260:
	ldr	w0, [sp, 672]
	cmp	w0, 0
	beq	.L261
	ldr	w0, [sp, 680]
	cmp	w0, 0
	beq	.L261
	mov	w0, 1
	str	w0, [sp, 668]
	b	.L262
.L261:
	str	wzr, [sp, 668]
.L262:
	ldr	w0, [sp, 668]
	cmp	w0, 0
	bne	.L263
	ldr	w0, [sp, 324]
	cmp	w0, 0
	beq	.L264
.L263:
	mov	w0, 1
	str	w0, [sp, 684]
	b	.L265
.L264:
	str	wzr, [sp, 684]
.L265:
	ldr	w0, [sp, 668]
	cmp	w0, 0
	beq	.L266
	ldr	w0, [sp, 324]
	cmp	w0, 0
	beq	.L266
	mov	w0, 1
	str	w0, [sp, 688]
	b	.L267
.L266:
	str	wzr, [sp, 688]
.L267:
	ldr	w0, [sp, 688]
	cmp	w0, 0
	bne	.L268
	mov	w0, 1
	str	w0, [sp, 692]
	b	.L269
.L268:
	str	wzr, [sp, 692]
.L269:
	ldr	w0, [sp, 684]
	cmp	w0, 0
	beq	.L270
	ldr	w0, [sp, 692]
	cmp	w0, 0
	beq	.L270
	mov	w0, 1
	str	w0, [sp, 388]
	b	.L271
.L270:
	str	wzr, [sp, 388]
.L271:
	ldr	w0, [sp, 200]
	cmp	w0, 0
	beq	.L272
	ldr	w0, [sp, 264]
	cmp	w0, 0
	beq	.L272
	mov	w0, 1
	str	w0, [sp, 696]
	b	.L273
.L272:
	str	wzr, [sp, 696]
.L273:
	ldr	w0, [sp, 668]
	cmp	w0, 0
	beq	.L274
	ldr	w0, [sp, 324]
	cmp	w0, 0
	beq	.L274
	mov	w0, 1
	str	w0, [sp, 700]
	b	.L275
.L274:
	str	wzr, [sp, 700]
.L275:
	ldr	w0, [sp, 696]
	cmp	w0, 0
	bne	.L276
	ldr	w0, [sp, 700]
	cmp	w0, 0
	beq	.L277
.L276:
	mov	w0, 1
	str	w0, [sp, 328]
	b	.L278
.L277:
	str	wzr, [sp, 328]
.L278:
	ldr	w0, [sp, 204]
	cmp	w0, 0
	bne	.L279
	ldr	w0, [sp, 268]
	cmp	w0, 0
	beq	.L280
.L279:
	mov	w0, 1
	str	w0, [sp, 708]
	b	.L281
.L280:
	str	wzr, [sp, 708]
.L281:
	ldr	w0, [sp, 204]
	cmp	w0, 0
	beq	.L282
	ldr	w0, [sp, 268]
	cmp	w0, 0
	beq	.L282
	mov	w0, 1
	str	w0, [sp, 712]
	b	.L283
.L282:
	str	wzr, [sp, 712]
.L283:
	ldr	w0, [sp, 712]
	cmp	w0, 0
	bne	.L284
	mov	w0, 1
	str	w0, [sp, 716]
	b	.L285
.L284:
	str	wzr, [sp, 716]
.L285:
	ldr	w0, [sp, 708]
	cmp	w0, 0
	beq	.L286
	ldr	w0, [sp, 716]
	cmp	w0, 0
	beq	.L286
	mov	w0, 1
	str	w0, [sp, 704]
	b	.L287
.L286:
	str	wzr, [sp, 704]
.L287:
	ldr	w0, [sp, 704]
	cmp	w0, 0
	bne	.L288
	ldr	w0, [sp, 328]
	cmp	w0, 0
	beq	.L289
.L288:
	mov	w0, 1
	str	w0, [sp, 720]
	b	.L290
.L289:
	str	wzr, [sp, 720]
.L290:
	ldr	w0, [sp, 704]
	cmp	w0, 0
	beq	.L291
	ldr	w0, [sp, 328]
	cmp	w0, 0
	beq	.L291
	mov	w0, 1
	str	w0, [sp, 724]
	b	.L292
.L291:
	str	wzr, [sp, 724]
.L292:
	ldr	w0, [sp, 724]
	cmp	w0, 0
	bne	.L293
	mov	w0, 1
	str	w0, [sp, 728]
	b	.L294
.L293:
	str	wzr, [sp, 728]
.L294:
	ldr	w0, [sp, 720]
	cmp	w0, 0
	beq	.L295
	ldr	w0, [sp, 728]
	cmp	w0, 0
	beq	.L295
	mov	w0, 1
	str	w0, [sp, 392]
	b	.L296
.L295:
	str	wzr, [sp, 392]
.L296:
	ldr	w0, [sp, 204]
	cmp	w0, 0
	beq	.L297
	ldr	w0, [sp, 268]
	cmp	w0, 0
	beq	.L297
	mov	w0, 1
	str	w0, [sp, 732]
	b	.L298
.L297:
	str	wzr, [sp, 732]
.L298:
	ldr	w0, [sp, 704]
	cmp	w0, 0
	beq	.L299
	ldr	w0, [sp, 328]
	cmp	w0, 0
	beq	.L299
	mov	w0, 1
	str	w0, [sp, 736]
	b	.L300
.L299:
	str	wzr, [sp, 736]
.L300:
	ldr	w0, [sp, 732]
	cmp	w0, 0
	bne	.L301
	ldr	w0, [sp, 736]
	cmp	w0, 0
	beq	.L302
.L301:
	mov	w0, 1
	str	w0, [sp, 332]
	b	.L303
.L302:
	str	wzr, [sp, 332]
.L303:
	ldr	w0, [sp, 208]
	cmp	w0, 0
	bne	.L304
	ldr	w0, [sp, 272]
	cmp	w0, 0
	beq	.L305
.L304:
	mov	w0, 1
	str	w0, [sp, 744]
	b	.L306
.L305:
	str	wzr, [sp, 744]
.L306:
	ldr	w0, [sp, 208]
	cmp	w0, 0
	beq	.L307
	ldr	w0, [sp, 272]
	cmp	w0, 0
	beq	.L307
	mov	w0, 1
	str	w0, [sp, 748]
	b	.L308
.L307:
	str	wzr, [sp, 748]
.L308:
	ldr	w0, [sp, 748]
	cmp	w0, 0
	bne	.L309
	mov	w0, 1
	str	w0, [sp, 752]
	b	.L310
.L309:
	str	wzr, [sp, 752]
.L310:
	ldr	w0, [sp, 744]
	cmp	w0, 0
	beq	.L311
	ldr	w0, [sp, 752]
	cmp	w0, 0
	beq	.L311
	mov	w0, 1
	str	w0, [sp, 740]
	b	.L312
.L311:
	str	wzr, [sp, 740]
.L312:
	ldr	w0, [sp, 740]
	cmp	w0, 0
	bne	.L313
	ldr	w0, [sp, 332]
	cmp	w0, 0
	beq	.L314
.L313:
	mov	w0, 1
	str	w0, [sp, 756]
	b	.L315
.L314:
	str	wzr, [sp, 756]
.L315:
	ldr	w0, [sp, 740]
	cmp	w0, 0
	beq	.L316
	ldr	w0, [sp, 332]
	cmp	w0, 0
	beq	.L316
	mov	w0, 1
	str	w0, [sp, 760]
	b	.L317
.L316:
	str	wzr, [sp, 760]
.L317:
	ldr	w0, [sp, 760]
	cmp	w0, 0
	bne	.L318
	mov	w0, 1
	str	w0, [sp, 764]
	b	.L319
.L318:
	str	wzr, [sp, 764]
.L319:
	ldr	w0, [sp, 756]
	cmp	w0, 0
	beq	.L320
	ldr	w0, [sp, 764]
	cmp	w0, 0
	beq	.L320
	mov	w0, 1
	str	w0, [sp, 396]
	b	.L321
.L320:
	str	wzr, [sp, 396]
.L321:
	ldr	w0, [sp, 208]
	cmp	w0, 0
	beq	.L322
	ldr	w0, [sp, 272]
	cmp	w0, 0
	beq	.L322
	mov	w0, 1
	str	w0, [sp, 768]
	b	.L323
.L322:
	str	wzr, [sp, 768]
.L323:
	ldr	w0, [sp, 740]
	cmp	w0, 0
	beq	.L324
	ldr	w0, [sp, 332]
	cmp	w0, 0
	beq	.L324
	mov	w0, 1
	str	w0, [sp, 772]
	b	.L325
.L324:
	str	wzr, [sp, 772]
.L325:
	ldr	w0, [sp, 768]
	cmp	w0, 0
	bne	.L326
	ldr	w0, [sp, 772]
	cmp	w0, 0
	beq	.L327
.L326:
	mov	w0, 1
	str	w0, [sp, 336]
	b	.L328
.L327:
	str	wzr, [sp, 336]
.L328:
	ldr	w0, [sp, 212]
	cmp	w0, 0
	bne	.L329
	ldr	w0, [sp, 276]
	cmp	w0, 0
	beq	.L330
.L329:
	mov	w0, 1
	str	w0, [sp, 780]
	b	.L331
.L330:
	str	wzr, [sp, 780]
.L331:
	ldr	w0, [sp, 212]
	cmp	w0, 0
	beq	.L332
	ldr	w0, [sp, 276]
	cmp	w0, 0
	beq	.L332
	mov	w0, 1
	str	w0, [sp, 784]
	b	.L333
.L332:
	str	wzr, [sp, 784]
.L333:
	ldr	w0, [sp, 784]
	cmp	w0, 0
	bne	.L334
	mov	w0, 1
	str	w0, [sp, 788]
	b	.L335
.L334:
	str	wzr, [sp, 788]
.L335:
	ldr	w0, [sp, 780]
	cmp	w0, 0
	beq	.L336
	ldr	w0, [sp, 788]
	cmp	w0, 0
	beq	.L336
	mov	w0, 1
	str	w0, [sp, 776]
	b	.L337
.L336:
	str	wzr, [sp, 776]
.L337:
	ldr	w0, [sp, 776]
	cmp	w0, 0
	bne	.L338
	ldr	w0, [sp, 336]
	cmp	w0, 0
	beq	.L339
.L338:
	mov	w0, 1
	str	w0, [sp, 792]
	b	.L340
.L339:
	str	wzr, [sp, 792]
.L340:
	ldr	w0, [sp, 776]
	cmp	w0, 0
	beq	.L341
	ldr	w0, [sp, 336]
	cmp	w0, 0
	beq	.L341
	mov	w0, 1
	str	w0, [sp, 796]
	b	.L342
.L341:
	str	wzr, [sp, 796]
.L342:
	ldr	w0, [sp, 796]
	cmp	w0, 0
	bne	.L343
	mov	w0, 1
	str	w0, [sp, 800]
	b	.L344
.L343:
	str	wzr, [sp, 800]
.L344:
	ldr	w0, [sp, 792]
	cmp	w0, 0
	beq	.L345
	ldr	w0, [sp, 800]
	cmp	w0, 0
	beq	.L345
	mov	w0, 1
	str	w0, [sp, 400]
	b	.L346
.L345:
	str	wzr, [sp, 400]
.L346:
	ldr	w0, [sp, 212]
	cmp	w0, 0
	beq	.L347
	ldr	w0, [sp, 276]
	cmp	w0, 0
	beq	.L347
	mov	w0, 1
	str	w0, [sp, 804]
	b	.L348
.L347:
	str	wzr, [sp, 804]
.L348:
	ldr	w0, [sp, 776]
	cmp	w0, 0
	beq	.L349
	ldr	w0, [sp, 336]
	cmp	w0, 0
	beq	.L349
	mov	w0, 1
	str	w0, [sp, 808]
	b	.L350
.L349:
	str	wzr, [sp, 808]
.L350:
	ldr	w0, [sp, 804]
	cmp	w0, 0
	bne	.L351
	ldr	w0, [sp, 808]
	cmp	w0, 0
	beq	.L352
.L351:
	mov	w0, 1
	str	w0, [sp, 340]
	b	.L353
.L352:
	str	wzr, [sp, 340]
.L353:
	ldr	w0, [sp, 216]
	cmp	w0, 0
	bne	.L354
	ldr	w0, [sp, 280]
	cmp	w0, 0
	beq	.L355
.L354:
	mov	w0, 1
	str	w0, [sp, 816]
	b	.L356
.L355:
	str	wzr, [sp, 816]
.L356:
	ldr	w0, [sp, 216]
	cmp	w0, 0
	beq	.L357
	ldr	w0, [sp, 280]
	cmp	w0, 0
	beq	.L357
	mov	w0, 1
	str	w0, [sp, 820]
	b	.L358
.L357:
	str	wzr, [sp, 820]
.L358:
	ldr	w0, [sp, 820]
	cmp	w0, 0
	bne	.L359
	mov	w0, 1
	str	w0, [sp, 824]
	b	.L360
.L359:
	str	wzr, [sp, 824]
.L360:
	ldr	w0, [sp, 816]
	cmp	w0, 0
	beq	.L361
	ldr	w0, [sp, 824]
	cmp	w0, 0
	beq	.L361
	mov	w0, 1
	str	w0, [sp, 812]
	b	.L362
.L361:
	str	wzr, [sp, 812]
.L362:
	ldr	w0, [sp, 812]
	cmp	w0, 0
	bne	.L363
	ldr	w0, [sp, 340]
	cmp	w0, 0
	beq	.L364
.L363:
	mov	w0, 1
	str	w0, [sp, 828]
	b	.L365
.L364:
	str	wzr, [sp, 828]
.L365:
	ldr	w0, [sp, 812]
	cmp	w0, 0
	beq	.L366
	ldr	w0, [sp, 340]
	cmp	w0, 0
	beq	.L366
	mov	w0, 1
	str	w0, [sp, 832]
	b	.L367
.L366:
	str	wzr, [sp, 832]
.L367:
	ldr	w0, [sp, 832]
	cmp	w0, 0
	bne	.L368
	mov	w0, 1
	str	w0, [sp, 836]
	b	.L369
.L368:
	str	wzr, [sp, 836]
.L369:
	ldr	w0, [sp, 828]
	cmp	w0, 0
	beq	.L370
	ldr	w0, [sp, 836]
	cmp	w0, 0
	beq	.L370
	mov	w0, 1
	str	w0, [sp, 404]
	b	.L371
.L370:
	str	wzr, [sp, 404]
.L371:
	ldr	w0, [sp, 216]
	cmp	w0, 0
	beq	.L372
	ldr	w0, [sp, 280]
	cmp	w0, 0
	beq	.L372
	mov	w0, 1
	str	w0, [sp, 840]
	b	.L373
.L372:
	str	wzr, [sp, 840]
.L373:
	ldr	w0, [sp, 812]
	cmp	w0, 0
	beq	.L374
	ldr	w0, [sp, 340]
	cmp	w0, 0
	beq	.L374
	mov	w0, 1
	str	w0, [sp, 844]
	b	.L375
.L374:
	str	wzr, [sp, 844]
.L375:
	ldr	w0, [sp, 840]
	cmp	w0, 0
	bne	.L376
	ldr	w0, [sp, 844]
	cmp	w0, 0
	beq	.L377
.L376:
	mov	w0, 1
	str	w0, [sp, 344]
	b	.L378
.L377:
	str	wzr, [sp, 344]
.L378:
	ldr	w0, [sp, 220]
	cmp	w0, 0
	bne	.L379
	ldr	w0, [sp, 284]
	cmp	w0, 0
	beq	.L380
.L379:
	mov	w0, 1
	str	w0, [sp, 852]
	b	.L381
.L380:
	str	wzr, [sp, 852]
.L381:
	ldr	w0, [sp, 220]
	cmp	w0, 0
	beq	.L382
	ldr	w0, [sp, 284]
	cmp	w0, 0
	beq	.L382
	mov	w0, 1
	str	w0, [sp, 856]
	b	.L383
.L382:
	str	wzr, [sp, 856]
.L383:
	ldr	w0, [sp, 856]
	cmp	w0, 0
	bne	.L384
	mov	w0, 1
	str	w0, [sp, 860]
	b	.L385
.L384:
	str	wzr, [sp, 860]
.L385:
	ldr	w0, [sp, 852]
	cmp	w0, 0
	beq	.L386
	ldr	w0, [sp, 860]
	cmp	w0, 0
	beq	.L386
	mov	w0, 1
	str	w0, [sp, 848]
	b	.L387
.L386:
	str	wzr, [sp, 848]
.L387:
	ldr	w0, [sp, 848]
	cmp	w0, 0
	bne	.L388
	ldr	w0, [sp, 344]
	cmp	w0, 0
	beq	.L389
.L388:
	mov	w0, 1
	str	w0, [sp, 864]
	b	.L390
.L389:
	str	wzr, [sp, 864]
.L390:
	ldr	w0, [sp, 848]
	cmp	w0, 0
	beq	.L391
	ldr	w0, [sp, 344]
	cmp	w0, 0
	beq	.L391
	mov	w0, 1
	str	w0, [sp, 868]
	b	.L392
.L391:
	str	wzr, [sp, 868]
.L392:
	ldr	w0, [sp, 868]
	cmp	w0, 0
	bne	.L393
	mov	w0, 1
	str	w0, [sp, 872]
	b	.L394
.L393:
	str	wzr, [sp, 872]
.L394:
	ldr	w0, [sp, 864]
	cmp	w0, 0
	beq	.L395
	ldr	w0, [sp, 872]
	cmp	w0, 0
	beq	.L395
	mov	w0, 1
	str	w0, [sp, 408]
	b	.L396
.L395:
	str	wzr, [sp, 408]
.L396:
	ldr	w0, [sp, 220]
	cmp	w0, 0
	beq	.L397
	ldr	w0, [sp, 284]
	cmp	w0, 0
	beq	.L397
	mov	w0, 1
	str	w0, [sp, 876]
	b	.L398
.L397:
	str	wzr, [sp, 876]
.L398:
	ldr	w0, [sp, 848]
	cmp	w0, 0
	beq	.L399
	ldr	w0, [sp, 344]
	cmp	w0, 0
	beq	.L399
	mov	w0, 1
	str	w0, [sp, 880]
	b	.L400
.L399:
	str	wzr, [sp, 880]
.L400:
	ldr	w0, [sp, 876]
	cmp	w0, 0
	bne	.L401
	ldr	w0, [sp, 880]
	cmp	w0, 0
	beq	.L402
.L401:
	mov	w0, 1
	str	w0, [sp, 348]
	b	.L403
.L402:
	str	wzr, [sp, 348]
.L403:
	ldr	w0, [sp, 224]
	cmp	w0, 0
	bne	.L404
	ldr	w0, [sp, 288]
	cmp	w0, 0
	beq	.L405
.L404:
	mov	w0, 1
	str	w0, [sp, 888]
	b	.L406
.L405:
	str	wzr, [sp, 888]
.L406:
	ldr	w0, [sp, 224]
	cmp	w0, 0
	beq	.L407
	ldr	w0, [sp, 288]
	cmp	w0, 0
	beq	.L407
	mov	w0, 1
	str	w0, [sp, 892]
	b	.L408
.L407:
	str	wzr, [sp, 892]
.L408:
	ldr	w0, [sp, 892]
	cmp	w0, 0
	bne	.L409
	mov	w0, 1
	str	w0, [sp, 896]
	b	.L410
.L409:
	str	wzr, [sp, 896]
.L410:
	ldr	w0, [sp, 888]
	cmp	w0, 0
	beq	.L411
	ldr	w0, [sp, 896]
	cmp	w0, 0
	beq	.L411
	mov	w0, 1
	str	w0, [sp, 884]
	b	.L412
.L411:
	str	wzr, [sp, 884]
.L412:
	ldr	w0, [sp, 884]
	cmp	w0, 0
	bne	.L413
	ldr	w0, [sp, 348]
	cmp	w0, 0
	beq	.L414
.L413:
	mov	w0, 1
	str	w0, [sp, 900]
	b	.L415
.L414:
	str	wzr, [sp, 900]
.L415:
	ldr	w0, [sp, 884]
	cmp	w0, 0
	beq	.L416
	ldr	w0, [sp, 348]
	cmp	w0, 0
	beq	.L416
	mov	w0, 1
	str	w0, [sp, 904]
	b	.L417
.L416:
	str	wzr, [sp, 904]
.L417:
	ldr	w0, [sp, 904]
	cmp	w0, 0
	bne	.L418
	mov	w0, 1
	str	w0, [sp, 908]
	b	.L419
.L418:
	str	wzr, [sp, 908]
.L419:
	ldr	w0, [sp, 900]
	cmp	w0, 0
	beq	.L420
	ldr	w0, [sp, 908]
	cmp	w0, 0
	beq	.L420
	mov	w0, 1
	str	w0, [sp, 412]
	b	.L421
.L420:
	str	wzr, [sp, 412]
.L421:
	ldr	w0, [sp, 224]
	cmp	w0, 0
	beq	.L422
	ldr	w0, [sp, 288]
	cmp	w0, 0
	beq	.L422
	mov	w0, 1
	str	w0, [sp, 912]
	b	.L423
.L422:
	str	wzr, [sp, 912]
.L423:
	ldr	w0, [sp, 884]
	cmp	w0, 0
	beq	.L424
	ldr	w0, [sp, 348]
	cmp	w0, 0
	beq	.L424
	mov	w0, 1
	str	w0, [sp, 916]
	b	.L425
.L424:
	str	wzr, [sp, 916]
.L425:
	ldr	w0, [sp, 912]
	cmp	w0, 0
	bne	.L426
	ldr	w0, [sp, 916]
	cmp	w0, 0
	beq	.L427
.L426:
	mov	w0, 1
	str	w0, [sp, 352]
	b	.L428
.L427:
	str	wzr, [sp, 352]
.L428:
	ldr	w0, [sp, 228]
	cmp	w0, 0
	bne	.L429
	ldr	w0, [sp, 292]
	cmp	w0, 0
	beq	.L430
.L429:
	mov	w0, 1
	str	w0, [sp, 924]
	b	.L431
.L430:
	str	wzr, [sp, 924]
.L431:
	ldr	w0, [sp, 228]
	cmp	w0, 0
	beq	.L432
	ldr	w0, [sp, 292]
	cmp	w0, 0
	beq	.L432
	mov	w0, 1
	str	w0, [sp, 928]
	b	.L433
.L432:
	str	wzr, [sp, 928]
.L433:
	ldr	w0, [sp, 928]
	cmp	w0, 0
	bne	.L434
	mov	w0, 1
	str	w0, [sp, 932]
	b	.L435
.L434:
	str	wzr, [sp, 932]
.L435:
	ldr	w0, [sp, 924]
	cmp	w0, 0
	beq	.L436
	ldr	w0, [sp, 932]
	cmp	w0, 0
	beq	.L436
	mov	w0, 1
	str	w0, [sp, 920]
	b	.L437
.L436:
	str	wzr, [sp, 920]
.L437:
	ldr	w0, [sp, 920]
	cmp	w0, 0
	bne	.L438
	ldr	w0, [sp, 352]
	cmp	w0, 0
	beq	.L439
.L438:
	mov	w0, 1
	str	w0, [sp, 936]
	b	.L440
.L439:
	str	wzr, [sp, 936]
.L440:
	ldr	w0, [sp, 920]
	cmp	w0, 0
	beq	.L441
	ldr	w0, [sp, 352]
	cmp	w0, 0
	beq	.L441
	mov	w0, 1
	str	w0, [sp, 940]
	b	.L442
.L441:
	str	wzr, [sp, 940]
.L442:
	ldr	w0, [sp, 940]
	cmp	w0, 0
	bne	.L443
	mov	w0, 1
	str	w0, [sp, 944]
	b	.L444
.L443:
	str	wzr, [sp, 944]
.L444:
	ldr	w0, [sp, 936]
	cmp	w0, 0
	beq	.L445
	ldr	w0, [sp, 944]
	cmp	w0, 0
	beq	.L445
	mov	w0, 1
	str	w0, [sp, 416]
	b	.L446
.L445:
	str	wzr, [sp, 416]
.L446:
	ldr	w0, [sp, 228]
	cmp	w0, 0
	beq	.L447
	ldr	w0, [sp, 292]
	cmp	w0, 0
	beq	.L447
	mov	w0, 1
	str	w0, [sp, 948]
	b	.L448
.L447:
	str	wzr, [sp, 948]
.L448:
	ldr	w0, [sp, 920]
	cmp	w0, 0
	beq	.L449
	ldr	w0, [sp, 352]
	cmp	w0, 0
	beq	.L449
	mov	w0, 1
	str	w0, [sp, 952]
	b	.L450
.L449:
	str	wzr, [sp, 952]
.L450:
	ldr	w0, [sp, 948]
	cmp	w0, 0
	bne	.L451
	ldr	w0, [sp, 952]
	cmp	w0, 0
	beq	.L452
.L451:
	mov	w0, 1
	str	w0, [sp, 356]
	b	.L453
.L452:
	str	wzr, [sp, 356]
.L453:
	ldr	w0, [sp, 232]
	cmp	w0, 0
	bne	.L454
	ldr	w0, [sp, 296]
	cmp	w0, 0
	beq	.L455
.L454:
	mov	w0, 1
	str	w0, [sp, 960]
	b	.L456
.L455:
	str	wzr, [sp, 960]
.L456:
	ldr	w0, [sp, 232]
	cmp	w0, 0
	beq	.L457
	ldr	w0, [sp, 296]
	cmp	w0, 0
	beq	.L457
	mov	w0, 1
	str	w0, [sp, 964]
	b	.L458
.L457:
	str	wzr, [sp, 964]
.L458:
	ldr	w0, [sp, 964]
	cmp	w0, 0
	bne	.L459
	mov	w0, 1
	str	w0, [sp, 968]
	b	.L460
.L459:
	str	wzr, [sp, 968]
.L460:
	ldr	w0, [sp, 960]
	cmp	w0, 0
	beq	.L461
	ldr	w0, [sp, 968]
	cmp	w0, 0
	beq	.L461
	mov	w0, 1
	str	w0, [sp, 956]
	b	.L462
.L461:
	str	wzr, [sp, 956]
.L462:
	ldr	w0, [sp, 956]
	cmp	w0, 0
	bne	.L463
	ldr	w0, [sp, 356]
	cmp	w0, 0
	beq	.L464
.L463:
	mov	w0, 1
	str	w0, [sp, 972]
	b	.L465
.L464:
	str	wzr, [sp, 972]
.L465:
	ldr	w0, [sp, 956]
	cmp	w0, 0
	beq	.L466
	ldr	w0, [sp, 356]
	cmp	w0, 0
	beq	.L466
	mov	w0, 1
	str	w0, [sp, 976]
	b	.L467
.L466:
	str	wzr, [sp, 976]
.L467:
	ldr	w0, [sp, 976]
	cmp	w0, 0
	bne	.L468
	mov	w0, 1
	str	w0, [sp, 980]
	b	.L469
.L468:
	str	wzr, [sp, 980]
.L469:
	ldr	w0, [sp, 972]
	cmp	w0, 0
	beq	.L470
	ldr	w0, [sp, 980]
	cmp	w0, 0
	beq	.L470
	mov	w0, 1
	str	w0, [sp, 420]
	b	.L471
.L470:
	str	wzr, [sp, 420]
.L471:
	ldr	w0, [sp, 232]
	cmp	w0, 0
	beq	.L472
	ldr	w0, [sp, 296]
	cmp	w0, 0
	beq	.L472
	mov	w0, 1
	str	w0, [sp, 984]
	b	.L473
.L472:
	str	wzr, [sp, 984]
.L473:
	ldr	w0, [sp, 956]
	cmp	w0, 0
	beq	.L474
	ldr	w0, [sp, 356]
	cmp	w0, 0
	beq	.L474
	mov	w0, 1
	str	w0, [sp, 988]
	b	.L475
.L474:
	str	wzr, [sp, 988]
.L475:
	ldr	w0, [sp, 984]
	cmp	w0, 0
	bne	.L476
	ldr	w0, [sp, 988]
	cmp	w0, 0
	beq	.L477
.L476:
	mov	w0, 1
	str	w0, [sp, 4424]
	b	.L478
.L477:
	str	wzr, [sp, 4424]
.L478:
	str	wzr, [sp, 4428]
	ldr	w0, [sp, 4428]
	lsl	w0, w0, 1
	ldr	w1, [sp, 420]
	add	w0, w1, w0
	str	w0, [sp, 4428]
	ldr	w0, [sp, 4428]
	lsl	w0, w0, 1
	ldr	w1, [sp, 416]
	add	w0, w1, w0
	str	w0, [sp, 4428]
	ldr	w0, [sp, 4428]
	lsl	w0, w0, 1
	ldr	w1, [sp, 412]
	add	w0, w1, w0
	str	w0, [sp, 4428]
	ldr	w0, [sp, 4428]
	lsl	w0, w0, 1
	ldr	w1, [sp, 408]
	add	w0, w1, w0
	str	w0, [sp, 4428]
	ldr	w0, [sp, 4428]
	lsl	w0, w0, 1
	ldr	w1, [sp, 404]
	add	w0, w1, w0
	str	w0, [sp, 4428]
	ldr	w0, [sp, 4428]
	lsl	w0, w0, 1
	ldr	w1, [sp, 400]
	add	w0, w1, w0
	str	w0, [sp, 4428]
	ldr	w0, [sp, 4428]
	lsl	w0, w0, 1
	ldr	w1, [sp, 396]
	add	w0, w1, w0
	str	w0, [sp, 4428]
	ldr	w0, [sp, 4428]
	lsl	w0, w0, 1
	ldr	w1, [sp, 392]
	add	w0, w1, w0
	str	w0, [sp, 4428]
	ldr	w0, [sp, 4428]
	lsl	w0, w0, 1
	ldr	w1, [sp, 388]
	add	w0, w1, w0
	str	w0, [sp, 4428]
	ldr	w0, [sp, 4428]
	lsl	w0, w0, 1
	ldr	w1, [sp, 384]
	add	w0, w1, w0
	str	w0, [sp, 4428]
	ldr	w0, [sp, 4428]
	lsl	w0, w0, 1
	ldr	w1, [sp, 380]
	add	w0, w1, w0
	str	w0, [sp, 4428]
	ldr	w0, [sp, 4428]
	lsl	w0, w0, 1
	ldr	w1, [sp, 376]
	add	w0, w1, w0
	str	w0, [sp, 4428]
	ldr	w0, [sp, 4428]
	lsl	w0, w0, 1
	ldr	w1, [sp, 372]
	add	w0, w1, w0
	str	w0, [sp, 4428]
	ldr	w0, [sp, 4428]
	lsl	w0, w0, 1
	ldr	w1, [sp, 368]
	add	w0, w1, w0
	str	w0, [sp, 4428]
	ldr	w0, [sp, 4428]
	lsl	w0, w0, 1
	ldr	w1, [sp, 364]
	add	w0, w1, w0
	str	w0, [sp, 4428]
	ldr	w0, [sp, 4428]
	lsl	w0, w0, 1
	ldr	w1, [sp, 360]
	add	w0, w1, w0
	str	w0, [sp, 4428]
	ldr	w0, [sp, 28]
	str	w0, [sp, 4432]
	ldr	w0, [sp, 4432]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 992]
	ldr	w0, [sp, 992]
	cmp	w0, 0
	bge	.L479
	ldr	w0, [sp, 992]
	neg	w0, w0
	str	w0, [sp, 992]
.L479:
	ldr	w0, [sp, 4432]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4432]
	ldr	w0, [sp, 4432]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 996]
	ldr	w0, [sp, 996]
	cmp	w0, 0
	bge	.L480
	ldr	w0, [sp, 996]
	neg	w0, w0
	str	w0, [sp, 996]
.L480:
	ldr	w0, [sp, 4432]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4432]
	ldr	w0, [sp, 4432]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1000]
	ldr	w0, [sp, 1000]
	cmp	w0, 0
	bge	.L481
	ldr	w0, [sp, 1000]
	neg	w0, w0
	str	w0, [sp, 1000]
.L481:
	ldr	w0, [sp, 4432]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4432]
	ldr	w0, [sp, 4432]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1004]
	ldr	w0, [sp, 1004]
	cmp	w0, 0
	bge	.L482
	ldr	w0, [sp, 1004]
	neg	w0, w0
	str	w0, [sp, 1004]
.L482:
	ldr	w0, [sp, 4432]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4432]
	ldr	w0, [sp, 4432]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1008]
	ldr	w0, [sp, 1008]
	cmp	w0, 0
	bge	.L483
	ldr	w0, [sp, 1008]
	neg	w0, w0
	str	w0, [sp, 1008]
.L483:
	ldr	w0, [sp, 4432]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4432]
	ldr	w0, [sp, 4432]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1012]
	ldr	w0, [sp, 1012]
	cmp	w0, 0
	bge	.L484
	ldr	w0, [sp, 1012]
	neg	w0, w0
	str	w0, [sp, 1012]
.L484:
	ldr	w0, [sp, 4432]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4432]
	ldr	w0, [sp, 4432]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1016]
	ldr	w0, [sp, 1016]
	cmp	w0, 0
	bge	.L485
	ldr	w0, [sp, 1016]
	neg	w0, w0
	str	w0, [sp, 1016]
.L485:
	ldr	w0, [sp, 4432]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4432]
	ldr	w0, [sp, 4432]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1020]
	ldr	w0, [sp, 1020]
	cmp	w0, 0
	bge	.L486
	ldr	w0, [sp, 1020]
	neg	w0, w0
	str	w0, [sp, 1020]
.L486:
	ldr	w0, [sp, 4432]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4432]
	ldr	w0, [sp, 4432]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1024]
	ldr	w0, [sp, 1024]
	cmp	w0, 0
	bge	.L487
	ldr	w0, [sp, 1024]
	neg	w0, w0
	str	w0, [sp, 1024]
.L487:
	ldr	w0, [sp, 4432]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4432]
	ldr	w0, [sp, 4432]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1028]
	ldr	w0, [sp, 1028]
	cmp	w0, 0
	bge	.L488
	ldr	w0, [sp, 1028]
	neg	w0, w0
	str	w0, [sp, 1028]
.L488:
	ldr	w0, [sp, 4432]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4432]
	ldr	w0, [sp, 4432]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1032]
	ldr	w0, [sp, 1032]
	cmp	w0, 0
	bge	.L489
	ldr	w0, [sp, 1032]
	neg	w0, w0
	str	w0, [sp, 1032]
.L489:
	ldr	w0, [sp, 4432]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4432]
	ldr	w0, [sp, 4432]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1036]
	ldr	w0, [sp, 1036]
	cmp	w0, 0
	bge	.L490
	ldr	w0, [sp, 1036]
	neg	w0, w0
	str	w0, [sp, 1036]
.L490:
	ldr	w0, [sp, 4432]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4432]
	ldr	w0, [sp, 4432]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1040]
	ldr	w0, [sp, 1040]
	cmp	w0, 0
	bge	.L491
	ldr	w0, [sp, 1040]
	neg	w0, w0
	str	w0, [sp, 1040]
.L491:
	ldr	w0, [sp, 4432]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4432]
	ldr	w0, [sp, 4432]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1044]
	ldr	w0, [sp, 1044]
	cmp	w0, 0
	bge	.L492
	ldr	w0, [sp, 1044]
	neg	w0, w0
	str	w0, [sp, 1044]
.L492:
	ldr	w0, [sp, 4432]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4432]
	ldr	w0, [sp, 4432]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1048]
	ldr	w0, [sp, 1048]
	cmp	w0, 0
	bge	.L493
	ldr	w0, [sp, 1048]
	neg	w0, w0
	str	w0, [sp, 1048]
.L493:
	ldr	w0, [sp, 4432]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4432]
	ldr	w0, [sp, 4432]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1052]
	ldr	w0, [sp, 1052]
	cmp	w0, 0
	bge	.L494
	ldr	w0, [sp, 1052]
	neg	w0, w0
	str	w0, [sp, 1052]
.L494:
	ldr	w0, [sp, 4432]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4432]
	ldr	w0, [sp, 4428]
	str	w0, [sp, 4436]
	ldr	w0, [sp, 4436]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1056]
	ldr	w0, [sp, 1056]
	cmp	w0, 0
	bge	.L495
	ldr	w0, [sp, 1056]
	neg	w0, w0
	str	w0, [sp, 1056]
.L495:
	ldr	w0, [sp, 4436]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4436]
	ldr	w0, [sp, 4436]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1060]
	ldr	w0, [sp, 1060]
	cmp	w0, 0
	bge	.L496
	ldr	w0, [sp, 1060]
	neg	w0, w0
	str	w0, [sp, 1060]
.L496:
	ldr	w0, [sp, 4436]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4436]
	ldr	w0, [sp, 4436]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1064]
	ldr	w0, [sp, 1064]
	cmp	w0, 0
	bge	.L497
	ldr	w0, [sp, 1064]
	neg	w0, w0
	str	w0, [sp, 1064]
.L497:
	ldr	w0, [sp, 4436]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4436]
	ldr	w0, [sp, 4436]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1068]
	ldr	w0, [sp, 1068]
	cmp	w0, 0
	bge	.L498
	ldr	w0, [sp, 1068]
	neg	w0, w0
	str	w0, [sp, 1068]
.L498:
	ldr	w0, [sp, 4436]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4436]
	ldr	w0, [sp, 4436]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1072]
	ldr	w0, [sp, 1072]
	cmp	w0, 0
	bge	.L499
	ldr	w0, [sp, 1072]
	neg	w0, w0
	str	w0, [sp, 1072]
.L499:
	ldr	w0, [sp, 4436]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4436]
	ldr	w0, [sp, 4436]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1076]
	ldr	w0, [sp, 1076]
	cmp	w0, 0
	bge	.L500
	ldr	w0, [sp, 1076]
	neg	w0, w0
	str	w0, [sp, 1076]
.L500:
	ldr	w0, [sp, 4436]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4436]
	ldr	w0, [sp, 4436]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1080]
	ldr	w0, [sp, 1080]
	cmp	w0, 0
	bge	.L501
	ldr	w0, [sp, 1080]
	neg	w0, w0
	str	w0, [sp, 1080]
.L501:
	ldr	w0, [sp, 4436]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4436]
	ldr	w0, [sp, 4436]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1084]
	ldr	w0, [sp, 1084]
	cmp	w0, 0
	bge	.L502
	ldr	w0, [sp, 1084]
	neg	w0, w0
	str	w0, [sp, 1084]
.L502:
	ldr	w0, [sp, 4436]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4436]
	ldr	w0, [sp, 4436]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1088]
	ldr	w0, [sp, 1088]
	cmp	w0, 0
	bge	.L503
	ldr	w0, [sp, 1088]
	neg	w0, w0
	str	w0, [sp, 1088]
.L503:
	ldr	w0, [sp, 4436]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4436]
	ldr	w0, [sp, 4436]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1092]
	ldr	w0, [sp, 1092]
	cmp	w0, 0
	bge	.L504
	ldr	w0, [sp, 1092]
	neg	w0, w0
	str	w0, [sp, 1092]
.L504:
	ldr	w0, [sp, 4436]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4436]
	ldr	w0, [sp, 4436]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1096]
	ldr	w0, [sp, 1096]
	cmp	w0, 0
	bge	.L505
	ldr	w0, [sp, 1096]
	neg	w0, w0
	str	w0, [sp, 1096]
.L505:
	ldr	w0, [sp, 4436]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4436]
	ldr	w0, [sp, 4436]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1100]
	ldr	w0, [sp, 1100]
	cmp	w0, 0
	bge	.L506
	ldr	w0, [sp, 1100]
	neg	w0, w0
	str	w0, [sp, 1100]
.L506:
	ldr	w0, [sp, 4436]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4436]
	ldr	w0, [sp, 4436]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1104]
	ldr	w0, [sp, 1104]
	cmp	w0, 0
	bge	.L507
	ldr	w0, [sp, 1104]
	neg	w0, w0
	str	w0, [sp, 1104]
.L507:
	ldr	w0, [sp, 4436]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4436]
	ldr	w0, [sp, 4436]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1108]
	ldr	w0, [sp, 1108]
	cmp	w0, 0
	bge	.L508
	ldr	w0, [sp, 1108]
	neg	w0, w0
	str	w0, [sp, 1108]
.L508:
	ldr	w0, [sp, 4436]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4436]
	ldr	w0, [sp, 4436]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1112]
	ldr	w0, [sp, 1112]
	cmp	w0, 0
	bge	.L509
	ldr	w0, [sp, 1112]
	neg	w0, w0
	str	w0, [sp, 1112]
.L509:
	ldr	w0, [sp, 4436]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4436]
	ldr	w0, [sp, 4436]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1116]
	ldr	w0, [sp, 1116]
	cmp	w0, 0
	bge	.L510
	ldr	w0, [sp, 1116]
	neg	w0, w0
	str	w0, [sp, 1116]
.L510:
	ldr	w0, [sp, 4436]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4436]
	ldr	w0, [sp, 992]
	cmp	w0, 0
	bne	.L511
	ldr	w0, [sp, 1056]
	cmp	w0, 0
	beq	.L512
.L511:
	mov	w0, 1
	str	w0, [sp, 1248]
	b	.L513
.L512:
	str	wzr, [sp, 1248]
.L513:
	ldr	w0, [sp, 992]
	cmp	w0, 0
	beq	.L514
	ldr	w0, [sp, 1056]
	cmp	w0, 0
	beq	.L514
	mov	w0, 1
	str	w0, [sp, 1252]
	b	.L515
.L514:
	str	wzr, [sp, 1252]
.L515:
	ldr	w0, [sp, 1252]
	cmp	w0, 0
	bne	.L516
	mov	w0, 1
	str	w0, [sp, 1256]
	b	.L517
.L516:
	str	wzr, [sp, 1256]
.L517:
	ldr	w0, [sp, 1248]
	cmp	w0, 0
	beq	.L518
	ldr	w0, [sp, 1256]
	cmp	w0, 0
	beq	.L518
	mov	w0, 1
	str	w0, [sp, 1244]
	b	.L519
.L518:
	str	wzr, [sp, 1244]
.L519:
	ldr	w0, [sp, 1244]
	cmp	w0, 0
	beq	.L520
	mov	w0, 1
	str	w0, [sp, 1260]
	b	.L521
.L520:
	str	wzr, [sp, 1260]
.L521:
	str	wzr, [sp, 4440]
	ldr	w0, [sp, 4440]
	cmp	w0, 0
	bne	.L522
	mov	w0, 1
	str	w0, [sp, 1264]
	b	.L523
.L522:
	str	wzr, [sp, 1264]
.L523:
	ldr	w0, [sp, 1260]
	cmp	w0, 0
	beq	.L524
	ldr	w0, [sp, 1264]
	cmp	w0, 0
	beq	.L524
	mov	w0, 1
	str	w0, [sp, 1180]
	b	.L525
.L524:
	str	wzr, [sp, 1180]
.L525:
	ldr	w0, [sp, 992]
	cmp	w0, 0
	beq	.L526
	ldr	w0, [sp, 1056]
	cmp	w0, 0
	beq	.L526
	mov	w0, 1
	str	w0, [sp, 1268]
	b	.L2236
.L526:
	str	wzr, [sp, 1268]
.L2236:
	str	wzr, [sp, 4444]
	ldr	w0, [sp, 1268]
	cmp	w0, 0
	bne	.L528
	ldr	w0, [sp, 4444]
	cmp	w0, 0
	beq	.L529
.L528:
	mov	w0, 1
	str	w0, [sp, 1120]
	b	.L530
.L529:
	str	wzr, [sp, 1120]
.L530:
	ldr	w0, [sp, 996]
	cmp	w0, 0
	bne	.L531
	ldr	w0, [sp, 1060]
	cmp	w0, 0
	beq	.L532
.L531:
	mov	w0, 1
	str	w0, [sp, 1276]
	b	.L533
.L532:
	str	wzr, [sp, 1276]
.L533:
	ldr	w0, [sp, 996]
	cmp	w0, 0
	beq	.L534
	ldr	w0, [sp, 1060]
	cmp	w0, 0
	beq	.L534
	mov	w0, 1
	str	w0, [sp, 1280]
	b	.L535
.L534:
	str	wzr, [sp, 1280]
.L535:
	ldr	w0, [sp, 1280]
	cmp	w0, 0
	bne	.L536
	mov	w0, 1
	str	w0, [sp, 1284]
	b	.L537
.L536:
	str	wzr, [sp, 1284]
.L537:
	ldr	w0, [sp, 1276]
	cmp	w0, 0
	beq	.L538
	ldr	w0, [sp, 1284]
	cmp	w0, 0
	beq	.L538
	mov	w0, 1
	str	w0, [sp, 1272]
	b	.L539
.L538:
	str	wzr, [sp, 1272]
.L539:
	ldr	w0, [sp, 1272]
	cmp	w0, 0
	bne	.L540
	ldr	w0, [sp, 1120]
	cmp	w0, 0
	beq	.L541
.L540:
	mov	w0, 1
	str	w0, [sp, 1288]
	b	.L542
.L541:
	str	wzr, [sp, 1288]
.L542:
	ldr	w0, [sp, 1272]
	cmp	w0, 0
	beq	.L543
	ldr	w0, [sp, 1120]
	cmp	w0, 0
	beq	.L543
	mov	w0, 1
	str	w0, [sp, 1292]
	b	.L544
.L543:
	str	wzr, [sp, 1292]
.L544:
	ldr	w0, [sp, 1292]
	cmp	w0, 0
	bne	.L545
	mov	w0, 1
	str	w0, [sp, 1296]
	b	.L546
.L545:
	str	wzr, [sp, 1296]
.L546:
	ldr	w0, [sp, 1288]
	cmp	w0, 0
	beq	.L547
	ldr	w0, [sp, 1296]
	cmp	w0, 0
	beq	.L547
	mov	w0, 1
	str	w0, [sp, 1184]
	b	.L548
.L547:
	str	wzr, [sp, 1184]
.L548:
	ldr	w0, [sp, 996]
	cmp	w0, 0
	beq	.L549
	ldr	w0, [sp, 1060]
	cmp	w0, 0
	beq	.L549
	mov	w0, 1
	str	w0, [sp, 1300]
	b	.L550
.L549:
	str	wzr, [sp, 1300]
.L550:
	ldr	w0, [sp, 1272]
	cmp	w0, 0
	beq	.L551
	ldr	w0, [sp, 1120]
	cmp	w0, 0
	beq	.L551
	mov	w0, 1
	str	w0, [sp, 1304]
	b	.L552
.L551:
	str	wzr, [sp, 1304]
.L552:
	ldr	w0, [sp, 1300]
	cmp	w0, 0
	bne	.L553
	ldr	w0, [sp, 1304]
	cmp	w0, 0
	beq	.L554
.L553:
	mov	w0, 1
	str	w0, [sp, 1124]
	b	.L555
.L554:
	str	wzr, [sp, 1124]
.L555:
	ldr	w0, [sp, 1000]
	cmp	w0, 0
	bne	.L556
	ldr	w0, [sp, 1064]
	cmp	w0, 0
	beq	.L557
.L556:
	mov	w0, 1
	str	w0, [sp, 1312]
	b	.L558
.L557:
	str	wzr, [sp, 1312]
.L558:
	ldr	w0, [sp, 1000]
	cmp	w0, 0
	beq	.L559
	ldr	w0, [sp, 1064]
	cmp	w0, 0
	beq	.L559
	mov	w0, 1
	str	w0, [sp, 1316]
	b	.L560
.L559:
	str	wzr, [sp, 1316]
.L560:
	ldr	w0, [sp, 1316]
	cmp	w0, 0
	bne	.L561
	mov	w0, 1
	str	w0, [sp, 1320]
	b	.L562
.L561:
	str	wzr, [sp, 1320]
.L562:
	ldr	w0, [sp, 1312]
	cmp	w0, 0
	beq	.L563
	ldr	w0, [sp, 1320]
	cmp	w0, 0
	beq	.L563
	mov	w0, 1
	str	w0, [sp, 1308]
	b	.L564
.L563:
	str	wzr, [sp, 1308]
.L564:
	ldr	w0, [sp, 1308]
	cmp	w0, 0
	bne	.L565
	ldr	w0, [sp, 1124]
	cmp	w0, 0
	beq	.L566
.L565:
	mov	w0, 1
	str	w0, [sp, 1324]
	b	.L567
.L566:
	str	wzr, [sp, 1324]
.L567:
	ldr	w0, [sp, 1308]
	cmp	w0, 0
	beq	.L568
	ldr	w0, [sp, 1124]
	cmp	w0, 0
	beq	.L568
	mov	w0, 1
	str	w0, [sp, 1328]
	b	.L569
.L568:
	str	wzr, [sp, 1328]
.L569:
	ldr	w0, [sp, 1328]
	cmp	w0, 0
	bne	.L570
	mov	w0, 1
	str	w0, [sp, 1332]
	b	.L571
.L570:
	str	wzr, [sp, 1332]
.L571:
	ldr	w0, [sp, 1324]
	cmp	w0, 0
	beq	.L572
	ldr	w0, [sp, 1332]
	cmp	w0, 0
	beq	.L572
	mov	w0, 1
	str	w0, [sp, 1188]
	b	.L573
.L572:
	str	wzr, [sp, 1188]
.L573:
	ldr	w0, [sp, 1000]
	cmp	w0, 0
	beq	.L574
	ldr	w0, [sp, 1064]
	cmp	w0, 0
	beq	.L574
	mov	w0, 1
	str	w0, [sp, 1336]
	b	.L575
.L574:
	str	wzr, [sp, 1336]
.L575:
	ldr	w0, [sp, 1308]
	cmp	w0, 0
	beq	.L576
	ldr	w0, [sp, 1124]
	cmp	w0, 0
	beq	.L576
	mov	w0, 1
	str	w0, [sp, 1340]
	b	.L577
.L576:
	str	wzr, [sp, 1340]
.L577:
	ldr	w0, [sp, 1336]
	cmp	w0, 0
	bne	.L578
	ldr	w0, [sp, 1340]
	cmp	w0, 0
	beq	.L579
.L578:
	mov	w0, 1
	str	w0, [sp, 1128]
	b	.L580
.L579:
	str	wzr, [sp, 1128]
.L580:
	ldr	w0, [sp, 1004]
	cmp	w0, 0
	bne	.L581
	ldr	w0, [sp, 1068]
	cmp	w0, 0
	beq	.L582
.L581:
	mov	w0, 1
	str	w0, [sp, 1348]
	b	.L583
.L582:
	str	wzr, [sp, 1348]
.L583:
	ldr	w0, [sp, 1004]
	cmp	w0, 0
	beq	.L584
	ldr	w0, [sp, 1068]
	cmp	w0, 0
	beq	.L584
	mov	w0, 1
	str	w0, [sp, 1352]
	b	.L585
.L584:
	str	wzr, [sp, 1352]
.L585:
	ldr	w0, [sp, 1352]
	cmp	w0, 0
	bne	.L586
	mov	w0, 1
	str	w0, [sp, 1356]
	b	.L587
.L586:
	str	wzr, [sp, 1356]
.L587:
	ldr	w0, [sp, 1348]
	cmp	w0, 0
	beq	.L588
	ldr	w0, [sp, 1356]
	cmp	w0, 0
	beq	.L588
	mov	w0, 1
	str	w0, [sp, 1344]
	b	.L589
.L588:
	str	wzr, [sp, 1344]
.L589:
	ldr	w0, [sp, 1344]
	cmp	w0, 0
	bne	.L590
	ldr	w0, [sp, 1128]
	cmp	w0, 0
	beq	.L591
.L590:
	mov	w0, 1
	str	w0, [sp, 1360]
	b	.L592
.L591:
	str	wzr, [sp, 1360]
.L592:
	ldr	w0, [sp, 1344]
	cmp	w0, 0
	beq	.L593
	ldr	w0, [sp, 1128]
	cmp	w0, 0
	beq	.L593
	mov	w0, 1
	str	w0, [sp, 1364]
	b	.L594
.L593:
	str	wzr, [sp, 1364]
.L594:
	ldr	w0, [sp, 1364]
	cmp	w0, 0
	bne	.L595
	mov	w0, 1
	str	w0, [sp, 1368]
	b	.L596
.L595:
	str	wzr, [sp, 1368]
.L596:
	ldr	w0, [sp, 1360]
	cmp	w0, 0
	beq	.L597
	ldr	w0, [sp, 1368]
	cmp	w0, 0
	beq	.L597
	mov	w0, 1
	str	w0, [sp, 1192]
	b	.L598
.L597:
	str	wzr, [sp, 1192]
.L598:
	ldr	w0, [sp, 1004]
	cmp	w0, 0
	beq	.L599
	ldr	w0, [sp, 1068]
	cmp	w0, 0
	beq	.L599
	mov	w0, 1
	str	w0, [sp, 1372]
	b	.L600
.L599:
	str	wzr, [sp, 1372]
.L600:
	ldr	w0, [sp, 1344]
	cmp	w0, 0
	beq	.L601
	ldr	w0, [sp, 1128]
	cmp	w0, 0
	beq	.L601
	mov	w0, 1
	str	w0, [sp, 1376]
	b	.L602
.L601:
	str	wzr, [sp, 1376]
.L602:
	ldr	w0, [sp, 1372]
	cmp	w0, 0
	bne	.L603
	ldr	w0, [sp, 1376]
	cmp	w0, 0
	beq	.L604
.L603:
	mov	w0, 1
	str	w0, [sp, 1132]
	b	.L605
.L604:
	str	wzr, [sp, 1132]
.L605:
	ldr	w0, [sp, 1008]
	cmp	w0, 0
	bne	.L606
	ldr	w0, [sp, 1072]
	cmp	w0, 0
	beq	.L607
.L606:
	mov	w0, 1
	str	w0, [sp, 1384]
	b	.L608
.L607:
	str	wzr, [sp, 1384]
.L608:
	ldr	w0, [sp, 1008]
	cmp	w0, 0
	beq	.L609
	ldr	w0, [sp, 1072]
	cmp	w0, 0
	beq	.L609
	mov	w0, 1
	str	w0, [sp, 1388]
	b	.L610
.L609:
	str	wzr, [sp, 1388]
.L610:
	ldr	w0, [sp, 1388]
	cmp	w0, 0
	bne	.L611
	mov	w0, 1
	str	w0, [sp, 1392]
	b	.L612
.L611:
	str	wzr, [sp, 1392]
.L612:
	ldr	w0, [sp, 1384]
	cmp	w0, 0
	beq	.L613
	ldr	w0, [sp, 1392]
	cmp	w0, 0
	beq	.L613
	mov	w0, 1
	str	w0, [sp, 1380]
	b	.L614
.L613:
	str	wzr, [sp, 1380]
.L614:
	ldr	w0, [sp, 1380]
	cmp	w0, 0
	bne	.L615
	ldr	w0, [sp, 1132]
	cmp	w0, 0
	beq	.L616
.L615:
	mov	w0, 1
	str	w0, [sp, 1396]
	b	.L617
.L616:
	str	wzr, [sp, 1396]
.L617:
	ldr	w0, [sp, 1380]
	cmp	w0, 0
	beq	.L618
	ldr	w0, [sp, 1132]
	cmp	w0, 0
	beq	.L618
	mov	w0, 1
	str	w0, [sp, 1400]
	b	.L619
.L618:
	str	wzr, [sp, 1400]
.L619:
	ldr	w0, [sp, 1400]
	cmp	w0, 0
	bne	.L620
	mov	w0, 1
	str	w0, [sp, 1404]
	b	.L621
.L620:
	str	wzr, [sp, 1404]
.L621:
	ldr	w0, [sp, 1396]
	cmp	w0, 0
	beq	.L622
	ldr	w0, [sp, 1404]
	cmp	w0, 0
	beq	.L622
	mov	w0, 1
	str	w0, [sp, 1196]
	b	.L623
.L622:
	str	wzr, [sp, 1196]
.L623:
	ldr	w0, [sp, 1008]
	cmp	w0, 0
	beq	.L624
	ldr	w0, [sp, 1072]
	cmp	w0, 0
	beq	.L624
	mov	w0, 1
	str	w0, [sp, 1408]
	b	.L625
.L624:
	str	wzr, [sp, 1408]
.L625:
	ldr	w0, [sp, 1380]
	cmp	w0, 0
	beq	.L626
	ldr	w0, [sp, 1132]
	cmp	w0, 0
	beq	.L626
	mov	w0, 1
	str	w0, [sp, 1412]
	b	.L627
.L626:
	str	wzr, [sp, 1412]
.L627:
	ldr	w0, [sp, 1408]
	cmp	w0, 0
	bne	.L628
	ldr	w0, [sp, 1412]
	cmp	w0, 0
	beq	.L629
.L628:
	mov	w0, 1
	str	w0, [sp, 1136]
	b	.L630
.L629:
	str	wzr, [sp, 1136]
.L630:
	ldr	w0, [sp, 1012]
	cmp	w0, 0
	bne	.L631
	ldr	w0, [sp, 1076]
	cmp	w0, 0
	beq	.L632
.L631:
	mov	w0, 1
	str	w0, [sp, 1420]
	b	.L633
.L632:
	str	wzr, [sp, 1420]
.L633:
	ldr	w0, [sp, 1012]
	cmp	w0, 0
	beq	.L634
	ldr	w0, [sp, 1076]
	cmp	w0, 0
	beq	.L634
	mov	w0, 1
	str	w0, [sp, 1424]
	b	.L635
.L634:
	str	wzr, [sp, 1424]
.L635:
	ldr	w0, [sp, 1424]
	cmp	w0, 0
	bne	.L636
	mov	w0, 1
	str	w0, [sp, 1428]
	b	.L637
.L636:
	str	wzr, [sp, 1428]
.L637:
	ldr	w0, [sp, 1420]
	cmp	w0, 0
	beq	.L638
	ldr	w0, [sp, 1428]
	cmp	w0, 0
	beq	.L638
	mov	w0, 1
	str	w0, [sp, 1416]
	b	.L639
.L638:
	str	wzr, [sp, 1416]
.L639:
	ldr	w0, [sp, 1416]
	cmp	w0, 0
	bne	.L640
	ldr	w0, [sp, 1136]
	cmp	w0, 0
	beq	.L641
.L640:
	mov	w0, 1
	str	w0, [sp, 1432]
	b	.L642
.L641:
	str	wzr, [sp, 1432]
.L642:
	ldr	w0, [sp, 1416]
	cmp	w0, 0
	beq	.L643
	ldr	w0, [sp, 1136]
	cmp	w0, 0
	beq	.L643
	mov	w0, 1
	str	w0, [sp, 1436]
	b	.L644
.L643:
	str	wzr, [sp, 1436]
.L644:
	ldr	w0, [sp, 1436]
	cmp	w0, 0
	bne	.L645
	mov	w0, 1
	str	w0, [sp, 1440]
	b	.L646
.L645:
	str	wzr, [sp, 1440]
.L646:
	ldr	w0, [sp, 1432]
	cmp	w0, 0
	beq	.L647
	ldr	w0, [sp, 1440]
	cmp	w0, 0
	beq	.L647
	mov	w0, 1
	str	w0, [sp, 1200]
	b	.L648
.L647:
	str	wzr, [sp, 1200]
.L648:
	ldr	w0, [sp, 1012]
	cmp	w0, 0
	beq	.L649
	ldr	w0, [sp, 1076]
	cmp	w0, 0
	beq	.L649
	mov	w0, 1
	str	w0, [sp, 1444]
	b	.L650
.L649:
	str	wzr, [sp, 1444]
.L650:
	ldr	w0, [sp, 1416]
	cmp	w0, 0
	beq	.L651
	ldr	w0, [sp, 1136]
	cmp	w0, 0
	beq	.L651
	mov	w0, 1
	str	w0, [sp, 1448]
	b	.L652
.L651:
	str	wzr, [sp, 1448]
.L652:
	ldr	w0, [sp, 1444]
	cmp	w0, 0
	bne	.L653
	ldr	w0, [sp, 1448]
	cmp	w0, 0
	beq	.L654
.L653:
	mov	w0, 1
	str	w0, [sp, 1140]
	b	.L655
.L654:
	str	wzr, [sp, 1140]
.L655:
	ldr	w0, [sp, 1016]
	cmp	w0, 0
	bne	.L656
	ldr	w0, [sp, 1080]
	cmp	w0, 0
	beq	.L657
.L656:
	mov	w0, 1
	str	w0, [sp, 1456]
	b	.L658
.L657:
	str	wzr, [sp, 1456]
.L658:
	ldr	w0, [sp, 1016]
	cmp	w0, 0
	beq	.L659
	ldr	w0, [sp, 1080]
	cmp	w0, 0
	beq	.L659
	mov	w0, 1
	str	w0, [sp, 1460]
	b	.L660
.L659:
	str	wzr, [sp, 1460]
.L660:
	ldr	w0, [sp, 1460]
	cmp	w0, 0
	bne	.L661
	mov	w0, 1
	str	w0, [sp, 1464]
	b	.L662
.L661:
	str	wzr, [sp, 1464]
.L662:
	ldr	w0, [sp, 1456]
	cmp	w0, 0
	beq	.L663
	ldr	w0, [sp, 1464]
	cmp	w0, 0
	beq	.L663
	mov	w0, 1
	str	w0, [sp, 1452]
	b	.L664
.L663:
	str	wzr, [sp, 1452]
.L664:
	ldr	w0, [sp, 1452]
	cmp	w0, 0
	bne	.L665
	ldr	w0, [sp, 1140]
	cmp	w0, 0
	beq	.L666
.L665:
	mov	w0, 1
	str	w0, [sp, 1468]
	b	.L667
.L666:
	str	wzr, [sp, 1468]
.L667:
	ldr	w0, [sp, 1452]
	cmp	w0, 0
	beq	.L668
	ldr	w0, [sp, 1140]
	cmp	w0, 0
	beq	.L668
	mov	w0, 1
	str	w0, [sp, 1472]
	b	.L669
.L668:
	str	wzr, [sp, 1472]
.L669:
	ldr	w0, [sp, 1472]
	cmp	w0, 0
	bne	.L670
	mov	w0, 1
	str	w0, [sp, 1476]
	b	.L671
.L670:
	str	wzr, [sp, 1476]
.L671:
	ldr	w0, [sp, 1468]
	cmp	w0, 0
	beq	.L672
	ldr	w0, [sp, 1476]
	cmp	w0, 0
	beq	.L672
	mov	w0, 1
	str	w0, [sp, 1204]
	b	.L673
.L672:
	str	wzr, [sp, 1204]
.L673:
	ldr	w0, [sp, 1016]
	cmp	w0, 0
	beq	.L674
	ldr	w0, [sp, 1080]
	cmp	w0, 0
	beq	.L674
	mov	w0, 1
	str	w0, [sp, 1480]
	b	.L675
.L674:
	str	wzr, [sp, 1480]
.L675:
	ldr	w0, [sp, 1452]
	cmp	w0, 0
	beq	.L676
	ldr	w0, [sp, 1140]
	cmp	w0, 0
	beq	.L676
	mov	w0, 1
	str	w0, [sp, 1484]
	b	.L677
.L676:
	str	wzr, [sp, 1484]
.L677:
	ldr	w0, [sp, 1480]
	cmp	w0, 0
	bne	.L678
	ldr	w0, [sp, 1484]
	cmp	w0, 0
	beq	.L679
.L678:
	mov	w0, 1
	str	w0, [sp, 1144]
	b	.L680
.L679:
	str	wzr, [sp, 1144]
.L680:
	ldr	w0, [sp, 1020]
	cmp	w0, 0
	bne	.L681
	ldr	w0, [sp, 1084]
	cmp	w0, 0
	beq	.L682
.L681:
	mov	w0, 1
	str	w0, [sp, 1492]
	b	.L683
.L682:
	str	wzr, [sp, 1492]
.L683:
	ldr	w0, [sp, 1020]
	cmp	w0, 0
	beq	.L684
	ldr	w0, [sp, 1084]
	cmp	w0, 0
	beq	.L684
	mov	w0, 1
	str	w0, [sp, 1496]
	b	.L685
.L684:
	str	wzr, [sp, 1496]
.L685:
	ldr	w0, [sp, 1496]
	cmp	w0, 0
	bne	.L686
	mov	w0, 1
	str	w0, [sp, 1500]
	b	.L687
.L686:
	str	wzr, [sp, 1500]
.L687:
	ldr	w0, [sp, 1492]
	cmp	w0, 0
	beq	.L688
	ldr	w0, [sp, 1500]
	cmp	w0, 0
	beq	.L688
	mov	w0, 1
	str	w0, [sp, 1488]
	b	.L689
.L688:
	str	wzr, [sp, 1488]
.L689:
	ldr	w0, [sp, 1488]
	cmp	w0, 0
	bne	.L690
	ldr	w0, [sp, 1144]
	cmp	w0, 0
	beq	.L691
.L690:
	mov	w0, 1
	str	w0, [sp, 1504]
	b	.L692
.L691:
	str	wzr, [sp, 1504]
.L692:
	ldr	w0, [sp, 1488]
	cmp	w0, 0
	beq	.L693
	ldr	w0, [sp, 1144]
	cmp	w0, 0
	beq	.L693
	mov	w0, 1
	str	w0, [sp, 1508]
	b	.L694
.L693:
	str	wzr, [sp, 1508]
.L694:
	ldr	w0, [sp, 1508]
	cmp	w0, 0
	bne	.L695
	mov	w0, 1
	str	w0, [sp, 1512]
	b	.L696
.L695:
	str	wzr, [sp, 1512]
.L696:
	ldr	w0, [sp, 1504]
	cmp	w0, 0
	beq	.L697
	ldr	w0, [sp, 1512]
	cmp	w0, 0
	beq	.L697
	mov	w0, 1
	str	w0, [sp, 1208]
	b	.L698
.L697:
	str	wzr, [sp, 1208]
.L698:
	ldr	w0, [sp, 1020]
	cmp	w0, 0
	beq	.L699
	ldr	w0, [sp, 1084]
	cmp	w0, 0
	beq	.L699
	mov	w0, 1
	str	w0, [sp, 1516]
	b	.L700
.L699:
	str	wzr, [sp, 1516]
.L700:
	ldr	w0, [sp, 1488]
	cmp	w0, 0
	beq	.L701
	ldr	w0, [sp, 1144]
	cmp	w0, 0
	beq	.L701
	mov	w0, 1
	str	w0, [sp, 1520]
	b	.L702
.L701:
	str	wzr, [sp, 1520]
.L702:
	ldr	w0, [sp, 1516]
	cmp	w0, 0
	bne	.L703
	ldr	w0, [sp, 1520]
	cmp	w0, 0
	beq	.L704
.L703:
	mov	w0, 1
	str	w0, [sp, 1148]
	b	.L705
.L704:
	str	wzr, [sp, 1148]
.L705:
	ldr	w0, [sp, 1024]
	cmp	w0, 0
	bne	.L706
	ldr	w0, [sp, 1088]
	cmp	w0, 0
	beq	.L707
.L706:
	mov	w0, 1
	str	w0, [sp, 1528]
	b	.L708
.L707:
	str	wzr, [sp, 1528]
.L708:
	ldr	w0, [sp, 1024]
	cmp	w0, 0
	beq	.L709
	ldr	w0, [sp, 1088]
	cmp	w0, 0
	beq	.L709
	mov	w0, 1
	str	w0, [sp, 1532]
	b	.L710
.L709:
	str	wzr, [sp, 1532]
.L710:
	ldr	w0, [sp, 1532]
	cmp	w0, 0
	bne	.L711
	mov	w0, 1
	str	w0, [sp, 1536]
	b	.L712
.L711:
	str	wzr, [sp, 1536]
.L712:
	ldr	w0, [sp, 1528]
	cmp	w0, 0
	beq	.L713
	ldr	w0, [sp, 1536]
	cmp	w0, 0
	beq	.L713
	mov	w0, 1
	str	w0, [sp, 1524]
	b	.L714
.L713:
	str	wzr, [sp, 1524]
.L714:
	ldr	w0, [sp, 1524]
	cmp	w0, 0
	bne	.L715
	ldr	w0, [sp, 1148]
	cmp	w0, 0
	beq	.L716
.L715:
	mov	w0, 1
	str	w0, [sp, 1540]
	b	.L717
.L716:
	str	wzr, [sp, 1540]
.L717:
	ldr	w0, [sp, 1524]
	cmp	w0, 0
	beq	.L718
	ldr	w0, [sp, 1148]
	cmp	w0, 0
	beq	.L718
	mov	w0, 1
	str	w0, [sp, 1544]
	b	.L719
.L718:
	str	wzr, [sp, 1544]
.L719:
	ldr	w0, [sp, 1544]
	cmp	w0, 0
	bne	.L720
	mov	w0, 1
	str	w0, [sp, 1548]
	b	.L721
.L720:
	str	wzr, [sp, 1548]
.L721:
	ldr	w0, [sp, 1540]
	cmp	w0, 0
	beq	.L722
	ldr	w0, [sp, 1548]
	cmp	w0, 0
	beq	.L722
	mov	w0, 1
	str	w0, [sp, 1212]
	b	.L723
.L722:
	str	wzr, [sp, 1212]
.L723:
	ldr	w0, [sp, 1024]
	cmp	w0, 0
	beq	.L724
	ldr	w0, [sp, 1088]
	cmp	w0, 0
	beq	.L724
	mov	w0, 1
	str	w0, [sp, 1552]
	b	.L725
.L724:
	str	wzr, [sp, 1552]
.L725:
	ldr	w0, [sp, 1524]
	cmp	w0, 0
	beq	.L726
	ldr	w0, [sp, 1148]
	cmp	w0, 0
	beq	.L726
	mov	w0, 1
	str	w0, [sp, 1556]
	b	.L727
.L726:
	str	wzr, [sp, 1556]
.L727:
	ldr	w0, [sp, 1552]
	cmp	w0, 0
	bne	.L728
	ldr	w0, [sp, 1556]
	cmp	w0, 0
	beq	.L729
.L728:
	mov	w0, 1
	str	w0, [sp, 1152]
	b	.L730
.L729:
	str	wzr, [sp, 1152]
.L730:
	ldr	w0, [sp, 1028]
	cmp	w0, 0
	bne	.L731
	ldr	w0, [sp, 1092]
	cmp	w0, 0
	beq	.L732
.L731:
	mov	w0, 1
	str	w0, [sp, 1564]
	b	.L733
.L732:
	str	wzr, [sp, 1564]
.L733:
	ldr	w0, [sp, 1028]
	cmp	w0, 0
	beq	.L734
	ldr	w0, [sp, 1092]
	cmp	w0, 0
	beq	.L734
	mov	w0, 1
	str	w0, [sp, 1568]
	b	.L735
.L734:
	str	wzr, [sp, 1568]
.L735:
	ldr	w0, [sp, 1568]
	cmp	w0, 0
	bne	.L736
	mov	w0, 1
	str	w0, [sp, 1572]
	b	.L737
.L736:
	str	wzr, [sp, 1572]
.L737:
	ldr	w0, [sp, 1564]
	cmp	w0, 0
	beq	.L738
	ldr	w0, [sp, 1572]
	cmp	w0, 0
	beq	.L738
	mov	w0, 1
	str	w0, [sp, 1560]
	b	.L739
.L738:
	str	wzr, [sp, 1560]
.L739:
	ldr	w0, [sp, 1560]
	cmp	w0, 0
	bne	.L740
	ldr	w0, [sp, 1152]
	cmp	w0, 0
	beq	.L741
.L740:
	mov	w0, 1
	str	w0, [sp, 1576]
	b	.L742
.L741:
	str	wzr, [sp, 1576]
.L742:
	ldr	w0, [sp, 1560]
	cmp	w0, 0
	beq	.L743
	ldr	w0, [sp, 1152]
	cmp	w0, 0
	beq	.L743
	mov	w0, 1
	str	w0, [sp, 1580]
	b	.L744
.L743:
	str	wzr, [sp, 1580]
.L744:
	ldr	w0, [sp, 1580]
	cmp	w0, 0
	bne	.L745
	mov	w0, 1
	str	w0, [sp, 1584]
	b	.L746
.L745:
	str	wzr, [sp, 1584]
.L746:
	ldr	w0, [sp, 1576]
	cmp	w0, 0
	beq	.L747
	ldr	w0, [sp, 1584]
	cmp	w0, 0
	beq	.L747
	mov	w0, 1
	str	w0, [sp, 1216]
	b	.L748
.L747:
	str	wzr, [sp, 1216]
.L748:
	ldr	w0, [sp, 1028]
	cmp	w0, 0
	beq	.L749
	ldr	w0, [sp, 1092]
	cmp	w0, 0
	beq	.L749
	mov	w0, 1
	str	w0, [sp, 1588]
	b	.L750
.L749:
	str	wzr, [sp, 1588]
.L750:
	ldr	w0, [sp, 1560]
	cmp	w0, 0
	beq	.L751
	ldr	w0, [sp, 1152]
	cmp	w0, 0
	beq	.L751
	mov	w0, 1
	str	w0, [sp, 1592]
	b	.L752
.L751:
	str	wzr, [sp, 1592]
.L752:
	ldr	w0, [sp, 1588]
	cmp	w0, 0
	bne	.L753
	ldr	w0, [sp, 1592]
	cmp	w0, 0
	beq	.L754
.L753:
	mov	w0, 1
	str	w0, [sp, 1156]
	b	.L755
.L754:
	str	wzr, [sp, 1156]
.L755:
	ldr	w0, [sp, 1032]
	cmp	w0, 0
	bne	.L756
	ldr	w0, [sp, 1096]
	cmp	w0, 0
	beq	.L757
.L756:
	mov	w0, 1
	str	w0, [sp, 1600]
	b	.L758
.L757:
	str	wzr, [sp, 1600]
.L758:
	ldr	w0, [sp, 1032]
	cmp	w0, 0
	beq	.L759
	ldr	w0, [sp, 1096]
	cmp	w0, 0
	beq	.L759
	mov	w0, 1
	str	w0, [sp, 1604]
	b	.L760
.L759:
	str	wzr, [sp, 1604]
.L760:
	ldr	w0, [sp, 1604]
	cmp	w0, 0
	bne	.L761
	mov	w0, 1
	str	w0, [sp, 1608]
	b	.L762
.L761:
	str	wzr, [sp, 1608]
.L762:
	ldr	w0, [sp, 1600]
	cmp	w0, 0
	beq	.L763
	ldr	w0, [sp, 1608]
	cmp	w0, 0
	beq	.L763
	mov	w0, 1
	str	w0, [sp, 1596]
	b	.L764
.L763:
	str	wzr, [sp, 1596]
.L764:
	ldr	w0, [sp, 1596]
	cmp	w0, 0
	bne	.L765
	ldr	w0, [sp, 1156]
	cmp	w0, 0
	beq	.L766
.L765:
	mov	w0, 1
	str	w0, [sp, 1612]
	b	.L767
.L766:
	str	wzr, [sp, 1612]
.L767:
	ldr	w0, [sp, 1596]
	cmp	w0, 0
	beq	.L768
	ldr	w0, [sp, 1156]
	cmp	w0, 0
	beq	.L768
	mov	w0, 1
	str	w0, [sp, 1616]
	b	.L769
.L768:
	str	wzr, [sp, 1616]
.L769:
	ldr	w0, [sp, 1616]
	cmp	w0, 0
	bne	.L770
	mov	w0, 1
	str	w0, [sp, 1620]
	b	.L771
.L770:
	str	wzr, [sp, 1620]
.L771:
	ldr	w0, [sp, 1612]
	cmp	w0, 0
	beq	.L772
	ldr	w0, [sp, 1620]
	cmp	w0, 0
	beq	.L772
	mov	w0, 1
	str	w0, [sp, 1220]
	b	.L773
.L772:
	str	wzr, [sp, 1220]
.L773:
	ldr	w0, [sp, 1032]
	cmp	w0, 0
	beq	.L774
	ldr	w0, [sp, 1096]
	cmp	w0, 0
	beq	.L774
	mov	w0, 1
	str	w0, [sp, 1624]
	b	.L775
.L774:
	str	wzr, [sp, 1624]
.L775:
	ldr	w0, [sp, 1596]
	cmp	w0, 0
	beq	.L776
	ldr	w0, [sp, 1156]
	cmp	w0, 0
	beq	.L776
	mov	w0, 1
	str	w0, [sp, 1628]
	b	.L777
.L776:
	str	wzr, [sp, 1628]
.L777:
	ldr	w0, [sp, 1624]
	cmp	w0, 0
	bne	.L778
	ldr	w0, [sp, 1628]
	cmp	w0, 0
	beq	.L779
.L778:
	mov	w0, 1
	str	w0, [sp, 1160]
	b	.L780
.L779:
	str	wzr, [sp, 1160]
.L780:
	ldr	w0, [sp, 1036]
	cmp	w0, 0
	bne	.L781
	ldr	w0, [sp, 1100]
	cmp	w0, 0
	beq	.L782
.L781:
	mov	w0, 1
	str	w0, [sp, 1636]
	b	.L783
.L782:
	str	wzr, [sp, 1636]
.L783:
	ldr	w0, [sp, 1036]
	cmp	w0, 0
	beq	.L784
	ldr	w0, [sp, 1100]
	cmp	w0, 0
	beq	.L784
	mov	w0, 1
	str	w0, [sp, 1640]
	b	.L785
.L784:
	str	wzr, [sp, 1640]
.L785:
	ldr	w0, [sp, 1640]
	cmp	w0, 0
	bne	.L786
	mov	w0, 1
	str	w0, [sp, 1644]
	b	.L787
.L786:
	str	wzr, [sp, 1644]
.L787:
	ldr	w0, [sp, 1636]
	cmp	w0, 0
	beq	.L788
	ldr	w0, [sp, 1644]
	cmp	w0, 0
	beq	.L788
	mov	w0, 1
	str	w0, [sp, 1632]
	b	.L789
.L788:
	str	wzr, [sp, 1632]
.L789:
	ldr	w0, [sp, 1632]
	cmp	w0, 0
	bne	.L790
	ldr	w0, [sp, 1160]
	cmp	w0, 0
	beq	.L791
.L790:
	mov	w0, 1
	str	w0, [sp, 1648]
	b	.L792
.L791:
	str	wzr, [sp, 1648]
.L792:
	ldr	w0, [sp, 1632]
	cmp	w0, 0
	beq	.L793
	ldr	w0, [sp, 1160]
	cmp	w0, 0
	beq	.L793
	mov	w0, 1
	str	w0, [sp, 1652]
	b	.L794
.L793:
	str	wzr, [sp, 1652]
.L794:
	ldr	w0, [sp, 1652]
	cmp	w0, 0
	bne	.L795
	mov	w0, 1
	str	w0, [sp, 1656]
	b	.L796
.L795:
	str	wzr, [sp, 1656]
.L796:
	ldr	w0, [sp, 1648]
	cmp	w0, 0
	beq	.L797
	ldr	w0, [sp, 1656]
	cmp	w0, 0
	beq	.L797
	mov	w0, 1
	str	w0, [sp, 1224]
	b	.L798
.L797:
	str	wzr, [sp, 1224]
.L798:
	ldr	w0, [sp, 1036]
	cmp	w0, 0
	beq	.L799
	ldr	w0, [sp, 1100]
	cmp	w0, 0
	beq	.L799
	mov	w0, 1
	str	w0, [sp, 1660]
	b	.L800
.L799:
	str	wzr, [sp, 1660]
.L800:
	ldr	w0, [sp, 1632]
	cmp	w0, 0
	beq	.L801
	ldr	w0, [sp, 1160]
	cmp	w0, 0
	beq	.L801
	mov	w0, 1
	str	w0, [sp, 1664]
	b	.L802
.L801:
	str	wzr, [sp, 1664]
.L802:
	ldr	w0, [sp, 1660]
	cmp	w0, 0
	bne	.L803
	ldr	w0, [sp, 1664]
	cmp	w0, 0
	beq	.L804
.L803:
	mov	w0, 1
	str	w0, [sp, 1164]
	b	.L805
.L804:
	str	wzr, [sp, 1164]
.L805:
	ldr	w0, [sp, 1040]
	cmp	w0, 0
	bne	.L806
	ldr	w0, [sp, 1104]
	cmp	w0, 0
	beq	.L807
.L806:
	mov	w0, 1
	str	w0, [sp, 1672]
	b	.L808
.L807:
	str	wzr, [sp, 1672]
.L808:
	ldr	w0, [sp, 1040]
	cmp	w0, 0
	beq	.L809
	ldr	w0, [sp, 1104]
	cmp	w0, 0
	beq	.L809
	mov	w0, 1
	str	w0, [sp, 1676]
	b	.L810
.L809:
	str	wzr, [sp, 1676]
.L810:
	ldr	w0, [sp, 1676]
	cmp	w0, 0
	bne	.L811
	mov	w0, 1
	str	w0, [sp, 1680]
	b	.L812
.L811:
	str	wzr, [sp, 1680]
.L812:
	ldr	w0, [sp, 1672]
	cmp	w0, 0
	beq	.L813
	ldr	w0, [sp, 1680]
	cmp	w0, 0
	beq	.L813
	mov	w0, 1
	str	w0, [sp, 1668]
	b	.L814
.L813:
	str	wzr, [sp, 1668]
.L814:
	ldr	w0, [sp, 1668]
	cmp	w0, 0
	bne	.L815
	ldr	w0, [sp, 1164]
	cmp	w0, 0
	beq	.L816
.L815:
	mov	w0, 1
	str	w0, [sp, 1684]
	b	.L817
.L816:
	str	wzr, [sp, 1684]
.L817:
	ldr	w0, [sp, 1668]
	cmp	w0, 0
	beq	.L818
	ldr	w0, [sp, 1164]
	cmp	w0, 0
	beq	.L818
	mov	w0, 1
	str	w0, [sp, 1688]
	b	.L819
.L818:
	str	wzr, [sp, 1688]
.L819:
	ldr	w0, [sp, 1688]
	cmp	w0, 0
	bne	.L820
	mov	w0, 1
	str	w0, [sp, 1692]
	b	.L821
.L820:
	str	wzr, [sp, 1692]
.L821:
	ldr	w0, [sp, 1684]
	cmp	w0, 0
	beq	.L822
	ldr	w0, [sp, 1692]
	cmp	w0, 0
	beq	.L822
	mov	w0, 1
	str	w0, [sp, 1228]
	b	.L823
.L822:
	str	wzr, [sp, 1228]
.L823:
	ldr	w0, [sp, 1040]
	cmp	w0, 0
	beq	.L824
	ldr	w0, [sp, 1104]
	cmp	w0, 0
	beq	.L824
	mov	w0, 1
	str	w0, [sp, 1696]
	b	.L825
.L824:
	str	wzr, [sp, 1696]
.L825:
	ldr	w0, [sp, 1668]
	cmp	w0, 0
	beq	.L826
	ldr	w0, [sp, 1164]
	cmp	w0, 0
	beq	.L826
	mov	w0, 1
	str	w0, [sp, 1700]
	b	.L827
.L826:
	str	wzr, [sp, 1700]
.L827:
	ldr	w0, [sp, 1696]
	cmp	w0, 0
	bne	.L828
	ldr	w0, [sp, 1700]
	cmp	w0, 0
	beq	.L829
.L828:
	mov	w0, 1
	str	w0, [sp, 1168]
	b	.L830
.L829:
	str	wzr, [sp, 1168]
.L830:
	ldr	w0, [sp, 1044]
	cmp	w0, 0
	bne	.L831
	ldr	w0, [sp, 1108]
	cmp	w0, 0
	beq	.L832
.L831:
	mov	w0, 1
	str	w0, [sp, 1708]
	b	.L833
.L832:
	str	wzr, [sp, 1708]
.L833:
	ldr	w0, [sp, 1044]
	cmp	w0, 0
	beq	.L834
	ldr	w0, [sp, 1108]
	cmp	w0, 0
	beq	.L834
	mov	w0, 1
	str	w0, [sp, 1712]
	b	.L835
.L834:
	str	wzr, [sp, 1712]
.L835:
	ldr	w0, [sp, 1712]
	cmp	w0, 0
	bne	.L836
	mov	w0, 1
	str	w0, [sp, 1716]
	b	.L837
.L836:
	str	wzr, [sp, 1716]
.L837:
	ldr	w0, [sp, 1708]
	cmp	w0, 0
	beq	.L838
	ldr	w0, [sp, 1716]
	cmp	w0, 0
	beq	.L838
	mov	w0, 1
	str	w0, [sp, 1704]
	b	.L839
.L838:
	str	wzr, [sp, 1704]
.L839:
	ldr	w0, [sp, 1704]
	cmp	w0, 0
	bne	.L840
	ldr	w0, [sp, 1168]
	cmp	w0, 0
	beq	.L841
.L840:
	mov	w0, 1
	str	w0, [sp, 1720]
	b	.L842
.L841:
	str	wzr, [sp, 1720]
.L842:
	ldr	w0, [sp, 1704]
	cmp	w0, 0
	beq	.L843
	ldr	w0, [sp, 1168]
	cmp	w0, 0
	beq	.L843
	mov	w0, 1
	str	w0, [sp, 1724]
	b	.L844
.L843:
	str	wzr, [sp, 1724]
.L844:
	ldr	w0, [sp, 1724]
	cmp	w0, 0
	bne	.L845
	mov	w0, 1
	str	w0, [sp, 1728]
	b	.L846
.L845:
	str	wzr, [sp, 1728]
.L846:
	ldr	w0, [sp, 1720]
	cmp	w0, 0
	beq	.L847
	ldr	w0, [sp, 1728]
	cmp	w0, 0
	beq	.L847
	mov	w0, 1
	str	w0, [sp, 1232]
	b	.L848
.L847:
	str	wzr, [sp, 1232]
.L848:
	ldr	w0, [sp, 1044]
	cmp	w0, 0
	beq	.L849
	ldr	w0, [sp, 1108]
	cmp	w0, 0
	beq	.L849
	mov	w0, 1
	str	w0, [sp, 1732]
	b	.L850
.L849:
	str	wzr, [sp, 1732]
.L850:
	ldr	w0, [sp, 1704]
	cmp	w0, 0
	beq	.L851
	ldr	w0, [sp, 1168]
	cmp	w0, 0
	beq	.L851
	mov	w0, 1
	str	w0, [sp, 1736]
	b	.L852
.L851:
	str	wzr, [sp, 1736]
.L852:
	ldr	w0, [sp, 1732]
	cmp	w0, 0
	bne	.L853
	ldr	w0, [sp, 1736]
	cmp	w0, 0
	beq	.L854
.L853:
	mov	w0, 1
	str	w0, [sp, 1172]
	b	.L855
.L854:
	str	wzr, [sp, 1172]
.L855:
	ldr	w0, [sp, 1048]
	cmp	w0, 0
	bne	.L856
	ldr	w0, [sp, 1112]
	cmp	w0, 0
	beq	.L857
.L856:
	mov	w0, 1
	str	w0, [sp, 1744]
	b	.L858
.L857:
	str	wzr, [sp, 1744]
.L858:
	ldr	w0, [sp, 1048]
	cmp	w0, 0
	beq	.L859
	ldr	w0, [sp, 1112]
	cmp	w0, 0
	beq	.L859
	mov	w0, 1
	str	w0, [sp, 1748]
	b	.L860
.L859:
	str	wzr, [sp, 1748]
.L860:
	ldr	w0, [sp, 1748]
	cmp	w0, 0
	bne	.L861
	mov	w0, 1
	str	w0, [sp, 1752]
	b	.L862
.L861:
	str	wzr, [sp, 1752]
.L862:
	ldr	w0, [sp, 1744]
	cmp	w0, 0
	beq	.L863
	ldr	w0, [sp, 1752]
	cmp	w0, 0
	beq	.L863
	mov	w0, 1
	str	w0, [sp, 1740]
	b	.L864
.L863:
	str	wzr, [sp, 1740]
.L864:
	ldr	w0, [sp, 1740]
	cmp	w0, 0
	bne	.L865
	ldr	w0, [sp, 1172]
	cmp	w0, 0
	beq	.L866
.L865:
	mov	w0, 1
	str	w0, [sp, 1756]
	b	.L867
.L866:
	str	wzr, [sp, 1756]
.L867:
	ldr	w0, [sp, 1740]
	cmp	w0, 0
	beq	.L868
	ldr	w0, [sp, 1172]
	cmp	w0, 0
	beq	.L868
	mov	w0, 1
	str	w0, [sp, 1760]
	b	.L869
.L868:
	str	wzr, [sp, 1760]
.L869:
	ldr	w0, [sp, 1760]
	cmp	w0, 0
	bne	.L870
	mov	w0, 1
	str	w0, [sp, 1764]
	b	.L871
.L870:
	str	wzr, [sp, 1764]
.L871:
	ldr	w0, [sp, 1756]
	cmp	w0, 0
	beq	.L872
	ldr	w0, [sp, 1764]
	cmp	w0, 0
	beq	.L872
	mov	w0, 1
	str	w0, [sp, 1236]
	b	.L873
.L872:
	str	wzr, [sp, 1236]
.L873:
	ldr	w0, [sp, 1048]
	cmp	w0, 0
	beq	.L874
	ldr	w0, [sp, 1112]
	cmp	w0, 0
	beq	.L874
	mov	w0, 1
	str	w0, [sp, 1768]
	b	.L875
.L874:
	str	wzr, [sp, 1768]
.L875:
	ldr	w0, [sp, 1740]
	cmp	w0, 0
	beq	.L876
	ldr	w0, [sp, 1172]
	cmp	w0, 0
	beq	.L876
	mov	w0, 1
	str	w0, [sp, 1772]
	b	.L877
.L876:
	str	wzr, [sp, 1772]
.L877:
	ldr	w0, [sp, 1768]
	cmp	w0, 0
	bne	.L878
	ldr	w0, [sp, 1772]
	cmp	w0, 0
	beq	.L879
.L878:
	mov	w0, 1
	str	w0, [sp, 1176]
	b	.L880
.L879:
	str	wzr, [sp, 1176]
.L880:
	ldr	w0, [sp, 1052]
	cmp	w0, 0
	bne	.L881
	ldr	w0, [sp, 1116]
	cmp	w0, 0
	beq	.L882
.L881:
	mov	w0, 1
	str	w0, [sp, 1780]
	b	.L883
.L882:
	str	wzr, [sp, 1780]
.L883:
	ldr	w0, [sp, 1052]
	cmp	w0, 0
	beq	.L884
	ldr	w0, [sp, 1116]
	cmp	w0, 0
	beq	.L884
	mov	w0, 1
	str	w0, [sp, 1784]
	b	.L885
.L884:
	str	wzr, [sp, 1784]
.L885:
	ldr	w0, [sp, 1784]
	cmp	w0, 0
	bne	.L886
	mov	w0, 1
	str	w0, [sp, 1788]
	b	.L887
.L886:
	str	wzr, [sp, 1788]
.L887:
	ldr	w0, [sp, 1780]
	cmp	w0, 0
	beq	.L888
	ldr	w0, [sp, 1788]
	cmp	w0, 0
	beq	.L888
	mov	w0, 1
	str	w0, [sp, 1776]
	b	.L889
.L888:
	str	wzr, [sp, 1776]
.L889:
	ldr	w0, [sp, 1776]
	cmp	w0, 0
	bne	.L890
	ldr	w0, [sp, 1176]
	cmp	w0, 0
	beq	.L891
.L890:
	mov	w0, 1
	str	w0, [sp, 1792]
	b	.L892
.L891:
	str	wzr, [sp, 1792]
.L892:
	ldr	w0, [sp, 1776]
	cmp	w0, 0
	beq	.L893
	ldr	w0, [sp, 1176]
	cmp	w0, 0
	beq	.L893
	mov	w0, 1
	str	w0, [sp, 1796]
	b	.L894
.L893:
	str	wzr, [sp, 1796]
.L894:
	ldr	w0, [sp, 1796]
	cmp	w0, 0
	bne	.L895
	mov	w0, 1
	str	w0, [sp, 1800]
	b	.L896
.L895:
	str	wzr, [sp, 1800]
.L896:
	ldr	w0, [sp, 1792]
	cmp	w0, 0
	beq	.L897
	ldr	w0, [sp, 1800]
	cmp	w0, 0
	beq	.L897
	mov	w0, 1
	str	w0, [sp, 1240]
	b	.L898
.L897:
	str	wzr, [sp, 1240]
.L898:
	ldr	w0, [sp, 1052]
	cmp	w0, 0
	beq	.L899
	ldr	w0, [sp, 1116]
	cmp	w0, 0
	beq	.L899
	mov	w0, 1
	str	w0, [sp, 1804]
	b	.L900
.L899:
	str	wzr, [sp, 1804]
.L900:
	ldr	w0, [sp, 1776]
	cmp	w0, 0
	beq	.L901
	ldr	w0, [sp, 1176]
	cmp	w0, 0
	beq	.L901
	mov	w0, 1
	str	w0, [sp, 1808]
	b	.L902
.L901:
	str	wzr, [sp, 1808]
.L902:
	ldr	w0, [sp, 1804]
	cmp	w0, 0
	bne	.L903
	ldr	w0, [sp, 1808]
	cmp	w0, 0
	beq	.L904
.L903:
	mov	w0, 1
	str	w0, [sp, 4448]
	b	.L905
.L904:
	str	wzr, [sp, 4448]
.L905:
	str	wzr, [sp, 4452]
	ldr	w0, [sp, 4452]
	lsl	w0, w0, 1
	ldr	w1, [sp, 1240]
	add	w0, w1, w0
	str	w0, [sp, 4452]
	ldr	w0, [sp, 4452]
	lsl	w0, w0, 1
	ldr	w1, [sp, 1236]
	add	w0, w1, w0
	str	w0, [sp, 4452]
	ldr	w0, [sp, 4452]
	lsl	w0, w0, 1
	ldr	w1, [sp, 1232]
	add	w0, w1, w0
	str	w0, [sp, 4452]
	ldr	w0, [sp, 4452]
	lsl	w0, w0, 1
	ldr	w1, [sp, 1228]
	add	w0, w1, w0
	str	w0, [sp, 4452]
	ldr	w0, [sp, 4452]
	lsl	w0, w0, 1
	ldr	w1, [sp, 1224]
	add	w0, w1, w0
	str	w0, [sp, 4452]
	ldr	w0, [sp, 4452]
	lsl	w0, w0, 1
	ldr	w1, [sp, 1220]
	add	w0, w1, w0
	str	w0, [sp, 4452]
	ldr	w0, [sp, 4452]
	lsl	w0, w0, 1
	ldr	w1, [sp, 1216]
	add	w0, w1, w0
	str	w0, [sp, 4452]
	ldr	w0, [sp, 4452]
	lsl	w0, w0, 1
	ldr	w1, [sp, 1212]
	add	w0, w1, w0
	str	w0, [sp, 4452]
	ldr	w0, [sp, 4452]
	lsl	w0, w0, 1
	ldr	w1, [sp, 1208]
	add	w0, w1, w0
	str	w0, [sp, 4452]
	ldr	w0, [sp, 4452]
	lsl	w0, w0, 1
	ldr	w1, [sp, 1204]
	add	w0, w1, w0
	str	w0, [sp, 4452]
	ldr	w0, [sp, 4452]
	lsl	w0, w0, 1
	ldr	w1, [sp, 1200]
	add	w0, w1, w0
	str	w0, [sp, 4452]
	ldr	w0, [sp, 4452]
	lsl	w0, w0, 1
	ldr	w1, [sp, 1196]
	add	w0, w1, w0
	str	w0, [sp, 4452]
	ldr	w0, [sp, 4452]
	lsl	w0, w0, 1
	ldr	w1, [sp, 1192]
	add	w0, w1, w0
	str	w0, [sp, 4452]
	ldr	w0, [sp, 4452]
	lsl	w0, w0, 1
	ldr	w1, [sp, 1188]
	add	w0, w1, w0
	str	w0, [sp, 4452]
	ldr	w0, [sp, 4452]
	lsl	w0, w0, 1
	ldr	w1, [sp, 1184]
	add	w0, w1, w0
	str	w0, [sp, 4452]
	ldr	w0, [sp, 4452]
	lsl	w0, w0, 1
	ldr	w1, [sp, 1180]
	add	w0, w1, w0
	str	w0, [sp, 4452]
	ldr	w0, [sp, 4452]
	bl	_Z3fibi
	str	w0, [sp, 4456]
	mov	w0, 2
	str	w0, [sp, 4460]
	ldr	w0, [sp, 4460]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1812]
	ldr	w0, [sp, 1812]
	cmp	w0, 0
	bge	.L906
	ldr	w0, [sp, 1812]
	neg	w0, w0
	str	w0, [sp, 1812]
.L906:
	ldr	w0, [sp, 4460]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4460]
	ldr	w0, [sp, 4460]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1816]
	ldr	w0, [sp, 1816]
	cmp	w0, 0
	bge	.L907
	ldr	w0, [sp, 1816]
	neg	w0, w0
	str	w0, [sp, 1816]
.L907:
	ldr	w0, [sp, 4460]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4460]
	ldr	w0, [sp, 4460]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1820]
	ldr	w0, [sp, 1820]
	cmp	w0, 0
	bge	.L908
	ldr	w0, [sp, 1820]
	neg	w0, w0
	str	w0, [sp, 1820]
.L908:
	ldr	w0, [sp, 4460]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4460]
	ldr	w0, [sp, 4460]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1824]
	ldr	w0, [sp, 1824]
	cmp	w0, 0
	bge	.L909
	ldr	w0, [sp, 1824]
	neg	w0, w0
	str	w0, [sp, 1824]
.L909:
	ldr	w0, [sp, 4460]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4460]
	ldr	w0, [sp, 4460]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1828]
	ldr	w0, [sp, 1828]
	cmp	w0, 0
	bge	.L910
	ldr	w0, [sp, 1828]
	neg	w0, w0
	str	w0, [sp, 1828]
.L910:
	ldr	w0, [sp, 4460]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4460]
	ldr	w0, [sp, 4460]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1832]
	ldr	w0, [sp, 1832]
	cmp	w0, 0
	bge	.L911
	ldr	w0, [sp, 1832]
	neg	w0, w0
	str	w0, [sp, 1832]
.L911:
	ldr	w0, [sp, 4460]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4460]
	ldr	w0, [sp, 4460]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1836]
	ldr	w0, [sp, 1836]
	cmp	w0, 0
	bge	.L912
	ldr	w0, [sp, 1836]
	neg	w0, w0
	str	w0, [sp, 1836]
.L912:
	ldr	w0, [sp, 4460]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4460]
	ldr	w0, [sp, 4460]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1840]
	ldr	w0, [sp, 1840]
	cmp	w0, 0
	bge	.L913
	ldr	w0, [sp, 1840]
	neg	w0, w0
	str	w0, [sp, 1840]
.L913:
	ldr	w0, [sp, 4460]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4460]
	ldr	w0, [sp, 4460]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1844]
	ldr	w0, [sp, 1844]
	cmp	w0, 0
	bge	.L914
	ldr	w0, [sp, 1844]
	neg	w0, w0
	str	w0, [sp, 1844]
.L914:
	ldr	w0, [sp, 4460]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4460]
	ldr	w0, [sp, 4460]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1848]
	ldr	w0, [sp, 1848]
	cmp	w0, 0
	bge	.L915
	ldr	w0, [sp, 1848]
	neg	w0, w0
	str	w0, [sp, 1848]
.L915:
	ldr	w0, [sp, 4460]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4460]
	ldr	w0, [sp, 4460]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1852]
	ldr	w0, [sp, 1852]
	cmp	w0, 0
	bge	.L916
	ldr	w0, [sp, 1852]
	neg	w0, w0
	str	w0, [sp, 1852]
.L916:
	ldr	w0, [sp, 4460]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4460]
	ldr	w0, [sp, 4460]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1856]
	ldr	w0, [sp, 1856]
	cmp	w0, 0
	bge	.L917
	ldr	w0, [sp, 1856]
	neg	w0, w0
	str	w0, [sp, 1856]
.L917:
	ldr	w0, [sp, 4460]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4460]
	ldr	w0, [sp, 4460]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1860]
	ldr	w0, [sp, 1860]
	cmp	w0, 0
	bge	.L918
	ldr	w0, [sp, 1860]
	neg	w0, w0
	str	w0, [sp, 1860]
.L918:
	ldr	w0, [sp, 4460]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4460]
	ldr	w0, [sp, 4460]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1864]
	ldr	w0, [sp, 1864]
	cmp	w0, 0
	bge	.L919
	ldr	w0, [sp, 1864]
	neg	w0, w0
	str	w0, [sp, 1864]
.L919:
	ldr	w0, [sp, 4460]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4460]
	ldr	w0, [sp, 4460]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1868]
	ldr	w0, [sp, 1868]
	cmp	w0, 0
	bge	.L920
	ldr	w0, [sp, 1868]
	neg	w0, w0
	str	w0, [sp, 1868]
.L920:
	ldr	w0, [sp, 4460]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4460]
	ldr	w0, [sp, 4460]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1872]
	ldr	w0, [sp, 1872]
	cmp	w0, 0
	bge	.L921
	ldr	w0, [sp, 1872]
	neg	w0, w0
	str	w0, [sp, 1872]
.L921:
	ldr	w0, [sp, 4460]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4460]
	ldr	w0, [sp, 1812]
	cmp	w0, 0
	bne	.L922
	mov	w0, 1
	str	w0, [sp, 1876]
	b	.L923
.L922:
	str	wzr, [sp, 1876]
.L923:
	ldr	w0, [sp, 1816]
	cmp	w0, 0
	bne	.L924
	mov	w0, 1
	str	w0, [sp, 1880]
	b	.L925
.L924:
	str	wzr, [sp, 1880]
.L925:
	ldr	w0, [sp, 1820]
	cmp	w0, 0
	bne	.L926
	mov	w0, 1
	str	w0, [sp, 1884]
	b	.L927
.L926:
	str	wzr, [sp, 1884]
.L927:
	ldr	w0, [sp, 1824]
	cmp	w0, 0
	bne	.L928
	mov	w0, 1
	str	w0, [sp, 1888]
	b	.L929
.L928:
	str	wzr, [sp, 1888]
.L929:
	ldr	w0, [sp, 1828]
	cmp	w0, 0
	bne	.L930
	mov	w0, 1
	str	w0, [sp, 1892]
	b	.L931
.L930:
	str	wzr, [sp, 1892]
.L931:
	ldr	w0, [sp, 1832]
	cmp	w0, 0
	bne	.L932
	mov	w0, 1
	str	w0, [sp, 1896]
	b	.L933
.L932:
	str	wzr, [sp, 1896]
.L933:
	ldr	w0, [sp, 1836]
	cmp	w0, 0
	bne	.L934
	mov	w0, 1
	str	w0, [sp, 1900]
	b	.L935
.L934:
	str	wzr, [sp, 1900]
.L935:
	ldr	w0, [sp, 1840]
	cmp	w0, 0
	bne	.L936
	mov	w0, 1
	str	w0, [sp, 1904]
	b	.L937
.L936:
	str	wzr, [sp, 1904]
.L937:
	ldr	w0, [sp, 1844]
	cmp	w0, 0
	bne	.L938
	mov	w0, 1
	str	w0, [sp, 1908]
	b	.L939
.L938:
	str	wzr, [sp, 1908]
.L939:
	ldr	w0, [sp, 1848]
	cmp	w0, 0
	bne	.L940
	mov	w0, 1
	str	w0, [sp, 1912]
	b	.L941
.L940:
	str	wzr, [sp, 1912]
.L941:
	ldr	w0, [sp, 1852]
	cmp	w0, 0
	bne	.L942
	mov	w0, 1
	str	w0, [sp, 1916]
	b	.L943
.L942:
	str	wzr, [sp, 1916]
.L943:
	ldr	w0, [sp, 1856]
	cmp	w0, 0
	bne	.L944
	mov	w0, 1
	str	w0, [sp, 1920]
	b	.L945
.L944:
	str	wzr, [sp, 1920]
.L945:
	ldr	w0, [sp, 1860]
	cmp	w0, 0
	bne	.L946
	mov	w0, 1
	str	w0, [sp, 1924]
	b	.L947
.L946:
	str	wzr, [sp, 1924]
.L947:
	ldr	w0, [sp, 1864]
	cmp	w0, 0
	bne	.L948
	mov	w0, 1
	str	w0, [sp, 1928]
	b	.L949
.L948:
	str	wzr, [sp, 1928]
.L949:
	ldr	w0, [sp, 1868]
	cmp	w0, 0
	bne	.L950
	mov	w0, 1
	str	w0, [sp, 1932]
	b	.L951
.L950:
	str	wzr, [sp, 1932]
.L951:
	ldr	w0, [sp, 1872]
	cmp	w0, 0
	bne	.L952
	mov	w0, 1
	str	w0, [sp, 1936]
	b	.L953
.L952:
	str	wzr, [sp, 1936]
.L953:
	str	wzr, [sp, 4464]
	ldr	w0, [sp, 4464]
	lsl	w0, w0, 1
	ldr	w1, [sp, 1936]
	add	w0, w1, w0
	str	w0, [sp, 4464]
	ldr	w0, [sp, 4464]
	lsl	w0, w0, 1
	ldr	w1, [sp, 1932]
	add	w0, w1, w0
	str	w0, [sp, 4464]
	ldr	w0, [sp, 4464]
	lsl	w0, w0, 1
	ldr	w1, [sp, 1928]
	add	w0, w1, w0
	str	w0, [sp, 4464]
	ldr	w0, [sp, 4464]
	lsl	w0, w0, 1
	ldr	w1, [sp, 1924]
	add	w0, w1, w0
	str	w0, [sp, 4464]
	ldr	w0, [sp, 4464]
	lsl	w0, w0, 1
	ldr	w1, [sp, 1920]
	add	w0, w1, w0
	str	w0, [sp, 4464]
	ldr	w0, [sp, 4464]
	lsl	w0, w0, 1
	ldr	w1, [sp, 1916]
	add	w0, w1, w0
	str	w0, [sp, 4464]
	ldr	w0, [sp, 4464]
	lsl	w0, w0, 1
	ldr	w1, [sp, 1912]
	add	w0, w1, w0
	str	w0, [sp, 4464]
	ldr	w0, [sp, 4464]
	lsl	w0, w0, 1
	ldr	w1, [sp, 1908]
	add	w0, w1, w0
	str	w0, [sp, 4464]
	ldr	w0, [sp, 4464]
	lsl	w0, w0, 1
	ldr	w1, [sp, 1904]
	add	w0, w1, w0
	str	w0, [sp, 4464]
	ldr	w0, [sp, 4464]
	lsl	w0, w0, 1
	ldr	w1, [sp, 1900]
	add	w0, w1, w0
	str	w0, [sp, 4464]
	ldr	w0, [sp, 4464]
	lsl	w0, w0, 1
	ldr	w1, [sp, 1896]
	add	w0, w1, w0
	str	w0, [sp, 4464]
	ldr	w0, [sp, 4464]
	lsl	w0, w0, 1
	ldr	w1, [sp, 1892]
	add	w0, w1, w0
	str	w0, [sp, 4464]
	ldr	w0, [sp, 4464]
	lsl	w0, w0, 1
	ldr	w1, [sp, 1888]
	add	w0, w1, w0
	str	w0, [sp, 4464]
	ldr	w0, [sp, 4464]
	lsl	w0, w0, 1
	ldr	w1, [sp, 1884]
	add	w0, w1, w0
	str	w0, [sp, 4464]
	ldr	w0, [sp, 4464]
	lsl	w0, w0, 1
	ldr	w1, [sp, 1880]
	add	w0, w1, w0
	str	w0, [sp, 4464]
	ldr	w0, [sp, 4464]
	lsl	w0, w0, 1
	ldr	w1, [sp, 1876]
	add	w0, w1, w0
	str	w0, [sp, 4464]
	ldr	w0, [sp, 4464]
	str	w0, [sp, 4468]
	ldr	w0, [sp, 4468]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1940]
	ldr	w0, [sp, 1940]
	cmp	w0, 0
	bge	.L954
	ldr	w0, [sp, 1940]
	neg	w0, w0
	str	w0, [sp, 1940]
.L954:
	ldr	w0, [sp, 4468]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4468]
	ldr	w0, [sp, 4468]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1944]
	ldr	w0, [sp, 1944]
	cmp	w0, 0
	bge	.L955
	ldr	w0, [sp, 1944]
	neg	w0, w0
	str	w0, [sp, 1944]
.L955:
	ldr	w0, [sp, 4468]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4468]
	ldr	w0, [sp, 4468]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1948]
	ldr	w0, [sp, 1948]
	cmp	w0, 0
	bge	.L956
	ldr	w0, [sp, 1948]
	neg	w0, w0
	str	w0, [sp, 1948]
.L956:
	ldr	w0, [sp, 4468]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4468]
	ldr	w0, [sp, 4468]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1952]
	ldr	w0, [sp, 1952]
	cmp	w0, 0
	bge	.L957
	ldr	w0, [sp, 1952]
	neg	w0, w0
	str	w0, [sp, 1952]
.L957:
	ldr	w0, [sp, 4468]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4468]
	ldr	w0, [sp, 4468]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1956]
	ldr	w0, [sp, 1956]
	cmp	w0, 0
	bge	.L958
	ldr	w0, [sp, 1956]
	neg	w0, w0
	str	w0, [sp, 1956]
.L958:
	ldr	w0, [sp, 4468]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4468]
	ldr	w0, [sp, 4468]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1960]
	ldr	w0, [sp, 1960]
	cmp	w0, 0
	bge	.L959
	ldr	w0, [sp, 1960]
	neg	w0, w0
	str	w0, [sp, 1960]
.L959:
	ldr	w0, [sp, 4468]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4468]
	ldr	w0, [sp, 4468]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1964]
	ldr	w0, [sp, 1964]
	cmp	w0, 0
	bge	.L960
	ldr	w0, [sp, 1964]
	neg	w0, w0
	str	w0, [sp, 1964]
.L960:
	ldr	w0, [sp, 4468]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4468]
	ldr	w0, [sp, 4468]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1968]
	ldr	w0, [sp, 1968]
	cmp	w0, 0
	bge	.L961
	ldr	w0, [sp, 1968]
	neg	w0, w0
	str	w0, [sp, 1968]
.L961:
	ldr	w0, [sp, 4468]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4468]
	ldr	w0, [sp, 4468]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1972]
	ldr	w0, [sp, 1972]
	cmp	w0, 0
	bge	.L962
	ldr	w0, [sp, 1972]
	neg	w0, w0
	str	w0, [sp, 1972]
.L962:
	ldr	w0, [sp, 4468]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4468]
	ldr	w0, [sp, 4468]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1976]
	ldr	w0, [sp, 1976]
	cmp	w0, 0
	bge	.L963
	ldr	w0, [sp, 1976]
	neg	w0, w0
	str	w0, [sp, 1976]
.L963:
	ldr	w0, [sp, 4468]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4468]
	ldr	w0, [sp, 4468]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1980]
	ldr	w0, [sp, 1980]
	cmp	w0, 0
	bge	.L964
	ldr	w0, [sp, 1980]
	neg	w0, w0
	str	w0, [sp, 1980]
.L964:
	ldr	w0, [sp, 4468]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4468]
	ldr	w0, [sp, 4468]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1984]
	ldr	w0, [sp, 1984]
	cmp	w0, 0
	bge	.L965
	ldr	w0, [sp, 1984]
	neg	w0, w0
	str	w0, [sp, 1984]
.L965:
	ldr	w0, [sp, 4468]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4468]
	ldr	w0, [sp, 4468]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1988]
	ldr	w0, [sp, 1988]
	cmp	w0, 0
	bge	.L966
	ldr	w0, [sp, 1988]
	neg	w0, w0
	str	w0, [sp, 1988]
.L966:
	ldr	w0, [sp, 4468]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4468]
	ldr	w0, [sp, 4468]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1992]
	ldr	w0, [sp, 1992]
	cmp	w0, 0
	bge	.L967
	ldr	w0, [sp, 1992]
	neg	w0, w0
	str	w0, [sp, 1992]
.L967:
	ldr	w0, [sp, 4468]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4468]
	ldr	w0, [sp, 4468]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 1996]
	ldr	w0, [sp, 1996]
	cmp	w0, 0
	bge	.L968
	ldr	w0, [sp, 1996]
	neg	w0, w0
	str	w0, [sp, 1996]
.L968:
	ldr	w0, [sp, 4468]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4468]
	ldr	w0, [sp, 4468]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2000]
	ldr	w0, [sp, 2000]
	cmp	w0, 0
	bge	.L969
	ldr	w0, [sp, 2000]
	neg	w0, w0
	str	w0, [sp, 2000]
.L969:
	ldr	w0, [sp, 4468]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4468]
	mov	w0, 1
	str	w0, [sp, 4472]
	ldr	w0, [sp, 4472]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2004]
	ldr	w0, [sp, 2004]
	cmp	w0, 0
	bge	.L970
	ldr	w0, [sp, 2004]
	neg	w0, w0
	str	w0, [sp, 2004]
.L970:
	ldr	w0, [sp, 4472]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4472]
	ldr	w0, [sp, 4472]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2008]
	ldr	w0, [sp, 2008]
	cmp	w0, 0
	bge	.L971
	ldr	w0, [sp, 2008]
	neg	w0, w0
	str	w0, [sp, 2008]
.L971:
	ldr	w0, [sp, 4472]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4472]
	ldr	w0, [sp, 4472]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2012]
	ldr	w0, [sp, 2012]
	cmp	w0, 0
	bge	.L972
	ldr	w0, [sp, 2012]
	neg	w0, w0
	str	w0, [sp, 2012]
.L972:
	ldr	w0, [sp, 4472]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4472]
	ldr	w0, [sp, 4472]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2016]
	ldr	w0, [sp, 2016]
	cmp	w0, 0
	bge	.L973
	ldr	w0, [sp, 2016]
	neg	w0, w0
	str	w0, [sp, 2016]
.L973:
	ldr	w0, [sp, 4472]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4472]
	ldr	w0, [sp, 4472]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2020]
	ldr	w0, [sp, 2020]
	cmp	w0, 0
	bge	.L974
	ldr	w0, [sp, 2020]
	neg	w0, w0
	str	w0, [sp, 2020]
.L974:
	ldr	w0, [sp, 4472]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4472]
	ldr	w0, [sp, 4472]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2024]
	ldr	w0, [sp, 2024]
	cmp	w0, 0
	bge	.L975
	ldr	w0, [sp, 2024]
	neg	w0, w0
	str	w0, [sp, 2024]
.L975:
	ldr	w0, [sp, 4472]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4472]
	ldr	w0, [sp, 4472]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2028]
	ldr	w0, [sp, 2028]
	cmp	w0, 0
	bge	.L976
	ldr	w0, [sp, 2028]
	neg	w0, w0
	str	w0, [sp, 2028]
.L976:
	ldr	w0, [sp, 4472]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4472]
	ldr	w0, [sp, 4472]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2032]
	ldr	w0, [sp, 2032]
	cmp	w0, 0
	bge	.L977
	ldr	w0, [sp, 2032]
	neg	w0, w0
	str	w0, [sp, 2032]
.L977:
	ldr	w0, [sp, 4472]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4472]
	ldr	w0, [sp, 4472]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2036]
	ldr	w0, [sp, 2036]
	cmp	w0, 0
	bge	.L978
	ldr	w0, [sp, 2036]
	neg	w0, w0
	str	w0, [sp, 2036]
.L978:
	ldr	w0, [sp, 4472]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4472]
	ldr	w0, [sp, 4472]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2040]
	ldr	w0, [sp, 2040]
	cmp	w0, 0
	bge	.L979
	ldr	w0, [sp, 2040]
	neg	w0, w0
	str	w0, [sp, 2040]
.L979:
	ldr	w0, [sp, 4472]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4472]
	ldr	w0, [sp, 4472]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2044]
	ldr	w0, [sp, 2044]
	cmp	w0, 0
	bge	.L980
	ldr	w0, [sp, 2044]
	neg	w0, w0
	str	w0, [sp, 2044]
.L980:
	ldr	w0, [sp, 4472]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4472]
	ldr	w0, [sp, 4472]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2048]
	ldr	w0, [sp, 2048]
	cmp	w0, 0
	bge	.L981
	ldr	w0, [sp, 2048]
	neg	w0, w0
	str	w0, [sp, 2048]
.L981:
	ldr	w0, [sp, 4472]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4472]
	ldr	w0, [sp, 4472]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2052]
	ldr	w0, [sp, 2052]
	cmp	w0, 0
	bge	.L982
	ldr	w0, [sp, 2052]
	neg	w0, w0
	str	w0, [sp, 2052]
.L982:
	ldr	w0, [sp, 4472]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4472]
	ldr	w0, [sp, 4472]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2056]
	ldr	w0, [sp, 2056]
	cmp	w0, 0
	bge	.L983
	ldr	w0, [sp, 2056]
	neg	w0, w0
	str	w0, [sp, 2056]
.L983:
	ldr	w0, [sp, 4472]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4472]
	ldr	w0, [sp, 4472]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2060]
	ldr	w0, [sp, 2060]
	cmp	w0, 0
	bge	.L984
	ldr	w0, [sp, 2060]
	neg	w0, w0
	str	w0, [sp, 2060]
.L984:
	ldr	w0, [sp, 4472]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4472]
	ldr	w0, [sp, 4472]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2064]
	ldr	w0, [sp, 2064]
	cmp	w0, 0
	bge	.L985
	ldr	w0, [sp, 2064]
	neg	w0, w0
	str	w0, [sp, 2064]
.L985:
	ldr	w0, [sp, 4472]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4472]
	ldr	w0, [sp, 1940]
	cmp	w0, 0
	bne	.L986
	ldr	w0, [sp, 2004]
	cmp	w0, 0
	beq	.L987
.L986:
	mov	w0, 1
	str	w0, [sp, 2196]
	b	.L988
.L987:
	str	wzr, [sp, 2196]
.L988:
	ldr	w0, [sp, 1940]
	cmp	w0, 0
	beq	.L989
	ldr	w0, [sp, 2004]
	cmp	w0, 0
	beq	.L989
	mov	w0, 1
	str	w0, [sp, 2200]
	b	.L990
.L989:
	str	wzr, [sp, 2200]
.L990:
	ldr	w0, [sp, 2200]
	cmp	w0, 0
	bne	.L991
	mov	w0, 1
	str	w0, [sp, 2204]
	b	.L992
.L991:
	str	wzr, [sp, 2204]
.L992:
	ldr	w0, [sp, 2196]
	cmp	w0, 0
	beq	.L993
	ldr	w0, [sp, 2204]
	cmp	w0, 0
	beq	.L993
	mov	w0, 1
	str	w0, [sp, 2192]
	b	.L994
.L993:
	str	wzr, [sp, 2192]
.L994:
	ldr	w0, [sp, 2192]
	cmp	w0, 0
	beq	.L995
	mov	w0, 1
	str	w0, [sp, 2208]
	b	.L996
.L995:
	str	wzr, [sp, 2208]
.L996:
	str	wzr, [sp, 4476]
	ldr	w0, [sp, 4476]
	cmp	w0, 0
	bne	.L997
	mov	w0, 1
	str	w0, [sp, 2212]
	b	.L998
.L997:
	str	wzr, [sp, 2212]
.L998:
	ldr	w0, [sp, 2208]
	cmp	w0, 0
	beq	.L999
	ldr	w0, [sp, 2212]
	cmp	w0, 0
	beq	.L999
	mov	w0, 1
	str	w0, [sp, 2128]
	b	.L1000
.L999:
	str	wzr, [sp, 2128]
.L1000:
	ldr	w0, [sp, 1940]
	cmp	w0, 0
	beq	.L1001
	ldr	w0, [sp, 2004]
	cmp	w0, 0
	beq	.L1001
	mov	w0, 1
	str	w0, [sp, 2216]
	b	.L2237
.L1001:
	str	wzr, [sp, 2216]
.L2237:
	str	wzr, [sp, 4480]
	ldr	w0, [sp, 2216]
	cmp	w0, 0
	bne	.L1003
	ldr	w0, [sp, 4480]
	cmp	w0, 0
	beq	.L1004
.L1003:
	mov	w0, 1
	str	w0, [sp, 2068]
	b	.L1005
.L1004:
	str	wzr, [sp, 2068]
.L1005:
	ldr	w0, [sp, 1944]
	cmp	w0, 0
	bne	.L1006
	ldr	w0, [sp, 2008]
	cmp	w0, 0
	beq	.L1007
.L1006:
	mov	w0, 1
	str	w0, [sp, 2224]
	b	.L1008
.L1007:
	str	wzr, [sp, 2224]
.L1008:
	ldr	w0, [sp, 1944]
	cmp	w0, 0
	beq	.L1009
	ldr	w0, [sp, 2008]
	cmp	w0, 0
	beq	.L1009
	mov	w0, 1
	str	w0, [sp, 2228]
	b	.L1010
.L1009:
	str	wzr, [sp, 2228]
.L1010:
	ldr	w0, [sp, 2228]
	cmp	w0, 0
	bne	.L1011
	mov	w0, 1
	str	w0, [sp, 2232]
	b	.L1012
.L1011:
	str	wzr, [sp, 2232]
.L1012:
	ldr	w0, [sp, 2224]
	cmp	w0, 0
	beq	.L1013
	ldr	w0, [sp, 2232]
	cmp	w0, 0
	beq	.L1013
	mov	w0, 1
	str	w0, [sp, 2220]
	b	.L1014
.L1013:
	str	wzr, [sp, 2220]
.L1014:
	ldr	w0, [sp, 2220]
	cmp	w0, 0
	bne	.L1015
	ldr	w0, [sp, 2068]
	cmp	w0, 0
	beq	.L1016
.L1015:
	mov	w0, 1
	str	w0, [sp, 2236]
	b	.L1017
.L1016:
	str	wzr, [sp, 2236]
.L1017:
	ldr	w0, [sp, 2220]
	cmp	w0, 0
	beq	.L1018
	ldr	w0, [sp, 2068]
	cmp	w0, 0
	beq	.L1018
	mov	w0, 1
	str	w0, [sp, 2240]
	b	.L1019
.L1018:
	str	wzr, [sp, 2240]
.L1019:
	ldr	w0, [sp, 2240]
	cmp	w0, 0
	bne	.L1020
	mov	w0, 1
	str	w0, [sp, 2244]
	b	.L1021
.L1020:
	str	wzr, [sp, 2244]
.L1021:
	ldr	w0, [sp, 2236]
	cmp	w0, 0
	beq	.L1022
	ldr	w0, [sp, 2244]
	cmp	w0, 0
	beq	.L1022
	mov	w0, 1
	str	w0, [sp, 2132]
	b	.L1023
.L1022:
	str	wzr, [sp, 2132]
.L1023:
	ldr	w0, [sp, 1944]
	cmp	w0, 0
	beq	.L1024
	ldr	w0, [sp, 2008]
	cmp	w0, 0
	beq	.L1024
	mov	w0, 1
	str	w0, [sp, 2248]
	b	.L1025
.L1024:
	str	wzr, [sp, 2248]
.L1025:
	ldr	w0, [sp, 2220]
	cmp	w0, 0
	beq	.L1026
	ldr	w0, [sp, 2068]
	cmp	w0, 0
	beq	.L1026
	mov	w0, 1
	str	w0, [sp, 2252]
	b	.L1027
.L1026:
	str	wzr, [sp, 2252]
.L1027:
	ldr	w0, [sp, 2248]
	cmp	w0, 0
	bne	.L1028
	ldr	w0, [sp, 2252]
	cmp	w0, 0
	beq	.L1029
.L1028:
	mov	w0, 1
	str	w0, [sp, 2072]
	b	.L1030
.L1029:
	str	wzr, [sp, 2072]
.L1030:
	ldr	w0, [sp, 1948]
	cmp	w0, 0
	bne	.L1031
	ldr	w0, [sp, 2012]
	cmp	w0, 0
	beq	.L1032
.L1031:
	mov	w0, 1
	str	w0, [sp, 2260]
	b	.L1033
.L1032:
	str	wzr, [sp, 2260]
.L1033:
	ldr	w0, [sp, 1948]
	cmp	w0, 0
	beq	.L1034
	ldr	w0, [sp, 2012]
	cmp	w0, 0
	beq	.L1034
	mov	w0, 1
	str	w0, [sp, 2264]
	b	.L1035
.L1034:
	str	wzr, [sp, 2264]
.L1035:
	ldr	w0, [sp, 2264]
	cmp	w0, 0
	bne	.L1036
	mov	w0, 1
	str	w0, [sp, 2268]
	b	.L1037
.L1036:
	str	wzr, [sp, 2268]
.L1037:
	ldr	w0, [sp, 2260]
	cmp	w0, 0
	beq	.L1038
	ldr	w0, [sp, 2268]
	cmp	w0, 0
	beq	.L1038
	mov	w0, 1
	str	w0, [sp, 2256]
	b	.L1039
.L1038:
	str	wzr, [sp, 2256]
.L1039:
	ldr	w0, [sp, 2256]
	cmp	w0, 0
	bne	.L1040
	ldr	w0, [sp, 2072]
	cmp	w0, 0
	beq	.L1041
.L1040:
	mov	w0, 1
	str	w0, [sp, 2272]
	b	.L1042
.L1041:
	str	wzr, [sp, 2272]
.L1042:
	ldr	w0, [sp, 2256]
	cmp	w0, 0
	beq	.L1043
	ldr	w0, [sp, 2072]
	cmp	w0, 0
	beq	.L1043
	mov	w0, 1
	str	w0, [sp, 2276]
	b	.L1044
.L1043:
	str	wzr, [sp, 2276]
.L1044:
	ldr	w0, [sp, 2276]
	cmp	w0, 0
	bne	.L1045
	mov	w0, 1
	str	w0, [sp, 2280]
	b	.L1046
.L1045:
	str	wzr, [sp, 2280]
.L1046:
	ldr	w0, [sp, 2272]
	cmp	w0, 0
	beq	.L1047
	ldr	w0, [sp, 2280]
	cmp	w0, 0
	beq	.L1047
	mov	w0, 1
	str	w0, [sp, 2136]
	b	.L1048
.L1047:
	str	wzr, [sp, 2136]
.L1048:
	ldr	w0, [sp, 1948]
	cmp	w0, 0
	beq	.L1049
	ldr	w0, [sp, 2012]
	cmp	w0, 0
	beq	.L1049
	mov	w0, 1
	str	w0, [sp, 2284]
	b	.L1050
.L1049:
	str	wzr, [sp, 2284]
.L1050:
	ldr	w0, [sp, 2256]
	cmp	w0, 0
	beq	.L1051
	ldr	w0, [sp, 2072]
	cmp	w0, 0
	beq	.L1051
	mov	w0, 1
	str	w0, [sp, 2288]
	b	.L1052
.L1051:
	str	wzr, [sp, 2288]
.L1052:
	ldr	w0, [sp, 2284]
	cmp	w0, 0
	bne	.L1053
	ldr	w0, [sp, 2288]
	cmp	w0, 0
	beq	.L1054
.L1053:
	mov	w0, 1
	str	w0, [sp, 2076]
	b	.L1055
.L1054:
	str	wzr, [sp, 2076]
.L1055:
	ldr	w0, [sp, 1952]
	cmp	w0, 0
	bne	.L1056
	ldr	w0, [sp, 2016]
	cmp	w0, 0
	beq	.L1057
.L1056:
	mov	w0, 1
	str	w0, [sp, 2296]
	b	.L1058
.L1057:
	str	wzr, [sp, 2296]
.L1058:
	ldr	w0, [sp, 1952]
	cmp	w0, 0
	beq	.L1059
	ldr	w0, [sp, 2016]
	cmp	w0, 0
	beq	.L1059
	mov	w0, 1
	str	w0, [sp, 2300]
	b	.L1060
.L1059:
	str	wzr, [sp, 2300]
.L1060:
	ldr	w0, [sp, 2300]
	cmp	w0, 0
	bne	.L1061
	mov	w0, 1
	str	w0, [sp, 2304]
	b	.L1062
.L1061:
	str	wzr, [sp, 2304]
.L1062:
	ldr	w0, [sp, 2296]
	cmp	w0, 0
	beq	.L1063
	ldr	w0, [sp, 2304]
	cmp	w0, 0
	beq	.L1063
	mov	w0, 1
	str	w0, [sp, 2292]
	b	.L1064
.L1063:
	str	wzr, [sp, 2292]
.L1064:
	ldr	w0, [sp, 2292]
	cmp	w0, 0
	bne	.L1065
	ldr	w0, [sp, 2076]
	cmp	w0, 0
	beq	.L1066
.L1065:
	mov	w0, 1
	str	w0, [sp, 2308]
	b	.L1067
.L1066:
	str	wzr, [sp, 2308]
.L1067:
	ldr	w0, [sp, 2292]
	cmp	w0, 0
	beq	.L1068
	ldr	w0, [sp, 2076]
	cmp	w0, 0
	beq	.L1068
	mov	w0, 1
	str	w0, [sp, 2312]
	b	.L1069
.L1068:
	str	wzr, [sp, 2312]
.L1069:
	ldr	w0, [sp, 2312]
	cmp	w0, 0
	bne	.L1070
	mov	w0, 1
	str	w0, [sp, 2316]
	b	.L1071
.L1070:
	str	wzr, [sp, 2316]
.L1071:
	ldr	w0, [sp, 2308]
	cmp	w0, 0
	beq	.L1072
	ldr	w0, [sp, 2316]
	cmp	w0, 0
	beq	.L1072
	mov	w0, 1
	str	w0, [sp, 2140]
	b	.L1073
.L1072:
	str	wzr, [sp, 2140]
.L1073:
	ldr	w0, [sp, 1952]
	cmp	w0, 0
	beq	.L1074
	ldr	w0, [sp, 2016]
	cmp	w0, 0
	beq	.L1074
	mov	w0, 1
	str	w0, [sp, 2320]
	b	.L1075
.L1074:
	str	wzr, [sp, 2320]
.L1075:
	ldr	w0, [sp, 2292]
	cmp	w0, 0
	beq	.L1076
	ldr	w0, [sp, 2076]
	cmp	w0, 0
	beq	.L1076
	mov	w0, 1
	str	w0, [sp, 2324]
	b	.L1077
.L1076:
	str	wzr, [sp, 2324]
.L1077:
	ldr	w0, [sp, 2320]
	cmp	w0, 0
	bne	.L1078
	ldr	w0, [sp, 2324]
	cmp	w0, 0
	beq	.L1079
.L1078:
	mov	w0, 1
	str	w0, [sp, 2080]
	b	.L1080
.L1079:
	str	wzr, [sp, 2080]
.L1080:
	ldr	w0, [sp, 1956]
	cmp	w0, 0
	bne	.L1081
	ldr	w0, [sp, 2020]
	cmp	w0, 0
	beq	.L1082
.L1081:
	mov	w0, 1
	str	w0, [sp, 2332]
	b	.L1083
.L1082:
	str	wzr, [sp, 2332]
.L1083:
	ldr	w0, [sp, 1956]
	cmp	w0, 0
	beq	.L1084
	ldr	w0, [sp, 2020]
	cmp	w0, 0
	beq	.L1084
	mov	w0, 1
	str	w0, [sp, 2336]
	b	.L1085
.L1084:
	str	wzr, [sp, 2336]
.L1085:
	ldr	w0, [sp, 2336]
	cmp	w0, 0
	bne	.L1086
	mov	w0, 1
	str	w0, [sp, 2340]
	b	.L1087
.L1086:
	str	wzr, [sp, 2340]
.L1087:
	ldr	w0, [sp, 2332]
	cmp	w0, 0
	beq	.L1088
	ldr	w0, [sp, 2340]
	cmp	w0, 0
	beq	.L1088
	mov	w0, 1
	str	w0, [sp, 2328]
	b	.L1089
.L1088:
	str	wzr, [sp, 2328]
.L1089:
	ldr	w0, [sp, 2328]
	cmp	w0, 0
	bne	.L1090
	ldr	w0, [sp, 2080]
	cmp	w0, 0
	beq	.L1091
.L1090:
	mov	w0, 1
	str	w0, [sp, 2344]
	b	.L1092
.L1091:
	str	wzr, [sp, 2344]
.L1092:
	ldr	w0, [sp, 2328]
	cmp	w0, 0
	beq	.L1093
	ldr	w0, [sp, 2080]
	cmp	w0, 0
	beq	.L1093
	mov	w0, 1
	str	w0, [sp, 2348]
	b	.L1094
.L1093:
	str	wzr, [sp, 2348]
.L1094:
	ldr	w0, [sp, 2348]
	cmp	w0, 0
	bne	.L1095
	mov	w0, 1
	str	w0, [sp, 2352]
	b	.L1096
.L1095:
	str	wzr, [sp, 2352]
.L1096:
	ldr	w0, [sp, 2344]
	cmp	w0, 0
	beq	.L1097
	ldr	w0, [sp, 2352]
	cmp	w0, 0
	beq	.L1097
	mov	w0, 1
	str	w0, [sp, 2144]
	b	.L1098
.L1097:
	str	wzr, [sp, 2144]
.L1098:
	ldr	w0, [sp, 1956]
	cmp	w0, 0
	beq	.L1099
	ldr	w0, [sp, 2020]
	cmp	w0, 0
	beq	.L1099
	mov	w0, 1
	str	w0, [sp, 2356]
	b	.L1100
.L1099:
	str	wzr, [sp, 2356]
.L1100:
	ldr	w0, [sp, 2328]
	cmp	w0, 0
	beq	.L1101
	ldr	w0, [sp, 2080]
	cmp	w0, 0
	beq	.L1101
	mov	w0, 1
	str	w0, [sp, 2360]
	b	.L1102
.L1101:
	str	wzr, [sp, 2360]
.L1102:
	ldr	w0, [sp, 2356]
	cmp	w0, 0
	bne	.L1103
	ldr	w0, [sp, 2360]
	cmp	w0, 0
	beq	.L1104
.L1103:
	mov	w0, 1
	str	w0, [sp, 2084]
	b	.L1105
.L1104:
	str	wzr, [sp, 2084]
.L1105:
	ldr	w0, [sp, 1960]
	cmp	w0, 0
	bne	.L1106
	ldr	w0, [sp, 2024]
	cmp	w0, 0
	beq	.L1107
.L1106:
	mov	w0, 1
	str	w0, [sp, 2368]
	b	.L1108
.L1107:
	str	wzr, [sp, 2368]
.L1108:
	ldr	w0, [sp, 1960]
	cmp	w0, 0
	beq	.L1109
	ldr	w0, [sp, 2024]
	cmp	w0, 0
	beq	.L1109
	mov	w0, 1
	str	w0, [sp, 2372]
	b	.L1110
.L1109:
	str	wzr, [sp, 2372]
.L1110:
	ldr	w0, [sp, 2372]
	cmp	w0, 0
	bne	.L1111
	mov	w0, 1
	str	w0, [sp, 2376]
	b	.L1112
.L1111:
	str	wzr, [sp, 2376]
.L1112:
	ldr	w0, [sp, 2368]
	cmp	w0, 0
	beq	.L1113
	ldr	w0, [sp, 2376]
	cmp	w0, 0
	beq	.L1113
	mov	w0, 1
	str	w0, [sp, 2364]
	b	.L1114
.L1113:
	str	wzr, [sp, 2364]
.L1114:
	ldr	w0, [sp, 2364]
	cmp	w0, 0
	bne	.L1115
	ldr	w0, [sp, 2084]
	cmp	w0, 0
	beq	.L1116
.L1115:
	mov	w0, 1
	str	w0, [sp, 2380]
	b	.L1117
.L1116:
	str	wzr, [sp, 2380]
.L1117:
	ldr	w0, [sp, 2364]
	cmp	w0, 0
	beq	.L1118
	ldr	w0, [sp, 2084]
	cmp	w0, 0
	beq	.L1118
	mov	w0, 1
	str	w0, [sp, 2384]
	b	.L1119
.L1118:
	str	wzr, [sp, 2384]
.L1119:
	ldr	w0, [sp, 2384]
	cmp	w0, 0
	bne	.L1120
	mov	w0, 1
	str	w0, [sp, 2388]
	b	.L1121
.L1120:
	str	wzr, [sp, 2388]
.L1121:
	ldr	w0, [sp, 2380]
	cmp	w0, 0
	beq	.L1122
	ldr	w0, [sp, 2388]
	cmp	w0, 0
	beq	.L1122
	mov	w0, 1
	str	w0, [sp, 2148]
	b	.L1123
.L1122:
	str	wzr, [sp, 2148]
.L1123:
	ldr	w0, [sp, 1960]
	cmp	w0, 0
	beq	.L1124
	ldr	w0, [sp, 2024]
	cmp	w0, 0
	beq	.L1124
	mov	w0, 1
	str	w0, [sp, 2392]
	b	.L1125
.L1124:
	str	wzr, [sp, 2392]
.L1125:
	ldr	w0, [sp, 2364]
	cmp	w0, 0
	beq	.L1126
	ldr	w0, [sp, 2084]
	cmp	w0, 0
	beq	.L1126
	mov	w0, 1
	str	w0, [sp, 2396]
	b	.L1127
.L1126:
	str	wzr, [sp, 2396]
.L1127:
	ldr	w0, [sp, 2392]
	cmp	w0, 0
	bne	.L1128
	ldr	w0, [sp, 2396]
	cmp	w0, 0
	beq	.L1129
.L1128:
	mov	w0, 1
	str	w0, [sp, 2088]
	b	.L1130
.L1129:
	str	wzr, [sp, 2088]
.L1130:
	ldr	w0, [sp, 1964]
	cmp	w0, 0
	bne	.L1131
	ldr	w0, [sp, 2028]
	cmp	w0, 0
	beq	.L1132
.L1131:
	mov	w0, 1
	str	w0, [sp, 2404]
	b	.L1133
.L1132:
	str	wzr, [sp, 2404]
.L1133:
	ldr	w0, [sp, 1964]
	cmp	w0, 0
	beq	.L1134
	ldr	w0, [sp, 2028]
	cmp	w0, 0
	beq	.L1134
	mov	w0, 1
	str	w0, [sp, 2408]
	b	.L1135
.L1134:
	str	wzr, [sp, 2408]
.L1135:
	ldr	w0, [sp, 2408]
	cmp	w0, 0
	bne	.L1136
	mov	w0, 1
	str	w0, [sp, 2412]
	b	.L1137
.L1136:
	str	wzr, [sp, 2412]
.L1137:
	ldr	w0, [sp, 2404]
	cmp	w0, 0
	beq	.L1138
	ldr	w0, [sp, 2412]
	cmp	w0, 0
	beq	.L1138
	mov	w0, 1
	str	w0, [sp, 2400]
	b	.L1139
.L1138:
	str	wzr, [sp, 2400]
.L1139:
	ldr	w0, [sp, 2400]
	cmp	w0, 0
	bne	.L1140
	ldr	w0, [sp, 2088]
	cmp	w0, 0
	beq	.L1141
.L1140:
	mov	w0, 1
	str	w0, [sp, 2416]
	b	.L1142
.L1141:
	str	wzr, [sp, 2416]
.L1142:
	ldr	w0, [sp, 2400]
	cmp	w0, 0
	beq	.L1143
	ldr	w0, [sp, 2088]
	cmp	w0, 0
	beq	.L1143
	mov	w0, 1
	str	w0, [sp, 2420]
	b	.L1144
.L1143:
	str	wzr, [sp, 2420]
.L1144:
	ldr	w0, [sp, 2420]
	cmp	w0, 0
	bne	.L1145
	mov	w0, 1
	str	w0, [sp, 2424]
	b	.L1146
.L1145:
	str	wzr, [sp, 2424]
.L1146:
	ldr	w0, [sp, 2416]
	cmp	w0, 0
	beq	.L1147
	ldr	w0, [sp, 2424]
	cmp	w0, 0
	beq	.L1147
	mov	w0, 1
	str	w0, [sp, 2152]
	b	.L1148
.L1147:
	str	wzr, [sp, 2152]
.L1148:
	ldr	w0, [sp, 1964]
	cmp	w0, 0
	beq	.L1149
	ldr	w0, [sp, 2028]
	cmp	w0, 0
	beq	.L1149
	mov	w0, 1
	str	w0, [sp, 2428]
	b	.L1150
.L1149:
	str	wzr, [sp, 2428]
.L1150:
	ldr	w0, [sp, 2400]
	cmp	w0, 0
	beq	.L1151
	ldr	w0, [sp, 2088]
	cmp	w0, 0
	beq	.L1151
	mov	w0, 1
	str	w0, [sp, 2432]
	b	.L1152
.L1151:
	str	wzr, [sp, 2432]
.L1152:
	ldr	w0, [sp, 2428]
	cmp	w0, 0
	bne	.L1153
	ldr	w0, [sp, 2432]
	cmp	w0, 0
	beq	.L1154
.L1153:
	mov	w0, 1
	str	w0, [sp, 2092]
	b	.L1155
.L1154:
	str	wzr, [sp, 2092]
.L1155:
	ldr	w0, [sp, 1968]
	cmp	w0, 0
	bne	.L1156
	ldr	w0, [sp, 2032]
	cmp	w0, 0
	beq	.L1157
.L1156:
	mov	w0, 1
	str	w0, [sp, 2440]
	b	.L1158
.L1157:
	str	wzr, [sp, 2440]
.L1158:
	ldr	w0, [sp, 1968]
	cmp	w0, 0
	beq	.L1159
	ldr	w0, [sp, 2032]
	cmp	w0, 0
	beq	.L1159
	mov	w0, 1
	str	w0, [sp, 2444]
	b	.L1160
.L1159:
	str	wzr, [sp, 2444]
.L1160:
	ldr	w0, [sp, 2444]
	cmp	w0, 0
	bne	.L1161
	mov	w0, 1
	str	w0, [sp, 2448]
	b	.L1162
.L1161:
	str	wzr, [sp, 2448]
.L1162:
	ldr	w0, [sp, 2440]
	cmp	w0, 0
	beq	.L1163
	ldr	w0, [sp, 2448]
	cmp	w0, 0
	beq	.L1163
	mov	w0, 1
	str	w0, [sp, 2436]
	b	.L1164
.L1163:
	str	wzr, [sp, 2436]
.L1164:
	ldr	w0, [sp, 2436]
	cmp	w0, 0
	bne	.L1165
	ldr	w0, [sp, 2092]
	cmp	w0, 0
	beq	.L1166
.L1165:
	mov	w0, 1
	str	w0, [sp, 2452]
	b	.L1167
.L1166:
	str	wzr, [sp, 2452]
.L1167:
	ldr	w0, [sp, 2436]
	cmp	w0, 0
	beq	.L1168
	ldr	w0, [sp, 2092]
	cmp	w0, 0
	beq	.L1168
	mov	w0, 1
	str	w0, [sp, 2456]
	b	.L1169
.L1168:
	str	wzr, [sp, 2456]
.L1169:
	ldr	w0, [sp, 2456]
	cmp	w0, 0
	bne	.L1170
	mov	w0, 1
	str	w0, [sp, 2460]
	b	.L1171
.L1170:
	str	wzr, [sp, 2460]
.L1171:
	ldr	w0, [sp, 2452]
	cmp	w0, 0
	beq	.L1172
	ldr	w0, [sp, 2460]
	cmp	w0, 0
	beq	.L1172
	mov	w0, 1
	str	w0, [sp, 2156]
	b	.L1173
.L1172:
	str	wzr, [sp, 2156]
.L1173:
	ldr	w0, [sp, 1968]
	cmp	w0, 0
	beq	.L1174
	ldr	w0, [sp, 2032]
	cmp	w0, 0
	beq	.L1174
	mov	w0, 1
	str	w0, [sp, 2464]
	b	.L1175
.L1174:
	str	wzr, [sp, 2464]
.L1175:
	ldr	w0, [sp, 2436]
	cmp	w0, 0
	beq	.L1176
	ldr	w0, [sp, 2092]
	cmp	w0, 0
	beq	.L1176
	mov	w0, 1
	str	w0, [sp, 2468]
	b	.L1177
.L1176:
	str	wzr, [sp, 2468]
.L1177:
	ldr	w0, [sp, 2464]
	cmp	w0, 0
	bne	.L1178
	ldr	w0, [sp, 2468]
	cmp	w0, 0
	beq	.L1179
.L1178:
	mov	w0, 1
	str	w0, [sp, 2096]
	b	.L1180
.L1179:
	str	wzr, [sp, 2096]
.L1180:
	ldr	w0, [sp, 1972]
	cmp	w0, 0
	bne	.L1181
	ldr	w0, [sp, 2036]
	cmp	w0, 0
	beq	.L1182
.L1181:
	mov	w0, 1
	str	w0, [sp, 2476]
	b	.L1183
.L1182:
	str	wzr, [sp, 2476]
.L1183:
	ldr	w0, [sp, 1972]
	cmp	w0, 0
	beq	.L1184
	ldr	w0, [sp, 2036]
	cmp	w0, 0
	beq	.L1184
	mov	w0, 1
	str	w0, [sp, 2480]
	b	.L1185
.L1184:
	str	wzr, [sp, 2480]
.L1185:
	ldr	w0, [sp, 2480]
	cmp	w0, 0
	bne	.L1186
	mov	w0, 1
	str	w0, [sp, 2484]
	b	.L1187
.L1186:
	str	wzr, [sp, 2484]
.L1187:
	ldr	w0, [sp, 2476]
	cmp	w0, 0
	beq	.L1188
	ldr	w0, [sp, 2484]
	cmp	w0, 0
	beq	.L1188
	mov	w0, 1
	str	w0, [sp, 2472]
	b	.L1189
.L1188:
	str	wzr, [sp, 2472]
.L1189:
	ldr	w0, [sp, 2472]
	cmp	w0, 0
	bne	.L1190
	ldr	w0, [sp, 2096]
	cmp	w0, 0
	beq	.L1191
.L1190:
	mov	w0, 1
	str	w0, [sp, 2488]
	b	.L1192
.L1191:
	str	wzr, [sp, 2488]
.L1192:
	ldr	w0, [sp, 2472]
	cmp	w0, 0
	beq	.L1193
	ldr	w0, [sp, 2096]
	cmp	w0, 0
	beq	.L1193
	mov	w0, 1
	str	w0, [sp, 2492]
	b	.L1194
.L1193:
	str	wzr, [sp, 2492]
.L1194:
	ldr	w0, [sp, 2492]
	cmp	w0, 0
	bne	.L1195
	mov	w0, 1
	str	w0, [sp, 2496]
	b	.L1196
.L1195:
	str	wzr, [sp, 2496]
.L1196:
	ldr	w0, [sp, 2488]
	cmp	w0, 0
	beq	.L1197
	ldr	w0, [sp, 2496]
	cmp	w0, 0
	beq	.L1197
	mov	w0, 1
	str	w0, [sp, 2160]
	b	.L1198
.L1197:
	str	wzr, [sp, 2160]
.L1198:
	ldr	w0, [sp, 1972]
	cmp	w0, 0
	beq	.L1199
	ldr	w0, [sp, 2036]
	cmp	w0, 0
	beq	.L1199
	mov	w0, 1
	str	w0, [sp, 2500]
	b	.L1200
.L1199:
	str	wzr, [sp, 2500]
.L1200:
	ldr	w0, [sp, 2472]
	cmp	w0, 0
	beq	.L1201
	ldr	w0, [sp, 2096]
	cmp	w0, 0
	beq	.L1201
	mov	w0, 1
	str	w0, [sp, 2504]
	b	.L1202
.L1201:
	str	wzr, [sp, 2504]
.L1202:
	ldr	w0, [sp, 2500]
	cmp	w0, 0
	bne	.L1203
	ldr	w0, [sp, 2504]
	cmp	w0, 0
	beq	.L1204
.L1203:
	mov	w0, 1
	str	w0, [sp, 2100]
	b	.L1205
.L1204:
	str	wzr, [sp, 2100]
.L1205:
	ldr	w0, [sp, 1976]
	cmp	w0, 0
	bne	.L1206
	ldr	w0, [sp, 2040]
	cmp	w0, 0
	beq	.L1207
.L1206:
	mov	w0, 1
	str	w0, [sp, 2512]
	b	.L1208
.L1207:
	str	wzr, [sp, 2512]
.L1208:
	ldr	w0, [sp, 1976]
	cmp	w0, 0
	beq	.L1209
	ldr	w0, [sp, 2040]
	cmp	w0, 0
	beq	.L1209
	mov	w0, 1
	str	w0, [sp, 2516]
	b	.L1210
.L1209:
	str	wzr, [sp, 2516]
.L1210:
	ldr	w0, [sp, 2516]
	cmp	w0, 0
	bne	.L1211
	mov	w0, 1
	str	w0, [sp, 2520]
	b	.L1212
.L1211:
	str	wzr, [sp, 2520]
.L1212:
	ldr	w0, [sp, 2512]
	cmp	w0, 0
	beq	.L1213
	ldr	w0, [sp, 2520]
	cmp	w0, 0
	beq	.L1213
	mov	w0, 1
	str	w0, [sp, 2508]
	b	.L1214
.L1213:
	str	wzr, [sp, 2508]
.L1214:
	ldr	w0, [sp, 2508]
	cmp	w0, 0
	bne	.L1215
	ldr	w0, [sp, 2100]
	cmp	w0, 0
	beq	.L1216
.L1215:
	mov	w0, 1
	str	w0, [sp, 2524]
	b	.L1217
.L1216:
	str	wzr, [sp, 2524]
.L1217:
	ldr	w0, [sp, 2508]
	cmp	w0, 0
	beq	.L1218
	ldr	w0, [sp, 2100]
	cmp	w0, 0
	beq	.L1218
	mov	w0, 1
	str	w0, [sp, 2528]
	b	.L1219
.L1218:
	str	wzr, [sp, 2528]
.L1219:
	ldr	w0, [sp, 2528]
	cmp	w0, 0
	bne	.L1220
	mov	w0, 1
	str	w0, [sp, 2532]
	b	.L1221
.L1220:
	str	wzr, [sp, 2532]
.L1221:
	ldr	w0, [sp, 2524]
	cmp	w0, 0
	beq	.L1222
	ldr	w0, [sp, 2532]
	cmp	w0, 0
	beq	.L1222
	mov	w0, 1
	str	w0, [sp, 2164]
	b	.L1223
.L1222:
	str	wzr, [sp, 2164]
.L1223:
	ldr	w0, [sp, 1976]
	cmp	w0, 0
	beq	.L1224
	ldr	w0, [sp, 2040]
	cmp	w0, 0
	beq	.L1224
	mov	w0, 1
	str	w0, [sp, 2536]
	b	.L1225
.L1224:
	str	wzr, [sp, 2536]
.L1225:
	ldr	w0, [sp, 2508]
	cmp	w0, 0
	beq	.L1226
	ldr	w0, [sp, 2100]
	cmp	w0, 0
	beq	.L1226
	mov	w0, 1
	str	w0, [sp, 2540]
	b	.L1227
.L1226:
	str	wzr, [sp, 2540]
.L1227:
	ldr	w0, [sp, 2536]
	cmp	w0, 0
	bne	.L1228
	ldr	w0, [sp, 2540]
	cmp	w0, 0
	beq	.L1229
.L1228:
	mov	w0, 1
	str	w0, [sp, 2104]
	b	.L1230
.L1229:
	str	wzr, [sp, 2104]
.L1230:
	ldr	w0, [sp, 1980]
	cmp	w0, 0
	bne	.L1231
	ldr	w0, [sp, 2044]
	cmp	w0, 0
	beq	.L1232
.L1231:
	mov	w0, 1
	str	w0, [sp, 2548]
	b	.L1233
.L1232:
	str	wzr, [sp, 2548]
.L1233:
	ldr	w0, [sp, 1980]
	cmp	w0, 0
	beq	.L1234
	ldr	w0, [sp, 2044]
	cmp	w0, 0
	beq	.L1234
	mov	w0, 1
	str	w0, [sp, 2552]
	b	.L1235
.L1234:
	str	wzr, [sp, 2552]
.L1235:
	ldr	w0, [sp, 2552]
	cmp	w0, 0
	bne	.L1236
	mov	w0, 1
	str	w0, [sp, 2556]
	b	.L1237
.L1236:
	str	wzr, [sp, 2556]
.L1237:
	ldr	w0, [sp, 2548]
	cmp	w0, 0
	beq	.L1238
	ldr	w0, [sp, 2556]
	cmp	w0, 0
	beq	.L1238
	mov	w0, 1
	str	w0, [sp, 2544]
	b	.L1239
.L1238:
	str	wzr, [sp, 2544]
.L1239:
	ldr	w0, [sp, 2544]
	cmp	w0, 0
	bne	.L1240
	ldr	w0, [sp, 2104]
	cmp	w0, 0
	beq	.L1241
.L1240:
	mov	w0, 1
	str	w0, [sp, 2560]
	b	.L1242
.L1241:
	str	wzr, [sp, 2560]
.L1242:
	ldr	w0, [sp, 2544]
	cmp	w0, 0
	beq	.L1243
	ldr	w0, [sp, 2104]
	cmp	w0, 0
	beq	.L1243
	mov	w0, 1
	str	w0, [sp, 2564]
	b	.L1244
.L1243:
	str	wzr, [sp, 2564]
.L1244:
	ldr	w0, [sp, 2564]
	cmp	w0, 0
	bne	.L1245
	mov	w0, 1
	str	w0, [sp, 2568]
	b	.L1246
.L1245:
	str	wzr, [sp, 2568]
.L1246:
	ldr	w0, [sp, 2560]
	cmp	w0, 0
	beq	.L1247
	ldr	w0, [sp, 2568]
	cmp	w0, 0
	beq	.L1247
	mov	w0, 1
	str	w0, [sp, 2168]
	b	.L1248
.L1247:
	str	wzr, [sp, 2168]
.L1248:
	ldr	w0, [sp, 1980]
	cmp	w0, 0
	beq	.L1249
	ldr	w0, [sp, 2044]
	cmp	w0, 0
	beq	.L1249
	mov	w0, 1
	str	w0, [sp, 2572]
	b	.L1250
.L1249:
	str	wzr, [sp, 2572]
.L1250:
	ldr	w0, [sp, 2544]
	cmp	w0, 0
	beq	.L1251
	ldr	w0, [sp, 2104]
	cmp	w0, 0
	beq	.L1251
	mov	w0, 1
	str	w0, [sp, 2576]
	b	.L1252
.L1251:
	str	wzr, [sp, 2576]
.L1252:
	ldr	w0, [sp, 2572]
	cmp	w0, 0
	bne	.L1253
	ldr	w0, [sp, 2576]
	cmp	w0, 0
	beq	.L1254
.L1253:
	mov	w0, 1
	str	w0, [sp, 2108]
	b	.L1255
.L1254:
	str	wzr, [sp, 2108]
.L1255:
	ldr	w0, [sp, 1984]
	cmp	w0, 0
	bne	.L1256
	ldr	w0, [sp, 2048]
	cmp	w0, 0
	beq	.L1257
.L1256:
	mov	w0, 1
	str	w0, [sp, 2584]
	b	.L1258
.L1257:
	str	wzr, [sp, 2584]
.L1258:
	ldr	w0, [sp, 1984]
	cmp	w0, 0
	beq	.L1259
	ldr	w0, [sp, 2048]
	cmp	w0, 0
	beq	.L1259
	mov	w0, 1
	str	w0, [sp, 2588]
	b	.L1260
.L1259:
	str	wzr, [sp, 2588]
.L1260:
	ldr	w0, [sp, 2588]
	cmp	w0, 0
	bne	.L1261
	mov	w0, 1
	str	w0, [sp, 2592]
	b	.L1262
.L1261:
	str	wzr, [sp, 2592]
.L1262:
	ldr	w0, [sp, 2584]
	cmp	w0, 0
	beq	.L1263
	ldr	w0, [sp, 2592]
	cmp	w0, 0
	beq	.L1263
	mov	w0, 1
	str	w0, [sp, 2580]
	b	.L1264
.L1263:
	str	wzr, [sp, 2580]
.L1264:
	ldr	w0, [sp, 2580]
	cmp	w0, 0
	bne	.L1265
	ldr	w0, [sp, 2108]
	cmp	w0, 0
	beq	.L1266
.L1265:
	mov	w0, 1
	str	w0, [sp, 2596]
	b	.L1267
.L1266:
	str	wzr, [sp, 2596]
.L1267:
	ldr	w0, [sp, 2580]
	cmp	w0, 0
	beq	.L1268
	ldr	w0, [sp, 2108]
	cmp	w0, 0
	beq	.L1268
	mov	w0, 1
	str	w0, [sp, 2600]
	b	.L1269
.L1268:
	str	wzr, [sp, 2600]
.L1269:
	ldr	w0, [sp, 2600]
	cmp	w0, 0
	bne	.L1270
	mov	w0, 1
	str	w0, [sp, 2604]
	b	.L1271
.L1270:
	str	wzr, [sp, 2604]
.L1271:
	ldr	w0, [sp, 2596]
	cmp	w0, 0
	beq	.L1272
	ldr	w0, [sp, 2604]
	cmp	w0, 0
	beq	.L1272
	mov	w0, 1
	str	w0, [sp, 2172]
	b	.L1273
.L1272:
	str	wzr, [sp, 2172]
.L1273:
	ldr	w0, [sp, 1984]
	cmp	w0, 0
	beq	.L1274
	ldr	w0, [sp, 2048]
	cmp	w0, 0
	beq	.L1274
	mov	w0, 1
	str	w0, [sp, 2608]
	b	.L1275
.L1274:
	str	wzr, [sp, 2608]
.L1275:
	ldr	w0, [sp, 2580]
	cmp	w0, 0
	beq	.L1276
	ldr	w0, [sp, 2108]
	cmp	w0, 0
	beq	.L1276
	mov	w0, 1
	str	w0, [sp, 2612]
	b	.L1277
.L1276:
	str	wzr, [sp, 2612]
.L1277:
	ldr	w0, [sp, 2608]
	cmp	w0, 0
	bne	.L1278
	ldr	w0, [sp, 2612]
	cmp	w0, 0
	beq	.L1279
.L1278:
	mov	w0, 1
	str	w0, [sp, 2112]
	b	.L1280
.L1279:
	str	wzr, [sp, 2112]
.L1280:
	ldr	w0, [sp, 1988]
	cmp	w0, 0
	bne	.L1281
	ldr	w0, [sp, 2052]
	cmp	w0, 0
	beq	.L1282
.L1281:
	mov	w0, 1
	str	w0, [sp, 2620]
	b	.L1283
.L1282:
	str	wzr, [sp, 2620]
.L1283:
	ldr	w0, [sp, 1988]
	cmp	w0, 0
	beq	.L1284
	ldr	w0, [sp, 2052]
	cmp	w0, 0
	beq	.L1284
	mov	w0, 1
	str	w0, [sp, 2624]
	b	.L1285
.L1284:
	str	wzr, [sp, 2624]
.L1285:
	ldr	w0, [sp, 2624]
	cmp	w0, 0
	bne	.L1286
	mov	w0, 1
	str	w0, [sp, 2628]
	b	.L1287
.L1286:
	str	wzr, [sp, 2628]
.L1287:
	ldr	w0, [sp, 2620]
	cmp	w0, 0
	beq	.L1288
	ldr	w0, [sp, 2628]
	cmp	w0, 0
	beq	.L1288
	mov	w0, 1
	str	w0, [sp, 2616]
	b	.L1289
.L1288:
	str	wzr, [sp, 2616]
.L1289:
	ldr	w0, [sp, 2616]
	cmp	w0, 0
	bne	.L1290
	ldr	w0, [sp, 2112]
	cmp	w0, 0
	beq	.L1291
.L1290:
	mov	w0, 1
	str	w0, [sp, 2632]
	b	.L1292
.L1291:
	str	wzr, [sp, 2632]
.L1292:
	ldr	w0, [sp, 2616]
	cmp	w0, 0
	beq	.L1293
	ldr	w0, [sp, 2112]
	cmp	w0, 0
	beq	.L1293
	mov	w0, 1
	str	w0, [sp, 2636]
	b	.L1294
.L1293:
	str	wzr, [sp, 2636]
.L1294:
	ldr	w0, [sp, 2636]
	cmp	w0, 0
	bne	.L1295
	mov	w0, 1
	str	w0, [sp, 2640]
	b	.L1296
.L1295:
	str	wzr, [sp, 2640]
.L1296:
	ldr	w0, [sp, 2632]
	cmp	w0, 0
	beq	.L1297
	ldr	w0, [sp, 2640]
	cmp	w0, 0
	beq	.L1297
	mov	w0, 1
	str	w0, [sp, 2176]
	b	.L1298
.L1297:
	str	wzr, [sp, 2176]
.L1298:
	ldr	w0, [sp, 1988]
	cmp	w0, 0
	beq	.L1299
	ldr	w0, [sp, 2052]
	cmp	w0, 0
	beq	.L1299
	mov	w0, 1
	str	w0, [sp, 2644]
	b	.L1300
.L1299:
	str	wzr, [sp, 2644]
.L1300:
	ldr	w0, [sp, 2616]
	cmp	w0, 0
	beq	.L1301
	ldr	w0, [sp, 2112]
	cmp	w0, 0
	beq	.L1301
	mov	w0, 1
	str	w0, [sp, 2648]
	b	.L1302
.L1301:
	str	wzr, [sp, 2648]
.L1302:
	ldr	w0, [sp, 2644]
	cmp	w0, 0
	bne	.L1303
	ldr	w0, [sp, 2648]
	cmp	w0, 0
	beq	.L1304
.L1303:
	mov	w0, 1
	str	w0, [sp, 2116]
	b	.L1305
.L1304:
	str	wzr, [sp, 2116]
.L1305:
	ldr	w0, [sp, 1992]
	cmp	w0, 0
	bne	.L1306
	ldr	w0, [sp, 2056]
	cmp	w0, 0
	beq	.L1307
.L1306:
	mov	w0, 1
	str	w0, [sp, 2656]
	b	.L1308
.L1307:
	str	wzr, [sp, 2656]
.L1308:
	ldr	w0, [sp, 1992]
	cmp	w0, 0
	beq	.L1309
	ldr	w0, [sp, 2056]
	cmp	w0, 0
	beq	.L1309
	mov	w0, 1
	str	w0, [sp, 2660]
	b	.L1310
.L1309:
	str	wzr, [sp, 2660]
.L1310:
	ldr	w0, [sp, 2660]
	cmp	w0, 0
	bne	.L1311
	mov	w0, 1
	str	w0, [sp, 2664]
	b	.L1312
.L1311:
	str	wzr, [sp, 2664]
.L1312:
	ldr	w0, [sp, 2656]
	cmp	w0, 0
	beq	.L1313
	ldr	w0, [sp, 2664]
	cmp	w0, 0
	beq	.L1313
	mov	w0, 1
	str	w0, [sp, 2652]
	b	.L1314
.L1313:
	str	wzr, [sp, 2652]
.L1314:
	ldr	w0, [sp, 2652]
	cmp	w0, 0
	bne	.L1315
	ldr	w0, [sp, 2116]
	cmp	w0, 0
	beq	.L1316
.L1315:
	mov	w0, 1
	str	w0, [sp, 2668]
	b	.L1317
.L1316:
	str	wzr, [sp, 2668]
.L1317:
	ldr	w0, [sp, 2652]
	cmp	w0, 0
	beq	.L1318
	ldr	w0, [sp, 2116]
	cmp	w0, 0
	beq	.L1318
	mov	w0, 1
	str	w0, [sp, 2672]
	b	.L1319
.L1318:
	str	wzr, [sp, 2672]
.L1319:
	ldr	w0, [sp, 2672]
	cmp	w0, 0
	bne	.L1320
	mov	w0, 1
	str	w0, [sp, 2676]
	b	.L1321
.L1320:
	str	wzr, [sp, 2676]
.L1321:
	ldr	w0, [sp, 2668]
	cmp	w0, 0
	beq	.L1322
	ldr	w0, [sp, 2676]
	cmp	w0, 0
	beq	.L1322
	mov	w0, 1
	str	w0, [sp, 2180]
	b	.L1323
.L1322:
	str	wzr, [sp, 2180]
.L1323:
	ldr	w0, [sp, 1992]
	cmp	w0, 0
	beq	.L1324
	ldr	w0, [sp, 2056]
	cmp	w0, 0
	beq	.L1324
	mov	w0, 1
	str	w0, [sp, 2680]
	b	.L1325
.L1324:
	str	wzr, [sp, 2680]
.L1325:
	ldr	w0, [sp, 2652]
	cmp	w0, 0
	beq	.L1326
	ldr	w0, [sp, 2116]
	cmp	w0, 0
	beq	.L1326
	mov	w0, 1
	str	w0, [sp, 2684]
	b	.L1327
.L1326:
	str	wzr, [sp, 2684]
.L1327:
	ldr	w0, [sp, 2680]
	cmp	w0, 0
	bne	.L1328
	ldr	w0, [sp, 2684]
	cmp	w0, 0
	beq	.L1329
.L1328:
	mov	w0, 1
	str	w0, [sp, 2120]
	b	.L1330
.L1329:
	str	wzr, [sp, 2120]
.L1330:
	ldr	w0, [sp, 1996]
	cmp	w0, 0
	bne	.L1331
	ldr	w0, [sp, 2060]
	cmp	w0, 0
	beq	.L1332
.L1331:
	mov	w0, 1
	str	w0, [sp, 2692]
	b	.L1333
.L1332:
	str	wzr, [sp, 2692]
.L1333:
	ldr	w0, [sp, 1996]
	cmp	w0, 0
	beq	.L1334
	ldr	w0, [sp, 2060]
	cmp	w0, 0
	beq	.L1334
	mov	w0, 1
	str	w0, [sp, 2696]
	b	.L1335
.L1334:
	str	wzr, [sp, 2696]
.L1335:
	ldr	w0, [sp, 2696]
	cmp	w0, 0
	bne	.L1336
	mov	w0, 1
	str	w0, [sp, 2700]
	b	.L1337
.L1336:
	str	wzr, [sp, 2700]
.L1337:
	ldr	w0, [sp, 2692]
	cmp	w0, 0
	beq	.L1338
	ldr	w0, [sp, 2700]
	cmp	w0, 0
	beq	.L1338
	mov	w0, 1
	str	w0, [sp, 2688]
	b	.L1339
.L1338:
	str	wzr, [sp, 2688]
.L1339:
	ldr	w0, [sp, 2688]
	cmp	w0, 0
	bne	.L1340
	ldr	w0, [sp, 2120]
	cmp	w0, 0
	beq	.L1341
.L1340:
	mov	w0, 1
	str	w0, [sp, 2704]
	b	.L1342
.L1341:
	str	wzr, [sp, 2704]
.L1342:
	ldr	w0, [sp, 2688]
	cmp	w0, 0
	beq	.L1343
	ldr	w0, [sp, 2120]
	cmp	w0, 0
	beq	.L1343
	mov	w0, 1
	str	w0, [sp, 2708]
	b	.L1344
.L1343:
	str	wzr, [sp, 2708]
.L1344:
	ldr	w0, [sp, 2708]
	cmp	w0, 0
	bne	.L1345
	mov	w0, 1
	str	w0, [sp, 2712]
	b	.L1346
.L1345:
	str	wzr, [sp, 2712]
.L1346:
	ldr	w0, [sp, 2704]
	cmp	w0, 0
	beq	.L1347
	ldr	w0, [sp, 2712]
	cmp	w0, 0
	beq	.L1347
	mov	w0, 1
	str	w0, [sp, 2184]
	b	.L1348
.L1347:
	str	wzr, [sp, 2184]
.L1348:
	ldr	w0, [sp, 1996]
	cmp	w0, 0
	beq	.L1349
	ldr	w0, [sp, 2060]
	cmp	w0, 0
	beq	.L1349
	mov	w0, 1
	str	w0, [sp, 2716]
	b	.L1350
.L1349:
	str	wzr, [sp, 2716]
.L1350:
	ldr	w0, [sp, 2688]
	cmp	w0, 0
	beq	.L1351
	ldr	w0, [sp, 2120]
	cmp	w0, 0
	beq	.L1351
	mov	w0, 1
	str	w0, [sp, 2720]
	b	.L1352
.L1351:
	str	wzr, [sp, 2720]
.L1352:
	ldr	w0, [sp, 2716]
	cmp	w0, 0
	bne	.L1353
	ldr	w0, [sp, 2720]
	cmp	w0, 0
	beq	.L1354
.L1353:
	mov	w0, 1
	str	w0, [sp, 2124]
	b	.L1355
.L1354:
	str	wzr, [sp, 2124]
.L1355:
	ldr	w0, [sp, 2000]
	cmp	w0, 0
	bne	.L1356
	ldr	w0, [sp, 2064]
	cmp	w0, 0
	beq	.L1357
.L1356:
	mov	w0, 1
	str	w0, [sp, 2728]
	b	.L1358
.L1357:
	str	wzr, [sp, 2728]
.L1358:
	ldr	w0, [sp, 2000]
	cmp	w0, 0
	beq	.L1359
	ldr	w0, [sp, 2064]
	cmp	w0, 0
	beq	.L1359
	mov	w0, 1
	str	w0, [sp, 2732]
	b	.L1360
.L1359:
	str	wzr, [sp, 2732]
.L1360:
	ldr	w0, [sp, 2732]
	cmp	w0, 0
	bne	.L1361
	mov	w0, 1
	str	w0, [sp, 2736]
	b	.L1362
.L1361:
	str	wzr, [sp, 2736]
.L1362:
	ldr	w0, [sp, 2728]
	cmp	w0, 0
	beq	.L1363
	ldr	w0, [sp, 2736]
	cmp	w0, 0
	beq	.L1363
	mov	w0, 1
	str	w0, [sp, 2724]
	b	.L1364
.L1363:
	str	wzr, [sp, 2724]
.L1364:
	ldr	w0, [sp, 2724]
	cmp	w0, 0
	bne	.L1365
	ldr	w0, [sp, 2124]
	cmp	w0, 0
	beq	.L1366
.L1365:
	mov	w0, 1
	str	w0, [sp, 2740]
	b	.L1367
.L1366:
	str	wzr, [sp, 2740]
.L1367:
	ldr	w0, [sp, 2724]
	cmp	w0, 0
	beq	.L1368
	ldr	w0, [sp, 2124]
	cmp	w0, 0
	beq	.L1368
	mov	w0, 1
	str	w0, [sp, 2744]
	b	.L1369
.L1368:
	str	wzr, [sp, 2744]
.L1369:
	ldr	w0, [sp, 2744]
	cmp	w0, 0
	bne	.L1370
	mov	w0, 1
	str	w0, [sp, 2748]
	b	.L1371
.L1370:
	str	wzr, [sp, 2748]
.L1371:
	ldr	w0, [sp, 2740]
	cmp	w0, 0
	beq	.L1372
	ldr	w0, [sp, 2748]
	cmp	w0, 0
	beq	.L1372
	mov	w0, 1
	str	w0, [sp, 2188]
	b	.L1373
.L1372:
	str	wzr, [sp, 2188]
.L1373:
	ldr	w0, [sp, 2000]
	cmp	w0, 0
	beq	.L1374
	ldr	w0, [sp, 2064]
	cmp	w0, 0
	beq	.L1374
	mov	w0, 1
	str	w0, [sp, 2752]
	b	.L1375
.L1374:
	str	wzr, [sp, 2752]
.L1375:
	ldr	w0, [sp, 2724]
	cmp	w0, 0
	beq	.L1376
	ldr	w0, [sp, 2124]
	cmp	w0, 0
	beq	.L1376
	mov	w0, 1
	str	w0, [sp, 2756]
	b	.L1377
.L1376:
	str	wzr, [sp, 2756]
.L1377:
	ldr	w0, [sp, 2752]
	cmp	w0, 0
	bne	.L1378
	ldr	w0, [sp, 2756]
	cmp	w0, 0
	beq	.L1379
.L1378:
	mov	w0, 1
	str	w0, [sp, 4484]
	b	.L1380
.L1379:
	str	wzr, [sp, 4484]
.L1380:
	str	wzr, [sp, 4488]
	ldr	w0, [sp, 4488]
	lsl	w0, w0, 1
	ldr	w1, [sp, 2188]
	add	w0, w1, w0
	str	w0, [sp, 4488]
	ldr	w0, [sp, 4488]
	lsl	w0, w0, 1
	ldr	w1, [sp, 2184]
	add	w0, w1, w0
	str	w0, [sp, 4488]
	ldr	w0, [sp, 4488]
	lsl	w0, w0, 1
	ldr	w1, [sp, 2180]
	add	w0, w1, w0
	str	w0, [sp, 4488]
	ldr	w0, [sp, 4488]
	lsl	w0, w0, 1
	ldr	w1, [sp, 2176]
	add	w0, w1, w0
	str	w0, [sp, 4488]
	ldr	w0, [sp, 4488]
	lsl	w0, w0, 1
	ldr	w1, [sp, 2172]
	add	w0, w1, w0
	str	w0, [sp, 4488]
	ldr	w0, [sp, 4488]
	lsl	w0, w0, 1
	ldr	w1, [sp, 2168]
	add	w0, w1, w0
	str	w0, [sp, 4488]
	ldr	w0, [sp, 4488]
	lsl	w0, w0, 1
	ldr	w1, [sp, 2164]
	add	w0, w1, w0
	str	w0, [sp, 4488]
	ldr	w0, [sp, 4488]
	lsl	w0, w0, 1
	ldr	w1, [sp, 2160]
	add	w0, w1, w0
	str	w0, [sp, 4488]
	ldr	w0, [sp, 4488]
	lsl	w0, w0, 1
	ldr	w1, [sp, 2156]
	add	w0, w1, w0
	str	w0, [sp, 4488]
	ldr	w0, [sp, 4488]
	lsl	w0, w0, 1
	ldr	w1, [sp, 2152]
	add	w0, w1, w0
	str	w0, [sp, 4488]
	ldr	w0, [sp, 4488]
	lsl	w0, w0, 1
	ldr	w1, [sp, 2148]
	add	w0, w1, w0
	str	w0, [sp, 4488]
	ldr	w0, [sp, 4488]
	lsl	w0, w0, 1
	ldr	w1, [sp, 2144]
	add	w0, w1, w0
	str	w0, [sp, 4488]
	ldr	w0, [sp, 4488]
	lsl	w0, w0, 1
	ldr	w1, [sp, 2140]
	add	w0, w1, w0
	str	w0, [sp, 4488]
	ldr	w0, [sp, 4488]
	lsl	w0, w0, 1
	ldr	w1, [sp, 2136]
	add	w0, w1, w0
	str	w0, [sp, 4488]
	ldr	w0, [sp, 4488]
	lsl	w0, w0, 1
	ldr	w1, [sp, 2132]
	add	w0, w1, w0
	str	w0, [sp, 4488]
	ldr	w0, [sp, 4488]
	lsl	w0, w0, 1
	ldr	w1, [sp, 2128]
	add	w0, w1, w0
	str	w0, [sp, 4488]
	ldr	w0, [sp, 28]
	str	w0, [sp, 4492]
	ldr	w0, [sp, 4492]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2760]
	ldr	w0, [sp, 2760]
	cmp	w0, 0
	bge	.L1381
	ldr	w0, [sp, 2760]
	neg	w0, w0
	str	w0, [sp, 2760]
.L1381:
	ldr	w0, [sp, 4492]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4492]
	ldr	w0, [sp, 4492]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2764]
	ldr	w0, [sp, 2764]
	cmp	w0, 0
	bge	.L1382
	ldr	w0, [sp, 2764]
	neg	w0, w0
	str	w0, [sp, 2764]
.L1382:
	ldr	w0, [sp, 4492]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4492]
	ldr	w0, [sp, 4492]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2768]
	ldr	w0, [sp, 2768]
	cmp	w0, 0
	bge	.L1383
	ldr	w0, [sp, 2768]
	neg	w0, w0
	str	w0, [sp, 2768]
.L1383:
	ldr	w0, [sp, 4492]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4492]
	ldr	w0, [sp, 4492]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2772]
	ldr	w0, [sp, 2772]
	cmp	w0, 0
	bge	.L1384
	ldr	w0, [sp, 2772]
	neg	w0, w0
	str	w0, [sp, 2772]
.L1384:
	ldr	w0, [sp, 4492]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4492]
	ldr	w0, [sp, 4492]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2776]
	ldr	w0, [sp, 2776]
	cmp	w0, 0
	bge	.L1385
	ldr	w0, [sp, 2776]
	neg	w0, w0
	str	w0, [sp, 2776]
.L1385:
	ldr	w0, [sp, 4492]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4492]
	ldr	w0, [sp, 4492]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2780]
	ldr	w0, [sp, 2780]
	cmp	w0, 0
	bge	.L1386
	ldr	w0, [sp, 2780]
	neg	w0, w0
	str	w0, [sp, 2780]
.L1386:
	ldr	w0, [sp, 4492]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4492]
	ldr	w0, [sp, 4492]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2784]
	ldr	w0, [sp, 2784]
	cmp	w0, 0
	bge	.L1387
	ldr	w0, [sp, 2784]
	neg	w0, w0
	str	w0, [sp, 2784]
.L1387:
	ldr	w0, [sp, 4492]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4492]
	ldr	w0, [sp, 4492]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2788]
	ldr	w0, [sp, 2788]
	cmp	w0, 0
	bge	.L1388
	ldr	w0, [sp, 2788]
	neg	w0, w0
	str	w0, [sp, 2788]
.L1388:
	ldr	w0, [sp, 4492]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4492]
	ldr	w0, [sp, 4492]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2792]
	ldr	w0, [sp, 2792]
	cmp	w0, 0
	bge	.L1389
	ldr	w0, [sp, 2792]
	neg	w0, w0
	str	w0, [sp, 2792]
.L1389:
	ldr	w0, [sp, 4492]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4492]
	ldr	w0, [sp, 4492]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2796]
	ldr	w0, [sp, 2796]
	cmp	w0, 0
	bge	.L1390
	ldr	w0, [sp, 2796]
	neg	w0, w0
	str	w0, [sp, 2796]
.L1390:
	ldr	w0, [sp, 4492]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4492]
	ldr	w0, [sp, 4492]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2800]
	ldr	w0, [sp, 2800]
	cmp	w0, 0
	bge	.L1391
	ldr	w0, [sp, 2800]
	neg	w0, w0
	str	w0, [sp, 2800]
.L1391:
	ldr	w0, [sp, 4492]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4492]
	ldr	w0, [sp, 4492]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2804]
	ldr	w0, [sp, 2804]
	cmp	w0, 0
	bge	.L1392
	ldr	w0, [sp, 2804]
	neg	w0, w0
	str	w0, [sp, 2804]
.L1392:
	ldr	w0, [sp, 4492]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4492]
	ldr	w0, [sp, 4492]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2808]
	ldr	w0, [sp, 2808]
	cmp	w0, 0
	bge	.L1393
	ldr	w0, [sp, 2808]
	neg	w0, w0
	str	w0, [sp, 2808]
.L1393:
	ldr	w0, [sp, 4492]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4492]
	ldr	w0, [sp, 4492]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2812]
	ldr	w0, [sp, 2812]
	cmp	w0, 0
	bge	.L1394
	ldr	w0, [sp, 2812]
	neg	w0, w0
	str	w0, [sp, 2812]
.L1394:
	ldr	w0, [sp, 4492]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4492]
	ldr	w0, [sp, 4492]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2816]
	ldr	w0, [sp, 2816]
	cmp	w0, 0
	bge	.L1395
	ldr	w0, [sp, 2816]
	neg	w0, w0
	str	w0, [sp, 2816]
.L1395:
	ldr	w0, [sp, 4492]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4492]
	ldr	w0, [sp, 4492]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2820]
	ldr	w0, [sp, 2820]
	cmp	w0, 0
	bge	.L1396
	ldr	w0, [sp, 2820]
	neg	w0, w0
	str	w0, [sp, 2820]
.L1396:
	ldr	w0, [sp, 4492]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4492]
	ldr	w0, [sp, 4488]
	str	w0, [sp, 4496]
	ldr	w0, [sp, 4496]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2824]
	ldr	w0, [sp, 2824]
	cmp	w0, 0
	bge	.L1397
	ldr	w0, [sp, 2824]
	neg	w0, w0
	str	w0, [sp, 2824]
.L1397:
	ldr	w0, [sp, 4496]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4496]
	ldr	w0, [sp, 4496]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2828]
	ldr	w0, [sp, 2828]
	cmp	w0, 0
	bge	.L1398
	ldr	w0, [sp, 2828]
	neg	w0, w0
	str	w0, [sp, 2828]
.L1398:
	ldr	w0, [sp, 4496]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4496]
	ldr	w0, [sp, 4496]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2832]
	ldr	w0, [sp, 2832]
	cmp	w0, 0
	bge	.L1399
	ldr	w0, [sp, 2832]
	neg	w0, w0
	str	w0, [sp, 2832]
.L1399:
	ldr	w0, [sp, 4496]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4496]
	ldr	w0, [sp, 4496]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2836]
	ldr	w0, [sp, 2836]
	cmp	w0, 0
	bge	.L1400
	ldr	w0, [sp, 2836]
	neg	w0, w0
	str	w0, [sp, 2836]
.L1400:
	ldr	w0, [sp, 4496]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4496]
	ldr	w0, [sp, 4496]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2840]
	ldr	w0, [sp, 2840]
	cmp	w0, 0
	bge	.L1401
	ldr	w0, [sp, 2840]
	neg	w0, w0
	str	w0, [sp, 2840]
.L1401:
	ldr	w0, [sp, 4496]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4496]
	ldr	w0, [sp, 4496]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2844]
	ldr	w0, [sp, 2844]
	cmp	w0, 0
	bge	.L1402
	ldr	w0, [sp, 2844]
	neg	w0, w0
	str	w0, [sp, 2844]
.L1402:
	ldr	w0, [sp, 4496]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4496]
	ldr	w0, [sp, 4496]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2848]
	ldr	w0, [sp, 2848]
	cmp	w0, 0
	bge	.L1403
	ldr	w0, [sp, 2848]
	neg	w0, w0
	str	w0, [sp, 2848]
.L1403:
	ldr	w0, [sp, 4496]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4496]
	ldr	w0, [sp, 4496]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2852]
	ldr	w0, [sp, 2852]
	cmp	w0, 0
	bge	.L1404
	ldr	w0, [sp, 2852]
	neg	w0, w0
	str	w0, [sp, 2852]
.L1404:
	ldr	w0, [sp, 4496]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4496]
	ldr	w0, [sp, 4496]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2856]
	ldr	w0, [sp, 2856]
	cmp	w0, 0
	bge	.L1405
	ldr	w0, [sp, 2856]
	neg	w0, w0
	str	w0, [sp, 2856]
.L1405:
	ldr	w0, [sp, 4496]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4496]
	ldr	w0, [sp, 4496]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2860]
	ldr	w0, [sp, 2860]
	cmp	w0, 0
	bge	.L1406
	ldr	w0, [sp, 2860]
	neg	w0, w0
	str	w0, [sp, 2860]
.L1406:
	ldr	w0, [sp, 4496]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4496]
	ldr	w0, [sp, 4496]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2864]
	ldr	w0, [sp, 2864]
	cmp	w0, 0
	bge	.L1407
	ldr	w0, [sp, 2864]
	neg	w0, w0
	str	w0, [sp, 2864]
.L1407:
	ldr	w0, [sp, 4496]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4496]
	ldr	w0, [sp, 4496]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2868]
	ldr	w0, [sp, 2868]
	cmp	w0, 0
	bge	.L1408
	ldr	w0, [sp, 2868]
	neg	w0, w0
	str	w0, [sp, 2868]
.L1408:
	ldr	w0, [sp, 4496]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4496]
	ldr	w0, [sp, 4496]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2872]
	ldr	w0, [sp, 2872]
	cmp	w0, 0
	bge	.L1409
	ldr	w0, [sp, 2872]
	neg	w0, w0
	str	w0, [sp, 2872]
.L1409:
	ldr	w0, [sp, 4496]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4496]
	ldr	w0, [sp, 4496]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2876]
	ldr	w0, [sp, 2876]
	cmp	w0, 0
	bge	.L1410
	ldr	w0, [sp, 2876]
	neg	w0, w0
	str	w0, [sp, 2876]
.L1410:
	ldr	w0, [sp, 4496]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4496]
	ldr	w0, [sp, 4496]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2880]
	ldr	w0, [sp, 2880]
	cmp	w0, 0
	bge	.L1411
	ldr	w0, [sp, 2880]
	neg	w0, w0
	str	w0, [sp, 2880]
.L1411:
	ldr	w0, [sp, 4496]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4496]
	ldr	w0, [sp, 4496]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 2884]
	ldr	w0, [sp, 2884]
	cmp	w0, 0
	bge	.L1412
	ldr	w0, [sp, 2884]
	neg	w0, w0
	str	w0, [sp, 2884]
.L1412:
	ldr	w0, [sp, 4496]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4496]
	ldr	w0, [sp, 2760]
	cmp	w0, 0
	bne	.L1413
	ldr	w0, [sp, 2824]
	cmp	w0, 0
	beq	.L1414
.L1413:
	mov	w0, 1
	str	w0, [sp, 3016]
	b	.L1415
.L1414:
	str	wzr, [sp, 3016]
.L1415:
	ldr	w0, [sp, 2760]
	cmp	w0, 0
	beq	.L1416
	ldr	w0, [sp, 2824]
	cmp	w0, 0
	beq	.L1416
	mov	w0, 1
	str	w0, [sp, 3020]
	b	.L1417
.L1416:
	str	wzr, [sp, 3020]
.L1417:
	ldr	w0, [sp, 3020]
	cmp	w0, 0
	bne	.L1418
	mov	w0, 1
	str	w0, [sp, 3024]
	b	.L1419
.L1418:
	str	wzr, [sp, 3024]
.L1419:
	ldr	w0, [sp, 3016]
	cmp	w0, 0
	beq	.L1420
	ldr	w0, [sp, 3024]
	cmp	w0, 0
	beq	.L1420
	mov	w0, 1
	str	w0, [sp, 3012]
	b	.L1421
.L1420:
	str	wzr, [sp, 3012]
.L1421:
	ldr	w0, [sp, 3012]
	cmp	w0, 0
	beq	.L1422
	mov	w0, 1
	str	w0, [sp, 3028]
	b	.L1423
.L1422:
	str	wzr, [sp, 3028]
.L1423:
	str	wzr, [sp, 4500]
	ldr	w0, [sp, 4500]
	cmp	w0, 0
	bne	.L1424
	mov	w0, 1
	str	w0, [sp, 3032]
	b	.L1425
.L1424:
	str	wzr, [sp, 3032]
.L1425:
	ldr	w0, [sp, 3028]
	cmp	w0, 0
	beq	.L1426
	ldr	w0, [sp, 3032]
	cmp	w0, 0
	beq	.L1426
	mov	w0, 1
	str	w0, [sp, 2948]
	b	.L1427
.L1426:
	str	wzr, [sp, 2948]
.L1427:
	ldr	w0, [sp, 2760]
	cmp	w0, 0
	beq	.L1428
	ldr	w0, [sp, 2824]
	cmp	w0, 0
	beq	.L1428
	mov	w0, 1
	str	w0, [sp, 3036]
	b	.L2238
.L1428:
	str	wzr, [sp, 3036]
.L2238:
	str	wzr, [sp, 4504]
	ldr	w0, [sp, 3036]
	cmp	w0, 0
	bne	.L1430
	ldr	w0, [sp, 4504]
	cmp	w0, 0
	beq	.L1431
.L1430:
	mov	w0, 1
	str	w0, [sp, 2888]
	b	.L1432
.L1431:
	str	wzr, [sp, 2888]
.L1432:
	ldr	w0, [sp, 2764]
	cmp	w0, 0
	bne	.L1433
	ldr	w0, [sp, 2828]
	cmp	w0, 0
	beq	.L1434
.L1433:
	mov	w0, 1
	str	w0, [sp, 3044]
	b	.L1435
.L1434:
	str	wzr, [sp, 3044]
.L1435:
	ldr	w0, [sp, 2764]
	cmp	w0, 0
	beq	.L1436
	ldr	w0, [sp, 2828]
	cmp	w0, 0
	beq	.L1436
	mov	w0, 1
	str	w0, [sp, 3048]
	b	.L1437
.L1436:
	str	wzr, [sp, 3048]
.L1437:
	ldr	w0, [sp, 3048]
	cmp	w0, 0
	bne	.L1438
	mov	w0, 1
	str	w0, [sp, 3052]
	b	.L1439
.L1438:
	str	wzr, [sp, 3052]
.L1439:
	ldr	w0, [sp, 3044]
	cmp	w0, 0
	beq	.L1440
	ldr	w0, [sp, 3052]
	cmp	w0, 0
	beq	.L1440
	mov	w0, 1
	str	w0, [sp, 3040]
	b	.L1441
.L1440:
	str	wzr, [sp, 3040]
.L1441:
	ldr	w0, [sp, 3040]
	cmp	w0, 0
	bne	.L1442
	ldr	w0, [sp, 2888]
	cmp	w0, 0
	beq	.L1443
.L1442:
	mov	w0, 1
	str	w0, [sp, 3056]
	b	.L1444
.L1443:
	str	wzr, [sp, 3056]
.L1444:
	ldr	w0, [sp, 3040]
	cmp	w0, 0
	beq	.L1445
	ldr	w0, [sp, 2888]
	cmp	w0, 0
	beq	.L1445
	mov	w0, 1
	str	w0, [sp, 3060]
	b	.L1446
.L1445:
	str	wzr, [sp, 3060]
.L1446:
	ldr	w0, [sp, 3060]
	cmp	w0, 0
	bne	.L1447
	mov	w0, 1
	str	w0, [sp, 3064]
	b	.L1448
.L1447:
	str	wzr, [sp, 3064]
.L1448:
	ldr	w0, [sp, 3056]
	cmp	w0, 0
	beq	.L1449
	ldr	w0, [sp, 3064]
	cmp	w0, 0
	beq	.L1449
	mov	w0, 1
	str	w0, [sp, 2952]
	b	.L1450
.L1449:
	str	wzr, [sp, 2952]
.L1450:
	ldr	w0, [sp, 2764]
	cmp	w0, 0
	beq	.L1451
	ldr	w0, [sp, 2828]
	cmp	w0, 0
	beq	.L1451
	mov	w0, 1
	str	w0, [sp, 3068]
	b	.L1452
.L1451:
	str	wzr, [sp, 3068]
.L1452:
	ldr	w0, [sp, 3040]
	cmp	w0, 0
	beq	.L1453
	ldr	w0, [sp, 2888]
	cmp	w0, 0
	beq	.L1453
	mov	w0, 1
	str	w0, [sp, 3072]
	b	.L1454
.L1453:
	str	wzr, [sp, 3072]
.L1454:
	ldr	w0, [sp, 3068]
	cmp	w0, 0
	bne	.L1455
	ldr	w0, [sp, 3072]
	cmp	w0, 0
	beq	.L1456
.L1455:
	mov	w0, 1
	str	w0, [sp, 2892]
	b	.L1457
.L1456:
	str	wzr, [sp, 2892]
.L1457:
	ldr	w0, [sp, 2768]
	cmp	w0, 0
	bne	.L1458
	ldr	w0, [sp, 2832]
	cmp	w0, 0
	beq	.L1459
.L1458:
	mov	w0, 1
	str	w0, [sp, 3080]
	b	.L1460
.L1459:
	str	wzr, [sp, 3080]
.L1460:
	ldr	w0, [sp, 2768]
	cmp	w0, 0
	beq	.L1461
	ldr	w0, [sp, 2832]
	cmp	w0, 0
	beq	.L1461
	mov	w0, 1
	str	w0, [sp, 3084]
	b	.L1462
.L1461:
	str	wzr, [sp, 3084]
.L1462:
	ldr	w0, [sp, 3084]
	cmp	w0, 0
	bne	.L1463
	mov	w0, 1
	str	w0, [sp, 3088]
	b	.L1464
.L1463:
	str	wzr, [sp, 3088]
.L1464:
	ldr	w0, [sp, 3080]
	cmp	w0, 0
	beq	.L1465
	ldr	w0, [sp, 3088]
	cmp	w0, 0
	beq	.L1465
	mov	w0, 1
	str	w0, [sp, 3076]
	b	.L1466
.L1465:
	str	wzr, [sp, 3076]
.L1466:
	ldr	w0, [sp, 3076]
	cmp	w0, 0
	bne	.L1467
	ldr	w0, [sp, 2892]
	cmp	w0, 0
	beq	.L1468
.L1467:
	mov	w0, 1
	str	w0, [sp, 3092]
	b	.L1469
.L1468:
	str	wzr, [sp, 3092]
.L1469:
	ldr	w0, [sp, 3076]
	cmp	w0, 0
	beq	.L1470
	ldr	w0, [sp, 2892]
	cmp	w0, 0
	beq	.L1470
	mov	w0, 1
	str	w0, [sp, 3096]
	b	.L1471
.L1470:
	str	wzr, [sp, 3096]
.L1471:
	ldr	w0, [sp, 3096]
	cmp	w0, 0
	bne	.L1472
	mov	w0, 1
	str	w0, [sp, 3100]
	b	.L1473
.L1472:
	str	wzr, [sp, 3100]
.L1473:
	ldr	w0, [sp, 3092]
	cmp	w0, 0
	beq	.L1474
	ldr	w0, [sp, 3100]
	cmp	w0, 0
	beq	.L1474
	mov	w0, 1
	str	w0, [sp, 2956]
	b	.L1475
.L1474:
	str	wzr, [sp, 2956]
.L1475:
	ldr	w0, [sp, 2768]
	cmp	w0, 0
	beq	.L1476
	ldr	w0, [sp, 2832]
	cmp	w0, 0
	beq	.L1476
	mov	w0, 1
	str	w0, [sp, 3104]
	b	.L1477
.L1476:
	str	wzr, [sp, 3104]
.L1477:
	ldr	w0, [sp, 3076]
	cmp	w0, 0
	beq	.L1478
	ldr	w0, [sp, 2892]
	cmp	w0, 0
	beq	.L1478
	mov	w0, 1
	str	w0, [sp, 3108]
	b	.L1479
.L1478:
	str	wzr, [sp, 3108]
.L1479:
	ldr	w0, [sp, 3104]
	cmp	w0, 0
	bne	.L1480
	ldr	w0, [sp, 3108]
	cmp	w0, 0
	beq	.L1481
.L1480:
	mov	w0, 1
	str	w0, [sp, 2896]
	b	.L1482
.L1481:
	str	wzr, [sp, 2896]
.L1482:
	ldr	w0, [sp, 2772]
	cmp	w0, 0
	bne	.L1483
	ldr	w0, [sp, 2836]
	cmp	w0, 0
	beq	.L1484
.L1483:
	mov	w0, 1
	str	w0, [sp, 3116]
	b	.L1485
.L1484:
	str	wzr, [sp, 3116]
.L1485:
	ldr	w0, [sp, 2772]
	cmp	w0, 0
	beq	.L1486
	ldr	w0, [sp, 2836]
	cmp	w0, 0
	beq	.L1486
	mov	w0, 1
	str	w0, [sp, 3120]
	b	.L1487
.L1486:
	str	wzr, [sp, 3120]
.L1487:
	ldr	w0, [sp, 3120]
	cmp	w0, 0
	bne	.L1488
	mov	w0, 1
	str	w0, [sp, 3124]
	b	.L1489
.L1488:
	str	wzr, [sp, 3124]
.L1489:
	ldr	w0, [sp, 3116]
	cmp	w0, 0
	beq	.L1490
	ldr	w0, [sp, 3124]
	cmp	w0, 0
	beq	.L1490
	mov	w0, 1
	str	w0, [sp, 3112]
	b	.L1491
.L1490:
	str	wzr, [sp, 3112]
.L1491:
	ldr	w0, [sp, 3112]
	cmp	w0, 0
	bne	.L1492
	ldr	w0, [sp, 2896]
	cmp	w0, 0
	beq	.L1493
.L1492:
	mov	w0, 1
	str	w0, [sp, 3128]
	b	.L1494
.L1493:
	str	wzr, [sp, 3128]
.L1494:
	ldr	w0, [sp, 3112]
	cmp	w0, 0
	beq	.L1495
	ldr	w0, [sp, 2896]
	cmp	w0, 0
	beq	.L1495
	mov	w0, 1
	str	w0, [sp, 3132]
	b	.L1496
.L1495:
	str	wzr, [sp, 3132]
.L1496:
	ldr	w0, [sp, 3132]
	cmp	w0, 0
	bne	.L1497
	mov	w0, 1
	str	w0, [sp, 3136]
	b	.L1498
.L1497:
	str	wzr, [sp, 3136]
.L1498:
	ldr	w0, [sp, 3128]
	cmp	w0, 0
	beq	.L1499
	ldr	w0, [sp, 3136]
	cmp	w0, 0
	beq	.L1499
	mov	w0, 1
	str	w0, [sp, 2960]
	b	.L1500
.L1499:
	str	wzr, [sp, 2960]
.L1500:
	ldr	w0, [sp, 2772]
	cmp	w0, 0
	beq	.L1501
	ldr	w0, [sp, 2836]
	cmp	w0, 0
	beq	.L1501
	mov	w0, 1
	str	w0, [sp, 3140]
	b	.L1502
.L1501:
	str	wzr, [sp, 3140]
.L1502:
	ldr	w0, [sp, 3112]
	cmp	w0, 0
	beq	.L1503
	ldr	w0, [sp, 2896]
	cmp	w0, 0
	beq	.L1503
	mov	w0, 1
	str	w0, [sp, 3144]
	b	.L1504
.L1503:
	str	wzr, [sp, 3144]
.L1504:
	ldr	w0, [sp, 3140]
	cmp	w0, 0
	bne	.L1505
	ldr	w0, [sp, 3144]
	cmp	w0, 0
	beq	.L1506
.L1505:
	mov	w0, 1
	str	w0, [sp, 2900]
	b	.L1507
.L1506:
	str	wzr, [sp, 2900]
.L1507:
	ldr	w0, [sp, 2776]
	cmp	w0, 0
	bne	.L1508
	ldr	w0, [sp, 2840]
	cmp	w0, 0
	beq	.L1509
.L1508:
	mov	w0, 1
	str	w0, [sp, 3152]
	b	.L1510
.L1509:
	str	wzr, [sp, 3152]
.L1510:
	ldr	w0, [sp, 2776]
	cmp	w0, 0
	beq	.L1511
	ldr	w0, [sp, 2840]
	cmp	w0, 0
	beq	.L1511
	mov	w0, 1
	str	w0, [sp, 3156]
	b	.L1512
.L1511:
	str	wzr, [sp, 3156]
.L1512:
	ldr	w0, [sp, 3156]
	cmp	w0, 0
	bne	.L1513
	mov	w0, 1
	str	w0, [sp, 3160]
	b	.L1514
.L1513:
	str	wzr, [sp, 3160]
.L1514:
	ldr	w0, [sp, 3152]
	cmp	w0, 0
	beq	.L1515
	ldr	w0, [sp, 3160]
	cmp	w0, 0
	beq	.L1515
	mov	w0, 1
	str	w0, [sp, 3148]
	b	.L1516
.L1515:
	str	wzr, [sp, 3148]
.L1516:
	ldr	w0, [sp, 3148]
	cmp	w0, 0
	bne	.L1517
	ldr	w0, [sp, 2900]
	cmp	w0, 0
	beq	.L1518
.L1517:
	mov	w0, 1
	str	w0, [sp, 3164]
	b	.L1519
.L1518:
	str	wzr, [sp, 3164]
.L1519:
	ldr	w0, [sp, 3148]
	cmp	w0, 0
	beq	.L1520
	ldr	w0, [sp, 2900]
	cmp	w0, 0
	beq	.L1520
	mov	w0, 1
	str	w0, [sp, 3168]
	b	.L1521
.L1520:
	str	wzr, [sp, 3168]
.L1521:
	ldr	w0, [sp, 3168]
	cmp	w0, 0
	bne	.L1522
	mov	w0, 1
	str	w0, [sp, 3172]
	b	.L1523
.L1522:
	str	wzr, [sp, 3172]
.L1523:
	ldr	w0, [sp, 3164]
	cmp	w0, 0
	beq	.L1524
	ldr	w0, [sp, 3172]
	cmp	w0, 0
	beq	.L1524
	mov	w0, 1
	str	w0, [sp, 2964]
	b	.L1525
.L1524:
	str	wzr, [sp, 2964]
.L1525:
	ldr	w0, [sp, 2776]
	cmp	w0, 0
	beq	.L1526
	ldr	w0, [sp, 2840]
	cmp	w0, 0
	beq	.L1526
	mov	w0, 1
	str	w0, [sp, 3176]
	b	.L1527
.L1526:
	str	wzr, [sp, 3176]
.L1527:
	ldr	w0, [sp, 3148]
	cmp	w0, 0
	beq	.L1528
	ldr	w0, [sp, 2900]
	cmp	w0, 0
	beq	.L1528
	mov	w0, 1
	str	w0, [sp, 3180]
	b	.L1529
.L1528:
	str	wzr, [sp, 3180]
.L1529:
	ldr	w0, [sp, 3176]
	cmp	w0, 0
	bne	.L1530
	ldr	w0, [sp, 3180]
	cmp	w0, 0
	beq	.L1531
.L1530:
	mov	w0, 1
	str	w0, [sp, 2904]
	b	.L1532
.L1531:
	str	wzr, [sp, 2904]
.L1532:
	ldr	w0, [sp, 2780]
	cmp	w0, 0
	bne	.L1533
	ldr	w0, [sp, 2844]
	cmp	w0, 0
	beq	.L1534
.L1533:
	mov	w0, 1
	str	w0, [sp, 3188]
	b	.L1535
.L1534:
	str	wzr, [sp, 3188]
.L1535:
	ldr	w0, [sp, 2780]
	cmp	w0, 0
	beq	.L1536
	ldr	w0, [sp, 2844]
	cmp	w0, 0
	beq	.L1536
	mov	w0, 1
	str	w0, [sp, 3192]
	b	.L1537
.L1536:
	str	wzr, [sp, 3192]
.L1537:
	ldr	w0, [sp, 3192]
	cmp	w0, 0
	bne	.L1538
	mov	w0, 1
	str	w0, [sp, 3196]
	b	.L1539
.L1538:
	str	wzr, [sp, 3196]
.L1539:
	ldr	w0, [sp, 3188]
	cmp	w0, 0
	beq	.L1540
	ldr	w0, [sp, 3196]
	cmp	w0, 0
	beq	.L1540
	mov	w0, 1
	str	w0, [sp, 3184]
	b	.L1541
.L1540:
	str	wzr, [sp, 3184]
.L1541:
	ldr	w0, [sp, 3184]
	cmp	w0, 0
	bne	.L1542
	ldr	w0, [sp, 2904]
	cmp	w0, 0
	beq	.L1543
.L1542:
	mov	w0, 1
	str	w0, [sp, 3200]
	b	.L1544
.L1543:
	str	wzr, [sp, 3200]
.L1544:
	ldr	w0, [sp, 3184]
	cmp	w0, 0
	beq	.L1545
	ldr	w0, [sp, 2904]
	cmp	w0, 0
	beq	.L1545
	mov	w0, 1
	str	w0, [sp, 3204]
	b	.L1546
.L1545:
	str	wzr, [sp, 3204]
.L1546:
	ldr	w0, [sp, 3204]
	cmp	w0, 0
	bne	.L1547
	mov	w0, 1
	str	w0, [sp, 3208]
	b	.L1548
.L1547:
	str	wzr, [sp, 3208]
.L1548:
	ldr	w0, [sp, 3200]
	cmp	w0, 0
	beq	.L1549
	ldr	w0, [sp, 3208]
	cmp	w0, 0
	beq	.L1549
	mov	w0, 1
	str	w0, [sp, 2968]
	b	.L1550
.L1549:
	str	wzr, [sp, 2968]
.L1550:
	ldr	w0, [sp, 2780]
	cmp	w0, 0
	beq	.L1551
	ldr	w0, [sp, 2844]
	cmp	w0, 0
	beq	.L1551
	mov	w0, 1
	str	w0, [sp, 3212]
	b	.L1552
.L1551:
	str	wzr, [sp, 3212]
.L1552:
	ldr	w0, [sp, 3184]
	cmp	w0, 0
	beq	.L1553
	ldr	w0, [sp, 2904]
	cmp	w0, 0
	beq	.L1553
	mov	w0, 1
	str	w0, [sp, 3216]
	b	.L1554
.L1553:
	str	wzr, [sp, 3216]
.L1554:
	ldr	w0, [sp, 3212]
	cmp	w0, 0
	bne	.L1555
	ldr	w0, [sp, 3216]
	cmp	w0, 0
	beq	.L1556
.L1555:
	mov	w0, 1
	str	w0, [sp, 2908]
	b	.L1557
.L1556:
	str	wzr, [sp, 2908]
.L1557:
	ldr	w0, [sp, 2784]
	cmp	w0, 0
	bne	.L1558
	ldr	w0, [sp, 2848]
	cmp	w0, 0
	beq	.L1559
.L1558:
	mov	w0, 1
	str	w0, [sp, 3224]
	b	.L1560
.L1559:
	str	wzr, [sp, 3224]
.L1560:
	ldr	w0, [sp, 2784]
	cmp	w0, 0
	beq	.L1561
	ldr	w0, [sp, 2848]
	cmp	w0, 0
	beq	.L1561
	mov	w0, 1
	str	w0, [sp, 3228]
	b	.L1562
.L1561:
	str	wzr, [sp, 3228]
.L1562:
	ldr	w0, [sp, 3228]
	cmp	w0, 0
	bne	.L1563
	mov	w0, 1
	str	w0, [sp, 3232]
	b	.L1564
.L1563:
	str	wzr, [sp, 3232]
.L1564:
	ldr	w0, [sp, 3224]
	cmp	w0, 0
	beq	.L1565
	ldr	w0, [sp, 3232]
	cmp	w0, 0
	beq	.L1565
	mov	w0, 1
	str	w0, [sp, 3220]
	b	.L1566
.L1565:
	str	wzr, [sp, 3220]
.L1566:
	ldr	w0, [sp, 3220]
	cmp	w0, 0
	bne	.L1567
	ldr	w0, [sp, 2908]
	cmp	w0, 0
	beq	.L1568
.L1567:
	mov	w0, 1
	str	w0, [sp, 3236]
	b	.L1569
.L1568:
	str	wzr, [sp, 3236]
.L1569:
	ldr	w0, [sp, 3220]
	cmp	w0, 0
	beq	.L1570
	ldr	w0, [sp, 2908]
	cmp	w0, 0
	beq	.L1570
	mov	w0, 1
	str	w0, [sp, 3240]
	b	.L1571
.L1570:
	str	wzr, [sp, 3240]
.L1571:
	ldr	w0, [sp, 3240]
	cmp	w0, 0
	bne	.L1572
	mov	w0, 1
	str	w0, [sp, 3244]
	b	.L1573
.L1572:
	str	wzr, [sp, 3244]
.L1573:
	ldr	w0, [sp, 3236]
	cmp	w0, 0
	beq	.L1574
	ldr	w0, [sp, 3244]
	cmp	w0, 0
	beq	.L1574
	mov	w0, 1
	str	w0, [sp, 2972]
	b	.L1575
.L1574:
	str	wzr, [sp, 2972]
.L1575:
	ldr	w0, [sp, 2784]
	cmp	w0, 0
	beq	.L1576
	ldr	w0, [sp, 2848]
	cmp	w0, 0
	beq	.L1576
	mov	w0, 1
	str	w0, [sp, 3248]
	b	.L1577
.L1576:
	str	wzr, [sp, 3248]
.L1577:
	ldr	w0, [sp, 3220]
	cmp	w0, 0
	beq	.L1578
	ldr	w0, [sp, 2908]
	cmp	w0, 0
	beq	.L1578
	mov	w0, 1
	str	w0, [sp, 3252]
	b	.L1579
.L1578:
	str	wzr, [sp, 3252]
.L1579:
	ldr	w0, [sp, 3248]
	cmp	w0, 0
	bne	.L1580
	ldr	w0, [sp, 3252]
	cmp	w0, 0
	beq	.L1581
.L1580:
	mov	w0, 1
	str	w0, [sp, 2912]
	b	.L1582
.L1581:
	str	wzr, [sp, 2912]
.L1582:
	ldr	w0, [sp, 2788]
	cmp	w0, 0
	bne	.L1583
	ldr	w0, [sp, 2852]
	cmp	w0, 0
	beq	.L1584
.L1583:
	mov	w0, 1
	str	w0, [sp, 3260]
	b	.L1585
.L1584:
	str	wzr, [sp, 3260]
.L1585:
	ldr	w0, [sp, 2788]
	cmp	w0, 0
	beq	.L1586
	ldr	w0, [sp, 2852]
	cmp	w0, 0
	beq	.L1586
	mov	w0, 1
	str	w0, [sp, 3264]
	b	.L1587
.L1586:
	str	wzr, [sp, 3264]
.L1587:
	ldr	w0, [sp, 3264]
	cmp	w0, 0
	bne	.L1588
	mov	w0, 1
	str	w0, [sp, 3268]
	b	.L1589
.L1588:
	str	wzr, [sp, 3268]
.L1589:
	ldr	w0, [sp, 3260]
	cmp	w0, 0
	beq	.L1590
	ldr	w0, [sp, 3268]
	cmp	w0, 0
	beq	.L1590
	mov	w0, 1
	str	w0, [sp, 3256]
	b	.L1591
.L1590:
	str	wzr, [sp, 3256]
.L1591:
	ldr	w0, [sp, 3256]
	cmp	w0, 0
	bne	.L1592
	ldr	w0, [sp, 2912]
	cmp	w0, 0
	beq	.L1593
.L1592:
	mov	w0, 1
	str	w0, [sp, 3272]
	b	.L1594
.L1593:
	str	wzr, [sp, 3272]
.L1594:
	ldr	w0, [sp, 3256]
	cmp	w0, 0
	beq	.L1595
	ldr	w0, [sp, 2912]
	cmp	w0, 0
	beq	.L1595
	mov	w0, 1
	str	w0, [sp, 3276]
	b	.L1596
.L1595:
	str	wzr, [sp, 3276]
.L1596:
	ldr	w0, [sp, 3276]
	cmp	w0, 0
	bne	.L1597
	mov	w0, 1
	str	w0, [sp, 3280]
	b	.L1598
.L1597:
	str	wzr, [sp, 3280]
.L1598:
	ldr	w0, [sp, 3272]
	cmp	w0, 0
	beq	.L1599
	ldr	w0, [sp, 3280]
	cmp	w0, 0
	beq	.L1599
	mov	w0, 1
	str	w0, [sp, 2976]
	b	.L1600
.L1599:
	str	wzr, [sp, 2976]
.L1600:
	ldr	w0, [sp, 2788]
	cmp	w0, 0
	beq	.L1601
	ldr	w0, [sp, 2852]
	cmp	w0, 0
	beq	.L1601
	mov	w0, 1
	str	w0, [sp, 3284]
	b	.L1602
.L1601:
	str	wzr, [sp, 3284]
.L1602:
	ldr	w0, [sp, 3256]
	cmp	w0, 0
	beq	.L1603
	ldr	w0, [sp, 2912]
	cmp	w0, 0
	beq	.L1603
	mov	w0, 1
	str	w0, [sp, 3288]
	b	.L1604
.L1603:
	str	wzr, [sp, 3288]
.L1604:
	ldr	w0, [sp, 3284]
	cmp	w0, 0
	bne	.L1605
	ldr	w0, [sp, 3288]
	cmp	w0, 0
	beq	.L1606
.L1605:
	mov	w0, 1
	str	w0, [sp, 2916]
	b	.L1607
.L1606:
	str	wzr, [sp, 2916]
.L1607:
	ldr	w0, [sp, 2792]
	cmp	w0, 0
	bne	.L1608
	ldr	w0, [sp, 2856]
	cmp	w0, 0
	beq	.L1609
.L1608:
	mov	w0, 1
	str	w0, [sp, 3296]
	b	.L1610
.L1609:
	str	wzr, [sp, 3296]
.L1610:
	ldr	w0, [sp, 2792]
	cmp	w0, 0
	beq	.L1611
	ldr	w0, [sp, 2856]
	cmp	w0, 0
	beq	.L1611
	mov	w0, 1
	str	w0, [sp, 3300]
	b	.L1612
.L1611:
	str	wzr, [sp, 3300]
.L1612:
	ldr	w0, [sp, 3300]
	cmp	w0, 0
	bne	.L1613
	mov	w0, 1
	str	w0, [sp, 3304]
	b	.L1614
.L1613:
	str	wzr, [sp, 3304]
.L1614:
	ldr	w0, [sp, 3296]
	cmp	w0, 0
	beq	.L1615
	ldr	w0, [sp, 3304]
	cmp	w0, 0
	beq	.L1615
	mov	w0, 1
	str	w0, [sp, 3292]
	b	.L1616
.L1615:
	str	wzr, [sp, 3292]
.L1616:
	ldr	w0, [sp, 3292]
	cmp	w0, 0
	bne	.L1617
	ldr	w0, [sp, 2916]
	cmp	w0, 0
	beq	.L1618
.L1617:
	mov	w0, 1
	str	w0, [sp, 3308]
	b	.L1619
.L1618:
	str	wzr, [sp, 3308]
.L1619:
	ldr	w0, [sp, 3292]
	cmp	w0, 0
	beq	.L1620
	ldr	w0, [sp, 2916]
	cmp	w0, 0
	beq	.L1620
	mov	w0, 1
	str	w0, [sp, 3312]
	b	.L1621
.L1620:
	str	wzr, [sp, 3312]
.L1621:
	ldr	w0, [sp, 3312]
	cmp	w0, 0
	bne	.L1622
	mov	w0, 1
	str	w0, [sp, 3316]
	b	.L1623
.L1622:
	str	wzr, [sp, 3316]
.L1623:
	ldr	w0, [sp, 3308]
	cmp	w0, 0
	beq	.L1624
	ldr	w0, [sp, 3316]
	cmp	w0, 0
	beq	.L1624
	mov	w0, 1
	str	w0, [sp, 2980]
	b	.L1625
.L1624:
	str	wzr, [sp, 2980]
.L1625:
	ldr	w0, [sp, 2792]
	cmp	w0, 0
	beq	.L1626
	ldr	w0, [sp, 2856]
	cmp	w0, 0
	beq	.L1626
	mov	w0, 1
	str	w0, [sp, 3320]
	b	.L1627
.L1626:
	str	wzr, [sp, 3320]
.L1627:
	ldr	w0, [sp, 3292]
	cmp	w0, 0
	beq	.L1628
	ldr	w0, [sp, 2916]
	cmp	w0, 0
	beq	.L1628
	mov	w0, 1
	str	w0, [sp, 3324]
	b	.L1629
.L1628:
	str	wzr, [sp, 3324]
.L1629:
	ldr	w0, [sp, 3320]
	cmp	w0, 0
	bne	.L1630
	ldr	w0, [sp, 3324]
	cmp	w0, 0
	beq	.L1631
.L1630:
	mov	w0, 1
	str	w0, [sp, 2920]
	b	.L1632
.L1631:
	str	wzr, [sp, 2920]
.L1632:
	ldr	w0, [sp, 2796]
	cmp	w0, 0
	bne	.L1633
	ldr	w0, [sp, 2860]
	cmp	w0, 0
	beq	.L1634
.L1633:
	mov	w0, 1
	str	w0, [sp, 3332]
	b	.L1635
.L1634:
	str	wzr, [sp, 3332]
.L1635:
	ldr	w0, [sp, 2796]
	cmp	w0, 0
	beq	.L1636
	ldr	w0, [sp, 2860]
	cmp	w0, 0
	beq	.L1636
	mov	w0, 1
	str	w0, [sp, 3336]
	b	.L1637
.L1636:
	str	wzr, [sp, 3336]
.L1637:
	ldr	w0, [sp, 3336]
	cmp	w0, 0
	bne	.L1638
	mov	w0, 1
	str	w0, [sp, 3340]
	b	.L1639
.L1638:
	str	wzr, [sp, 3340]
.L1639:
	ldr	w0, [sp, 3332]
	cmp	w0, 0
	beq	.L1640
	ldr	w0, [sp, 3340]
	cmp	w0, 0
	beq	.L1640
	mov	w0, 1
	str	w0, [sp, 3328]
	b	.L1641
.L1640:
	str	wzr, [sp, 3328]
.L1641:
	ldr	w0, [sp, 3328]
	cmp	w0, 0
	bne	.L1642
	ldr	w0, [sp, 2920]
	cmp	w0, 0
	beq	.L1643
.L1642:
	mov	w0, 1
	str	w0, [sp, 3344]
	b	.L1644
.L1643:
	str	wzr, [sp, 3344]
.L1644:
	ldr	w0, [sp, 3328]
	cmp	w0, 0
	beq	.L1645
	ldr	w0, [sp, 2920]
	cmp	w0, 0
	beq	.L1645
	mov	w0, 1
	str	w0, [sp, 3348]
	b	.L1646
.L1645:
	str	wzr, [sp, 3348]
.L1646:
	ldr	w0, [sp, 3348]
	cmp	w0, 0
	bne	.L1647
	mov	w0, 1
	str	w0, [sp, 3352]
	b	.L1648
.L1647:
	str	wzr, [sp, 3352]
.L1648:
	ldr	w0, [sp, 3344]
	cmp	w0, 0
	beq	.L1649
	ldr	w0, [sp, 3352]
	cmp	w0, 0
	beq	.L1649
	mov	w0, 1
	str	w0, [sp, 2984]
	b	.L1650
.L1649:
	str	wzr, [sp, 2984]
.L1650:
	ldr	w0, [sp, 2796]
	cmp	w0, 0
	beq	.L1651
	ldr	w0, [sp, 2860]
	cmp	w0, 0
	beq	.L1651
	mov	w0, 1
	str	w0, [sp, 3356]
	b	.L1652
.L1651:
	str	wzr, [sp, 3356]
.L1652:
	ldr	w0, [sp, 3328]
	cmp	w0, 0
	beq	.L1653
	ldr	w0, [sp, 2920]
	cmp	w0, 0
	beq	.L1653
	mov	w0, 1
	str	w0, [sp, 3360]
	b	.L1654
.L1653:
	str	wzr, [sp, 3360]
.L1654:
	ldr	w0, [sp, 3356]
	cmp	w0, 0
	bne	.L1655
	ldr	w0, [sp, 3360]
	cmp	w0, 0
	beq	.L1656
.L1655:
	mov	w0, 1
	str	w0, [sp, 2924]
	b	.L1657
.L1656:
	str	wzr, [sp, 2924]
.L1657:
	ldr	w0, [sp, 2800]
	cmp	w0, 0
	bne	.L1658
	ldr	w0, [sp, 2864]
	cmp	w0, 0
	beq	.L1659
.L1658:
	mov	w0, 1
	str	w0, [sp, 3368]
	b	.L1660
.L1659:
	str	wzr, [sp, 3368]
.L1660:
	ldr	w0, [sp, 2800]
	cmp	w0, 0
	beq	.L1661
	ldr	w0, [sp, 2864]
	cmp	w0, 0
	beq	.L1661
	mov	w0, 1
	str	w0, [sp, 3372]
	b	.L1662
.L1661:
	str	wzr, [sp, 3372]
.L1662:
	ldr	w0, [sp, 3372]
	cmp	w0, 0
	bne	.L1663
	mov	w0, 1
	str	w0, [sp, 3376]
	b	.L1664
.L1663:
	str	wzr, [sp, 3376]
.L1664:
	ldr	w0, [sp, 3368]
	cmp	w0, 0
	beq	.L1665
	ldr	w0, [sp, 3376]
	cmp	w0, 0
	beq	.L1665
	mov	w0, 1
	str	w0, [sp, 3364]
	b	.L1666
.L1665:
	str	wzr, [sp, 3364]
.L1666:
	ldr	w0, [sp, 3364]
	cmp	w0, 0
	bne	.L1667
	ldr	w0, [sp, 2924]
	cmp	w0, 0
	beq	.L1668
.L1667:
	mov	w0, 1
	str	w0, [sp, 3380]
	b	.L1669
.L1668:
	str	wzr, [sp, 3380]
.L1669:
	ldr	w0, [sp, 3364]
	cmp	w0, 0
	beq	.L1670
	ldr	w0, [sp, 2924]
	cmp	w0, 0
	beq	.L1670
	mov	w0, 1
	str	w0, [sp, 3384]
	b	.L1671
.L1670:
	str	wzr, [sp, 3384]
.L1671:
	ldr	w0, [sp, 3384]
	cmp	w0, 0
	bne	.L1672
	mov	w0, 1
	str	w0, [sp, 3388]
	b	.L1673
.L1672:
	str	wzr, [sp, 3388]
.L1673:
	ldr	w0, [sp, 3380]
	cmp	w0, 0
	beq	.L1674
	ldr	w0, [sp, 3388]
	cmp	w0, 0
	beq	.L1674
	mov	w0, 1
	str	w0, [sp, 2988]
	b	.L1675
.L1674:
	str	wzr, [sp, 2988]
.L1675:
	ldr	w0, [sp, 2800]
	cmp	w0, 0
	beq	.L1676
	ldr	w0, [sp, 2864]
	cmp	w0, 0
	beq	.L1676
	mov	w0, 1
	str	w0, [sp, 3392]
	b	.L1677
.L1676:
	str	wzr, [sp, 3392]
.L1677:
	ldr	w0, [sp, 3364]
	cmp	w0, 0
	beq	.L1678
	ldr	w0, [sp, 2924]
	cmp	w0, 0
	beq	.L1678
	mov	w0, 1
	str	w0, [sp, 3396]
	b	.L1679
.L1678:
	str	wzr, [sp, 3396]
.L1679:
	ldr	w0, [sp, 3392]
	cmp	w0, 0
	bne	.L1680
	ldr	w0, [sp, 3396]
	cmp	w0, 0
	beq	.L1681
.L1680:
	mov	w0, 1
	str	w0, [sp, 2928]
	b	.L1682
.L1681:
	str	wzr, [sp, 2928]
.L1682:
	ldr	w0, [sp, 2804]
	cmp	w0, 0
	bne	.L1683
	ldr	w0, [sp, 2868]
	cmp	w0, 0
	beq	.L1684
.L1683:
	mov	w0, 1
	str	w0, [sp, 3404]
	b	.L1685
.L1684:
	str	wzr, [sp, 3404]
.L1685:
	ldr	w0, [sp, 2804]
	cmp	w0, 0
	beq	.L1686
	ldr	w0, [sp, 2868]
	cmp	w0, 0
	beq	.L1686
	mov	w0, 1
	str	w0, [sp, 3408]
	b	.L1687
.L1686:
	str	wzr, [sp, 3408]
.L1687:
	ldr	w0, [sp, 3408]
	cmp	w0, 0
	bne	.L1688
	mov	w0, 1
	str	w0, [sp, 3412]
	b	.L1689
.L1688:
	str	wzr, [sp, 3412]
.L1689:
	ldr	w0, [sp, 3404]
	cmp	w0, 0
	beq	.L1690
	ldr	w0, [sp, 3412]
	cmp	w0, 0
	beq	.L1690
	mov	w0, 1
	str	w0, [sp, 3400]
	b	.L1691
.L1690:
	str	wzr, [sp, 3400]
.L1691:
	ldr	w0, [sp, 3400]
	cmp	w0, 0
	bne	.L1692
	ldr	w0, [sp, 2928]
	cmp	w0, 0
	beq	.L1693
.L1692:
	mov	w0, 1
	str	w0, [sp, 3416]
	b	.L1694
.L1693:
	str	wzr, [sp, 3416]
.L1694:
	ldr	w0, [sp, 3400]
	cmp	w0, 0
	beq	.L1695
	ldr	w0, [sp, 2928]
	cmp	w0, 0
	beq	.L1695
	mov	w0, 1
	str	w0, [sp, 3420]
	b	.L1696
.L1695:
	str	wzr, [sp, 3420]
.L1696:
	ldr	w0, [sp, 3420]
	cmp	w0, 0
	bne	.L1697
	mov	w0, 1
	str	w0, [sp, 3424]
	b	.L1698
.L1697:
	str	wzr, [sp, 3424]
.L1698:
	ldr	w0, [sp, 3416]
	cmp	w0, 0
	beq	.L1699
	ldr	w0, [sp, 3424]
	cmp	w0, 0
	beq	.L1699
	mov	w0, 1
	str	w0, [sp, 2992]
	b	.L1700
.L1699:
	str	wzr, [sp, 2992]
.L1700:
	ldr	w0, [sp, 2804]
	cmp	w0, 0
	beq	.L1701
	ldr	w0, [sp, 2868]
	cmp	w0, 0
	beq	.L1701
	mov	w0, 1
	str	w0, [sp, 3428]
	b	.L1702
.L1701:
	str	wzr, [sp, 3428]
.L1702:
	ldr	w0, [sp, 3400]
	cmp	w0, 0
	beq	.L1703
	ldr	w0, [sp, 2928]
	cmp	w0, 0
	beq	.L1703
	mov	w0, 1
	str	w0, [sp, 3432]
	b	.L1704
.L1703:
	str	wzr, [sp, 3432]
.L1704:
	ldr	w0, [sp, 3428]
	cmp	w0, 0
	bne	.L1705
	ldr	w0, [sp, 3432]
	cmp	w0, 0
	beq	.L1706
.L1705:
	mov	w0, 1
	str	w0, [sp, 2932]
	b	.L1707
.L1706:
	str	wzr, [sp, 2932]
.L1707:
	ldr	w0, [sp, 2808]
	cmp	w0, 0
	bne	.L1708
	ldr	w0, [sp, 2872]
	cmp	w0, 0
	beq	.L1709
.L1708:
	mov	w0, 1
	str	w0, [sp, 3440]
	b	.L1710
.L1709:
	str	wzr, [sp, 3440]
.L1710:
	ldr	w0, [sp, 2808]
	cmp	w0, 0
	beq	.L1711
	ldr	w0, [sp, 2872]
	cmp	w0, 0
	beq	.L1711
	mov	w0, 1
	str	w0, [sp, 3444]
	b	.L1712
.L1711:
	str	wzr, [sp, 3444]
.L1712:
	ldr	w0, [sp, 3444]
	cmp	w0, 0
	bne	.L1713
	mov	w0, 1
	str	w0, [sp, 3448]
	b	.L1714
.L1713:
	str	wzr, [sp, 3448]
.L1714:
	ldr	w0, [sp, 3440]
	cmp	w0, 0
	beq	.L1715
	ldr	w0, [sp, 3448]
	cmp	w0, 0
	beq	.L1715
	mov	w0, 1
	str	w0, [sp, 3436]
	b	.L1716
.L1715:
	str	wzr, [sp, 3436]
.L1716:
	ldr	w0, [sp, 3436]
	cmp	w0, 0
	bne	.L1717
	ldr	w0, [sp, 2932]
	cmp	w0, 0
	beq	.L1718
.L1717:
	mov	w0, 1
	str	w0, [sp, 3452]
	b	.L1719
.L1718:
	str	wzr, [sp, 3452]
.L1719:
	ldr	w0, [sp, 3436]
	cmp	w0, 0
	beq	.L1720
	ldr	w0, [sp, 2932]
	cmp	w0, 0
	beq	.L1720
	mov	w0, 1
	str	w0, [sp, 3456]
	b	.L1721
.L1720:
	str	wzr, [sp, 3456]
.L1721:
	ldr	w0, [sp, 3456]
	cmp	w0, 0
	bne	.L1722
	mov	w0, 1
	str	w0, [sp, 3460]
	b	.L1723
.L1722:
	str	wzr, [sp, 3460]
.L1723:
	ldr	w0, [sp, 3452]
	cmp	w0, 0
	beq	.L1724
	ldr	w0, [sp, 3460]
	cmp	w0, 0
	beq	.L1724
	mov	w0, 1
	str	w0, [sp, 2996]
	b	.L1725
.L1724:
	str	wzr, [sp, 2996]
.L1725:
	ldr	w0, [sp, 2808]
	cmp	w0, 0
	beq	.L1726
	ldr	w0, [sp, 2872]
	cmp	w0, 0
	beq	.L1726
	mov	w0, 1
	str	w0, [sp, 3464]
	b	.L1727
.L1726:
	str	wzr, [sp, 3464]
.L1727:
	ldr	w0, [sp, 3436]
	cmp	w0, 0
	beq	.L1728
	ldr	w0, [sp, 2932]
	cmp	w0, 0
	beq	.L1728
	mov	w0, 1
	str	w0, [sp, 3468]
	b	.L1729
.L1728:
	str	wzr, [sp, 3468]
.L1729:
	ldr	w0, [sp, 3464]
	cmp	w0, 0
	bne	.L1730
	ldr	w0, [sp, 3468]
	cmp	w0, 0
	beq	.L1731
.L1730:
	mov	w0, 1
	str	w0, [sp, 2936]
	b	.L1732
.L1731:
	str	wzr, [sp, 2936]
.L1732:
	ldr	w0, [sp, 2812]
	cmp	w0, 0
	bne	.L1733
	ldr	w0, [sp, 2876]
	cmp	w0, 0
	beq	.L1734
.L1733:
	mov	w0, 1
	str	w0, [sp, 3476]
	b	.L1735
.L1734:
	str	wzr, [sp, 3476]
.L1735:
	ldr	w0, [sp, 2812]
	cmp	w0, 0
	beq	.L1736
	ldr	w0, [sp, 2876]
	cmp	w0, 0
	beq	.L1736
	mov	w0, 1
	str	w0, [sp, 3480]
	b	.L1737
.L1736:
	str	wzr, [sp, 3480]
.L1737:
	ldr	w0, [sp, 3480]
	cmp	w0, 0
	bne	.L1738
	mov	w0, 1
	str	w0, [sp, 3484]
	b	.L1739
.L1738:
	str	wzr, [sp, 3484]
.L1739:
	ldr	w0, [sp, 3476]
	cmp	w0, 0
	beq	.L1740
	ldr	w0, [sp, 3484]
	cmp	w0, 0
	beq	.L1740
	mov	w0, 1
	str	w0, [sp, 3472]
	b	.L1741
.L1740:
	str	wzr, [sp, 3472]
.L1741:
	ldr	w0, [sp, 3472]
	cmp	w0, 0
	bne	.L1742
	ldr	w0, [sp, 2936]
	cmp	w0, 0
	beq	.L1743
.L1742:
	mov	w0, 1
	str	w0, [sp, 3488]
	b	.L1744
.L1743:
	str	wzr, [sp, 3488]
.L1744:
	ldr	w0, [sp, 3472]
	cmp	w0, 0
	beq	.L1745
	ldr	w0, [sp, 2936]
	cmp	w0, 0
	beq	.L1745
	mov	w0, 1
	str	w0, [sp, 3492]
	b	.L1746
.L1745:
	str	wzr, [sp, 3492]
.L1746:
	ldr	w0, [sp, 3492]
	cmp	w0, 0
	bne	.L1747
	mov	w0, 1
	str	w0, [sp, 3496]
	b	.L1748
.L1747:
	str	wzr, [sp, 3496]
.L1748:
	ldr	w0, [sp, 3488]
	cmp	w0, 0
	beq	.L1749
	ldr	w0, [sp, 3496]
	cmp	w0, 0
	beq	.L1749
	mov	w0, 1
	str	w0, [sp, 3000]
	b	.L1750
.L1749:
	str	wzr, [sp, 3000]
.L1750:
	ldr	w0, [sp, 2812]
	cmp	w0, 0
	beq	.L1751
	ldr	w0, [sp, 2876]
	cmp	w0, 0
	beq	.L1751
	mov	w0, 1
	str	w0, [sp, 3500]
	b	.L1752
.L1751:
	str	wzr, [sp, 3500]
.L1752:
	ldr	w0, [sp, 3472]
	cmp	w0, 0
	beq	.L1753
	ldr	w0, [sp, 2936]
	cmp	w0, 0
	beq	.L1753
	mov	w0, 1
	str	w0, [sp, 3504]
	b	.L1754
.L1753:
	str	wzr, [sp, 3504]
.L1754:
	ldr	w0, [sp, 3500]
	cmp	w0, 0
	bne	.L1755
	ldr	w0, [sp, 3504]
	cmp	w0, 0
	beq	.L1756
.L1755:
	mov	w0, 1
	str	w0, [sp, 2940]
	b	.L1757
.L1756:
	str	wzr, [sp, 2940]
.L1757:
	ldr	w0, [sp, 2816]
	cmp	w0, 0
	bne	.L1758
	ldr	w0, [sp, 2880]
	cmp	w0, 0
	beq	.L1759
.L1758:
	mov	w0, 1
	str	w0, [sp, 3512]
	b	.L1760
.L1759:
	str	wzr, [sp, 3512]
.L1760:
	ldr	w0, [sp, 2816]
	cmp	w0, 0
	beq	.L1761
	ldr	w0, [sp, 2880]
	cmp	w0, 0
	beq	.L1761
	mov	w0, 1
	str	w0, [sp, 3516]
	b	.L1762
.L1761:
	str	wzr, [sp, 3516]
.L1762:
	ldr	w0, [sp, 3516]
	cmp	w0, 0
	bne	.L1763
	mov	w0, 1
	str	w0, [sp, 3520]
	b	.L1764
.L1763:
	str	wzr, [sp, 3520]
.L1764:
	ldr	w0, [sp, 3512]
	cmp	w0, 0
	beq	.L1765
	ldr	w0, [sp, 3520]
	cmp	w0, 0
	beq	.L1765
	mov	w0, 1
	str	w0, [sp, 3508]
	b	.L1766
.L1765:
	str	wzr, [sp, 3508]
.L1766:
	ldr	w0, [sp, 3508]
	cmp	w0, 0
	bne	.L1767
	ldr	w0, [sp, 2940]
	cmp	w0, 0
	beq	.L1768
.L1767:
	mov	w0, 1
	str	w0, [sp, 3524]
	b	.L1769
.L1768:
	str	wzr, [sp, 3524]
.L1769:
	ldr	w0, [sp, 3508]
	cmp	w0, 0
	beq	.L1770
	ldr	w0, [sp, 2940]
	cmp	w0, 0
	beq	.L1770
	mov	w0, 1
	str	w0, [sp, 3528]
	b	.L1771
.L1770:
	str	wzr, [sp, 3528]
.L1771:
	ldr	w0, [sp, 3528]
	cmp	w0, 0
	bne	.L1772
	mov	w0, 1
	str	w0, [sp, 3532]
	b	.L1773
.L1772:
	str	wzr, [sp, 3532]
.L1773:
	ldr	w0, [sp, 3524]
	cmp	w0, 0
	beq	.L1774
	ldr	w0, [sp, 3532]
	cmp	w0, 0
	beq	.L1774
	mov	w0, 1
	str	w0, [sp, 3004]
	b	.L1775
.L1774:
	str	wzr, [sp, 3004]
.L1775:
	ldr	w0, [sp, 2816]
	cmp	w0, 0
	beq	.L1776
	ldr	w0, [sp, 2880]
	cmp	w0, 0
	beq	.L1776
	mov	w0, 1
	str	w0, [sp, 3536]
	b	.L1777
.L1776:
	str	wzr, [sp, 3536]
.L1777:
	ldr	w0, [sp, 3508]
	cmp	w0, 0
	beq	.L1778
	ldr	w0, [sp, 2940]
	cmp	w0, 0
	beq	.L1778
	mov	w0, 1
	str	w0, [sp, 3540]
	b	.L1779
.L1778:
	str	wzr, [sp, 3540]
.L1779:
	ldr	w0, [sp, 3536]
	cmp	w0, 0
	bne	.L1780
	ldr	w0, [sp, 3540]
	cmp	w0, 0
	beq	.L1781
.L1780:
	mov	w0, 1
	str	w0, [sp, 2944]
	b	.L1782
.L1781:
	str	wzr, [sp, 2944]
.L1782:
	ldr	w0, [sp, 2820]
	cmp	w0, 0
	bne	.L1783
	ldr	w0, [sp, 2884]
	cmp	w0, 0
	beq	.L1784
.L1783:
	mov	w0, 1
	str	w0, [sp, 3548]
	b	.L1785
.L1784:
	str	wzr, [sp, 3548]
.L1785:
	ldr	w0, [sp, 2820]
	cmp	w0, 0
	beq	.L1786
	ldr	w0, [sp, 2884]
	cmp	w0, 0
	beq	.L1786
	mov	w0, 1
	str	w0, [sp, 3552]
	b	.L1787
.L1786:
	str	wzr, [sp, 3552]
.L1787:
	ldr	w0, [sp, 3552]
	cmp	w0, 0
	bne	.L1788
	mov	w0, 1
	str	w0, [sp, 3556]
	b	.L1789
.L1788:
	str	wzr, [sp, 3556]
.L1789:
	ldr	w0, [sp, 3548]
	cmp	w0, 0
	beq	.L1790
	ldr	w0, [sp, 3556]
	cmp	w0, 0
	beq	.L1790
	mov	w0, 1
	str	w0, [sp, 3544]
	b	.L1791
.L1790:
	str	wzr, [sp, 3544]
.L1791:
	ldr	w0, [sp, 3544]
	cmp	w0, 0
	bne	.L1792
	ldr	w0, [sp, 2944]
	cmp	w0, 0
	beq	.L1793
.L1792:
	mov	w0, 1
	str	w0, [sp, 3560]
	b	.L1794
.L1793:
	str	wzr, [sp, 3560]
.L1794:
	ldr	w0, [sp, 3544]
	cmp	w0, 0
	beq	.L1795
	ldr	w0, [sp, 2944]
	cmp	w0, 0
	beq	.L1795
	mov	w0, 1
	str	w0, [sp, 3564]
	b	.L1796
.L1795:
	str	wzr, [sp, 3564]
.L1796:
	ldr	w0, [sp, 3564]
	cmp	w0, 0
	bne	.L1797
	mov	w0, 1
	str	w0, [sp, 3568]
	b	.L1798
.L1797:
	str	wzr, [sp, 3568]
.L1798:
	ldr	w0, [sp, 3560]
	cmp	w0, 0
	beq	.L1799
	ldr	w0, [sp, 3568]
	cmp	w0, 0
	beq	.L1799
	mov	w0, 1
	str	w0, [sp, 3008]
	b	.L1800
.L1799:
	str	wzr, [sp, 3008]
.L1800:
	ldr	w0, [sp, 2820]
	cmp	w0, 0
	beq	.L1801
	ldr	w0, [sp, 2884]
	cmp	w0, 0
	beq	.L1801
	mov	w0, 1
	str	w0, [sp, 3572]
	b	.L1802
.L1801:
	str	wzr, [sp, 3572]
.L1802:
	ldr	w0, [sp, 3544]
	cmp	w0, 0
	beq	.L1803
	ldr	w0, [sp, 2944]
	cmp	w0, 0
	beq	.L1803
	mov	w0, 1
	str	w0, [sp, 3576]
	b	.L1804
.L1803:
	str	wzr, [sp, 3576]
.L1804:
	ldr	w0, [sp, 3572]
	cmp	w0, 0
	bne	.L1805
	ldr	w0, [sp, 3576]
	cmp	w0, 0
	beq	.L1806
.L1805:
	mov	w0, 1
	str	w0, [sp, 4508]
	b	.L1807
.L1806:
	str	wzr, [sp, 4508]
.L1807:
	str	wzr, [sp, 4512]
	ldr	w0, [sp, 4512]
	lsl	w0, w0, 1
	ldr	w1, [sp, 3008]
	add	w0, w1, w0
	str	w0, [sp, 4512]
	ldr	w0, [sp, 4512]
	lsl	w0, w0, 1
	ldr	w1, [sp, 3004]
	add	w0, w1, w0
	str	w0, [sp, 4512]
	ldr	w0, [sp, 4512]
	lsl	w0, w0, 1
	ldr	w1, [sp, 3000]
	add	w0, w1, w0
	str	w0, [sp, 4512]
	ldr	w0, [sp, 4512]
	lsl	w0, w0, 1
	ldr	w1, [sp, 2996]
	add	w0, w1, w0
	str	w0, [sp, 4512]
	ldr	w0, [sp, 4512]
	lsl	w0, w0, 1
	ldr	w1, [sp, 2992]
	add	w0, w1, w0
	str	w0, [sp, 4512]
	ldr	w0, [sp, 4512]
	lsl	w0, w0, 1
	ldr	w1, [sp, 2988]
	add	w0, w1, w0
	str	w0, [sp, 4512]
	ldr	w0, [sp, 4512]
	lsl	w0, w0, 1
	ldr	w1, [sp, 2984]
	add	w0, w1, w0
	str	w0, [sp, 4512]
	ldr	w0, [sp, 4512]
	lsl	w0, w0, 1
	ldr	w1, [sp, 2980]
	add	w0, w1, w0
	str	w0, [sp, 4512]
	ldr	w0, [sp, 4512]
	lsl	w0, w0, 1
	ldr	w1, [sp, 2976]
	add	w0, w1, w0
	str	w0, [sp, 4512]
	ldr	w0, [sp, 4512]
	lsl	w0, w0, 1
	ldr	w1, [sp, 2972]
	add	w0, w1, w0
	str	w0, [sp, 4512]
	ldr	w0, [sp, 4512]
	lsl	w0, w0, 1
	ldr	w1, [sp, 2968]
	add	w0, w1, w0
	str	w0, [sp, 4512]
	ldr	w0, [sp, 4512]
	lsl	w0, w0, 1
	ldr	w1, [sp, 2964]
	add	w0, w1, w0
	str	w0, [sp, 4512]
	ldr	w0, [sp, 4512]
	lsl	w0, w0, 1
	ldr	w1, [sp, 2960]
	add	w0, w1, w0
	str	w0, [sp, 4512]
	ldr	w0, [sp, 4512]
	lsl	w0, w0, 1
	ldr	w1, [sp, 2956]
	add	w0, w1, w0
	str	w0, [sp, 4512]
	ldr	w0, [sp, 4512]
	lsl	w0, w0, 1
	ldr	w1, [sp, 2952]
	add	w0, w1, w0
	str	w0, [sp, 4512]
	ldr	w0, [sp, 4512]
	lsl	w0, w0, 1
	ldr	w1, [sp, 2948]
	add	w0, w1, w0
	str	w0, [sp, 4512]
	ldr	w0, [sp, 4512]
	bl	_Z3fibi
	str	w0, [sp, 4516]
	ldr	w0, [sp, 4456]
	str	w0, [sp, 4520]
	ldr	w0, [sp, 4520]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 3580]
	ldr	w0, [sp, 3580]
	cmp	w0, 0
	bge	.L1808
	ldr	w0, [sp, 3580]
	neg	w0, w0
	str	w0, [sp, 3580]
.L1808:
	ldr	w0, [sp, 4520]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4520]
	ldr	w0, [sp, 4520]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 3584]
	ldr	w0, [sp, 3584]
	cmp	w0, 0
	bge	.L1809
	ldr	w0, [sp, 3584]
	neg	w0, w0
	str	w0, [sp, 3584]
.L1809:
	ldr	w0, [sp, 4520]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4520]
	ldr	w0, [sp, 4520]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 3588]
	ldr	w0, [sp, 3588]
	cmp	w0, 0
	bge	.L1810
	ldr	w0, [sp, 3588]
	neg	w0, w0
	str	w0, [sp, 3588]
.L1810:
	ldr	w0, [sp, 4520]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4520]
	ldr	w0, [sp, 4520]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 3592]
	ldr	w0, [sp, 3592]
	cmp	w0, 0
	bge	.L1811
	ldr	w0, [sp, 3592]
	neg	w0, w0
	str	w0, [sp, 3592]
.L1811:
	ldr	w0, [sp, 4520]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4520]
	ldr	w0, [sp, 4520]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 3596]
	ldr	w0, [sp, 3596]
	cmp	w0, 0
	bge	.L1812
	ldr	w0, [sp, 3596]
	neg	w0, w0
	str	w0, [sp, 3596]
.L1812:
	ldr	w0, [sp, 4520]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4520]
	ldr	w0, [sp, 4520]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 3600]
	ldr	w0, [sp, 3600]
	cmp	w0, 0
	bge	.L1813
	ldr	w0, [sp, 3600]
	neg	w0, w0
	str	w0, [sp, 3600]
.L1813:
	ldr	w0, [sp, 4520]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4520]
	ldr	w0, [sp, 4520]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 3604]
	ldr	w0, [sp, 3604]
	cmp	w0, 0
	bge	.L1814
	ldr	w0, [sp, 3604]
	neg	w0, w0
	str	w0, [sp, 3604]
.L1814:
	ldr	w0, [sp, 4520]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4520]
	ldr	w0, [sp, 4520]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 3608]
	ldr	w0, [sp, 3608]
	cmp	w0, 0
	bge	.L1815
	ldr	w0, [sp, 3608]
	neg	w0, w0
	str	w0, [sp, 3608]
.L1815:
	ldr	w0, [sp, 4520]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4520]
	ldr	w0, [sp, 4520]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 3612]
	ldr	w0, [sp, 3612]
	cmp	w0, 0
	bge	.L1816
	ldr	w0, [sp, 3612]
	neg	w0, w0
	str	w0, [sp, 3612]
.L1816:
	ldr	w0, [sp, 4520]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4520]
	ldr	w0, [sp, 4520]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 3616]
	ldr	w0, [sp, 3616]
	cmp	w0, 0
	bge	.L1817
	ldr	w0, [sp, 3616]
	neg	w0, w0
	str	w0, [sp, 3616]
.L1817:
	ldr	w0, [sp, 4520]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4520]
	ldr	w0, [sp, 4520]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 3620]
	ldr	w0, [sp, 3620]
	cmp	w0, 0
	bge	.L1818
	ldr	w0, [sp, 3620]
	neg	w0, w0
	str	w0, [sp, 3620]
.L1818:
	ldr	w0, [sp, 4520]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4520]
	ldr	w0, [sp, 4520]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 3624]
	ldr	w0, [sp, 3624]
	cmp	w0, 0
	bge	.L1819
	ldr	w0, [sp, 3624]
	neg	w0, w0
	str	w0, [sp, 3624]
.L1819:
	ldr	w0, [sp, 4520]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4520]
	ldr	w0, [sp, 4520]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 3628]
	ldr	w0, [sp, 3628]
	cmp	w0, 0
	bge	.L1820
	ldr	w0, [sp, 3628]
	neg	w0, w0
	str	w0, [sp, 3628]
.L1820:
	ldr	w0, [sp, 4520]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4520]
	ldr	w0, [sp, 4520]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 3632]
	ldr	w0, [sp, 3632]
	cmp	w0, 0
	bge	.L1821
	ldr	w0, [sp, 3632]
	neg	w0, w0
	str	w0, [sp, 3632]
.L1821:
	ldr	w0, [sp, 4520]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4520]
	ldr	w0, [sp, 4520]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 3636]
	ldr	w0, [sp, 3636]
	cmp	w0, 0
	bge	.L1822
	ldr	w0, [sp, 3636]
	neg	w0, w0
	str	w0, [sp, 3636]
.L1822:
	ldr	w0, [sp, 4520]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4520]
	ldr	w0, [sp, 4520]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 3640]
	ldr	w0, [sp, 3640]
	cmp	w0, 0
	bge	.L1823
	ldr	w0, [sp, 3640]
	neg	w0, w0
	str	w0, [sp, 3640]
.L1823:
	ldr	w0, [sp, 4520]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4520]
	ldr	w0, [sp, 4516]
	str	w0, [sp, 4524]
	ldr	w0, [sp, 4524]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 3644]
	ldr	w0, [sp, 3644]
	cmp	w0, 0
	bge	.L1824
	ldr	w0, [sp, 3644]
	neg	w0, w0
	str	w0, [sp, 3644]
.L1824:
	ldr	w0, [sp, 4524]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4524]
	ldr	w0, [sp, 4524]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 3648]
	ldr	w0, [sp, 3648]
	cmp	w0, 0
	bge	.L1825
	ldr	w0, [sp, 3648]
	neg	w0, w0
	str	w0, [sp, 3648]
.L1825:
	ldr	w0, [sp, 4524]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4524]
	ldr	w0, [sp, 4524]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 3652]
	ldr	w0, [sp, 3652]
	cmp	w0, 0
	bge	.L1826
	ldr	w0, [sp, 3652]
	neg	w0, w0
	str	w0, [sp, 3652]
.L1826:
	ldr	w0, [sp, 4524]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4524]
	ldr	w0, [sp, 4524]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 3656]
	ldr	w0, [sp, 3656]
	cmp	w0, 0
	bge	.L1827
	ldr	w0, [sp, 3656]
	neg	w0, w0
	str	w0, [sp, 3656]
.L1827:
	ldr	w0, [sp, 4524]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4524]
	ldr	w0, [sp, 4524]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 3660]
	ldr	w0, [sp, 3660]
	cmp	w0, 0
	bge	.L1828
	ldr	w0, [sp, 3660]
	neg	w0, w0
	str	w0, [sp, 3660]
.L1828:
	ldr	w0, [sp, 4524]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4524]
	ldr	w0, [sp, 4524]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 3664]
	ldr	w0, [sp, 3664]
	cmp	w0, 0
	bge	.L1829
	ldr	w0, [sp, 3664]
	neg	w0, w0
	str	w0, [sp, 3664]
.L1829:
	ldr	w0, [sp, 4524]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4524]
	ldr	w0, [sp, 4524]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 3668]
	ldr	w0, [sp, 3668]
	cmp	w0, 0
	bge	.L1830
	ldr	w0, [sp, 3668]
	neg	w0, w0
	str	w0, [sp, 3668]
.L1830:
	ldr	w0, [sp, 4524]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4524]
	ldr	w0, [sp, 4524]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 3672]
	ldr	w0, [sp, 3672]
	cmp	w0, 0
	bge	.L1831
	ldr	w0, [sp, 3672]
	neg	w0, w0
	str	w0, [sp, 3672]
.L1831:
	ldr	w0, [sp, 4524]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4524]
	ldr	w0, [sp, 4524]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 3676]
	ldr	w0, [sp, 3676]
	cmp	w0, 0
	bge	.L1832
	ldr	w0, [sp, 3676]
	neg	w0, w0
	str	w0, [sp, 3676]
.L1832:
	ldr	w0, [sp, 4524]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4524]
	ldr	w0, [sp, 4524]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 3680]
	ldr	w0, [sp, 3680]
	cmp	w0, 0
	bge	.L1833
	ldr	w0, [sp, 3680]
	neg	w0, w0
	str	w0, [sp, 3680]
.L1833:
	ldr	w0, [sp, 4524]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4524]
	ldr	w0, [sp, 4524]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 3684]
	ldr	w0, [sp, 3684]
	cmp	w0, 0
	bge	.L1834
	ldr	w0, [sp, 3684]
	neg	w0, w0
	str	w0, [sp, 3684]
.L1834:
	ldr	w0, [sp, 4524]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4524]
	ldr	w0, [sp, 4524]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 3688]
	ldr	w0, [sp, 3688]
	cmp	w0, 0
	bge	.L1835
	ldr	w0, [sp, 3688]
	neg	w0, w0
	str	w0, [sp, 3688]
.L1835:
	ldr	w0, [sp, 4524]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4524]
	ldr	w0, [sp, 4524]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 3692]
	ldr	w0, [sp, 3692]
	cmp	w0, 0
	bge	.L1836
	ldr	w0, [sp, 3692]
	neg	w0, w0
	str	w0, [sp, 3692]
.L1836:
	ldr	w0, [sp, 4524]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4524]
	ldr	w0, [sp, 4524]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 3696]
	ldr	w0, [sp, 3696]
	cmp	w0, 0
	bge	.L1837
	ldr	w0, [sp, 3696]
	neg	w0, w0
	str	w0, [sp, 3696]
.L1837:
	ldr	w0, [sp, 4524]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4524]
	ldr	w0, [sp, 4524]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 3700]
	ldr	w0, [sp, 3700]
	cmp	w0, 0
	bge	.L1838
	ldr	w0, [sp, 3700]
	neg	w0, w0
	str	w0, [sp, 3700]
.L1838:
	ldr	w0, [sp, 4524]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4524]
	ldr	w0, [sp, 4524]
	cmp	w0, 0
	and	w0, w0, 1
	csneg	w0, w0, w0, ge
	str	w0, [sp, 3704]
	ldr	w0, [sp, 3704]
	cmp	w0, 0
	bge	.L1839
	ldr	w0, [sp, 3704]
	neg	w0, w0
	str	w0, [sp, 3704]
.L1839:
	ldr	w0, [sp, 4524]
	lsr	w1, w0, 31
	add	w0, w1, w0
	asr	w0, w0, 1
	str	w0, [sp, 4524]
	ldr	w0, [sp, 3580]
	cmp	w0, 0
	bne	.L1840
	ldr	w0, [sp, 3644]
	cmp	w0, 0
	beq	.L1841
.L1840:
	mov	w0, 1
	str	w0, [sp, 3836]
	b	.L1842
.L1841:
	str	wzr, [sp, 3836]
.L1842:
	ldr	w0, [sp, 3580]
	cmp	w0, 0
	beq	.L1843
	ldr	w0, [sp, 3644]
	cmp	w0, 0
	beq	.L1843
	mov	w0, 1
	str	w0, [sp, 3840]
	b	.L1844
.L1843:
	str	wzr, [sp, 3840]
.L1844:
	ldr	w0, [sp, 3840]
	cmp	w0, 0
	bne	.L1845
	mov	w0, 1
	str	w0, [sp, 3844]
	b	.L1846
.L1845:
	str	wzr, [sp, 3844]
.L1846:
	ldr	w0, [sp, 3836]
	cmp	w0, 0
	beq	.L1847
	ldr	w0, [sp, 3844]
	cmp	w0, 0
	beq	.L1847
	mov	w0, 1
	str	w0, [sp, 3832]
	b	.L1848
.L1847:
	str	wzr, [sp, 3832]
.L1848:
	ldr	w0, [sp, 3832]
	cmp	w0, 0
	beq	.L1849
	mov	w0, 1
	str	w0, [sp, 3848]
	b	.L1850
.L1849:
	str	wzr, [sp, 3848]
.L1850:
	str	wzr, [sp, 4528]
	ldr	w0, [sp, 4528]
	cmp	w0, 0
	bne	.L1851
	mov	w0, 1
	str	w0, [sp, 3852]
	b	.L1852
.L1851:
	str	wzr, [sp, 3852]
.L1852:
	ldr	w0, [sp, 3848]
	cmp	w0, 0
	beq	.L1853
	ldr	w0, [sp, 3852]
	cmp	w0, 0
	beq	.L1853
	mov	w0, 1
	str	w0, [sp, 3768]
	b	.L1854
.L1853:
	str	wzr, [sp, 3768]
.L1854:
	ldr	w0, [sp, 3580]
	cmp	w0, 0
	beq	.L1855
	ldr	w0, [sp, 3644]
	cmp	w0, 0
	beq	.L1855
	mov	w0, 1
	str	w0, [sp, 3856]
	b	.L2239
.L1855:
	str	wzr, [sp, 3856]
.L2239:
	str	wzr, [sp, 4532]
	ldr	w0, [sp, 3856]
	cmp	w0, 0
	bne	.L1857
	ldr	w0, [sp, 4532]
	cmp	w0, 0
	beq	.L1858
.L1857:
	mov	w0, 1
	str	w0, [sp, 3708]
	b	.L1859
.L1858:
	str	wzr, [sp, 3708]
.L1859:
	ldr	w0, [sp, 3584]
	cmp	w0, 0
	bne	.L1860
	ldr	w0, [sp, 3648]
	cmp	w0, 0
	beq	.L1861
.L1860:
	mov	w0, 1
	str	w0, [sp, 3864]
	b	.L1862
.L1861:
	str	wzr, [sp, 3864]
.L1862:
	ldr	w0, [sp, 3584]
	cmp	w0, 0
	beq	.L1863
	ldr	w0, [sp, 3648]
	cmp	w0, 0
	beq	.L1863
	mov	w0, 1
	str	w0, [sp, 3868]
	b	.L1864
.L1863:
	str	wzr, [sp, 3868]
.L1864:
	ldr	w0, [sp, 3868]
	cmp	w0, 0
	bne	.L1865
	mov	w0, 1
	str	w0, [sp, 3872]
	b	.L1866
.L1865:
	str	wzr, [sp, 3872]
.L1866:
	ldr	w0, [sp, 3864]
	cmp	w0, 0
	beq	.L1867
	ldr	w0, [sp, 3872]
	cmp	w0, 0
	beq	.L1867
	mov	w0, 1
	str	w0, [sp, 3860]
	b	.L1868
.L1867:
	str	wzr, [sp, 3860]
.L1868:
	ldr	w0, [sp, 3860]
	cmp	w0, 0
	bne	.L1869
	ldr	w0, [sp, 3708]
	cmp	w0, 0
	beq	.L1870
.L1869:
	mov	w0, 1
	str	w0, [sp, 3876]
	b	.L1871
.L1870:
	str	wzr, [sp, 3876]
.L1871:
	ldr	w0, [sp, 3860]
	cmp	w0, 0
	beq	.L1872
	ldr	w0, [sp, 3708]
	cmp	w0, 0
	beq	.L1872
	mov	w0, 1
	str	w0, [sp, 3880]
	b	.L1873
.L1872:
	str	wzr, [sp, 3880]
.L1873:
	ldr	w0, [sp, 3880]
	cmp	w0, 0
	bne	.L1874
	mov	w0, 1
	str	w0, [sp, 3884]
	b	.L1875
.L1874:
	str	wzr, [sp, 3884]
.L1875:
	ldr	w0, [sp, 3876]
	cmp	w0, 0
	beq	.L1876
	ldr	w0, [sp, 3884]
	cmp	w0, 0
	beq	.L1876
	mov	w0, 1
	str	w0, [sp, 3772]
	b	.L1877
.L1876:
	str	wzr, [sp, 3772]
.L1877:
	ldr	w0, [sp, 3584]
	cmp	w0, 0
	beq	.L1878
	ldr	w0, [sp, 3648]
	cmp	w0, 0
	beq	.L1878
	mov	w0, 1
	str	w0, [sp, 3888]
	b	.L1879
.L1878:
	str	wzr, [sp, 3888]
.L1879:
	ldr	w0, [sp, 3860]
	cmp	w0, 0
	beq	.L1880
	ldr	w0, [sp, 3708]
	cmp	w0, 0
	beq	.L1880
	mov	w0, 1
	str	w0, [sp, 3892]
	b	.L1881
.L1880:
	str	wzr, [sp, 3892]
.L1881:
	ldr	w0, [sp, 3888]
	cmp	w0, 0
	bne	.L1882
	ldr	w0, [sp, 3892]
	cmp	w0, 0
	beq	.L1883
.L1882:
	mov	w0, 1
	str	w0, [sp, 3712]
	b	.L1884
.L1883:
	str	wzr, [sp, 3712]
.L1884:
	ldr	w0, [sp, 3588]
	cmp	w0, 0
	bne	.L1885
	ldr	w0, [sp, 3652]
	cmp	w0, 0
	beq	.L1886
.L1885:
	mov	w0, 1
	str	w0, [sp, 3900]
	b	.L1887
.L1886:
	str	wzr, [sp, 3900]
.L1887:
	ldr	w0, [sp, 3588]
	cmp	w0, 0
	beq	.L1888
	ldr	w0, [sp, 3652]
	cmp	w0, 0
	beq	.L1888
	mov	w0, 1
	str	w0, [sp, 3904]
	b	.L1889
.L1888:
	str	wzr, [sp, 3904]
.L1889:
	ldr	w0, [sp, 3904]
	cmp	w0, 0
	bne	.L1890
	mov	w0, 1
	str	w0, [sp, 3908]
	b	.L1891
.L1890:
	str	wzr, [sp, 3908]
.L1891:
	ldr	w0, [sp, 3900]
	cmp	w0, 0
	beq	.L1892
	ldr	w0, [sp, 3908]
	cmp	w0, 0
	beq	.L1892
	mov	w0, 1
	str	w0, [sp, 3896]
	b	.L1893
.L1892:
	str	wzr, [sp, 3896]
.L1893:
	ldr	w0, [sp, 3896]
	cmp	w0, 0
	bne	.L1894
	ldr	w0, [sp, 3712]
	cmp	w0, 0
	beq	.L1895
.L1894:
	mov	w0, 1
	str	w0, [sp, 3912]
	b	.L1896
.L1895:
	str	wzr, [sp, 3912]
.L1896:
	ldr	w0, [sp, 3896]
	cmp	w0, 0
	beq	.L1897
	ldr	w0, [sp, 3712]
	cmp	w0, 0
	beq	.L1897
	mov	w0, 1
	str	w0, [sp, 3916]
	b	.L1898
.L1897:
	str	wzr, [sp, 3916]
.L1898:
	ldr	w0, [sp, 3916]
	cmp	w0, 0
	bne	.L1899
	mov	w0, 1
	str	w0, [sp, 3920]
	b	.L1900
.L1899:
	str	wzr, [sp, 3920]
.L1900:
	ldr	w0, [sp, 3912]
	cmp	w0, 0
	beq	.L1901
	ldr	w0, [sp, 3920]
	cmp	w0, 0
	beq	.L1901
	mov	w0, 1
	str	w0, [sp, 3776]
	b	.L1902
.L1901:
	str	wzr, [sp, 3776]
.L1902:
	ldr	w0, [sp, 3588]
	cmp	w0, 0
	beq	.L1903
	ldr	w0, [sp, 3652]
	cmp	w0, 0
	beq	.L1903
	mov	w0, 1
	str	w0, [sp, 3924]
	b	.L1904
.L1903:
	str	wzr, [sp, 3924]
.L1904:
	ldr	w0, [sp, 3896]
	cmp	w0, 0
	beq	.L1905
	ldr	w0, [sp, 3712]
	cmp	w0, 0
	beq	.L1905
	mov	w0, 1
	str	w0, [sp, 3928]
	b	.L1906
.L1905:
	str	wzr, [sp, 3928]
.L1906:
	ldr	w0, [sp, 3924]
	cmp	w0, 0
	bne	.L1907
	ldr	w0, [sp, 3928]
	cmp	w0, 0
	beq	.L1908
.L1907:
	mov	w0, 1
	str	w0, [sp, 3716]
	b	.L1909
.L1908:
	str	wzr, [sp, 3716]
.L1909:
	ldr	w0, [sp, 3592]
	cmp	w0, 0
	bne	.L1910
	ldr	w0, [sp, 3656]
	cmp	w0, 0
	beq	.L1911
.L1910:
	mov	w0, 1
	str	w0, [sp, 3936]
	b	.L1912
.L1911:
	str	wzr, [sp, 3936]
.L1912:
	ldr	w0, [sp, 3592]
	cmp	w0, 0
	beq	.L1913
	ldr	w0, [sp, 3656]
	cmp	w0, 0
	beq	.L1913
	mov	w0, 1
	str	w0, [sp, 3940]
	b	.L1914
.L1913:
	str	wzr, [sp, 3940]
.L1914:
	ldr	w0, [sp, 3940]
	cmp	w0, 0
	bne	.L1915
	mov	w0, 1
	str	w0, [sp, 3944]
	b	.L1916
.L1915:
	str	wzr, [sp, 3944]
.L1916:
	ldr	w0, [sp, 3936]
	cmp	w0, 0
	beq	.L1917
	ldr	w0, [sp, 3944]
	cmp	w0, 0
	beq	.L1917
	mov	w0, 1
	str	w0, [sp, 3932]
	b	.L1918
.L1917:
	str	wzr, [sp, 3932]
.L1918:
	ldr	w0, [sp, 3932]
	cmp	w0, 0
	bne	.L1919
	ldr	w0, [sp, 3716]
	cmp	w0, 0
	beq	.L1920
.L1919:
	mov	w0, 1
	str	w0, [sp, 3948]
	b	.L1921
.L1920:
	str	wzr, [sp, 3948]
.L1921:
	ldr	w0, [sp, 3932]
	cmp	w0, 0
	beq	.L1922
	ldr	w0, [sp, 3716]
	cmp	w0, 0
	beq	.L1922
	mov	w0, 1
	str	w0, [sp, 3952]
	b	.L1923
.L1922:
	str	wzr, [sp, 3952]
.L1923:
	ldr	w0, [sp, 3952]
	cmp	w0, 0
	bne	.L1924
	mov	w0, 1
	str	w0, [sp, 3956]
	b	.L1925
.L1924:
	str	wzr, [sp, 3956]
.L1925:
	ldr	w0, [sp, 3948]
	cmp	w0, 0
	beq	.L1926
	ldr	w0, [sp, 3956]
	cmp	w0, 0
	beq	.L1926
	mov	w0, 1
	str	w0, [sp, 3780]
	b	.L1927
.L1926:
	str	wzr, [sp, 3780]
.L1927:
	ldr	w0, [sp, 3592]
	cmp	w0, 0
	beq	.L1928
	ldr	w0, [sp, 3656]
	cmp	w0, 0
	beq	.L1928
	mov	w0, 1
	str	w0, [sp, 3960]
	b	.L1929
.L1928:
	str	wzr, [sp, 3960]
.L1929:
	ldr	w0, [sp, 3932]
	cmp	w0, 0
	beq	.L1930
	ldr	w0, [sp, 3716]
	cmp	w0, 0
	beq	.L1930
	mov	w0, 1
	str	w0, [sp, 3964]
	b	.L1931
.L1930:
	str	wzr, [sp, 3964]
.L1931:
	ldr	w0, [sp, 3960]
	cmp	w0, 0
	bne	.L1932
	ldr	w0, [sp, 3964]
	cmp	w0, 0
	beq	.L1933
.L1932:
	mov	w0, 1
	str	w0, [sp, 3720]
	b	.L1934
.L1933:
	str	wzr, [sp, 3720]
.L1934:
	ldr	w0, [sp, 3596]
	cmp	w0, 0
	bne	.L1935
	ldr	w0, [sp, 3660]
	cmp	w0, 0
	beq	.L1936
.L1935:
	mov	w0, 1
	str	w0, [sp, 3972]
	b	.L1937
.L1936:
	str	wzr, [sp, 3972]
.L1937:
	ldr	w0, [sp, 3596]
	cmp	w0, 0
	beq	.L1938
	ldr	w0, [sp, 3660]
	cmp	w0, 0
	beq	.L1938
	mov	w0, 1
	str	w0, [sp, 3976]
	b	.L1939
.L1938:
	str	wzr, [sp, 3976]
.L1939:
	ldr	w0, [sp, 3976]
	cmp	w0, 0
	bne	.L1940
	mov	w0, 1
	str	w0, [sp, 3980]
	b	.L1941
.L1940:
	str	wzr, [sp, 3980]
.L1941:
	ldr	w0, [sp, 3972]
	cmp	w0, 0
	beq	.L1942
	ldr	w0, [sp, 3980]
	cmp	w0, 0
	beq	.L1942
	mov	w0, 1
	str	w0, [sp, 3968]
	b	.L1943
.L1942:
	str	wzr, [sp, 3968]
.L1943:
	ldr	w0, [sp, 3968]
	cmp	w0, 0
	bne	.L1944
	ldr	w0, [sp, 3720]
	cmp	w0, 0
	beq	.L1945
.L1944:
	mov	w0, 1
	str	w0, [sp, 3984]
	b	.L1946
.L1945:
	str	wzr, [sp, 3984]
.L1946:
	ldr	w0, [sp, 3968]
	cmp	w0, 0
	beq	.L1947
	ldr	w0, [sp, 3720]
	cmp	w0, 0
	beq	.L1947
	mov	w0, 1
	str	w0, [sp, 3988]
	b	.L1948
.L1947:
	str	wzr, [sp, 3988]
.L1948:
	ldr	w0, [sp, 3988]
	cmp	w0, 0
	bne	.L1949
	mov	w0, 1
	str	w0, [sp, 3992]
	b	.L1950
.L1949:
	str	wzr, [sp, 3992]
.L1950:
	ldr	w0, [sp, 3984]
	cmp	w0, 0
	beq	.L1951
	ldr	w0, [sp, 3992]
	cmp	w0, 0
	beq	.L1951
	mov	w0, 1
	str	w0, [sp, 3784]
	b	.L1952
.L1951:
	str	wzr, [sp, 3784]
.L1952:
	ldr	w0, [sp, 3596]
	cmp	w0, 0
	beq	.L1953
	ldr	w0, [sp, 3660]
	cmp	w0, 0
	beq	.L1953
	mov	w0, 1
	str	w0, [sp, 3996]
	b	.L1954
.L1953:
	str	wzr, [sp, 3996]
.L1954:
	ldr	w0, [sp, 3968]
	cmp	w0, 0
	beq	.L1955
	ldr	w0, [sp, 3720]
	cmp	w0, 0
	beq	.L1955
	mov	w0, 1
	str	w0, [sp, 4000]
	b	.L1956
.L1955:
	str	wzr, [sp, 4000]
.L1956:
	ldr	w0, [sp, 3996]
	cmp	w0, 0
	bne	.L1957
	ldr	w0, [sp, 4000]
	cmp	w0, 0
	beq	.L1958
.L1957:
	mov	w0, 1
	str	w0, [sp, 3724]
	b	.L1959
.L1958:
	str	wzr, [sp, 3724]
.L1959:
	ldr	w0, [sp, 3600]
	cmp	w0, 0
	bne	.L1960
	ldr	w0, [sp, 3664]
	cmp	w0, 0
	beq	.L1961
.L1960:
	mov	w0, 1
	str	w0, [sp, 4008]
	b	.L1962
.L1961:
	str	wzr, [sp, 4008]
.L1962:
	ldr	w0, [sp, 3600]
	cmp	w0, 0
	beq	.L1963
	ldr	w0, [sp, 3664]
	cmp	w0, 0
	beq	.L1963
	mov	w0, 1
	str	w0, [sp, 4012]
	b	.L1964
.L1963:
	str	wzr, [sp, 4012]
.L1964:
	ldr	w0, [sp, 4012]
	cmp	w0, 0
	bne	.L1965
	mov	w0, 1
	str	w0, [sp, 4016]
	b	.L1966
.L1965:
	str	wzr, [sp, 4016]
.L1966:
	ldr	w0, [sp, 4008]
	cmp	w0, 0
	beq	.L1967
	ldr	w0, [sp, 4016]
	cmp	w0, 0
	beq	.L1967
	mov	w0, 1
	str	w0, [sp, 4004]
	b	.L1968
.L1967:
	str	wzr, [sp, 4004]
.L1968:
	ldr	w0, [sp, 4004]
	cmp	w0, 0
	bne	.L1969
	ldr	w0, [sp, 3724]
	cmp	w0, 0
	beq	.L1970
.L1969:
	mov	w0, 1
	str	w0, [sp, 4020]
	b	.L1971
.L1970:
	str	wzr, [sp, 4020]
.L1971:
	ldr	w0, [sp, 4004]
	cmp	w0, 0
	beq	.L1972
	ldr	w0, [sp, 3724]
	cmp	w0, 0
	beq	.L1972
	mov	w0, 1
	str	w0, [sp, 4024]
	b	.L1973
.L1972:
	str	wzr, [sp, 4024]
.L1973:
	ldr	w0, [sp, 4024]
	cmp	w0, 0
	bne	.L1974
	mov	w0, 1
	str	w0, [sp, 4028]
	b	.L1975
.L1974:
	str	wzr, [sp, 4028]
.L1975:
	ldr	w0, [sp, 4020]
	cmp	w0, 0
	beq	.L1976
	ldr	w0, [sp, 4028]
	cmp	w0, 0
	beq	.L1976
	mov	w0, 1
	str	w0, [sp, 3788]
	b	.L1977
.L1976:
	str	wzr, [sp, 3788]
.L1977:
	ldr	w0, [sp, 3600]
	cmp	w0, 0
	beq	.L1978
	ldr	w0, [sp, 3664]
	cmp	w0, 0
	beq	.L1978
	mov	w0, 1
	str	w0, [sp, 4032]
	b	.L1979
.L1978:
	str	wzr, [sp, 4032]
.L1979:
	ldr	w0, [sp, 4004]
	cmp	w0, 0
	beq	.L1980
	ldr	w0, [sp, 3724]
	cmp	w0, 0
	beq	.L1980
	mov	w0, 1
	str	w0, [sp, 4036]
	b	.L1981
.L1980:
	str	wzr, [sp, 4036]
.L1981:
	ldr	w0, [sp, 4032]
	cmp	w0, 0
	bne	.L1982
	ldr	w0, [sp, 4036]
	cmp	w0, 0
	beq	.L1983
.L1982:
	mov	w0, 1
	str	w0, [sp, 3728]
	b	.L1984
.L1983:
	str	wzr, [sp, 3728]
.L1984:
	ldr	w0, [sp, 3604]
	cmp	w0, 0
	bne	.L1985
	ldr	w0, [sp, 3668]
	cmp	w0, 0
	beq	.L1986
.L1985:
	mov	w0, 1
	str	w0, [sp, 4044]
	b	.L1987
.L1986:
	str	wzr, [sp, 4044]
.L1987:
	ldr	w0, [sp, 3604]
	cmp	w0, 0
	beq	.L1988
	ldr	w0, [sp, 3668]
	cmp	w0, 0
	beq	.L1988
	mov	w0, 1
	str	w0, [sp, 4048]
	b	.L1989
.L1988:
	str	wzr, [sp, 4048]
.L1989:
	ldr	w0, [sp, 4048]
	cmp	w0, 0
	bne	.L1990
	mov	w0, 1
	str	w0, [sp, 4052]
	b	.L1991
.L1990:
	str	wzr, [sp, 4052]
.L1991:
	ldr	w0, [sp, 4044]
	cmp	w0, 0
	beq	.L1992
	ldr	w0, [sp, 4052]
	cmp	w0, 0
	beq	.L1992
	mov	w0, 1
	str	w0, [sp, 4040]
	b	.L1993
.L1992:
	str	wzr, [sp, 4040]
.L1993:
	ldr	w0, [sp, 4040]
	cmp	w0, 0
	bne	.L1994
	ldr	w0, [sp, 3728]
	cmp	w0, 0
	beq	.L1995
.L1994:
	mov	w0, 1
	str	w0, [sp, 4056]
	b	.L1996
.L1995:
	str	wzr, [sp, 4056]
.L1996:
	ldr	w0, [sp, 4040]
	cmp	w0, 0
	beq	.L1997
	ldr	w0, [sp, 3728]
	cmp	w0, 0
	beq	.L1997
	mov	w0, 1
	str	w0, [sp, 4060]
	b	.L1998
.L1997:
	str	wzr, [sp, 4060]
.L1998:
	ldr	w0, [sp, 4060]
	cmp	w0, 0
	bne	.L1999
	mov	w0, 1
	str	w0, [sp, 4064]
	b	.L2000
.L1999:
	str	wzr, [sp, 4064]
.L2000:
	ldr	w0, [sp, 4056]
	cmp	w0, 0
	beq	.L2001
	ldr	w0, [sp, 4064]
	cmp	w0, 0
	beq	.L2001
	mov	w0, 1
	str	w0, [sp, 3792]
	b	.L2002
.L2001:
	str	wzr, [sp, 3792]
.L2002:
	ldr	w0, [sp, 3604]
	cmp	w0, 0
	beq	.L2003
	ldr	w0, [sp, 3668]
	cmp	w0, 0
	beq	.L2003
	mov	w0, 1
	str	w0, [sp, 4068]
	b	.L2004
.L2003:
	str	wzr, [sp, 4068]
.L2004:
	ldr	w0, [sp, 4040]
	cmp	w0, 0
	beq	.L2005
	ldr	w0, [sp, 3728]
	cmp	w0, 0
	beq	.L2005
	mov	w0, 1
	str	w0, [sp, 4072]
	b	.L2006
.L2005:
	str	wzr, [sp, 4072]
.L2006:
	ldr	w0, [sp, 4068]
	cmp	w0, 0
	bne	.L2007
	ldr	w0, [sp, 4072]
	cmp	w0, 0
	beq	.L2008
.L2007:
	mov	w0, 1
	str	w0, [sp, 3732]
	b	.L2009
.L2008:
	str	wzr, [sp, 3732]
.L2009:
	ldr	w0, [sp, 3608]
	cmp	w0, 0
	bne	.L2010
	ldr	w0, [sp, 3672]
	cmp	w0, 0
	beq	.L2011
.L2010:
	mov	w0, 1
	str	w0, [sp, 4080]
	b	.L2012
.L2011:
	str	wzr, [sp, 4080]
.L2012:
	ldr	w0, [sp, 3608]
	cmp	w0, 0
	beq	.L2013
	ldr	w0, [sp, 3672]
	cmp	w0, 0
	beq	.L2013
	mov	w0, 1
	str	w0, [sp, 4084]
	b	.L2014
.L2013:
	str	wzr, [sp, 4084]
.L2014:
	ldr	w0, [sp, 4084]
	cmp	w0, 0
	bne	.L2015
	mov	w0, 1
	str	w0, [sp, 4088]
	b	.L2016
.L2015:
	str	wzr, [sp, 4088]
.L2016:
	ldr	w0, [sp, 4080]
	cmp	w0, 0
	beq	.L2017
	ldr	w0, [sp, 4088]
	cmp	w0, 0
	beq	.L2017
	mov	w0, 1
	str	w0, [sp, 4076]
	b	.L2018
.L2017:
	str	wzr, [sp, 4076]
.L2018:
	ldr	w0, [sp, 4076]
	cmp	w0, 0
	bne	.L2019
	ldr	w0, [sp, 3732]
	cmp	w0, 0
	beq	.L2020
.L2019:
	mov	w0, 1
	str	w0, [sp, 4092]
	b	.L2021
.L2020:
	str	wzr, [sp, 4092]
.L2021:
	ldr	w0, [sp, 4076]
	cmp	w0, 0
	beq	.L2022
	ldr	w0, [sp, 3732]
	cmp	w0, 0
	beq	.L2022
	mov	w0, 1
	str	w0, [sp, 4096]
	b	.L2023
.L2022:
	str	wzr, [sp, 4096]
.L2023:
	ldr	w0, [sp, 4096]
	cmp	w0, 0
	bne	.L2024
	mov	w0, 1
	str	w0, [sp, 4100]
	b	.L2025
.L2024:
	str	wzr, [sp, 4100]
.L2025:
	ldr	w0, [sp, 4092]
	cmp	w0, 0
	beq	.L2026
	ldr	w0, [sp, 4100]
	cmp	w0, 0
	beq	.L2026
	mov	w0, 1
	str	w0, [sp, 3796]
	b	.L2027
.L2026:
	str	wzr, [sp, 3796]
.L2027:
	ldr	w0, [sp, 3608]
	cmp	w0, 0
	beq	.L2028
	ldr	w0, [sp, 3672]
	cmp	w0, 0
	beq	.L2028
	mov	w0, 1
	str	w0, [sp, 4104]
	b	.L2029
.L2028:
	str	wzr, [sp, 4104]
.L2029:
	ldr	w0, [sp, 4076]
	cmp	w0, 0
	beq	.L2030
	ldr	w0, [sp, 3732]
	cmp	w0, 0
	beq	.L2030
	mov	w0, 1
	str	w0, [sp, 4108]
	b	.L2031
.L2030:
	str	wzr, [sp, 4108]
.L2031:
	ldr	w0, [sp, 4104]
	cmp	w0, 0
	bne	.L2032
	ldr	w0, [sp, 4108]
	cmp	w0, 0
	beq	.L2033
.L2032:
	mov	w0, 1
	str	w0, [sp, 3736]
	b	.L2034
.L2033:
	str	wzr, [sp, 3736]
.L2034:
	ldr	w0, [sp, 3612]
	cmp	w0, 0
	bne	.L2035
	ldr	w0, [sp, 3676]
	cmp	w0, 0
	beq	.L2036
.L2035:
	mov	w0, 1
	str	w0, [sp, 4116]
	b	.L2037
.L2036:
	str	wzr, [sp, 4116]
.L2037:
	ldr	w0, [sp, 3612]
	cmp	w0, 0
	beq	.L2038
	ldr	w0, [sp, 3676]
	cmp	w0, 0
	beq	.L2038
	mov	w0, 1
	str	w0, [sp, 4120]
	b	.L2039
.L2038:
	str	wzr, [sp, 4120]
.L2039:
	ldr	w0, [sp, 4120]
	cmp	w0, 0
	bne	.L2040
	mov	w0, 1
	str	w0, [sp, 4124]
	b	.L2041
.L2040:
	str	wzr, [sp, 4124]
.L2041:
	ldr	w0, [sp, 4116]
	cmp	w0, 0
	beq	.L2042
	ldr	w0, [sp, 4124]
	cmp	w0, 0
	beq	.L2042
	mov	w0, 1
	str	w0, [sp, 4112]
	b	.L2043
.L2042:
	str	wzr, [sp, 4112]
.L2043:
	ldr	w0, [sp, 4112]
	cmp	w0, 0
	bne	.L2044
	ldr	w0, [sp, 3736]
	cmp	w0, 0
	beq	.L2045
.L2044:
	mov	w0, 1
	str	w0, [sp, 4128]
	b	.L2046
.L2045:
	str	wzr, [sp, 4128]
.L2046:
	ldr	w0, [sp, 4112]
	cmp	w0, 0
	beq	.L2047
	ldr	w0, [sp, 3736]
	cmp	w0, 0
	beq	.L2047
	mov	w0, 1
	str	w0, [sp, 4132]
	b	.L2048
.L2047:
	str	wzr, [sp, 4132]
.L2048:
	ldr	w0, [sp, 4132]
	cmp	w0, 0
	bne	.L2049
	mov	w0, 1
	str	w0, [sp, 4136]
	b	.L2050
.L2049:
	str	wzr, [sp, 4136]
.L2050:
	ldr	w0, [sp, 4128]
	cmp	w0, 0
	beq	.L2051
	ldr	w0, [sp, 4136]
	cmp	w0, 0
	beq	.L2051
	mov	w0, 1
	str	w0, [sp, 3800]
	b	.L2052
.L2051:
	str	wzr, [sp, 3800]
.L2052:
	ldr	w0, [sp, 3612]
	cmp	w0, 0
	beq	.L2053
	ldr	w0, [sp, 3676]
	cmp	w0, 0
	beq	.L2053
	mov	w0, 1
	str	w0, [sp, 4140]
	b	.L2054
.L2053:
	str	wzr, [sp, 4140]
.L2054:
	ldr	w0, [sp, 4112]
	cmp	w0, 0
	beq	.L2055
	ldr	w0, [sp, 3736]
	cmp	w0, 0
	beq	.L2055
	mov	w0, 1
	str	w0, [sp, 4144]
	b	.L2056
.L2055:
	str	wzr, [sp, 4144]
.L2056:
	ldr	w0, [sp, 4140]
	cmp	w0, 0
	bne	.L2057
	ldr	w0, [sp, 4144]
	cmp	w0, 0
	beq	.L2058
.L2057:
	mov	w0, 1
	str	w0, [sp, 3740]
	b	.L2059
.L2058:
	str	wzr, [sp, 3740]
.L2059:
	ldr	w0, [sp, 3616]
	cmp	w0, 0
	bne	.L2060
	ldr	w0, [sp, 3680]
	cmp	w0, 0
	beq	.L2061
.L2060:
	mov	w0, 1
	str	w0, [sp, 4152]
	b	.L2062
.L2061:
	str	wzr, [sp, 4152]
.L2062:
	ldr	w0, [sp, 3616]
	cmp	w0, 0
	beq	.L2063
	ldr	w0, [sp, 3680]
	cmp	w0, 0
	beq	.L2063
	mov	w0, 1
	str	w0, [sp, 4156]
	b	.L2064
.L2063:
	str	wzr, [sp, 4156]
.L2064:
	ldr	w0, [sp, 4156]
	cmp	w0, 0
	bne	.L2065
	mov	w0, 1
	str	w0, [sp, 4160]
	b	.L2066
.L2065:
	str	wzr, [sp, 4160]
.L2066:
	ldr	w0, [sp, 4152]
	cmp	w0, 0
	beq	.L2067
	ldr	w0, [sp, 4160]
	cmp	w0, 0
	beq	.L2067
	mov	w0, 1
	str	w0, [sp, 4148]
	b	.L2068
.L2067:
	str	wzr, [sp, 4148]
.L2068:
	ldr	w0, [sp, 4148]
	cmp	w0, 0
	bne	.L2069
	ldr	w0, [sp, 3740]
	cmp	w0, 0
	beq	.L2070
.L2069:
	mov	w0, 1
	str	w0, [sp, 4164]
	b	.L2071
.L2070:
	str	wzr, [sp, 4164]
.L2071:
	ldr	w0, [sp, 4148]
	cmp	w0, 0
	beq	.L2072
	ldr	w0, [sp, 3740]
	cmp	w0, 0
	beq	.L2072
	mov	w0, 1
	str	w0, [sp, 4168]
	b	.L2073
.L2072:
	str	wzr, [sp, 4168]
.L2073:
	ldr	w0, [sp, 4168]
	cmp	w0, 0
	bne	.L2074
	mov	w0, 1
	str	w0, [sp, 4172]
	b	.L2075
.L2074:
	str	wzr, [sp, 4172]
.L2075:
	ldr	w0, [sp, 4164]
	cmp	w0, 0
	beq	.L2076
	ldr	w0, [sp, 4172]
	cmp	w0, 0
	beq	.L2076
	mov	w0, 1
	str	w0, [sp, 3804]
	b	.L2077
.L2076:
	str	wzr, [sp, 3804]
.L2077:
	ldr	w0, [sp, 3616]
	cmp	w0, 0
	beq	.L2078
	ldr	w0, [sp, 3680]
	cmp	w0, 0
	beq	.L2078
	mov	w0, 1
	str	w0, [sp, 4176]
	b	.L2079
.L2078:
	str	wzr, [sp, 4176]
.L2079:
	ldr	w0, [sp, 4148]
	cmp	w0, 0
	beq	.L2080
	ldr	w0, [sp, 3740]
	cmp	w0, 0
	beq	.L2080
	mov	w0, 1
	str	w0, [sp, 4180]
	b	.L2081
.L2080:
	str	wzr, [sp, 4180]
.L2081:
	ldr	w0, [sp, 4176]
	cmp	w0, 0
	bne	.L2082
	ldr	w0, [sp, 4180]
	cmp	w0, 0
	beq	.L2083
.L2082:
	mov	w0, 1
	str	w0, [sp, 3744]
	b	.L2084
.L2083:
	str	wzr, [sp, 3744]
.L2084:
	ldr	w0, [sp, 3620]
	cmp	w0, 0
	bne	.L2085
	ldr	w0, [sp, 3684]
	cmp	w0, 0
	beq	.L2086
.L2085:
	mov	w0, 1
	str	w0, [sp, 4188]
	b	.L2087
.L2086:
	str	wzr, [sp, 4188]
.L2087:
	ldr	w0, [sp, 3620]
	cmp	w0, 0
	beq	.L2088
	ldr	w0, [sp, 3684]
	cmp	w0, 0
	beq	.L2088
	mov	w0, 1
	str	w0, [sp, 4192]
	b	.L2089
.L2088:
	str	wzr, [sp, 4192]
.L2089:
	ldr	w0, [sp, 4192]
	cmp	w0, 0
	bne	.L2090
	mov	w0, 1
	str	w0, [sp, 4196]
	b	.L2091
.L2090:
	str	wzr, [sp, 4196]
.L2091:
	ldr	w0, [sp, 4188]
	cmp	w0, 0
	beq	.L2092
	ldr	w0, [sp, 4196]
	cmp	w0, 0
	beq	.L2092
	mov	w0, 1
	str	w0, [sp, 4184]
	b	.L2093
.L2092:
	str	wzr, [sp, 4184]
.L2093:
	ldr	w0, [sp, 4184]
	cmp	w0, 0
	bne	.L2094
	ldr	w0, [sp, 3744]
	cmp	w0, 0
	beq	.L2095
.L2094:
	mov	w0, 1
	str	w0, [sp, 4200]
	b	.L2096
.L2095:
	str	wzr, [sp, 4200]
.L2096:
	ldr	w0, [sp, 4184]
	cmp	w0, 0
	beq	.L2097
	ldr	w0, [sp, 3744]
	cmp	w0, 0
	beq	.L2097
	mov	w0, 1
	str	w0, [sp, 4204]
	b	.L2098
.L2097:
	str	wzr, [sp, 4204]
.L2098:
	ldr	w0, [sp, 4204]
	cmp	w0, 0
	bne	.L2099
	mov	w0, 1
	str	w0, [sp, 4208]
	b	.L2100
.L2099:
	str	wzr, [sp, 4208]
.L2100:
	ldr	w0, [sp, 4200]
	cmp	w0, 0
	beq	.L2101
	ldr	w0, [sp, 4208]
	cmp	w0, 0
	beq	.L2101
	mov	w0, 1
	str	w0, [sp, 3808]
	b	.L2102
.L2101:
	str	wzr, [sp, 3808]
.L2102:
	ldr	w0, [sp, 3620]
	cmp	w0, 0
	beq	.L2103
	ldr	w0, [sp, 3684]
	cmp	w0, 0
	beq	.L2103
	mov	w0, 1
	str	w0, [sp, 4212]
	b	.L2104
.L2103:
	str	wzr, [sp, 4212]
.L2104:
	ldr	w0, [sp, 4184]
	cmp	w0, 0
	beq	.L2105
	ldr	w0, [sp, 3744]
	cmp	w0, 0
	beq	.L2105
	mov	w0, 1
	str	w0, [sp, 4216]
	b	.L2106
.L2105:
	str	wzr, [sp, 4216]
.L2106:
	ldr	w0, [sp, 4212]
	cmp	w0, 0
	bne	.L2107
	ldr	w0, [sp, 4216]
	cmp	w0, 0
	beq	.L2108
.L2107:
	mov	w0, 1
	str	w0, [sp, 3748]
	b	.L2109
.L2108:
	str	wzr, [sp, 3748]
.L2109:
	ldr	w0, [sp, 3624]
	cmp	w0, 0
	bne	.L2110
	ldr	w0, [sp, 3688]
	cmp	w0, 0
	beq	.L2111
.L2110:
	mov	w0, 1
	str	w0, [sp, 4224]
	b	.L2112
.L2111:
	str	wzr, [sp, 4224]
.L2112:
	ldr	w0, [sp, 3624]
	cmp	w0, 0
	beq	.L2113
	ldr	w0, [sp, 3688]
	cmp	w0, 0
	beq	.L2113
	mov	w0, 1
	str	w0, [sp, 4228]
	b	.L2114
.L2113:
	str	wzr, [sp, 4228]
.L2114:
	ldr	w0, [sp, 4228]
	cmp	w0, 0
	bne	.L2115
	mov	w0, 1
	str	w0, [sp, 4232]
	b	.L2116
.L2115:
	str	wzr, [sp, 4232]
.L2116:
	ldr	w0, [sp, 4224]
	cmp	w0, 0
	beq	.L2117
	ldr	w0, [sp, 4232]
	cmp	w0, 0
	beq	.L2117
	mov	w0, 1
	str	w0, [sp, 4220]
	b	.L2118
.L2117:
	str	wzr, [sp, 4220]
.L2118:
	ldr	w0, [sp, 4220]
	cmp	w0, 0
	bne	.L2119
	ldr	w0, [sp, 3748]
	cmp	w0, 0
	beq	.L2120
.L2119:
	mov	w0, 1
	str	w0, [sp, 4236]
	b	.L2121
.L2120:
	str	wzr, [sp, 4236]
.L2121:
	ldr	w0, [sp, 4220]
	cmp	w0, 0
	beq	.L2122
	ldr	w0, [sp, 3748]
	cmp	w0, 0
	beq	.L2122
	mov	w0, 1
	str	w0, [sp, 4240]
	b	.L2123
.L2122:
	str	wzr, [sp, 4240]
.L2123:
	ldr	w0, [sp, 4240]
	cmp	w0, 0
	bne	.L2124
	mov	w0, 1
	str	w0, [sp, 4244]
	b	.L2125
.L2124:
	str	wzr, [sp, 4244]
.L2125:
	ldr	w0, [sp, 4236]
	cmp	w0, 0
	beq	.L2126
	ldr	w0, [sp, 4244]
	cmp	w0, 0
	beq	.L2126
	mov	w0, 1
	str	w0, [sp, 3812]
	b	.L2127
.L2126:
	str	wzr, [sp, 3812]
.L2127:
	ldr	w0, [sp, 3624]
	cmp	w0, 0
	beq	.L2128
	ldr	w0, [sp, 3688]
	cmp	w0, 0
	beq	.L2128
	mov	w0, 1
	str	w0, [sp, 4248]
	b	.L2129
.L2128:
	str	wzr, [sp, 4248]
.L2129:
	ldr	w0, [sp, 4220]
	cmp	w0, 0
	beq	.L2130
	ldr	w0, [sp, 3748]
	cmp	w0, 0
	beq	.L2130
	mov	w0, 1
	str	w0, [sp, 4252]
	b	.L2131
.L2130:
	str	wzr, [sp, 4252]
.L2131:
	ldr	w0, [sp, 4248]
	cmp	w0, 0
	bne	.L2132
	ldr	w0, [sp, 4252]
	cmp	w0, 0
	beq	.L2133
.L2132:
	mov	w0, 1
	str	w0, [sp, 3752]
	b	.L2134
.L2133:
	str	wzr, [sp, 3752]
.L2134:
	ldr	w0, [sp, 3628]
	cmp	w0, 0
	bne	.L2135
	ldr	w0, [sp, 3692]
	cmp	w0, 0
	beq	.L2136
.L2135:
	mov	w0, 1
	str	w0, [sp, 4260]
	b	.L2137
.L2136:
	str	wzr, [sp, 4260]
.L2137:
	ldr	w0, [sp, 3628]
	cmp	w0, 0
	beq	.L2138
	ldr	w0, [sp, 3692]
	cmp	w0, 0
	beq	.L2138
	mov	w0, 1
	str	w0, [sp, 4264]
	b	.L2139
.L2138:
	str	wzr, [sp, 4264]
.L2139:
	ldr	w0, [sp, 4264]
	cmp	w0, 0
	bne	.L2140
	mov	w0, 1
	str	w0, [sp, 4268]
	b	.L2141
.L2140:
	str	wzr, [sp, 4268]
.L2141:
	ldr	w0, [sp, 4260]
	cmp	w0, 0
	beq	.L2142
	ldr	w0, [sp, 4268]
	cmp	w0, 0
	beq	.L2142
	mov	w0, 1
	str	w0, [sp, 4256]
	b	.L2143
.L2142:
	str	wzr, [sp, 4256]
.L2143:
	ldr	w0, [sp, 4256]
	cmp	w0, 0
	bne	.L2144
	ldr	w0, [sp, 3752]
	cmp	w0, 0
	beq	.L2145
.L2144:
	mov	w0, 1
	str	w0, [sp, 4272]
	b	.L2146
.L2145:
	str	wzr, [sp, 4272]
.L2146:
	ldr	w0, [sp, 4256]
	cmp	w0, 0
	beq	.L2147
	ldr	w0, [sp, 3752]
	cmp	w0, 0
	beq	.L2147
	mov	w0, 1
	str	w0, [sp, 4276]
	b	.L2148
.L2147:
	str	wzr, [sp, 4276]
.L2148:
	ldr	w0, [sp, 4276]
	cmp	w0, 0
	bne	.L2149
	mov	w0, 1
	str	w0, [sp, 4280]
	b	.L2150
.L2149:
	str	wzr, [sp, 4280]
.L2150:
	ldr	w0, [sp, 4272]
	cmp	w0, 0
	beq	.L2151
	ldr	w0, [sp, 4280]
	cmp	w0, 0
	beq	.L2151
	mov	w0, 1
	str	w0, [sp, 3816]
	b	.L2152
.L2151:
	str	wzr, [sp, 3816]
.L2152:
	ldr	w0, [sp, 3628]
	cmp	w0, 0
	beq	.L2153
	ldr	w0, [sp, 3692]
	cmp	w0, 0
	beq	.L2153
	mov	w0, 1
	str	w0, [sp, 4284]
	b	.L2154
.L2153:
	str	wzr, [sp, 4284]
.L2154:
	ldr	w0, [sp, 4256]
	cmp	w0, 0
	beq	.L2155
	ldr	w0, [sp, 3752]
	cmp	w0, 0
	beq	.L2155
	mov	w0, 1
	str	w0, [sp, 4288]
	b	.L2156
.L2155:
	str	wzr, [sp, 4288]
.L2156:
	ldr	w0, [sp, 4284]
	cmp	w0, 0
	bne	.L2157
	ldr	w0, [sp, 4288]
	cmp	w0, 0
	beq	.L2158
.L2157:
	mov	w0, 1
	str	w0, [sp, 3756]
	b	.L2159
.L2158:
	str	wzr, [sp, 3756]
.L2159:
	ldr	w0, [sp, 3632]
	cmp	w0, 0
	bne	.L2160
	ldr	w0, [sp, 3696]
	cmp	w0, 0
	beq	.L2161
.L2160:
	mov	w0, 1
	str	w0, [sp, 4296]
	b	.L2162
.L2161:
	str	wzr, [sp, 4296]
.L2162:
	ldr	w0, [sp, 3632]
	cmp	w0, 0
	beq	.L2163
	ldr	w0, [sp, 3696]
	cmp	w0, 0
	beq	.L2163
	mov	w0, 1
	str	w0, [sp, 4300]
	b	.L2164
.L2163:
	str	wzr, [sp, 4300]
.L2164:
	ldr	w0, [sp, 4300]
	cmp	w0, 0
	bne	.L2165
	mov	w0, 1
	str	w0, [sp, 4304]
	b	.L2166
.L2165:
	str	wzr, [sp, 4304]
.L2166:
	ldr	w0, [sp, 4296]
	cmp	w0, 0
	beq	.L2167
	ldr	w0, [sp, 4304]
	cmp	w0, 0
	beq	.L2167
	mov	w0, 1
	str	w0, [sp, 4292]
	b	.L2168
.L2167:
	str	wzr, [sp, 4292]
.L2168:
	ldr	w0, [sp, 4292]
	cmp	w0, 0
	bne	.L2169
	ldr	w0, [sp, 3756]
	cmp	w0, 0
	beq	.L2170
.L2169:
	mov	w0, 1
	str	w0, [sp, 4308]
	b	.L2171
.L2170:
	str	wzr, [sp, 4308]
.L2171:
	ldr	w0, [sp, 4292]
	cmp	w0, 0
	beq	.L2172
	ldr	w0, [sp, 3756]
	cmp	w0, 0
	beq	.L2172
	mov	w0, 1
	str	w0, [sp, 4312]
	b	.L2173
.L2172:
	str	wzr, [sp, 4312]
.L2173:
	ldr	w0, [sp, 4312]
	cmp	w0, 0
	bne	.L2174
	mov	w0, 1
	str	w0, [sp, 4316]
	b	.L2175
.L2174:
	str	wzr, [sp, 4316]
.L2175:
	ldr	w0, [sp, 4308]
	cmp	w0, 0
	beq	.L2176
	ldr	w0, [sp, 4316]
	cmp	w0, 0
	beq	.L2176
	mov	w0, 1
	str	w0, [sp, 3820]
	b	.L2177
.L2176:
	str	wzr, [sp, 3820]
.L2177:
	ldr	w0, [sp, 3632]
	cmp	w0, 0
	beq	.L2178
	ldr	w0, [sp, 3696]
	cmp	w0, 0
	beq	.L2178
	mov	w0, 1
	str	w0, [sp, 4320]
	b	.L2179
.L2178:
	str	wzr, [sp, 4320]
.L2179:
	ldr	w0, [sp, 4292]
	cmp	w0, 0
	beq	.L2180
	ldr	w0, [sp, 3756]
	cmp	w0, 0
	beq	.L2180
	mov	w0, 1
	str	w0, [sp, 4324]
	b	.L2181
.L2180:
	str	wzr, [sp, 4324]
.L2181:
	ldr	w0, [sp, 4320]
	cmp	w0, 0
	bne	.L2182
	ldr	w0, [sp, 4324]
	cmp	w0, 0
	beq	.L2183
.L2182:
	mov	w0, 1
	str	w0, [sp, 3760]
	b	.L2184
.L2183:
	str	wzr, [sp, 3760]
.L2184:
	ldr	w0, [sp, 3636]
	cmp	w0, 0
	bne	.L2185
	ldr	w0, [sp, 3700]
	cmp	w0, 0
	beq	.L2186
.L2185:
	mov	w0, 1
	str	w0, [sp, 4332]
	b	.L2187
.L2186:
	str	wzr, [sp, 4332]
.L2187:
	ldr	w0, [sp, 3636]
	cmp	w0, 0
	beq	.L2188
	ldr	w0, [sp, 3700]
	cmp	w0, 0
	beq	.L2188
	mov	w0, 1
	str	w0, [sp, 4336]
	b	.L2189
.L2188:
	str	wzr, [sp, 4336]
.L2189:
	ldr	w0, [sp, 4336]
	cmp	w0, 0
	bne	.L2190
	mov	w0, 1
	str	w0, [sp, 4340]
	b	.L2191
.L2190:
	str	wzr, [sp, 4340]
.L2191:
	ldr	w0, [sp, 4332]
	cmp	w0, 0
	beq	.L2192
	ldr	w0, [sp, 4340]
	cmp	w0, 0
	beq	.L2192
	mov	w0, 1
	str	w0, [sp, 4328]
	b	.L2193
.L2192:
	str	wzr, [sp, 4328]
.L2193:
	ldr	w0, [sp, 4328]
	cmp	w0, 0
	bne	.L2194
	ldr	w0, [sp, 3760]
	cmp	w0, 0
	beq	.L2195
.L2194:
	mov	w0, 1
	str	w0, [sp, 4344]
	b	.L2196
.L2195:
	str	wzr, [sp, 4344]
.L2196:
	ldr	w0, [sp, 4328]
	cmp	w0, 0
	beq	.L2197
	ldr	w0, [sp, 3760]
	cmp	w0, 0
	beq	.L2197
	mov	w0, 1
	str	w0, [sp, 4348]
	b	.L2198
.L2197:
	str	wzr, [sp, 4348]
.L2198:
	ldr	w0, [sp, 4348]
	cmp	w0, 0
	bne	.L2199
	mov	w0, 1
	str	w0, [sp, 4352]
	b	.L2200
.L2199:
	str	wzr, [sp, 4352]
.L2200:
	ldr	w0, [sp, 4344]
	cmp	w0, 0
	beq	.L2201
	ldr	w0, [sp, 4352]
	cmp	w0, 0
	beq	.L2201
	mov	w0, 1
	str	w0, [sp, 3824]
	b	.L2202
.L2201:
	str	wzr, [sp, 3824]
.L2202:
	ldr	w0, [sp, 3636]
	cmp	w0, 0
	beq	.L2203
	ldr	w0, [sp, 3700]
	cmp	w0, 0
	beq	.L2203
	mov	w0, 1
	str	w0, [sp, 4356]
	b	.L2204
.L2203:
	str	wzr, [sp, 4356]
.L2204:
	ldr	w0, [sp, 4328]
	cmp	w0, 0
	beq	.L2205
	ldr	w0, [sp, 3760]
	cmp	w0, 0
	beq	.L2205
	mov	w0, 1
	str	w0, [sp, 4360]
	b	.L2206
.L2205:
	str	wzr, [sp, 4360]
.L2206:
	ldr	w0, [sp, 4356]
	cmp	w0, 0
	bne	.L2207
	ldr	w0, [sp, 4360]
	cmp	w0, 0
	beq	.L2208
.L2207:
	mov	w0, 1
	str	w0, [sp, 3764]
	b	.L2209
.L2208:
	str	wzr, [sp, 3764]
.L2209:
	ldr	w0, [sp, 3640]
	cmp	w0, 0
	bne	.L2210
	ldr	w0, [sp, 3704]
	cmp	w0, 0
	beq	.L2211
.L2210:
	mov	w0, 1
	str	w0, [sp, 4368]
	b	.L2212
.L2211:
	str	wzr, [sp, 4368]
.L2212:
	ldr	w0, [sp, 3640]
	cmp	w0, 0
	beq	.L2213
	ldr	w0, [sp, 3704]
	cmp	w0, 0
	beq	.L2213
	mov	w0, 1
	str	w0, [sp, 4372]
	b	.L2214
.L2213:
	str	wzr, [sp, 4372]
.L2214:
	ldr	w0, [sp, 4372]
	cmp	w0, 0
	bne	.L2215
	mov	w0, 1
	str	w0, [sp, 4376]
	b	.L2216
.L2215:
	str	wzr, [sp, 4376]
.L2216:
	ldr	w0, [sp, 4368]
	cmp	w0, 0
	beq	.L2217
	ldr	w0, [sp, 4376]
	cmp	w0, 0
	beq	.L2217
	mov	w0, 1
	str	w0, [sp, 4364]
	b	.L2218
.L2217:
	str	wzr, [sp, 4364]
.L2218:
	ldr	w0, [sp, 4364]
	cmp	w0, 0
	bne	.L2219
	ldr	w0, [sp, 3764]
	cmp	w0, 0
	beq	.L2220
.L2219:
	mov	w0, 1
	str	w0, [sp, 4380]
	b	.L2221
.L2220:
	str	wzr, [sp, 4380]
.L2221:
	ldr	w0, [sp, 4364]
	cmp	w0, 0
	beq	.L2222
	ldr	w0, [sp, 3764]
	cmp	w0, 0
	beq	.L2222
	mov	w0, 1
	str	w0, [sp, 4384]
	b	.L2223
.L2222:
	str	wzr, [sp, 4384]
.L2223:
	ldr	w0, [sp, 4384]
	cmp	w0, 0
	bne	.L2224
	mov	w0, 1
	str	w0, [sp, 4388]
	b	.L2225
.L2224:
	str	wzr, [sp, 4388]
.L2225:
	ldr	w0, [sp, 4380]
	cmp	w0, 0
	beq	.L2226
	ldr	w0, [sp, 4388]
	cmp	w0, 0
	beq	.L2226
	mov	w0, 1
	str	w0, [sp, 3828]
	b	.L2227
.L2226:
	str	wzr, [sp, 3828]
.L2227:
	ldr	w0, [sp, 3640]
	cmp	w0, 0
	beq	.L2228
	ldr	w0, [sp, 3704]
	cmp	w0, 0
	beq	.L2228
	mov	w0, 1
	str	w0, [sp, 4392]
	b	.L2229
.L2228:
	str	wzr, [sp, 4392]
.L2229:
	ldr	w0, [sp, 4364]
	cmp	w0, 0
	beq	.L2230
	ldr	w0, [sp, 3764]
	cmp	w0, 0
	beq	.L2230
	mov	w0, 1
	str	w0, [sp, 4396]
	b	.L2231
.L2230:
	str	wzr, [sp, 4396]
.L2231:
	ldr	w0, [sp, 4392]
	cmp	w0, 0
	bne	.L2232
	ldr	w0, [sp, 4396]
	cmp	w0, 0
	beq	.L2233
.L2232:
	mov	w0, 1
	str	w0, [sp, 4536]
	b	.L2234
.L2233:
	str	wzr, [sp, 4536]
.L2234:
	str	wzr, [sp, 4540]
	ldr	w0, [sp, 4540]
	lsl	w0, w0, 1
	ldr	w1, [sp, 3828]
	add	w0, w1, w0
	str	w0, [sp, 4540]
	ldr	w0, [sp, 4540]
	lsl	w0, w0, 1
	ldr	w1, [sp, 3824]
	add	w0, w1, w0
	str	w0, [sp, 4540]
	ldr	w0, [sp, 4540]
	lsl	w0, w0, 1
	ldr	w1, [sp, 3820]
	add	w0, w1, w0
	str	w0, [sp, 4540]
	ldr	w0, [sp, 4540]
	lsl	w0, w0, 1
	ldr	w1, [sp, 3816]
	add	w0, w1, w0
	str	w0, [sp, 4540]
	ldr	w0, [sp, 4540]
	lsl	w0, w0, 1
	ldr	w1, [sp, 3812]
	add	w0, w1, w0
	str	w0, [sp, 4540]
	ldr	w0, [sp, 4540]
	lsl	w0, w0, 1
	ldr	w1, [sp, 3808]
	add	w0, w1, w0
	str	w0, [sp, 4540]
	ldr	w0, [sp, 4540]
	lsl	w0, w0, 1
	ldr	w1, [sp, 3804]
	add	w0, w1, w0
	str	w0, [sp, 4540]
	ldr	w0, [sp, 4540]
	lsl	w0, w0, 1
	ldr	w1, [sp, 3800]
	add	w0, w1, w0
	str	w0, [sp, 4540]
	ldr	w0, [sp, 4540]
	lsl	w0, w0, 1
	ldr	w1, [sp, 3796]
	add	w0, w1, w0
	str	w0, [sp, 4540]
	ldr	w0, [sp, 4540]
	lsl	w0, w0, 1
	ldr	w1, [sp, 3792]
	add	w0, w1, w0
	str	w0, [sp, 4540]
	ldr	w0, [sp, 4540]
	lsl	w0, w0, 1
	ldr	w1, [sp, 3788]
	add	w0, w1, w0
	str	w0, [sp, 4540]
	ldr	w0, [sp, 4540]
	lsl	w0, w0, 1
	ldr	w1, [sp, 3784]
	add	w0, w1, w0
	str	w0, [sp, 4540]
	ldr	w0, [sp, 4540]
	lsl	w0, w0, 1
	ldr	w1, [sp, 3780]
	add	w0, w1, w0
	str	w0, [sp, 4540]
	ldr	w0, [sp, 4540]
	lsl	w0, w0, 1
	ldr	w1, [sp, 3776]
	add	w0, w1, w0
	str	w0, [sp, 4540]
	ldr	w0, [sp, 4540]
	lsl	w0, w0, 1
	ldr	w1, [sp, 3772]
	add	w0, w1, w0
	str	w0, [sp, 4540]
	ldr	w0, [sp, 4540]
	lsl	w0, w0, 1
	ldr	w1, [sp, 3768]
	add	w0, w1, w0
	str	w0, [sp, 4540]
	ldr	w0, [sp, 4540]
.L3:
	ldp	x29, x30, [sp]
	mov	x12, 4544
	add	sp, sp, x12
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z3fibi, .-_Z3fibi
	.align	2
	.global	main
	.type	main, %function
main:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	mov	w0, 1
	str	w0, [sp, 28]
	b	.L2241
.L2242:
	mov	w0, 102
	bl	putch
	mov	w0, 105
	bl	putch
	mov	w0, 98
	bl	putch
	mov	w0, 40
	bl	putch
	ldr	w0, [sp, 28]
	bl	putint
	mov	w0, 41
	bl	putch
	mov	w0, 32
	bl	putch
	mov	w0, 61
	bl	putch
	mov	w0, 32
	bl	putch
	ldr	w0, [sp, 28]
	bl	_Z3fibi
	bl	putint
	mov	w0, 10
	bl	putch
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L2241:
	ldr	w0, [sp, 28]
	cmp	w0, 20
	ble	.L2242
	mov	w0, 0
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
