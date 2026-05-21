	.arch armv8-a

	.data
	.global out_num
	.align 2
out_num:
	.word 0
	.comm data, 400000, 8
	.comm size, 4, 8
	.comm out, 400000, 8
	.comm pos, 4, 8
	.comm buf, 4, 8
	.comm bits, 4, 8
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

	.global _or
	.type _or, %function
_or:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #368
.L_or_entry.bitguard:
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
	b.lt .L_or_entry
	b .L_or_entry.bitguard.rhs
.L_or_entry.bitguard.rhs:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	cmp w8,#0
	b.lt .L_or_entry
	b .L_or_entry.bitfast
.L_or_entry.bitfast:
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
	orr w8,w8,w9
	mov w0,w8
	b ._or_exit
.L_or_entry:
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
	b .L_or_while.cond11
.L_or_while.cond11:
	sub x17, x29, #200
	ldr w8, [x17]
	cmp w8,#0
	b.eq .L_or_while.end13
	b .L_or_while.body12
.L_or_while.body12:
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
	b.ne .L_or_or.mid16
	b .L_or_if.then14
.L_or_or.mid16:
	sub x17, x29, #232
	ldr w8, [x17]
	cmp w8,#1
	cset w8,eq
	sub x17, x29, #280
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #192
	ldr w8, [x17]
	sub x17, x29, #288
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	cmp w8,#0
	b.eq .L_or_if.end15
	b .L_or_if.then14
.L_or_if.then14:
	sub x17, x29, #192
	ldr w8, [x17]
	sub x17, x29, #184
	ldr w9, [x17]
	add w8,w8,w9
	sub x17, x29, #296
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	sub x17, x29, #288
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .L_or_if.end15
.L_or_if.end15:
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
	sub x17, x29, #288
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
	b .L_or_while.cond11
.L_or_while.end13:
	sub x17, x29, #192
	ldr w0, [x17]
	b ._or_exit
._or_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret

	.global rotrN
	.type rotrN, %function
rotrN:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #432
.LrotrN_entry:
	sub x8, x29, #424
	sub x17, x29, #8
	str x8, [x17]
	str w0, [x8]
	sub x8, x29, #432
	sub x17, x29, #16
	str x8, [x17]
	str w1, [x8]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #24
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#1
	b.ne .LrotrN_if.end18
	b .LrotrN_if.then17
.LrotrN_if.then17:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #48
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#1
	mov w0,w8
	b .rotrN_exit
.LrotrN_if.end18:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #72
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#2
	b.ne .LrotrN_if.end20
	b .LrotrN_if.then19
.LrotrN_if.then19:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #96
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#0
	movz w10, #3
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#2
	mov w0,w8
	b .rotrN_exit
.LrotrN_if.end20:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #120
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#3
	b.ne .LrotrN_if.end22
	b .LrotrN_if.then21
.LrotrN_if.then21:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #144
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#0
	movz w10, #7
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#3
	mov w0,w8
	b .rotrN_exit
.LrotrN_if.end22:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #168
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#4
	b.ne .LrotrN_if.end24
	b .LrotrN_if.then23
.LrotrN_if.then23:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #192
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#0
	movz w10, #15
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#4
	mov w0,w8
	b .rotrN_exit
.LrotrN_if.end24:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #216
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#5
	b.ne .LrotrN_if.end26
	b .LrotrN_if.then25
.LrotrN_if.then25:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #240
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#0
	movz w10, #31
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#5
	mov w0,w8
	b .rotrN_exit
.LrotrN_if.end26:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #264
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#6
	b.ne .LrotrN_if.end28
	b .LrotrN_if.then27
.LrotrN_if.then27:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #288
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#0
	movz w10, #63
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#6
	mov w0,w8
	b .rotrN_exit
.LrotrN_if.end28:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #312
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#7
	b.ne .LrotrN_if.end30
	b .LrotrN_if.then29
.LrotrN_if.then29:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #336
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#0
	movz w10, #127
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#7
	mov w0,w8
	b .rotrN_exit
.LrotrN_if.end30:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #360
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#8
	b.ne .LrotrN_if.end32
	b .LrotrN_if.then31
.LrotrN_if.then31:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #384
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#0
	movz w10, #255
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#8
	mov w0,w8
	b .rotrN_exit
.LrotrN_if.end32:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	mov w0,w8
	b .rotrN_exit
.rotrN_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret

	.global rotlN
	.type rotlN, %function
rotlN:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #432
.LrotlN_entry:
	sub x8, x29, #424
	sub x17, x29, #8
	str x8, [x17]
	str w0, [x8]
	sub x8, x29, #432
	sub x17, x29, #16
	str x8, [x17]
	str w1, [x8]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #24
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#1
	b.ne .LrotlN_if.end34
	b .LrotlN_if.then33
