	.arch armv8-a

	.data
	.global N
	.align 2
N:
	.word 1024
	.comm A, 4194304, 8
	.comm B, 4194304, 8
	.comm C, 4194304, 8
	.text
	.global getint,getch,getfloat,getarray,getfarray
	.global putint,putch,putfloat,putarray,putfarray,putf
	.global starttime,stoptime

	.global mm
	.type mm, %function
mm:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #864
.Lmm_entry:
	sub x8, x29, #808
	sub x17, x29, #8
	str x8, [x17]
	str w0, [x8]
	sub x8, x29, #816
	sub x17, x29, #16
	str x8, [x17]
	str x1, [x8]
	sub x8, x29, #824
	sub x17, x29, #24
	str x8, [x17]
	str x2, [x8]
	sub x8, x29, #832
	sub x17, x29, #32
	str x8, [x17]
	str x3, [x8]
	sub x8, x29, #840
	sub x17, x29, #40
	str x8, [x17]
	sub x8, x29, #848
	sub x17, x29, #48
	str x8, [x17]
	sub x8, x29, #856
	sub x17, x29, #56
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #40
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	movz w8, #0
	sub x17, x29, #48
	ldr x9, [x17]
	str w8, [x9]
	movz w8, #0
	sub x17, x29, #80
	str w8, [x17]
	mov w14,w8
	movz w8, #0
	sub x17, x29, #88
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1024
	sub x17, x29, #96
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #104
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #112
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lmm_while.cond0
.Lmm_while.cond0:
	sub x17, x29, #40
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #120
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #128
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	cmp w8,w9
	b.ge .Lmm_while.end2
	b .Lmm_while.body1
.Lmm_while.body1:
	sub x17, x29, #48
	ldr x9, [x17]
	sub x17, x29, #80
	ldr w8, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lmm_while.cond3
.Lmm_while.cond3:
	sub x17, x29, #48
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #144
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #152
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	cmp w8,w9
	b.ge .Lmm_while.end5
	b .Lmm_while.body4
.Lmm_while.body4:
	sub x17, x29, #32
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #168
	str x8, [x17]
	sub x17, x29, #40
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	movz w9, #1024
	mul w8,w8,w9
	sub x17, x29, #184
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #168
	ldr x9, [x17]
	sub x17, x29, #184
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #192
	str x8, [x17]
	sub x17, x29, #48
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #200
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #192
	ldr x9, [x17]
	sub x17, x29, #200
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #208
	str x8, [x17]
	sub x17, x29, #208
	ldr x9, [x17]
	sub x17, x29, #88
	ldr w8, [x17]
	str w8, [x9]
	sub x17, x29, #48
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #48
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lmm_while.cond3
.Lmm_while.end5:
	sub x17, x29, #40
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #40
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lmm_while.cond0
.Lmm_while.end2:
	movz w8, #0
	sub x17, x29, #40
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	movz w8, #0
	sub x17, x29, #48
	ldr x9, [x17]
	str w8, [x9]
	movz w8, #0
	sub x17, x29, #56
	ldr x9, [x17]
	str w8, [x9]
	movz w8, #0
	sub x17, x29, #272
	str w8, [x17]
	mov w14,w8
	movz w8, #1024
	sub x17, x29, #280
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #288
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #296
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
	sub x17, x29, #304
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1024
	sub x17, x29, #312
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1024
	sub x17, x29, #320
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1024
	sub x17, x29, #328
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1024
	sub x17, x29, #336
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #344
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #352
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #360
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lmm_while.cond6
.Lmm_while.cond6:
	sub x17, x29, #56
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #368
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #376
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	cmp w8,w9
	b.ge .Lmm_while.end8
	b .Lmm_while.body7
.Lmm_while.body7:
	sub x17, x29, #40
	ldr x9, [x17]
	sub x17, x29, #272
	ldr w8, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lmm_while.cond9
.Lmm_while.cond9:
	sub x17, x29, #40
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #392
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #8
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
	b.ge .Lmm_while.end11
	b .Lmm_while.body10
.Lmm_while.body10:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #416
	str x8, [x17]
	sub x17, x29, #40
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	movz w9, #1024
	mul w8,w8,w9
	sub x17, x29, #432
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #416
	ldr x9, [x17]
	sub x17, x29, #432
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #440
	str x8, [x17]
	sub x17, x29, #56
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #448
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #440
	ldr x9, [x17]
	sub x17, x29, #448
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #456
	str x8, [x17]
	sub x17, x29, #456
	ldr x9, [x17]
	ldr w8, [x9]
	cmp w8,#1
	b.ne .Lmm_if.end13
	b .Lmm_if.then12
.Lmm_if.then12:
	sub x17, x29, #40
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #40
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lmm_while.cond9
.Lmm_if.end13:
	sub x17, x29, #48
	ldr x9, [x17]
	sub x17, x29, #304
	ldr w8, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lmm_while.cond14
