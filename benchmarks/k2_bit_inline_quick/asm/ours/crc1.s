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
	sub sp, sp, #368
.L_and_entry.bitguard:
	sub x8, x29, #344
	sub x17, x29, #8
	str x8, [x17]
	str w0, [x8]
	sub x8, x29, #352
	sub x17, x29, #16
	str x8, [x17]
	str w1, [x8]
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	cmp w8,#0
	b.lt .L_and_entry
	b .L_and_entry.bitguard.rhs
.L_and_entry.bitguard.rhs:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	cmp w8,#0
	b.lt .L_and_entry
	b .L_and_entry.bitfast
.L_and_entry.bitfast:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #64
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #72
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	and w8,w8,w9
	mov w0,w8
	b ._and_exit
.L_and_entry:
	sub x8, x29, #344
	sub x17, x29, #8
	str x8, [x17]
	str w0, [x8]
	sub x8, x29, #352
	sub x17, x29, #16
	str x8, [x17]
	str w1, [x8]
	sub x8, x29, #360
	sub x17, x29, #88
	str x8, [x17]
	movz w8, #32
	sub x17, x29, #96
	str w8, [x17]
	mov w14,w8
	movz w8, #0
	sub x17, x29, #104
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #112
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #120
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #128
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #136
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #144
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #152
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #160
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #168
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #176
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #184
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
	sub x17, x29, #192
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #32
	sub x17, x29, #200
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .L_and_while.cond0
.L_and_while.cond0:
	sub x17, x29, #200
	ldr w8, [x17]
	cmp w8,#0
	b.eq .L_and_while.end2
	b .L_and_while.body1
.L_and_while.body1:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	mov w11,w8
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w10,w10,w8,lt
	asr w10,w10,#1
	lsl w10,w10,#1
	sub w8,w11,w10
	sub x17, x29, #216
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	mov w11,w8
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w10,w10,w8,lt
	asr w10,w10,#1
	lsl w10,w10,#1
	sub w8,w11,w10
	sub x17, x29, #232
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#1
	sub x17, x29, #8
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#1
	sub x17, x29, #16
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	mov w8,w15
	cmp w8,#1
	cset w8,eq
	sub x17, x29, #272
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #192
	ldr w8, [x17]
	sub x17, x29, #280
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	cmp w8,#0
	b.eq .L_and_if.end4
	b .L_and_and.mid5
.L_and_and.mid5:
	sub x17, x29, #232
	ldr w8, [x17]
	cmp w8,#1
	cset w8,eq
	sub x17, x29, #288
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #192
	ldr w8, [x17]
	sub x17, x29, #280
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	cmp w8,#0
	b.eq .L_and_if.end4
	b .L_and_if.then3
.L_and_if.then3:
	sub x17, x29, #192
	ldr w8, [x17]
	sub x17, x29, #184
	ldr w9, [x17]
	add w8,w8,w9
	sub x17, x29, #296
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	sub x17, x29, #280
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .L_and_if.end4
.L_and_if.end4:
	sub x17, x29, #184
	ldr w8, [x17]
	lsl w8,w8,#1
	sub x17, x29, #304
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #200
	ldr w8, [x17]
	sub w8,w8,#1
	sub x17, x29, #312
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	sub x17, x29, #184
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #280
	ldr w8, [x17]
	sub x17, x29, #192
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #312
	ldr w8, [x17]
	sub x17, x29, #200
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .L_and_while.cond0
.L_and_while.end2:
	sub x17, x29, #192
	ldr w0, [x17]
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
	sub sp, sp, #352
.L_xor_entry.bitguard:
	sub x8, x29, #328
	sub x17, x29, #8
	str x8, [x17]
	str w0, [x8]
	sub x8, x29, #336
	sub x17, x29, #16
	str x8, [x17]
	str w1, [x8]
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	cmp w8,#0
	b.lt .L_xor_entry
	b .L_xor_entry.bitguard.rhs
.L_xor_entry.bitguard.rhs:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	cmp w8,#0
	b.lt .L_xor_entry
	b .L_xor_entry.bitfast
