	.arch armv8-a
	.file	"shuffle0.cpp"
	.text
	.global	hashmod
	.bss
	.align	2
	.type	hashmod, %object
	.size	hashmod, 4
hashmod:
	.zero	4
	.section	.rodata
	.align	2
	.type	_ZL4maxn, %object
	.size	_ZL4maxn, 4
_ZL4maxn:
	.word	10000000
	.align	2
	.type	_ZL4maxm, %object
	.size	_ZL4maxm, 4
_ZL4maxm:
	.word	10000000
	.global	bucket
	.bss
	.align	3
	.type	bucket, %object
	.size	bucket, 40000000
bucket:
	.zero	40000000
	.global	head
	.align	3
	.type	head, %object
	.size	head, 40000000
head:
	.zero	40000000
	.global	next
	.align	3
	.type	next, %object
	.size	next, 40000000
next:
	.zero	40000000
	.global	nextvalue
	.align	3
	.type	nextvalue, %object
	.size	nextvalue, 40000000
nextvalue:
	.zero	40000000
	.global	key
	.align	3
	.type	key, %object
	.size	key, 40000000
key:
	.zero	40000000
	.global	value
	.align	3
	.type	value, %object
	.size	value, 40000000
value:
	.zero	40000000
	.global	cnt
	.align	2
	.type	cnt, %object
	.size	cnt, 4
cnt:
	.zero	4
	.global	keys
	.align	3
	.type	keys, %object
	.size	keys, 40000000
keys:
	.zero	40000000
	.global	values
	.align	3
	.type	values, %object
	.size	values, 40000000
values:
	.zero	40000000
	.global	requests
	.align	3
	.type	requests, %object
	.size	requests, 40000000
requests:
	.zero	40000000
	.global	ans
	.align	3
	.type	ans, %object
	.size	ans, 40000000
ans:
	.zero	40000000
	.text
	.align	2
	.global	_Z4hashi
	.type	_Z4hashi, %function
_Z4hashi:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	adrp	x0, hashmod
	add	x0, x0, :lo12:hashmod
	ldr	w1, [x0]
	ldr	w0, [sp, 12]
	sdiv	w2, w0, w1
	mul	w1, w2, w1
	sub	w0, w0, w1
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z4hashi, .-_Z4hashi
	.align	2
	.global	_Z6insertii
	.type	_Z6insertii, %function
_Z6insertii:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	w0, [sp, 28]
	str	w1, [sp, 24]
	ldr	w0, [sp, 28]
	bl	_Z4hashi
	str	w0, [sp, 44]
	adrp	x0, head
	add	x0, x0, :lo12:head
	ldrsw	x1, [sp, 44]
	ldr	w0, [x0, x1, lsl 2]
	cmp	w0, 0
	bne	.L4
	adrp	x0, cnt
	add	x0, x0, :lo12:cnt
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, cnt
	add	x0, x0, :lo12:cnt
	str	w1, [x0]
	adrp	x0, cnt
	add	x0, x0, :lo12:cnt
	ldr	w2, [x0]
	adrp	x0, head
	add	x0, x0, :lo12:head
	ldrsw	x1, [sp, 44]
	str	w2, [x0, x1, lsl 2]
	adrp	x0, cnt
	add	x0, x0, :lo12:cnt
	ldr	w1, [x0]
	adrp	x0, key
	add	x0, x0, :lo12:key
	sxtw	x1, w1
	ldr	w2, [sp, 28]
	str	w2, [x0, x1, lsl 2]
	adrp	x0, cnt
	add	x0, x0, :lo12:cnt
	ldr	w1, [x0]
	adrp	x0, value
	add	x0, x0, :lo12:value
	sxtw	x1, w1
	ldr	w2, [sp, 24]
	str	w2, [x0, x1, lsl 2]
	adrp	x0, cnt
	add	x0, x0, :lo12:cnt
	ldr	w1, [x0]
	adrp	x0, next
	add	x0, x0, :lo12:next
	sxtw	x1, w1
	str	wzr, [x0, x1, lsl 2]
	adrp	x0, cnt
	add	x0, x0, :lo12:cnt
	ldr	w1, [x0]
	adrp	x0, nextvalue
	add	x0, x0, :lo12:nextvalue
	sxtw	x1, w1
	str	wzr, [x0, x1, lsl 2]
	mov	w0, 0
	b	.L5