.Lmm_while.cond14:
	sub x17, x29, #48
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #496
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #504
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	cmp w8,w9
	b.ge .Lmm_while.end16
	b .Lmm_while.body15
.Lmm_while.body15:
	sub x17, x29, #32
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #520
	str x8, [x17]
	sub x17, x29, #40
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	movz w9, #1024
	mul w8,w8,w9
	sub x17, x29, #536
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #520
	ldr x9, [x17]
	sub x17, x29, #536
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #544
	str x8, [x17]
	sub x17, x29, #48
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #552
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #544
	ldr x9, [x17]
	sub x17, x29, #552
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #560
	str x8, [x17]
	sub x17, x29, #560
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #568
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #16
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #576
	str x8, [x17]
	sub x17, x29, #40
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	movz w9, #1024
	mul w8,w8,w9
	sub x17, x29, #592
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #576
	ldr x9, [x17]
	sub x17, x29, #592
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #600
	str x8, [x17]
	sub x17, x29, #56
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #608
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #600
	ldr x9, [x17]
	sub x17, x29, #608
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #616
	str x8, [x17]
	sub x17, x29, #616
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #624
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #568
	ldr w8, [x17]
	mov w9,w14
	mul w8,w8,w9
	sub x17, x29, #632
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #24
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #640
	str x8, [x17]
	mov w8,w12
	movz w9, #1024
	mul w8,w8,w9
	sub x17, x29, #656
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #640
	ldr x9, [x17]
	sub x17, x29, #656
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #664
	str x8, [x17]
	sub x17, x29, #48
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #672
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #664
	ldr x9, [x17]
	sub x17, x29, #672
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #680
	str x8, [x17]
	sub x17, x29, #680
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #688
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #632
	ldr w8, [x17]
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #696
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #32
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #704
	str x8, [x17]
	sub x17, x29, #40
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	movz w9, #1024
	mul w8,w8,w9
	sub x17, x29, #720
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #704
	ldr x9, [x17]
	sub x17, x29, #720
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #728
	str x8, [x17]
	sub x17, x29, #48
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #736
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #728
	ldr x9, [x17]
	sub x17, x29, #736
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #744
	str x8, [x17]
	sub x17, x29, #744
	ldr x9, [x17]
	sub x17, x29, #696
	ldr w8, [x17]
	str w8, [x9]
	sub x17, x29, #48
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #48
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lmm_while.cond14
.Lmm_while.end16:
	sub x17, x29, #40
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #40
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lmm_while.cond9
.Lmm_while.end11:
	sub x17, x29, #56
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #56
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lmm_while.cond6
.Lmm_while.end8:
	b .mm_exit
.mm_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret

	.global main
	.type main, %function
main:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #768
.Lmain_entry:
	bl getint
	sub x17, x29, #8
	str w0, [x17]
	sub x8, x29, #744
	sub x17, x29, #16
	str x8, [x17]
	sub x8, x29, #752
	sub x17, x29, #24
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #16
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	movz w8, #0
	sub x17, x29, #24
	ldr x9, [x17]
	str w8, [x9]
	adrp x8, A
	add x8,x8,:lo12:A
	sub x17, x29, #48
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #56
	str w8, [x17]
	mov w14,w8
	movz w8, #1024
	sub x17, x29, #64
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #72
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #80
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lmain_while.cond17
.Lmain_while.cond17:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #8
	ldr w9, [x17]
	cmp w8,w9
	b.ge .Lmain_while.end19
	b .Lmain_while.body18
.Lmain_while.body18:
	sub x17, x29, #24
	ldr x9, [x17]
	sub x17, x29, #56
	ldr w8, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lmain_while.cond20
.Lmain_while.cond20:
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #8
	ldr w9, [x17]
	cmp w8,w9
	b.ge .Lmain_while.end22
	b .Lmain_while.body21
.Lmain_while.body21:
	bl getint
	sub x17, x29, #120
	str w0, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	movz w9, #1024
	mul w8,w8,w9
	sub x17, x29, #136
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #48
	ldr x9, [x17]
	sub x17, x29, #136
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #144
	str x8, [x17]
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #152
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #144
	ldr x9, [x17]
	sub x17, x29, #152
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #160
	str x8, [x17]
	sub x17, x29, #160
	ldr x9, [x17]
	sub x17, x29, #120
	ldr w8, [x17]
	str w8, [x9]
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #24
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lmain_while.cond20
.Lmain_while.end22:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #16
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lmain_while.cond17
.Lmain_while.end19:
	movz w8, #0
	sub x17, x29, #16
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	movz w8, #0
	sub x17, x29, #24
	ldr x9, [x17]
	str w8, [x9]
	adrp x8, B
	add x8,x8,:lo12:B
	sub x17, x29, #216
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #224
	str w8, [x17]
	mov w14,w8
	movz w8, #1024
	sub x17, x29, #232
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #240
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #248
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lmain_while.cond23
.Lmain_while.cond23:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #8
	ldr w9, [x17]
	cmp w8,w9
	b.ge .Lmain_while.end25
	b .Lmain_while.body24