.L_xor_entry.bitfast:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #64
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #72
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	eor w8,w8,w9
	mov w0,w8
	b ._xor_exit
.L_xor_entry:
	sub x8, x29, #328
	sub x17, x29, #8
	str x8, [x17]
	str w0, [x8]
	sub x8, x29, #336
	sub x17, x29, #16
	str x8, [x17]
	str w1, [x8]
	sub x8, x29, #344
	sub x17, x29, #88
	str x8, [x17]
	sub x8, x29, #352
	sub x17, x29, #96
	str x8, [x17]
	movz w8, #32
	sub x17, x29, #104
	str w8, [x17]
	mov w14,w8
	movz w8, #0
	sub x17, x29, #112
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #120
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #128
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #136
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #144
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #152
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #160
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #168
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #176
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
	sub x17, x29, #184
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #32
	sub x17, x29, #192
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .L_xor_while.cond6
.L_xor_while.cond6:
	sub x17, x29, #192
	ldr w8, [x17]
	cmp w8,#0
	b.eq .L_xor_while.end8
	b .L_xor_while.body7
.L_xor_while.body7:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	mov w11,w8
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w10,w10,w8,lt
	asr w10,w10,#1
	lsl w10,w10,#1
	sub w8,w11,w10
	sub x17, x29, #208
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	mov w11,w8
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w10,w10,w8,lt
	asr w10,w10,#1
	lsl w10,w10,#1
	sub w8,w11,w10
	sub x17, x29, #224
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#1
	sub x17, x29, #8
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#1
	sub x17, x29, #16
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	mov w8,w15
	mov w9,w14
	cmp w8,w9
	cset w8,ne
	sub x17, x29, #264
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #184
	ldr w8, [x17]
	sub x17, x29, #272
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	cmp w8,#0
	b.eq .L_xor_if.end10
	b .L_xor_if.then9
.L_xor_if.then9:
	sub x17, x29, #184
	ldr w8, [x17]
	sub x17, x29, #176
	ldr w9, [x17]
	add w8,w8,w9
	sub x17, x29, #280
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	sub x17, x29, #272
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .L_xor_if.end10
.L_xor_if.end10:
	sub x17, x29, #176
	ldr w8, [x17]
	lsl w8,w8,#1
	sub x17, x29, #288
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #192
	ldr w8, [x17]
	sub w8,w8,#1
	sub x17, x29, #296
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	sub x17, x29, #176
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #272
	ldr w8, [x17]
	sub x17, x29, #184
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #296
	ldr w8, [x17]
	sub x17, x29, #192
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .L_xor_while.cond6
.L_xor_while.end8:
	sub x17, x29, #184
	ldr w0, [x17]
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
	sub sp, sp, #1440
.Lcrc32_entry:
	sub x8, x29, #1272
	sub x17, x29, #8
	str x8, [x17]
	str w0, [x8]
	sub x8, x29, #1280
	sub x17, x29, #16
	str x8, [x17]
	str x1, [x8]
	sub x8, x29, #1288
	sub x17, x29, #24
	str x8, [x17]
	str w2, [x8]
	sub x8, x29, #1296
	sub x17, x29, #32
	str x8, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #40
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #32
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	sub x8, x29, #1304
	sub x17, x29, #56
	str x8, [x17]
	adrp x8, crc32table
	add x8,x8,:lo12:crc32table
	sub x17, x29, #64
	str x8, [x17]
	movz w8, #255
	sub x17, x29, #72
	str w8, [x17]
	mov w14,w8
	movz w8, #0
	sub x17, x29, #80
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #88
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
	sub x17, x29, #96
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #32
	sub x17, x29, #104
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
	sub x17, x29, #112
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #120
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #128
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #136
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #144
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #152
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #160
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #168
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #176
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #184
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #40
	ldr x8, [x17]
	sub x17, x29, #192
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #200
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
	sub x17, x29, #208
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #32
	sub x17, x29, #216
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
	sub x17, x29, #224
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #232
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #240
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #248
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #256
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #264
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #272
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #280
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #256
	sub x17, x29, #288
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
	sub x17, x29, #296
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
	sub x17, x29, #304
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #32
	sub x17, x29, #312
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
	sub x17, x29, #320
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #328
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #336
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #344
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #352
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #360
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #368
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #376
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #384
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lcrc32_while.cond11
.Lcrc32_while.cond11:
	sub x17, x29, #32
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #392
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #400
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	cmp w8,w9
	b.ge .Lcrc32_while.end13
	b .Lcrc32_while.body12