.L4:
	adrp	x0, head
	add	x0, x0, :lo12:head
	ldrsw	x1, [sp, 44]
	ldr	w0, [x0, x1, lsl 2]
	str	w0, [sp, 40]
	b	.L6
.L8:
	adrp	x0, key
	add	x0, x0, :lo12:key
	ldrsw	x1, [sp, 40]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	cmp	w1, w0
	bne	.L7
	adrp	x0, cnt
	add	x0, x0, :lo12:cnt
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, cnt
	add	x0, x0, :lo12:cnt
	str	w1, [x0]
	adrp	x0, cnt
	add	x0, x0, :lo12:cnt
	ldr	w3, [x0]
	adrp	x0, nextvalue
	add	x0, x0, :lo12:nextvalue
	ldrsw	x1, [sp, 40]
	ldr	w2, [x0, x1, lsl 2]
	adrp	x0, nextvalue
	add	x0, x0, :lo12:nextvalue
	sxtw	x1, w3
	str	w2, [x0, x1, lsl 2]
	adrp	x0, cnt
	add	x0, x0, :lo12:cnt
	ldr	w2, [x0]
	adrp	x0, nextvalue
	add	x0, x0, :lo12:nextvalue
	ldrsw	x1, [sp, 40]
	str	w2, [x0, x1, lsl 2]
	adrp	x0, cnt
	add	x0, x0, :lo12:cnt
	ldr	w1, [x0]
	adrp	x0, value
	add	x0, x0, :lo12:value
	sxtw	x1, w1
	ldr	w2, [sp, 24]
	str	w2, [x0, x1, lsl 2]
	mov	w0, 1
	b	.L5
.L7:
	adrp	x0, next
	add	x0, x0, :lo12:next
	ldrsw	x1, [sp, 40]
	ldr	w0, [x0, x1, lsl 2]
	str	w0, [sp, 40]
.L6:
	ldr	w0, [sp, 40]
	cmp	w0, 0
	bne	.L8
	adrp	x0, cnt
	add	x0, x0, :lo12:cnt
	ldr	w0, [x0]
	add	w1, w0, 1
	adrp	x0, cnt
	add	x0, x0, :lo12:cnt
	str	w1, [x0]
	adrp	x0, cnt
	add	x0, x0, :lo12:cnt
	ldr	w3, [x0]
	adrp	x0, head
	add	x0, x0, :lo12:head
	ldrsw	x1, [sp, 44]
	ldr	w2, [x0, x1, lsl 2]
	adrp	x0, next
	add	x0, x0, :lo12:next
	sxtw	x1, w3
	str	w2, [x0, x1, lsl 2]
	adrp	x0, cnt
	add	x0, x0, :lo12:cnt
	ldr	w2, [x0]
	adrp	x0, head
	add	x0, x0, :lo12:head
	ldrsw	x1, [sp, 44]
	str	w2, [x0, x1, lsl 2]
	adrp	x0, cnt
	add	x0, x0, :lo12:cnt
	ldr	w1, [x0]
	adrp	x0, key
	add	x0, x0, :lo12:key
	sxtw	x1, w1
	ldr	w2, [sp, 28]
	str	w2, [x0, x1, lsl 2]
	adrp	x0, cnt
	add	x0, x0, :lo12:cnt
	ldr	w1, [x0]
	adrp	x0, value
	add	x0, x0, :lo12:value
	sxtw	x1, w1
	ldr	w2, [sp, 24]
	str	w2, [x0, x1, lsl 2]
	adrp	x0, cnt
	add	x0, x0, :lo12:cnt
	ldr	w1, [x0]
	adrp	x0, nextvalue
	add	x0, x0, :lo12:nextvalue
	sxtw	x1, w1
	str	wzr, [x0, x1, lsl 2]
	mov	w0, 0
.L5:
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z6insertii, .-_Z6insertii
	.align	2
	.global	_Z6reducei
	.type	_Z6reducei, %function
