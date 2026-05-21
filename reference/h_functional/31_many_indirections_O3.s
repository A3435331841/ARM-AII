	.arch armv8-a
	.file	"31_many_indirections.cpp"
	.text
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	adrp	x3, array
	add	x2, x3, :lo12:array
	movi	v2.4s, 0x4
	add	x1, x2, 400
	mov	x0, 8400
	add	x2, x2, x0
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
.L2:
	adrp	x4, .LC0
	sub	x0, x1, #400
	ldr	q0, [x4, #:lo12:.LC0]
	.p2align 3,,7
.L3:
	mov	v1.16b, v0.16b
	add	v0.4s, v0.4s, v2.4s
	str	q1, [x0], 16
	cmp	x0, x1
	bne	.L3
	add	x1, x0, 400
	cmp	x1, x2
	bne	.L2
	add	x1, x3, :lo12:array
	ldrsw	x3, [x1, 7672]
	ldrsw	x2, [x1, 7692]
	add	x0, x3, x3, lsl 1
	add	x2, x2, 1800
	add	x0, x3, x0, lsl 3
	ldrsw	x2, [x1, x2, lsl 2]
	add	x0, x1, x0, lsl 4
	add	x2, x2, 1700
	ldrsw	x3, [x0, 68]
	ldrsw	x2, [x1, x2, lsl 2]
	add	x0, x3, x3, lsl 1
	add	x2, x2, 1600
	add	x0, x3, x0, lsl 3
	ldrsw	x2, [x1, x2, lsl 2]
	add	x0, x1, x0, lsl 4
	add	x2, x2, 1500
	ldrsw	x3, [x0, 64]
	ldrsw	x2, [x1, x2, lsl 2]
	add	x0, x3, x3, lsl 1
	add	x2, x2, 1400
	add	x0, x3, x0, lsl 3
	ldrsw	x2, [x1, x2, lsl 2]
	add	x0, x1, x0, lsl 4
	add	x2, x2, 1300
	ldrsw	x3, [x0, 60]
	ldrsw	x2, [x1, x2, lsl 2]
	add	x0, x3, x3, lsl 1
	add	x2, x2, 1200
	add	x0, x3, x0, lsl 3
	ldrsw	x2, [x1, x2, lsl 2]
	add	x0, x1, x0, lsl 4
	add	x2, x2, 1100
	ldrsw	x3, [x0, 56]
	ldrsw	x2, [x1, x2, lsl 2]
	add	x0, x3, x3, lsl 1
	add	x2, x2, 1000
	add	x0, x3, x0, lsl 3
	ldrsw	x2, [x1, x2, lsl 2]
	add	x0, x1, x0, lsl 4
	add	x2, x2, 900
	ldrsw	x3, [x0, 52]
	ldrsw	x2, [x1, x2, lsl 2]
	add	x0, x3, x3, lsl 1
	add	x2, x2, 800
	add	x0, x3, x0, lsl 3
	ldrsw	x2, [x1, x2, lsl 2]
	add	x0, x1, x0, lsl 4
	add	x2, x2, 700
	ldrsw	x3, [x0, 48]
	ldrsw	x2, [x1, x2, lsl 2]
	add	x0, x3, x3, lsl 1
	add	x2, x2, 600
	add	x0, x3, x0, lsl 3
	ldrsw	x2, [x1, x2, lsl 2]
	add	x0, x1, x0, lsl 4
	add	x2, x2, 500
	ldrsw	x3, [x0, 44]
	ldrsw	x2, [x1, x2, lsl 2]
	add	x0, x3, x3, lsl 1
	add	x2, x2, 400
	add	x0, x3, x0, lsl 3
	ldrsw	x2, [x1, x2, lsl 2]
	add	x0, x1, x0, lsl 4
	add	x2, x2, 300
	ldrsw	x3, [x0, 40]
	ldrsw	x2, [x1, x2, lsl 2]
	add	x0, x3, x3, lsl 1
	add	x2, x2, 200
	add	x0, x3, x0, lsl 3
	ldrsw	x3, [x1, x2, lsl 2]
	add	x0, x1, x0, lsl 4
	add	x3, x3, 100
	ldrsw	x2, [x0, 36]
	ldrsw	x4, [x1, x3, lsl 2]
	add	x0, x2, x2, lsl 1
	add	x0, x2, x0, lsl 3
	add	x0, x1, x0, lsl 4
	ldrsw	x2, [x0, 32]
	add	x0, x2, x2, lsl 1
	add	x0, x2, x0, lsl 3
	add	x0, x1, x0, lsl 4
	ldrsw	x2, [x0, 28]
	add	x0, x2, x2, lsl 1
	add	x0, x2, x0, lsl 3
	add	x0, x1, x0, lsl 4
	ldrsw	x2, [x0, 24]
	add	x0, x2, x2, lsl 1
	add	x0, x2, x0, lsl 3
	add	x0, x1, x0, lsl 4
	ldrsw	x3, [x0, 20]
	ldr	w4, [x1, x4, lsl 2]
	add	x2, x3, x3, lsl 1
	add	x2, x3, x2, lsl 3
	add	x2, x1, x2, lsl 4
	ldrsw	x3, [x2, 16]
	add	x2, x3, x3, lsl 1
	add	x2, x3, x2, lsl 3
	add	x2, x1, x2, lsl 4
	ldrsw	x3, [x2, 12]
	add	x2, x3, x3, lsl 1
	add	x2, x3, x2, lsl 3
	add	x2, x1, x2, lsl 4
	ldrsw	x3, [x2, 8]
	add	x2, x3, x3, lsl 1
	add	x2, x3, x2, lsl 3
	add	x2, x1, x2, lsl 4
	ldrsw	x3, [x2, 4]
	add	x2, x3, x3, lsl 1
	add	x2, x3, x2, lsl 3
	lsl	x2, x2, 4
	ldrsw	x3, [x1, x2]
	add	x2, x3, x3, lsl 1
	add	x2, x3, x2, lsl 3
	add	x1, x1, x2, lsl 4
	ldr	w0, [x1, 224]
	add	w0, w4, w0
	bl	putint
	mov	w0, 0
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.global	array
	.section	.rodata.cst16,"aM",@progbits,16
	.align	4
.LC0:
	.word	0
	.word	1
	.word	2
	.word	3
	.bss
	.align	4
	.type	array, %object
	.size	array, 8000
array:
	.zero	8000
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