.Lcrc32_while.body12:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	cmp w8,#0
	cset w8,ge
	sub x17, x29, #424
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	movz w9, #1
	and w8,w8,w9
	sub x17, x29, #432
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	cmp w8,#0
	b.eq .Lcrc32_while.body12.bitinline2.slow
	b .Lcrc32_while.body12.bitinline2.fast
.Lcrc32_while.body12.bitinline2.fast:
	sub x17, x29, #416
	ldr w8, [x17]
	movz w9, #255
	and w8,w8,w9
	sub x17, x29, #440
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	sub x17, x29, #448
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lcrc32_while.body12.bitinline2.cont
.Lcrc32_while.body12.bitinline2.slow:
	sub x8, x29, #1328
	sub x17, x29, #456
	str x8, [x17]
	sub x8, x29, #1336
	sub x17, x29, #464
	str x8, [x17]
	sub x17, x29, #456
	ldr x9, [x17]
	sub x17, x29, #416
	ldr w8, [x17]
	str w8, [x9]
	mov w12,w8
	sub x17, x29, #464
	ldr x9, [x17]
	movz w8, #255
	str w8, [x9]
	mov w8,w12
	cmp w8,#0
	b.lt .Lcrc32_while.body12.bitinline2.slow.entry
	b .Lcrc32_while.body12.bitinline2.slow.entry.bitguard.rhs
.Lcrc32_while.body12.bitinline2.slow.entry.bitguard.rhs:
	sub x17, x29, #464
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	cmp w8,#0
	b.lt .Lcrc32_while.body12.bitinline2.slow.entry
	b .Lcrc32_while.body12.bitinline2.slow.entry.bitfast
.Lcrc32_while.body12.bitinline2.slow.entry.bitfast:
	sub x17, x29, #456
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #504
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #464
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #512
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	and w8,w8,w9
	sub x17, x29, #520
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	sub x17, x29, #448
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lcrc32_while.body12.bitinline2.cont
.Lcrc32_while.body12.bitinline2.slow.entry:
	sub x8, x29, #1328
	sub x17, x29, #456
	str x8, [x17]
	sub x8, x29, #1336
	sub x17, x29, #464
	str x8, [x17]
	sub x8, x29, #1344
	sub x17, x29, #528
	str x8, [x17]
	movz w8, #1
	sub x17, x29, #536
	str w8, [x17]
	mov w14,w8
	movz w8, #0
	sub x17, x29, #544
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #32
	sub x17, x29, #552
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lcrc32_while.body12.bitinline2.slow.while.cond0
.Lcrc32_while.body12.bitinline2.slow.while.cond0:
	sub x17, x29, #552
	ldr w8, [x17]
	cmp w8,#0
	b.eq .Lcrc32_while.body12.bitinline2.slow.while.end2
	b .Lcrc32_while.body12.bitinline2.slow.while.body1
.Lcrc32_while.body12.bitinline2.slow.while.body1:
	sub x17, x29, #456
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	mov w11,w8
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w10,w10,w8,lt
	asr w10,w10,#1
	lsl w10,w10,#1
	sub w8,w11,w10
	sub x17, x29, #568
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #464
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	mov w11,w8
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w10,w10,w8,lt
	asr w10,w10,#1
	lsl w10,w10,#1
	sub w8,w11,w10
	sub x17, x29, #584
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #456
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#1
	sub x17, x29, #456
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	sub x17, x29, #464
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#1
	sub x17, x29, #464
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	mov w8,w15
	cmp w8,#1
	cset w8,eq
	sub x17, x29, #624
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #544
	ldr w8, [x17]
	sub x17, x29, #632
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	cmp w8,#0
	b.eq .Lcrc32_while.body12.bitinline2.slow.if.end4
	b .Lcrc32_while.body12.bitinline2.slow.and.mid5