.Lmain_while.body24:
	sub x17, x29, #24
	ldr x9, [x17]
	sub x17, x29, #224
	ldr w8, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lmain_while.cond26
.Lmain_while.cond26:
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #8
	ldr w9, [x17]
	cmp w8,w9
	b.ge .Lmain_while.end28
	b .Lmain_while.body27
.Lmain_while.body27:
	bl getint
	sub x17, x29, #288
	str w0, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	movz w9, #1024
	mul w8,w8,w9
	sub x17, x29, #304
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #216
	ldr x9, [x17]
	sub x17, x29, #304
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #312
	str x8, [x17]
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #320
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #312
	ldr x9, [x17]
	sub x17, x29, #320
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #328
	str x8, [x17]
	sub x17, x29, #328
	ldr x9, [x17]
	sub x17, x29, #288
	ldr w8, [x17]
	str w8, [x9]
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #24
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lmain_while.cond26
.Lmain_while.end28:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #16
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lmain_while.cond23
.Lmain_while.end25:
	bl starttime
	sub x17, x29, #368
	str w0, [x17]
	movz w8, #0
	sub x17, x29, #16
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	adrp x8, A
	add x8,x8,:lo12:A
	sub x17, x29, #384
	str x8, [x17]
	adrp x8, B
	add x8,x8,:lo12:B
	sub x17, x29, #392
	str x8, [x17]
	adrp x8, C
	add x8,x8,:lo12:C
	sub x17, x29, #400
	str x8, [x17]
	adrp x8, A
	add x8,x8,:lo12:A
	sub x17, x29, #408
	str x8, [x17]
	adrp x8, C
	add x8,x8,:lo12:C
	sub x17, x29, #416
	str x8, [x17]
	adrp x8, B
	add x8,x8,:lo12:B
	sub x17, x29, #424
	str x8, [x17]
	movz w8, #1
	sub x17, x29, #432
	str w8, [x17]
	mov w14,w8
	b .Lmain_while.cond29
.Lmain_while.cond29:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #440
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#5
	b.ge .Lmain_while.end31
	b .Lmain_while.body30
.Lmain_while.body30:
	sub x17, x29, #8
	ldr w0, [x17]
	sub x17, x29, #384
	ldr x1, [x17]
	sub x17, x29, #392
	ldr x2, [x17]
	sub x17, x29, #400
	ldr x3, [x17]
	bl mm
	sub x17, x29, #464
	str w0, [x17]
	sub x17, x29, #8
	ldr w0, [x17]
	sub x17, x29, #408
	ldr x1, [x17]
	sub x17, x29, #416
	ldr x2, [x17]
	sub x17, x29, #424
	ldr x3, [x17]
	bl mm
	sub x17, x29, #472
	str w0, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #16
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lmain_while.cond29
.Lmain_while.end31:
	sub x8, x29, #760
	sub x17, x29, #496
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #496
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	movz w8, #0
	sub x17, x29, #16
	ldr x9, [x17]
	str w8, [x9]
	adrp x8, B
	add x8,x8,:lo12:B
	sub x17, x29, #520
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #528
	str w8, [x17]
	mov w14,w8
	movz w8, #1024
	sub x17, x29, #536
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #544
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #552
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lmain_while.cond32
.Lmain_while.cond32:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #8
	ldr w9, [x17]
	cmp w8,w9
	b.ge .Lmain_while.end34
	b .Lmain_while.body33
.Lmain_while.body33:
	sub x17, x29, #24
	ldr x9, [x17]
	sub x17, x29, #528
	ldr w8, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lmain_while.cond35
.Lmain_while.cond35:
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #8
	ldr w9, [x17]
	cmp w8,w9
	b.ge .Lmain_while.end37
	b .Lmain_while.body36
.Lmain_while.body36:
	sub x17, x29, #496
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #592
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	movz w9, #1024
	mul w8,w8,w9
	sub x17, x29, #608
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #520
	ldr x9, [x17]
	sub x17, x29, #608
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #616
	str x8, [x17]
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #624
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #616
	ldr x9, [x17]
	sub x17, x29, #624
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #632
	str x8, [x17]
	sub x17, x29, #632
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #640
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #592
	ldr w8, [x17]
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #496
	ldr x9, [x17]
	str w8, [x9]
	mov w8,w12
	add w8,w8,#1
	sub x17, x29, #24
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lmain_while.cond35
.Lmain_while.end37:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #16
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lmain_while.cond32
.Lmain_while.end34:
	bl stoptime
	sub x17, x29, #688
	str w0, [x17]
	sub x17, x29, #496
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #696
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #696
	ldr w0, [x17]
	bl putint
	sub x17, x29, #704
	str w0, [x17]
	movz w8, #10
	sub x17, x29, #712
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #712
	ldr w0, [x17]
	bl putch
	sub x17, x29, #720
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
