	.arch armv8-a

	.comm crc32table, 1024, 8
	.comm a, 400080, 8
	.text
	.global getint,getch,getfloat,getarray,getfarray
	.global putint,putch,putfloat,putarray,putfarray,putf
	.global starttime,stoptime

	.global _and
	.type _and, %function
_and:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #64
.L_and_entry:
	sub x8, x29, #56
	sub x17, x29, #8
	str x8, [x17]
	str w0, [x8]
	sub x8, x29, #64
	sub x17, x29, #16
	str x8, [x17]
	str w1, [x8]
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #24
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #32
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	and w8,w8,w9
	mov w0,w8
	b ._and_exit
._and_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret

	.global _xor
	.type _xor, %function
_xor:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #64
.L_xor_entry:
	sub x8, x29, #56
	sub x17, x29, #8
	str x8, [x17]
	str w0, [x8]
	sub x8, x29, #64
	sub x17, x29, #16
	str x8, [x17]
	str w1, [x8]
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #24
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #32
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	eor w8,w8,w9
	mov w0,w8
	b ._xor_exit
._xor_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret

	.global rotr8
	.type rotr8, %function
rotr8:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #48
.Lrotr8_entry:
	sub x8, x29, #48
	sub x17, x29, #8
	str x8, [x17]
	str w0, [x8]
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #16
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#0
	movz w10, #255
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#8
	mov w0,w8
	b .rotr8_exit
.rotr8_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret

	.global crc32
	.type crc32, %function
crc32:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #256
.Lcrc32_entry:
	sub x8, x29, #224
	sub x17, x29, #8
	str x8, [x17]
	str w0, [x8]
	sub x8, x29, #232
	sub x17, x29, #16
	str x8, [x17]
	str x1, [x8]
	sub x8, x29, #240
	sub x17, x29, #24
	str x8, [x17]
	str w2, [x8]
	movz w8, #0
	sub x17, x29, #32
	str w8, [x17]
	mov w14,w8
	sub x8, x29, #248
	sub x17, x29, #40
	str x8, [x17]
	adrp x8, crc32table
	add x8,x8,:lo12:crc32table
	sub x17, x29, #48
	str x8, [x17]
	movz w8, #255
	sub x17, x29, #64
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #256
	sub x17, x29, #72
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #80
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
	sub x17, x29, #88
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lcrc32_while.cond11
.Lcrc32_while.cond11:
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #96
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #88
	ldr w8, [x17]
	mov w9,w14
	cmp w8,w9
	b.ge .Lcrc32_while.end13
	b .Lcrc32_while.body12
.Lcrc32_while.body12:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	movz w9, #255
	and w8,w8,w9
	sub x17, x29, #120
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #16
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #128
	str x8, [x17]
	sub x17, x29, #128
	ldr x9, [x17]
	sub x17, x29, #88
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #136
	str x8, [x17]
	sub x17, x29, #136
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #144
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	eor w8,w8,w9
	sub x17, x29, #152
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w12
	cmp w8,#0
	movz w10, #255
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#8
	sub x17, x29, #168
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #48
	ldr x9, [x17]
	sub x17, x29, #152
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #176
	str x8, [x17]
	sub x17, x29, #176
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #184
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	eor w8,w8,w9
	sub x17, x29, #8
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	sub x17, x29, #88
	ldr w8, [x17]
	add w8,w8,#1
	sub x17, x29, #200
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	sub x17, x29, #88
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lcrc32_while.cond11
.Lcrc32_while.end13:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	mov w0,w8
	b .crc32_exit
.crc32_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret

	.global main
	.type main, %function
main:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #288
.Lmain_entry:
	sub x8, x29, #272
	sub x17, x29, #8
	str x8, [x17]
	adrp x8, a
	add x8,x8,:lo12:a
	sub x17, x29, #16
	str x8, [x17]
	sub x17, x29, #16
	ldr x0, [x17]
	bl getarray
	sub x17, x29, #24
	str w0, [x17]
	sub x17, x29, #8
	ldr x9, [x17]
	sub x17, x29, #24
	ldr w8, [x17]
	str w8, [x9]
	mov w12,w8
	movz w8, #0
	sub x17, x29, #32
	str w8, [x17]
	mov w14,w8
	sub x8, x29, #280
	sub x17, x29, #40
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #48
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	adrp x8, crc32table
	add x8,x8,:lo12:crc32table
	sub x17, x29, #56
	str x8, [x17]
	movz w8, #58769
	movk w8, #293, lsl #16
	sub x17, x29, #64
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #72
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
	sub x17, x29, #80
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #56
	ldr x8, [x17]
	sub x17, x29, #88
	str x8, [x17]
	b .Lmain_while.cond14
.Lmain_while.cond14:
	sub x17, x29, #80
	ldr w8, [x17]
	cmp w8,#256
	b.ge .Lmain_while.end16
	b .Lmain_while.body15
.Lmain_while.body15:
	movz w8, #58769
	movk w8, #293, lsl #16
	sub x17, x29, #80
	ldr w9, [x17]
	add w8,w8,w9
	sub x17, x29, #88
	ldr x9, [x17]
	str w8, [x9]
	sub x17, x29, #80
	ldr w8, [x17]
	add w8,w8,#1
	sub x17, x29, #120
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #88
	ldr x9, [x17]
	sub x17, x29, #72
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #128
	str x8, [x17]
	mov w8,w14
	sub x17, x29, #80
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #128
	ldr x8, [x17]
	sub x17, x29, #88
	str x8, [x17]
	b .Lmain_while.cond14
.Lmain_while.end16:
	bl starttime
	sub x17, x29, #136
	str w0, [x17]
	adrp x8, a
	add x8,x8,:lo12:a
	sub x17, x29, #144
	str x8, [x17]
	movz w8, #58769
	movk w8, #293, lsl #16
	sub x17, x29, #152
	str w8, [x17]
	mov w14,w8
	movz w8, #1
	sub x17, x29, #160
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lmain_while.cond17
.Lmain_while.cond17:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	cmp w8,#0
	b.eq .Lmain_while.end19
	b .Lmain_while.body18
.Lmain_while.body18:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #176
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #32
	ldr w0, [x17]
	sub x17, x29, #144
	ldr x1, [x17]
	sub x17, x29, #176
	ldr w2, [x17]
	bl crc32
	sub x17, x29, #184
	str w0, [x17]
	sub x17, x29, #184
	ldr w8, [x17]
	mov w11,w8
	movz w9, #23095
	movk w9, #14271, lsl #16
	smull x9,w8,w9
	asr x9,x9,#54
	sub w8,w9,w8,asr #31
	movz w10, #58769
	movk w10, #293, lsl #16
	msub w8,w8,w10,w11
	sub x17, x29, #40
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub w8,w8,#1
	sub x17, x29, #8
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lmain_while.cond17
.Lmain_while.end19:
	bl stoptime
	sub x17, x29, #216
	str w0, [x17]
	sub x17, x29, #40
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #224
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #224
	ldr w0, [x17]
	bl putint
	sub x17, x29, #232
	str w0, [x17]
	movz w8, #10
	sub x17, x29, #240
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #240
	ldr w0, [x17]
	bl putch
	sub x17, x29, #248
	str w0, [x17]
	movz w8, #0
	mov w0,w8
	b .main_exit
.main_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret
	.ident "SysY2022 Compiler"
	.section .note.GNU-stack,"",@progbits