.Lcrc32_while.body12.bitinline2.slow.and.mid5:
	sub x17, x29, #584
	ldr w8, [x17]
	cmp w8,#1
	cset w8,eq
	sub x17, x29, #640
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #544
	ldr w8, [x17]
	sub x17, x29, #632
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	cmp w8,#0
	b.eq .Lcrc32_while.body12.bitinline2.slow.if.end4
	b .Lcrc32_while.body12.bitinline2.slow.if.then3
.Lcrc32_while.body12.bitinline2.slow.if.then3:
	sub x17, x29, #544
	ldr w8, [x17]
	sub x17, x29, #536
	ldr w9, [x17]
	add w8,w8,w9
	sub x17, x29, #648
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	sub x17, x29, #632
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lcrc32_while.body12.bitinline2.slow.if.end4
.Lcrc32_while.body12.bitinline2.slow.if.end4:
	sub x17, x29, #536
	ldr w8, [x17]
	lsl w8,w8,#1
	sub x17, x29, #656
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #552
	ldr w8, [x17]
	sub w8,w8,#1
	sub x17, x29, #664
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	sub x17, x29, #536
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #632
	ldr w8, [x17]
	sub x17, x29, #544
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #664
	ldr w8, [x17]
	sub x17, x29, #552
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lcrc32_while.body12.bitinline2.slow.while.cond0
.Lcrc32_while.body12.bitinline2.slow.while.end2:
	sub x17, x29, #544
	ldr w8, [x17]
	sub x17, x29, #448
	str w8, [x17]
	mov w14,w8
	b .Lcrc32_while.body12.bitinline2.cont