.LrotlN_if.then33:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #48
	str w8, [x17]
	mov w14,w8
	movz w8, #2
	sub x17, x29, #56
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	lsl w8,w8,#1
	mov w0,w8
	b .rotlN_exit
.LrotlN_if.end34:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #72
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#2
	b.ne .LrotlN_if.end36
	b .LrotlN_if.then35
.LrotlN_if.then35:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #96
	str w8, [x17]
	mov w14,w8
	movz w8, #4
	sub x17, x29, #104
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	lsl w8,w8,#2
	mov w0,w8
	b .rotlN_exit
.LrotlN_if.end36:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #120
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#3
	b.ne .LrotlN_if.end38
	b .LrotlN_if.then37
.LrotlN_if.then37:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #144
	str w8, [x17]
	mov w14,w8
	movz w8, #8
	sub x17, x29, #152
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	lsl w8,w8,#3
	mov w0,w8
	b .rotlN_exit
.LrotlN_if.end38:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #168
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#4
	b.ne .LrotlN_if.end40
	b .LrotlN_if.then39
.LrotlN_if.then39:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #192
	str w8, [x17]
	mov w14,w8
	movz w8, #16
	sub x17, x29, #200
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	lsl w8,w8,#4
	mov w0,w8
	b .rotlN_exit
.LrotlN_if.end40:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #216
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#5
	b.ne .LrotlN_if.end42
	b .LrotlN_if.then41
.LrotlN_if.then41:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #240
	str w8, [x17]
	mov w14,w8
	movz w8, #32
	sub x17, x29, #248
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	lsl w8,w8,#5
	mov w0,w8
	b .rotlN_exit
.LrotlN_if.end42:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #264
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#6
	b.ne .LrotlN_if.end44
	b .LrotlN_if.then43
.LrotlN_if.then43:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #288
	str w8, [x17]
	mov w14,w8
	movz w8, #64
	sub x17, x29, #296
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	lsl w8,w8,#6
	mov w0,w8
	b .rotlN_exit
.LrotlN_if.end44:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #312
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#7
	b.ne .LrotlN_if.end46
	b .LrotlN_if.then45
.LrotlN_if.then45:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #336
	str w8, [x17]
	mov w14,w8
	movz w8, #128
	sub x17, x29, #344
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	lsl w8,w8,#7
	mov w0,w8
	b .rotlN_exit
.LrotlN_if.end46:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #360
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#8
	b.ne .LrotlN_if.end48
	b .LrotlN_if.then47
.LrotlN_if.then47:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #384
	str w8, [x17]
	mov w14,w8
	movz w8, #256
	sub x17, x29, #392
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	lsl w8,w8,#8
	mov w0,w8
	b .rotlN_exit
.LrotlN_if.end48:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	mov w0,w8
	b .rotlN_exit
.rotlN_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret

	.global read_bits
	.type read_bits, %function
read_bits:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #1216
.Lread_bits_entry:
	sub x8, x29, #1128
	sub x17, x29, #8
	str x8, [x17]
	str w0, [x8]
	adrp x8, pos
	add x8,x8,:lo12:pos
	sub x17, x29, #16
	str x8, [x17]
	adrp x8, size
	add x8,x8,:lo12:size
	sub x17, x29, #24
	str x8, [x17]
	adrp x8, buf
	add x8,x8,:lo12:buf
	sub x17, x29, #32
	str x8, [x17]
	adrp x8, data
	add x8,x8,:lo12:data
	sub x17, x29, #40
	str x8, [x17]
	adrp x8, pos
	add x8,x8,:lo12:pos
	sub x17, x29, #48
	str x8, [x17]
	adrp x8, bits
	add x8,x8,:lo12:bits
	sub x17, x29, #56
	str x8, [x17]
	adrp x8, buf
	add x8,x8,:lo12:buf
	sub x17, x29, #64
	str x8, [x17]
	adrp x8, bits
	add x8,x8,:lo12:bits
	sub x17, x29, #72
	str x8, [x17]
	adrp x8, bits
	add x8,x8,:lo12:bits
	sub x17, x29, #80
	str x8, [x17]
	adrp x8, pos
	add x8,x8,:lo12:pos
	sub x17, x29, #88
	str x8, [x17]
	adrp x8, pos
	add x8,x8,:lo12:pos
	sub x17, x29, #96
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #104
	str w8, [x17]
	mov w14,w8
	movz w8, #0
	sub x17, x29, #112
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #32
	sub x17, x29, #120
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
	sub x17, x29, #128
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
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
	movz w8, #2
	sub x17, x29, #192
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #200
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #8
	sub x17, x29, #208
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #216
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lread_bits_while.cond49
.Lread_bits_while.cond49:
	adrp x8, bits
	add x8,x8,:lo12:bits
	sub x17, x29, #224
	str x8, [x17]
	sub x17, x29, #224
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #232
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #240
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	cmp w8,w9
	b.ge .Lread_bits_while.end51
	b .Lread_bits_and.mid52