_Z6reducei:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	bl	_Z4hashi
	str	w0, [sp, 44]
	adrp	x0, head
	add	x0, x0, :lo12:head
	ldrsw	x1, [sp, 44]
	ldr	w0, [x0, x1, lsl 2]
	str	w0, [sp, 32]
	b	.L10
.L16:
	adrp	x0, key
	add	x0, x0, :lo12:key
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 28]
	cmp	w1, w0
	bne	.L11
	str	wzr, [sp, 36]
	ldr	w0, [sp, 32]
	str	w0, [sp, 40]
	b	.L12
.L13:
	adrp	x0, value
	add	x0, x0, :lo12:value
	ldrsw	x1, [sp, 40]
	ldr	w0, [x0, x1, lsl 2]
	ldr	w1, [sp, 36]
	add	w0, w1, w0
	str	w0, [sp, 36]
	adrp	x0, nextvalue
	add	x0, x0, :lo12:nextvalue
	ldrsw	x1, [sp, 40]
	ldr	w0, [x0, x1, lsl 2]
	str	w0, [sp, 40]
.L12:
	ldr	w0, [sp, 40]
	cmp	w0, 0
	bne	.L13
	ldr	w0, [sp, 28]
	cmp	w0, 100
	ble	.L14
	ldr	w0, [sp, 36]
	lsl	w0, w0, 1
	b	.L15
.L14:
	ldr	w1, [sp, 36]
	mov	w0, w1
	lsl	w0, w0, 1
	add	w0, w0, w1
	b	.L15
.L11:
	adrp	x0, next
	add	x0, x0, :lo12:next
	ldrsw	x1, [sp, 32]
	ldr	w0, [x0, x1, lsl 2]
	str	w0, [sp, 32]
.L10:
	ldr	w0, [sp, 32]
	cmp	w0, 0
	bne	.L16
	mov	w0, 0
.L15:
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	_Z6reducei, .-_Z6reducei
	.align	2
	.global	main
	.type	main, %function
main:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	bl	getint
	mov	w1, w0
	adrp	x0, hashmod
	add	x0, x0, :lo12:hashmod
	str	w1, [x0]
	adrp	x0, keys
	add	x0, x0, :lo12:keys
	bl	getarray
	str	w0, [sp, 20]
	adrp	x0, values
	add	x0, x0, :lo12:values
	bl	getarray
	str	w0, [sp, 24]
	adrp	x0, requests
	add	x0, x0, :lo12:requests
	bl	getarray
	str	w0, [sp, 28]
	bl	starttime
	str	wzr, [sp, 16]
	b	.L18
.L19:
	adrp	x0, keys
	add	x0, x0, :lo12:keys
	ldrsw	x1, [sp, 16]
	ldr	w2, [x0, x1, lsl 2]
	adrp	x0, values
	add	x0, x0, :lo12:values
	ldrsw	x1, [sp, 16]
	ldr	w0, [x0, x1, lsl 2]
	mov	w1, w0
	mov	w0, w2
	bl	_Z6insertii
	ldr	w0, [sp, 16]
	add	w0, w0, 1
	str	w0, [sp, 16]
.L18:
	ldr	w1, [sp, 16]
	ldr	w0, [sp, 20]
	cmp	w1, w0
	blt	.L19
	str	wzr, [sp, 16]
	b	.L20
.L21:
	adrp	x0, requests
	add	x0, x0, :lo12:requests
	ldrsw	x1, [sp, 16]
	ldr	w0, [x0, x1, lsl 2]
	bl	_Z6reducei
	mov	w2, w0
	adrp	x0, ans
	add	x0, x0, :lo12:ans
	ldrsw	x1, [sp, 16]
	str	w2, [x0, x1, lsl 2]
	ldr	w0, [sp, 16]
	add	w0, w0, 1
	str	w0, [sp, 16]
.L20:
	ldr	w1, [sp, 16]
	ldr	w0, [sp, 28]
	cmp	w1, w0
	blt	.L21
	bl	stoptime
	adrp	x0, ans
	add	x1, x0, :lo12:ans
	ldr	w0, [sp, 28]
	bl	putarray
	mov	w0, 0
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