.Lcrc32_while.body12.bitinline2.cont:
	sub x17, x29, #32
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #672
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #192
	ldr x9, [x17]
	sub x17, x29, #672
	ldr w10, [x17]
	ldr w8, [x9,w10,uxtw #2]
	sub x17, x29, #688
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #448
	ldr w8, [x17]
	cmp w8,#0
	cset w8,ge
	sub x17, x29, #696
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	cmp w8,#0
	cset w8,ge
	sub x17, x29, #704
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	and w8,w8,w9
	sub x17, x29, #712
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	cmp w8,#0
	b.eq .Lcrc32_while.body12.bitinline2.cont.bitinline5.slow
	b .Lcrc32_while.body12.bitinline2.cont.bitinline5.fast
.Lcrc32_while.body12.bitinline2.cont.bitinline5.fast:
	sub x17, x29, #448
	ldr w8, [x17]
	sub x17, x29, #688
	ldr w9, [x17]
	eor w8,w8,w9
	sub x17, x29, #720
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	sub x17, x29, #728
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lcrc32_while.body12.bitinline2.cont.bitinline5.cont
.Lcrc32_while.body12.bitinline2.cont.bitinline5.slow:
	sub x8, x29, #1368
	sub x17, x29, #736
	str x8, [x17]
	sub x8, x29, #1376
	sub x17, x29, #744
	str x8, [x17]
	sub x17, x29, #736
	ldr x9, [x17]
	sub x17, x29, #448
	ldr w8, [x17]
	str w8, [x9]
	mov w12,w8
	sub x17, x29, #744
	ldr x9, [x17]
	sub x17, x29, #688
	ldr w8, [x17]
	str w8, [x9]
	mov w8,w12
	cmp w8,#0
	b.lt .Lcrc32_while.body12.bitinline2.cont.bitinline5.slow.entry
	b .Lcrc32_while.body12.bitinline2.cont.bitinline5.slow.entry.bitguard.rhs
.Lcrc32_while.body12.bitinline2.cont.bitinline5.slow.entry.bitguard.rhs:
	sub x17, x29, #744
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	cmp w8,#0
	b.lt .Lcrc32_while.body12.bitinline2.cont.bitinline5.slow.entry
	b .Lcrc32_while.body12.bitinline2.cont.bitinline5.slow.entry.bitfast
.Lcrc32_while.body12.bitinline2.cont.bitinline5.slow.entry.bitfast:
	sub x17, x29, #736
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #784
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #744
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #792
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	eor w8,w8,w9
	sub x17, x29, #800
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	sub x17, x29, #728
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lcrc32_while.body12.bitinline2.cont.bitinline5.cont
.Lcrc32_while.body12.bitinline2.cont.bitinline5.slow.entry:
	sub x8, x29, #1368
	sub x17, x29, #736
	str x8, [x17]
	sub x8, x29, #1376
	sub x17, x29, #744
	str x8, [x17]
	sub x8, x29, #1384
	sub x17, x29, #808
	str x8, [x17]
	sub x8, x29, #1392
	sub x17, x29, #816
	str x8, [x17]
	movz w8, #1
	sub x17, x29, #824
	str w8, [x17]
	mov w14,w8
	movz w8, #0
	sub x17, x29, #832
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #32
	sub x17, x29, #840
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lcrc32_while.body12.bitinline2.cont.bitinline5.slow.while.cond6
.Lcrc32_while.body12.bitinline2.cont.bitinline5.slow.while.cond6:
	sub x17, x29, #840
	ldr w8, [x17]
	cmp w8,#0
	b.eq .Lcrc32_while.body12.bitinline2.cont.bitinline5.slow.while.end8
	b .Lcrc32_while.body12.bitinline2.cont.bitinline5.slow.while.body7
.Lcrc32_while.body12.bitinline2.cont.bitinline5.slow.while.body7:
	sub x17, x29, #736
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	mov w11,w8
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w10,w10,w8,lt
	asr w10,w10,#1
	lsl w10,w10,#1
	sub w8,w11,w10
	sub x17, x29, #856
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #744
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	mov w11,w8
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w10,w10,w8,lt
	asr w10,w10,#1
	lsl w10,w10,#1
	sub w8,w11,w10
	sub x17, x29, #872
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #736
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#1
	sub x17, x29, #736
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	sub x17, x29, #744
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#1
	sub x17, x29, #744
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	mov w8,w15
	mov w9,w14
	cmp w8,w9
	cset w8,ne
	sub x17, x29, #912
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #832
	ldr w8, [x17]
	sub x17, x29, #920
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	cmp w8,#0
	b.eq .Lcrc32_while.body12.bitinline2.cont.bitinline5.slow.if.end10
	b .Lcrc32_while.body12.bitinline2.cont.bitinline5.slow.if.then9
.Lcrc32_while.body12.bitinline2.cont.bitinline5.slow.if.then9:
	sub x17, x29, #832
	ldr w8, [x17]
	sub x17, x29, #824
	ldr w9, [x17]
	add w8,w8,w9
	sub x17, x29, #928
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	sub x17, x29, #920
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lcrc32_while.body12.bitinline2.cont.bitinline5.slow.if.end10
.Lcrc32_while.body12.bitinline2.cont.bitinline5.slow.if.end10:
	sub x17, x29, #824
	ldr w8, [x17]
	lsl w8,w8,#1
	sub x17, x29, #936
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #840
	ldr w8, [x17]
	sub w8,w8,#1
	sub x17, x29, #944
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	sub x17, x29, #824
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #920
	ldr w8, [x17]
	sub x17, x29, #832
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #944
	ldr w8, [x17]
	sub x17, x29, #840
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lcrc32_while.body12.bitinline2.cont.bitinline5.slow.while.cond6
.Lcrc32_while.body12.bitinline2.cont.bitinline5.slow.while.end8:
	sub x17, x29, #832
	ldr w8, [x17]
	sub x17, x29, #728
	str w8, [x17]
	mov w14,w8
	b .Lcrc32_while.body12.bitinline2.cont.bitinline5.cont
.Lcrc32_while.body12.bitinline2.cont.bitinline5.cont:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	cmp w8,#0
	movz w10, #255
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#8
	sub x17, x29, #960
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #64
	ldr x9, [x17]
	sub x17, x29, #728
	ldr w10, [x17]
	ldr w8, [x9,w10,uxtw #2]
	sub x17, x29, #976
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	cmp w8,#0
	cset w8,ge
	sub x17, x29, #984
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	cmp w8,#0
	cset w8,ge
	sub x17, x29, #992
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	and w8,w8,w9
	sub x17, x29, #1000
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	cmp w8,#0
	b.eq .Lcrc32_while.body12.bitinline2.cont.bitinline5.cont.bitinline8.slow
	b .Lcrc32_while.body12.bitinline2.cont.bitinline5.cont.bitinline8.fast
.Lcrc32_while.body12.bitinline2.cont.bitinline5.cont.bitinline8.fast:
	sub x17, x29, #960
	ldr w8, [x17]
	sub x17, x29, #976
	ldr w9, [x17]
	eor w8,w8,w9
	sub x17, x29, #1008
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	sub x17, x29, #1016
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lcrc32_while.body12.bitinline2.cont.bitinline5.cont.bitinline8.cont
.Lcrc32_while.body12.bitinline2.cont.bitinline5.cont.bitinline8.slow:
	sub x8, x29, #1416
	sub x17, x29, #1024
	str x8, [x17]
	sub x8, x29, #1424
	sub x17, x29, #1032
	str x8, [x17]
	sub x17, x29, #1024
	ldr x9, [x17]
	sub x17, x29, #960
	ldr w8, [x17]
	str w8, [x9]
	mov w12,w8
	sub x17, x29, #1032
	ldr x9, [x17]
	sub x17, x29, #976
	ldr w8, [x17]
	str w8, [x9]
	mov w8,w12
	cmp w8,#0
	b.lt .Lcrc32_while.body12.bitinline2.cont.bitinline5.cont.bitinline8.slow.entry
	b .Lcrc32_while.body12.bitinline2.cont.bitinline5.cont.bitinline8.slow.entry.bitguard.rhs
.Lcrc32_while.body12.bitinline2.cont.bitinline5.cont.bitinline8.slow.entry.bitguard.rhs:
	sub x17, x29, #1032
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	cmp w8,#0
	b.lt .Lcrc32_while.body12.bitinline2.cont.bitinline5.cont.bitinline8.slow.entry
	b .Lcrc32_while.body12.bitinline2.cont.bitinline5.cont.bitinline8.slow.entry.bitfast
.Lcrc32_while.body12.bitinline2.cont.bitinline5.cont.bitinline8.slow.entry.bitfast:
	sub x17, x29, #1024
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #1072
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #1032
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #1080
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	eor w8,w8,w9
	sub x17, x29, #1088
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	sub x17, x29, #1016
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lcrc32_while.body12.bitinline2.cont.bitinline5.cont.bitinline8.cont
.Lcrc32_while.body12.bitinline2.cont.bitinline5.cont.bitinline8.slow.entry:
	sub x8, x29, #1416
	sub x17, x29, #1024
	str x8, [x17]
	sub x8, x29, #1424
	sub x17, x29, #1032
	str x8, [x17]
	sub x8, x29, #1432
	sub x17, x29, #1096
	str x8, [x17]
	sub x8, x29, #1440
	sub x17, x29, #1104
	str x8, [x17]
	movz w8, #1
	sub x17, x29, #1112
	str w8, [x17]
	mov w14,w8
	movz w8, #0
	sub x17, x29, #1120
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #32
	sub x17, x29, #1128
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lcrc32_while.body12.bitinline2.cont.bitinline5.cont.bitinline8.slow.while.cond6
.Lcrc32_while.body12.bitinline2.cont.bitinline5.cont.bitinline8.slow.while.cond6:
	sub x17, x29, #1128
	ldr w8, [x17]
	cmp w8,#0
	b.eq .Lcrc32_while.body12.bitinline2.cont.bitinline5.cont.bitinline8.slow.while.end8
	b .Lcrc32_while.body12.bitinline2.cont.bitinline5.cont.bitinline8.slow.while.body7
.Lcrc32_while.body12.bitinline2.cont.bitinline5.cont.bitinline8.slow.while.body7:
	sub x17, x29, #1024
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	mov w11,w8
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w10,w10,w8,lt
	asr w10,w10,#1
	lsl w10,w10,#1
	sub w8,w11,w10
	sub x17, x29, #1144
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #1032
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	mov w11,w8
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w10,w10,w8,lt
	asr w10,w10,#1
	lsl w10,w10,#1
	sub w8,w11,w10
	sub x17, x29, #1160
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #1024
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#1
	sub x17, x29, #1024
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	sub x17, x29, #1032
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#1
	sub x17, x29, #1032
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	mov w8,w15
	mov w9,w14
	cmp w8,w9
	cset w8,ne
	sub x17, x29, #1200
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #1120
	ldr w8, [x17]
	sub x17, x29, #1208
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	cmp w8,#0
	b.eq .Lcrc32_while.body12.bitinline2.cont.bitinline5.cont.bitinline8.slow.if.end10
	b .Lcrc32_while.body12.bitinline2.cont.bitinline5.cont.bitinline8.slow.if.then9
.Lcrc32_while.body12.bitinline2.cont.bitinline5.cont.bitinline8.slow.if.then9:
	sub x17, x29, #1120
	ldr w8, [x17]
	sub x17, x29, #1112
	ldr w9, [x17]
	add w8,w8,w9
	sub x17, x29, #1216
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	sub x17, x29, #1208
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lcrc32_while.body12.bitinline2.cont.bitinline5.cont.bitinline8.slow.if.end10
.Lcrc32_while.body12.bitinline2.cont.bitinline5.cont.bitinline8.slow.if.end10:
	sub x17, x29, #1112
	ldr w8, [x17]
	lsl w8,w8,#1
	sub x17, x29, #1224
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #1128
	ldr w8, [x17]
	sub w8,w8,#1
	sub x17, x29, #1232
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	sub x17, x29, #1112
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #1208
	ldr w8, [x17]
	sub x17, x29, #1120
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #1232
	ldr w8, [x17]
	sub x17, x29, #1128
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lcrc32_while.body12.bitinline2.cont.bitinline5.cont.bitinline8.slow.while.cond6
.Lcrc32_while.body12.bitinline2.cont.bitinline5.cont.bitinline8.slow.while.end8:
	sub x17, x29, #1120
	ldr w8, [x17]
	sub x17, x29, #1016
	str w8, [x17]
	mov w14,w8
	b .Lcrc32_while.body12.bitinline2.cont.bitinline5.cont.bitinline8.cont
.Lcrc32_while.body12.bitinline2.cont.bitinline5.cont.bitinline8.cont:
	sub x17, x29, #8
	ldr x9, [x17]
	sub x17, x29, #1016
	ldr w8, [x17]
	str w8, [x9]
	mov w12,w8
	sub x17, x29, #32
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #32
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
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
	sub sp, sp, #272
.Lmain_entry:
	sub x8, x29, #264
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
	sub x8, x29, #272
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
	sub x17, x29, #104
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #56
	ldr x9, [x17]
	sub x17, x29, #80
	ldr w10, [x17]
	mov w8,w14
	str w8, [x9,w10,uxtw #2]
	sub x17, x29, #80
	ldr w8, [x17]
	add w8,w8,#1
	sub x17, x29, #120
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	sub x17, x29, #80
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lmain_while.cond14
.Lmain_while.end16:
	bl starttime
	sub x17, x29, #128
	str w0, [x17]
	adrp x8, a
	add x8,x8,:lo12:a
	sub x17, x29, #136
	str x8, [x17]
	movz w8, #58769
	movk w8, #293, lsl #16
	sub x17, x29, #144
	str w8, [x17]
	mov w14,w8
	movz w8, #1
	sub x17, x29, #152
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
	sub x17, x29, #168
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #32
	ldr w0, [x17]
	sub x17, x29, #136
	ldr x1, [x17]
	sub x17, x29, #168
	ldr w2, [x17]
	bl crc32
	sub x17, x29, #176
	str w0, [x17]
	sub x17, x29, #176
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
	sub x17, x29, #208
	str w0, [x17]
	sub x17, x29, #40
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #216
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #216
	ldr w0, [x17]
	bl putint
	sub x17, x29, #224
	str w0, [x17]
	movz w8, #10
	sub x17, x29, #232
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #232
	ldr w0, [x17]
	bl putch
	sub x17, x29, #240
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