.Lread_bits_and.mid52:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #256
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #264
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	cmp w8,w9
	b.ge .Lread_bits_while.end51
	b .Lread_bits_while.body50
.Lread_bits_while.body50:
	sub x17, x29, #32
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #280
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #48
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #288
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #40
	ldr x9, [x17]
	sub x17, x29, #288
	ldr w10, [x17]
	ldr w8, [x9,w10,uxtw #2]
	sub x17, x29, #304
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #56
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #312
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #304
	ldr w0, [x17]
	sub x17, x29, #312
	ldr w1, [x17]
	bl rotlN
	sub x17, x29, #320
	str w0, [x17]
	sub x17, x29, #280
	ldr w8, [x17]
	cmp w8,#0
	cset w8,ge
	sub x17, x29, #328
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #320
	ldr w8, [x17]
	cmp w8,#0
	cset w8,ge
	sub x17, x29, #336
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	and w8,w8,w9
	sub x17, x29, #344
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	cmp w8,#0
	b.eq .Lread_bits_while.body50.bitinline10.slow
	b .Lread_bits_while.body50.bitinline10.fast
.Lread_bits_while.body50.bitinline10.fast:
	sub x17, x29, #280
	ldr w8, [x17]
	sub x17, x29, #320
	ldr w9, [x17]
	orr w8,w8,w9
	sub x17, x29, #352
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	sub x17, x29, #360
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lread_bits_while.body50.bitinline10.cont
.Lread_bits_while.body50.bitinline10.slow:
	sub x8, x29, #1152
	sub x17, x29, #368
	str x8, [x17]
	sub x8, x29, #1160
	sub x17, x29, #376
	str x8, [x17]
	sub x17, x29, #368
	ldr x9, [x17]
	sub x17, x29, #280
	ldr w8, [x17]
	str w8, [x9]
	mov w12,w8
	sub x17, x29, #376
	ldr x9, [x17]
	sub x17, x29, #320
	ldr w8, [x17]
	str w8, [x9]
	mov w8,w12
	cmp w8,#0
	b.lt .Lread_bits_while.body50.bitinline10.slow.entry
	b .Lread_bits_while.body50.bitinline10.slow.entry.bitguard.rhs
.Lread_bits_while.body50.bitinline10.slow.entry.bitguard.rhs:
	sub x17, x29, #376
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	cmp w8,#0
	b.lt .Lread_bits_while.body50.bitinline10.slow.entry
	b .Lread_bits_while.body50.bitinline10.slow.entry.bitfast
.Lread_bits_while.body50.bitinline10.slow.entry.bitfast:
	sub x17, x29, #368
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #416
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #376
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #424
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	orr w8,w8,w9
	sub x17, x29, #432
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	sub x17, x29, #360
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lread_bits_while.body50.bitinline10.cont
.Lread_bits_while.body50.bitinline10.slow.entry:
	sub x8, x29, #1152
	sub x17, x29, #368
	str x8, [x17]
	sub x8, x29, #1160
	sub x17, x29, #376
	str x8, [x17]
	sub x8, x29, #1168
	sub x17, x29, #440
	str x8, [x17]
	movz w8, #1
	sub x17, x29, #448
	str w8, [x17]
	mov w14,w8
	movz w8, #0
	sub x17, x29, #456
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #32
	sub x17, x29, #464
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lread_bits_while.body50.bitinline10.slow.while.cond11
.Lread_bits_while.body50.bitinline10.slow.while.cond11:
	sub x17, x29, #464
	ldr w8, [x17]
	cmp w8,#0
	b.eq .Lread_bits_while.body50.bitinline10.slow.while.end13
	b .Lread_bits_while.body50.bitinline10.slow.while.body12
.Lread_bits_while.body50.bitinline10.slow.while.body12:
	sub x17, x29, #368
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
	sub x17, x29, #480
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #376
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
	sub x17, x29, #496
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #368
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#1
	sub x17, x29, #368
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	sub x17, x29, #376
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#1
	sub x17, x29, #376
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	mov w8,w15
	cmp w8,#1
	b.ne .Lread_bits_while.body50.bitinline10.slow.or.mid16
	b .Lread_bits_while.body50.bitinline10.slow.if.then14
.Lread_bits_while.body50.bitinline10.slow.or.mid16:
	sub x17, x29, #496
	ldr w8, [x17]
	cmp w8,#1
	cset w8,eq
	sub x17, x29, #544
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #456
	ldr w8, [x17]
	sub x17, x29, #552
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	cmp w8,#0
	b.eq .Lread_bits_while.body50.bitinline10.slow.if.end15
	b .Lread_bits_while.body50.bitinline10.slow.if.then14
.Lread_bits_while.body50.bitinline10.slow.if.then14:
	sub x17, x29, #456
	ldr w8, [x17]
	sub x17, x29, #448
	ldr w9, [x17]
	add w8,w8,w9
	sub x17, x29, #560
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	sub x17, x29, #552
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lread_bits_while.body50.bitinline10.slow.if.end15
.Lread_bits_while.body50.bitinline10.slow.if.end15:
	sub x17, x29, #448
	ldr w8, [x17]
	lsl w8,w8,#1
	sub x17, x29, #568
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #464
	ldr w8, [x17]
	sub w8,w8,#1
	sub x17, x29, #576
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	sub x17, x29, #448
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #552
	ldr w8, [x17]
	sub x17, x29, #456
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #576
	ldr w8, [x17]
	sub x17, x29, #464
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lread_bits_while.body50.bitinline10.slow.while.cond11
.Lread_bits_while.body50.bitinline10.slow.while.end13:
	sub x17, x29, #456
	ldr w8, [x17]
	sub x17, x29, #360
	str w8, [x17]
	mov w14,w8
	b .Lread_bits_while.body50.bitinline10.cont
.Lread_bits_while.body50.bitinline10.cont:
	sub x17, x29, #64
	ldr x9, [x17]
	sub x17, x29, #360
	ldr w8, [x17]
	str w8, [x9]
	sub x17, x29, #72
	ldr x9, [x17]
	ldr w8, [x9]
	add w8,w8,#8
	sub x17, x29, #80
	ldr x9, [x17]
	str w8, [x9]
	sub x17, x29, #88
	ldr x9, [x17]
	ldr w8, [x9]
	add w8,w8,#1
	sub x17, x29, #96
	ldr x9, [x17]
	str w8, [x9]
	b .Lread_bits_while.cond49
.Lread_bits_while.end51:
	sub x8, x29, #1176
	sub x17, x29, #616
	str x8, [x17]
	adrp x8, buf
	add x8,x8,:lo12:buf
	sub x17, x29, #624
	str x8, [x17]
	sub x17, x29, #624
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #632
	str w8, [x17]
	mov w14,w8
	movz w8, #1
	sub x17, x29, #640
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #648
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #640
	ldr w0, [x17]
	sub x17, x29, #648
	ldr w1, [x17]
	bl rotlN
	sub x17, x29, #656
	str w0, [x17]
	sub x17, x29, #656
	ldr w8, [x17]
	sub w8,w8,#1
	sub x17, x29, #672
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #632
	ldr w8, [x17]
	cmp w8,#0
	cset w8,ge
	sub x17, x29, #688
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	cmp w8,#0
	cset w8,ge
	sub x17, x29, #696
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	and w8,w8,w9
	sub x17, x29, #704
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	cmp w8,#0
	b.eq .Lread_bits_while.end51.bitinline8.slow
	b .Lread_bits_while.end51.bitinline8.fast
.Lread_bits_while.end51.bitinline8.fast:
	sub x17, x29, #632
	ldr w8, [x17]
	sub x17, x29, #672
	ldr w9, [x17]
	and w8,w8,w9
	sub x17, x29, #712
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	sub x17, x29, #720
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lread_bits_while.end51.bitinline8.cont
.Lread_bits_while.end51.bitinline8.slow:
	sub x8, x29, #1200
	sub x17, x29, #728
	str x8, [x17]
	sub x8, x29, #1208
	sub x17, x29, #736
	str x8, [x17]
	sub x17, x29, #728
	ldr x9, [x17]
	sub x17, x29, #632
	ldr w8, [x17]
	str w8, [x9]
	mov w12,w8
	sub x17, x29, #736
	ldr x9, [x17]
	sub x17, x29, #672
	ldr w8, [x17]
	str w8, [x9]
	mov w8,w12
	cmp w8,#0
	b.lt .Lread_bits_while.end51.bitinline8.slow.entry
	b .Lread_bits_while.end51.bitinline8.slow.entry.bitguard.rhs
.Lread_bits_while.end51.bitinline8.slow.entry.bitguard.rhs:
	sub x17, x29, #736
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	cmp w8,#0
	b.lt .Lread_bits_while.end51.bitinline8.slow.entry
	b .Lread_bits_while.end51.bitinline8.slow.entry.bitfast
.Lread_bits_while.end51.bitinline8.slow.entry.bitfast:
	sub x17, x29, #728
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #784
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #736
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #792
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	and w8,w8,w9
	sub x17, x29, #800
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	sub x17, x29, #720
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lread_bits_while.end51.bitinline8.cont
.Lread_bits_while.end51.bitinline8.slow.entry:
	sub x8, x29, #1200
	sub x17, x29, #728
	str x8, [x17]
	sub x8, x29, #1208
	sub x17, x29, #736
	str x8, [x17]
	sub x8, x29, #1216
	sub x17, x29, #808
	str x8, [x17]
	movz w8, #32
	sub x17, x29, #816
	str w8, [x17]
	mov w14,w8
	movz w8, #0
	sub x17, x29, #824
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #832
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #840
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #848
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #856
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #864
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #872
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #880
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2
	sub x17, x29, #888
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #896
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #904
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
	sub x17, x29, #912
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #32
	sub x17, x29, #920
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lread_bits_while.end51.bitinline8.slow.while.cond0
.Lread_bits_while.end51.bitinline8.slow.while.cond0:
	sub x17, x29, #920
	ldr w8, [x17]
	cmp w8,#0
	b.eq .Lread_bits_while.end51.bitinline8.slow.while.end2
	b .Lread_bits_while.end51.bitinline8.slow.while.body1
.Lread_bits_while.end51.bitinline8.slow.while.body1:
	sub x17, x29, #728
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
	sub x17, x29, #936
	str w8, [x17]
	mov w14,w8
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
	sub x17, x29, #952
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #728
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#1
	sub x17, x29, #728
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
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
	mov w8,w15
	cmp w8,#1
	cset w8,eq
	sub x17, x29, #992
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #912
	ldr w8, [x17]
	sub x17, x29, #1000
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	cmp w8,#0
	b.eq .Lread_bits_while.end51.bitinline8.slow.if.end4
	b .Lread_bits_while.end51.bitinline8.slow.and.mid5
.Lread_bits_while.end51.bitinline8.slow.and.mid5:
	sub x17, x29, #952
	ldr w8, [x17]
	cmp w8,#1
	cset w8,eq
	sub x17, x29, #1008
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #912
	ldr w8, [x17]
	sub x17, x29, #1000
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	cmp w8,#0
	b.eq .Lread_bits_while.end51.bitinline8.slow.if.end4
	b .Lread_bits_while.end51.bitinline8.slow.if.then3
.Lread_bits_while.end51.bitinline8.slow.if.then3:
	sub x17, x29, #912
	ldr w8, [x17]
	sub x17, x29, #904
	ldr w9, [x17]
	add w8,w8,w9
	sub x17, x29, #1016
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	sub x17, x29, #1000
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lread_bits_while.end51.bitinline8.slow.if.end4
.Lread_bits_while.end51.bitinline8.slow.if.end4:
	sub x17, x29, #904
	ldr w8, [x17]
	lsl w8,w8,#1
	sub x17, x29, #1024
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #920
	ldr w8, [x17]
	sub w8,w8,#1
	sub x17, x29, #1032
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	sub x17, x29, #904
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #1000
	ldr w8, [x17]
	sub x17, x29, #912
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #1032
	ldr w8, [x17]
	sub x17, x29, #920
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lread_bits_while.end51.bitinline8.slow.while.cond0
.Lread_bits_while.end51.bitinline8.slow.while.end2:
	sub x17, x29, #912
	ldr w8, [x17]
	sub x17, x29, #720
	str w8, [x17]
	mov w14,w8
	b .Lread_bits_while.end51.bitinline8.cont
.Lread_bits_while.end51.bitinline8.cont:
	adrp x8, buf
	add x8,x8,:lo12:buf
	sub x17, x29, #1040
	str x8, [x17]
	sub x17, x29, #1040
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #1048
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #1056
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #1048
	ldr w0, [x17]
	sub x17, x29, #1056
	ldr w1, [x17]
	bl rotrN
	sub x17, x29, #1064
	str w0, [x17]
	adrp x8, buf
	add x8,x8,:lo12:buf
	sub x17, x29, #1072
	str x8, [x17]
	sub x17, x29, #1072
	ldr x9, [x17]
	sub x17, x29, #1064
	ldr w8, [x17]
	str w8, [x9]
	adrp x8, bits
	add x8,x8,:lo12:bits
	sub x17, x29, #1080
	str x8, [x17]
	sub x17, x29, #1080
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #1088
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #1096
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	sub w8,w8,w9
	sub x17, x29, #1104
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	adrp x8, bits
	add x8,x8,:lo12:bits
	sub x17, x29, #1112
	str x8, [x17]
	sub x17, x29, #1112
	ldr x9, [x17]
	mov w8,w14
	str w8, [x9]
	sub x17, x29, #720
	ldr w0, [x17]
	b .read_bits_exit
.read_bits_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret

	.global decode_fixed_huffman
	.type decode_fixed_huffman, %function
decode_fixed_huffman:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #256
.Ldecode_fixed_huffman_entry:
	sub x8, x29, #248
	sub x17, x29, #8
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #8
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	movz w8, #1
	sub x17, x29, #24
	str w8, [x17]
	mov w14,w8
	b .Ldecode_fixed_huffman_while.cond53
.Ldecode_fixed_huffman_while.cond53:
	adrp x8, bits
	add x8,x8,:lo12:bits
	sub x17, x29, #32
	str x8, [x17]
	sub x17, x29, #32
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #40
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#0
	b.le .Ldecode_fixed_huffman_while.end55
	b .Ldecode_fixed_huffman_while.body54
.Ldecode_fixed_huffman_while.body54:
	sub x17, x29, #24
	ldr w0, [x17]
	bl read_bits
	sub x17, x29, #64
	str w0, [x17]
	b .Ldecode_fixed_huffman_while.cond53
.Ldecode_fixed_huffman_while.end55:
	adrp x8, pos
	add x8,x8,:lo12:pos
	sub x17, x29, #72
	str x8, [x17]
	adrp x8, size
	add x8,x8,:lo12:size
	sub x17, x29, #80
	str x8, [x17]
	adrp x8, out
	add x8,x8,:lo12:out
	sub x17, x29, #88
	str x8, [x17]
	b .Ldecode_fixed_huffman_while.cond56
.Ldecode_fixed_huffman_while.cond56:
	b .Ldecode_fixed_huffman_while.body57
.Ldecode_fixed_huffman_while.body57:
	movz w8, #5
	sub x17, x29, #96
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #96
	ldr w0, [x17]
	bl read_bits
	sub x17, x29, #104
	str w0, [x17]
	sub x17, x29, #104
	ldr w8, [x17]
	add w8,w8,#64
	sub x17, x29, #120
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#64
	b.le .Ldecode_fixed_huffman_if.else61
	b .Ldecode_fixed_huffman_and.mid62
.Ldecode_fixed_huffman_and.mid62:
	sub x17, x29, #120
	ldr w8, [x17]
	cmp w8,#144
	b.gt .Ldecode_fixed_huffman_if.else61
	b .Ldecode_fixed_huffman_if.then59
.Ldecode_fixed_huffman_if.then59:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #160
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #88
	ldr x9, [x17]
	sub x17, x29, #160
	ldr w10, [x17]
	sub x17, x29, #120
	ldr w8, [x17]
	str w8, [x9,w10,uxtw #2]
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #176
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	add w8,w8,#1
	sub x17, x29, #8
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Ldecode_fixed_huffman_while.cond56
.Ldecode_fixed_huffman_if.else61:
	sub x17, x29, #72
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #200
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #80
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #208
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	cmp w8,w9
	b.ge .Ldecode_fixed_huffman_while.end58
	b .Ldecode_fixed_huffman_if.then63
.Ldecode_fixed_huffman_if.then63:
	b .Ldecode_fixed_huffman_while.cond56
.Ldecode_fixed_huffman_while.end58:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #224
	str w8, [x17]
	mov w14,w8
	adrp x8, out_num
	add x8,x8,:lo12:out_num
	sub x17, x29, #232
	str x8, [x17]
	sub x17, x29, #232
	ldr x9, [x17]
	mov w8,w14
	str w8, [x9]
	b .decode_fixed_huffman_exit
.decode_fixed_huffman_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret

	.global output_data
	.type output_data, %function
output_data:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #464
.Loutput_data_entry:
	sub x8, x29, #464
	sub x17, x29, #8
	str x8, [x17]
	str w0, [x8]
	adrp x8, out_num
	add x8,x8,:lo12:out_num
	sub x17, x29, #16
	str x8, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #24
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#1000
	b.gt .Loutput_data_if.else68
	b .Loutput_data_if.then66
.Loutput_data_if.then66:
	adrp x8, out
	add x8,x8,:lo12:out
	sub x17, x29, #48
	str x8, [x17]
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #56
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #48
	ldr x9, [x17]
	sub x17, x29, #56
	ldr w10, [x17]
	ldr w8, [x9,w10,uxtw #2]
	sub x17, x29, #72
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #72
	ldr w0, [x17]
	bl putch
	sub x17, x29, #80
	str w0, [x17]
	b .Loutput_data_if.end67
.Loutput_data_if.else68:
	adrp x8, out_num
	add x8,x8,:lo12:out_num
	sub x17, x29, #88
	str x8, [x17]
	sub x17, x29, #88
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #96
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#1000
	b.le .Loutput_data_if.else71
	b .Loutput_data_and.mid72
.Loutput_data_and.mid72:
	adrp x8, out_num
	add x8,x8,:lo12:out_num
	sub x17, x29, #120
	str x8, [x17]
	sub x17, x29, #120
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #128
	str w8, [x17]
	mov w14,w8
	movz w8, #10000
	sub x17, x29, #136
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	movz w9, #10000
	cmp w8,w9
	b.gt .Loutput_data_if.else71
	b .Loutput_data_if.then69
.Loutput_data_if.then69:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #152
	str w8, [x17]
	mov w14,w8
	movz w8, #5
	sub x17, x29, #160
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w11,w8
	movz w9, #26215
	movk w9, #26214, lsl #16
	smull x9,w8,w9
	asr x9,x9,#33
	sub w8,w9,w8,asr #31
	movz w10, #5
	msub w8,w8,w10,w11
	sub x17, x29, #168
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	cmp w8,#0
	b.ne .Loutput_data_if.end67
	b .Loutput_data_if.then73
.Loutput_data_if.then73:
	adrp x8, out
	add x8,x8,:lo12:out
	sub x17, x29, #192
	str x8, [x17]
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #200
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #192
	ldr x9, [x17]
	sub x17, x29, #200
	ldr w10, [x17]
	ldr w8, [x9,w10,uxtw #2]
	sub x17, x29, #216
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #216
	ldr w0, [x17]
	bl putch
	sub x17, x29, #224
	str w0, [x17]
	b .Loutput_data_if.end67
.Loutput_data_if.else71:
	adrp x8, out_num
	add x8,x8,:lo12:out_num
	sub x17, x29, #232
	str x8, [x17]
	sub x17, x29, #232
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #240
	str w8, [x17]
	mov w14,w8
	movz w8, #10000
	sub x17, x29, #248
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	movz w9, #10000
	cmp w8,w9
	b.le .Loutput_data_if.else77
	b .Loutput_data_and.mid78
.Loutput_data_and.mid78:
	adrp x8, out_num
	add x8,x8,:lo12:out_num
	sub x17, x29, #264
	str x8, [x17]
	sub x17, x29, #264
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #272
	str w8, [x17]
	mov w14,w8
	movz w8, #34464
	movk w8, #1, lsl #16
	sub x17, x29, #280
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	movz w9, #34464
	movk w9, #1, lsl #16
	cmp w8,w9
	b.gt .Loutput_data_if.else77
	b .Loutput_data_if.then75
.Loutput_data_if.then75:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #296
	str w8, [x17]
	mov w14,w8
	movz w8, #50
	sub x17, x29, #304
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w11,w8
	movz w9, #34079
	movk w9, #20971, lsl #16
	smull x9,w8,w9
	asr x9,x9,#36
	sub w8,w9,w8,asr #31
	movz w10, #50
	msub w8,w8,w10,w11
	sub x17, x29, #312
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	cmp w8,#0
	b.ne .Loutput_data_if.end67
	b .Loutput_data_if.then79
.Loutput_data_if.then79:
	adrp x8, out
	add x8,x8,:lo12:out
	sub x17, x29, #336
	str x8, [x17]
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #344
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #336
	ldr x9, [x17]
	sub x17, x29, #344
	ldr w10, [x17]
	ldr w8, [x9,w10,uxtw #2]
	sub x17, x29, #360
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #360
	ldr w0, [x17]
	bl putch
	sub x17, x29, #368
	str w0, [x17]
	b .Loutput_data_if.end67
.Loutput_data_if.else77:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #376
	str w8, [x17]
	mov w14,w8
	movz w8, #100
	sub x17, x29, #384
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w11,w8
	movz w9, #34079
	movk w9, #20971, lsl #16
	smull x9,w8,w9
	asr x9,x9,#37
	sub w8,w9,w8,asr #31
	movz w10, #100
	msub w8,w8,w10,w11
	sub x17, x29, #392
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	cmp w8,#0
	b.ne .Loutput_data_if.else83
	b .Loutput_data_if.then81
.Loutput_data_if.then81:
	adrp x8, out
	add x8,x8,:lo12:out
	sub x17, x29, #416
	str x8, [x17]
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #424
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #416
	ldr x9, [x17]
	sub x17, x29, #424
	ldr w10, [x17]
	ldr w8, [x9,w10,uxtw #2]
	sub x17, x29, #440
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #440
	ldr w0, [x17]
	bl putch
	sub x17, x29, #448
	str w0, [x17]
	b .Loutput_data_if.end67
.Loutput_data_if.else83:
	b .output_data_exit
.Loutput_data_if.end67:
	b .output_data_exit
.output_data_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret

	.global main
	.type main, %function
main:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #384
.Lmain_entry:
	sub x8, x29, #368
	sub x17, x29, #8
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #8
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	sub x8, x29, #376
	sub x17, x29, #24
	str x8, [x17]
	sub x8, x29, #384
	sub x17, x29, #32
	str x8, [x17]
	adrp x8, data
	add x8,x8,:lo12:data
	sub x17, x29, #40
	str x8, [x17]
	sub x17, x29, #40
	ldr x0, [x17]
	bl getarray
	sub x17, x29, #48
	str w0, [x17]
	adrp x8, size
	add x8,x8,:lo12:size
	sub x17, x29, #56
	str x8, [x17]
	sub x17, x29, #56
	ldr x9, [x17]
	sub x17, x29, #48
	ldr w8, [x17]
	str w8, [x9]
	movz w8, #2000
	sub x17, x29, #64
	str w8, [x17]
	mov w14,w8
	bl starttime
	sub x17, x29, #72
	str w0, [x17]
	adrp x8, pos
	add x8,x8,:lo12:pos
	sub x17, x29, #80
	str x8, [x17]
	adrp x8, bits
	add x8,x8,:lo12:bits
	sub x17, x29, #88
	str x8, [x17]
	movz w8, #0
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
	movz w8, #1
	sub x17, x29, #128
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #2000
	sub x17, x29, #136
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lmain_while.cond84
.Lmain_while.cond84:
	sub x17, x29, #136
	ldr w8, [x17]
	cmp w8,#0
	b.le .Lmain_while.end86
	b .Lmain_while.body85
.Lmain_while.body85:
	sub x17, x29, #80
	ldr x9, [x17]
	movz w8, #0
	str wzr, [x9]
	sub x17, x29, #88
	ldr x9, [x17]
	movz w8, #0
	str wzr, [x9]
	sub x17, x29, #112
	ldr w0, [x17]
	bl read_bits
	sub x17, x29, #160
	str w0, [x17]
	sub x17, x29, #24
	ldr x9, [x17]
	sub x17, x29, #160
	ldr w8, [x17]
	str w8, [x9]
	mov w12,w8
	sub x17, x29, #120
	ldr w0, [x17]
	bl read_bits
	sub x17, x29, #168
	str w0, [x17]
	sub x17, x29, #32
	ldr x9, [x17]
	sub x17, x29, #168
	ldr w8, [x17]
	str w8, [x9]
	mov w12,w8
	bl decode_fixed_huffman
	sub x17, x29, #176
	str w0, [x17]
	sub x17, x29, #136
	ldr w8, [x17]
	sub w8,w8,#1
	sub x17, x29, #184
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	sub x17, x29, #136
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lmain_while.cond84
.Lmain_while.end86:
	bl stoptime
	sub x17, x29, #192
	str w0, [x17]
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #200
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #200
	ldr w0, [x17]
	bl putint
	sub x17, x29, #208
	str w0, [x17]
	movz w8, #32
	sub x17, x29, #216
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #216
	ldr w0, [x17]
	bl putch
	sub x17, x29, #224
	str w0, [x17]
	sub x17, x29, #32
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #232
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #232
	ldr w0, [x17]
	bl putint
	sub x17, x29, #240
	str w0, [x17]
	movz w8, #10
	sub x17, x29, #248
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #248
	ldr w0, [x17]
	bl putch
	sub x17, x29, #256
	str w0, [x17]
	adrp x8, out_num
	add x8,x8,:lo12:out_num
	sub x17, x29, #264
	str x8, [x17]
	b .Lmain_while.cond87
.Lmain_while.cond87:
	b .Lmain_while.body88
.Lmain_while.body88:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #272
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #264
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #280
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	cmp w8,w9
	b.ge .Lmain_while.end89
	b .Lmain_if.then90
.Lmain_if.then90:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #296
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #296
	ldr w0, [x17]
	bl output_data
	sub x17, x29, #304
	str w0, [x17]
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #312
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	add w8,w8,#1
	sub x17, x29, #8
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lmain_if.end91
.Lmain_if.end91:
	b .Lmain_while.cond87
.Lmain_while.end89:
	movz w8, #10
	sub x17, x29, #336
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #336
	ldr w0, [x17]
	bl putch
	sub x17, x29, #344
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
