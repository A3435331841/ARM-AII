	.arch armv8-a

	.comm x, 864000000, 8
	.comm y, 864000000, 8
	.text
	.global getint,getch,getfloat,getarray,getfarray
	.global putint,putch,putfloat,putarray,putfarray,putf
	.global starttime,stoptime

	.global main
	.type main, %function
main:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #1888
.Lmain_entry:
	sub x8, x29, #1872
	sub x17, x29, #8
	str x8, [x17]
	sub x8, x29, #1880
	sub x17, x29, #16
	str x8, [x17]
	sub x8, x29, #1888
	sub x17, x29, #24
	str x8, [x17]
	bl getint
	sub x17, x29, #32
	str w0, [x17]
	bl getint
	sub x17, x29, #40
	str w0, [x17]
	bl starttime
	sub x17, x29, #48
	str w0, [x17]
	movz w8, #0
	sub x17, x29, #8
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	movz w8, #0
	sub x17, x29, #16
	ldr x9, [x17]
	str w8, [x9]
	movz w8, #0
	sub x17, x29, #24
	ldr x9, [x17]
	str w8, [x9]
	adrp x8, x
	add x8,x8,:lo12:x
	sub x17, x29, #80
	str x8, [x17]
	adrp x8, y
	add x8,x8,:lo12:y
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
	movz w8, #32320
	movk w8, #5, lsl #16
	sub x17, x29, #128
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #600
	sub x17, x29, #136
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
	sub x17, x29, #144
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #32320
	movk w8, #5, lsl #16
	sub x17, x29, #152
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #600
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
	movz w8, #1
	sub x17, x29, #184
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lmain_while.cond0
.Lmain_while.cond0:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #32
	ldr w9, [x17]
	cmp w8,w9
	b.ge .Lmain_while.end2
	b .Lmain_while.body1
.Lmain_while.body1:
	sub x17, x29, #16
	ldr x9, [x17]
	sub x17, x29, #96
	ldr w8, [x17]
	str w8, [x9]
	mov w12,w8
	sub x17, x29, #24
	ldr x9, [x17]
	sub x17, x29, #104
	ldr w8, [x17]
	str w8, [x9]
	b .Lmain_while.cond3
.Lmain_while.cond3:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #32
	ldr w9, [x17]
	cmp w8,w9
	b.ge .Lmain_while.end5
	b .Lmain_while.body4
.Lmain_while.body4:
	sub x17, x29, #24
	ldr x9, [x17]
	sub x17, x29, #112
	ldr w8, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lmain_while.cond6
.Lmain_while.cond6:
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #32
	ldr w9, [x17]
	cmp w8,w9
	b.ge .Lmain_while.end8
	b .Lmain_while.body7
.Lmain_while.body7:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	movz w9, #32320
	movk w9, #5, lsl #16
	mul w8,w8,w9
	sub x17, x29, #248
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #80
	ldr x9, [x17]
	sub x17, x29, #248
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #256
	str x8, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	movz w9, #600
	mul w8,w8,w9
	sub x17, x29, #272
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #256
	ldr x9, [x17]
	sub x17, x29, #272
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #280
	str x8, [x17]
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #288
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #280
	ldr x9, [x17]
	sub x17, x29, #288
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #296
	str x8, [x17]
	sub x17, x29, #296
	ldr x9, [x17]
	sub x17, x29, #120
	ldr w8, [x17]
	str w8, [x9]
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	movz w9, #32320
	movk w9, #5, lsl #16
	mul w8,w8,w9
	sub x17, x29, #312
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #88
	ldr x9, [x17]
	sub x17, x29, #312
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #320
	str x8, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	movz w9, #600
	mul w8,w8,w9
	sub x17, x29, #336
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #320
	ldr x9, [x17]
	sub x17, x29, #336
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #344
	str x8, [x17]
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #352
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #344
	ldr x9, [x17]
	sub x17, x29, #352
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #360
	str x8, [x17]
	sub x17, x29, #360
	ldr x9, [x17]
	sub x17, x29, #144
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
	b .Lmain_while.cond6
.Lmain_while.end8:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #16
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lmain_while.cond3
.Lmain_while.end5:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #8
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lmain_while.cond0
.Lmain_while.end2:
	movz w8, #1
	sub x17, x29, #8
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	movz w8, #1
	sub x17, x29, #16
	ldr x9, [x17]
	str w8, [x9]
	movz w8, #1
	sub x17, x29, #24
	ldr x9, [x17]
	str w8, [x9]
	adrp x8, x
	add x8,x8,:lo12:x
	sub x17, x29, #440
	str x8, [x17]
	adrp x8, x
	add x8,x8,:lo12:x
	sub x17, x29, #448
	str x8, [x17]
	adrp x8, x
	add x8,x8,:lo12:x
	sub x17, x29, #456
	str x8, [x17]
	adrp x8, x
	add x8,x8,:lo12:x
	sub x17, x29, #464
	str x8, [x17]
	adrp x8, x
	add x8,x8,:lo12:x
	sub x17, x29, #472
	str x8, [x17]
	adrp x8, x
	add x8,x8,:lo12:x
	sub x17, x29, #480
	str x8, [x17]
	adrp x8, x
	add x8,x8,:lo12:x
	sub x17, x29, #488
	str x8, [x17]
	adrp x8, x
	add x8,x8,:lo12:x
	sub x17, x29, #496
	str x8, [x17]
	movz w8, #1
	sub x17, x29, #504
	str w8, [x17]
	mov w14,w8
	movz w8, #1
	sub x17, x29, #512
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #32
	ldr w8, [x17]
	sub w8,w8,#1
	sub x17, x29, #528
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #536
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #32
	ldr w8, [x17]
	sub w8,w8,#1
	sub x17, x29, #552
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #560
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #32320
	movk w8, #5, lsl #16
	sub x17, x29, #568
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #600
	sub x17, x29, #576
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #584
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #32320
	movk w8, #5, lsl #16
	sub x17, x29, #592
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #600
	sub x17, x29, #600
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #32320
	movk w8, #5, lsl #16
	sub x17, x29, #608
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #616
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #600
	sub x17, x29, #624
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #32320
	movk w8, #5, lsl #16
	sub x17, x29, #632
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #640
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #600
	sub x17, x29, #648
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #32320
	movk w8, #5, lsl #16
	sub x17, x29, #656
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #600
	sub x17, x29, #664
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #672
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #32320
	movk w8, #5, lsl #16
	sub x17, x29, #680
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #600
	sub x17, x29, #688
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #696
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #704
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #32320
	movk w8, #5, lsl #16
	sub x17, x29, #712
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #720
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #600
	sub x17, x29, #728
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #736
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #32320
	movk w8, #5, lsl #16
	sub x17, x29, #744
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #600
	sub x17, x29, #752
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #760
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #768
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #776
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .Lmain_while.cond9
.Lmain_while.cond9:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #784
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #32
	ldr w8, [x17]
	sub w8,w8,#1
	sub x17, x29, #800
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	mov w9,w14
	cmp w8,w9
	b.ge .Lmain_while.end11
	b .Lmain_while.body10
.Lmain_while.body10:
	sub x17, x29, #16
	ldr x9, [x17]
	sub x17, x29, #504
	ldr w8, [x17]
	str w8, [x9]
	mov w12,w8
	sub x17, x29, #24
	ldr x9, [x17]
	sub x17, x29, #512
	ldr w8, [x17]
	str w8, [x9]
	b .Lmain_while.cond12
.Lmain_while.cond12:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #528
	ldr w9, [x17]
	cmp w8,w9
	b.ge .Lmain_while.end14
	b .Lmain_while.body13
.Lmain_while.body13:
	sub x17, x29, #24
	ldr x9, [x17]
	sub x17, x29, #536
	ldr w8, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lmain_while.cond15
.Lmain_while.cond15:
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #552
	ldr w9, [x17]
	cmp w8,w9
	b.ge .Lmain_while.end17
	b .Lmain_while.body16
.Lmain_while.body16:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub w8,w8,#1
	sub x17, x29, #856
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	movz w9, #32320
	movk w9, #5, lsl #16
	mul w8,w8,w9
	sub x17, x29, #864
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #440
	ldr x9, [x17]
	sub x17, x29, #864
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #872
	str x8, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	movz w9, #600
	mul w8,w8,w9
	sub x17, x29, #888
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #872
	ldr x9, [x17]
	sub x17, x29, #888
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #896
	str x8, [x17]
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #904
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #896
	ldr x9, [x17]
	sub x17, x29, #904
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #912
	str x8, [x17]
	sub x17, x29, #912
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #920
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #936
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	movz w9, #32320
	movk w9, #5, lsl #16
	mul w8,w8,w9
	sub x17, x29, #944
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #448
	ldr x9, [x17]
	sub x17, x29, #944
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #952
	str x8, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	movz w9, #600
	mul w8,w8,w9
	sub x17, x29, #968
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #952
	ldr x9, [x17]
	sub x17, x29, #968
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #976
	str x8, [x17]
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #984
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #976
	ldr x9, [x17]
	sub x17, x29, #984
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #992
	str x8, [x17]
	sub x17, x29, #992
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #1000
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #920
	ldr w8, [x17]
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #1008
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	movz w9, #32320
	movk w9, #5, lsl #16
	mul w8,w8,w9
	sub x17, x29, #1024
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #456
	ldr x9, [x17]
	sub x17, x29, #1024
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #1032
	str x8, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub w8,w8,#1
	sub x17, x29, #1048
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	movz w9, #600
	mul w8,w8,w9
	sub x17, x29, #1056
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #1032
	ldr x9, [x17]
	sub x17, x29, #1056
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #1064
	str x8, [x17]
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #1072
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #1064
	ldr x9, [x17]
	sub x17, x29, #1072
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #1080
	str x8, [x17]
	sub x17, x29, #1080
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #1088
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #1008
	ldr w8, [x17]
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #1096
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	movz w9, #32320
	movk w9, #5, lsl #16
	mul w8,w8,w9
	sub x17, x29, #1112
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #464
	ldr x9, [x17]
	sub x17, x29, #1112
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #1120
	str x8, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #1136
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	movz w9, #600
	mul w8,w8,w9
	sub x17, x29, #1144
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #1120
	ldr x9, [x17]
	sub x17, x29, #1144
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #1152
	str x8, [x17]
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #1160
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #1152
	ldr x9, [x17]
	sub x17, x29, #1160
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #1168
	str x8, [x17]
	sub x17, x29, #1168
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #1176
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #1096
	ldr w8, [x17]
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #1184
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	movz w9, #32320
	movk w9, #5, lsl #16
	mul w8,w8,w9
	sub x17, x29, #1200
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #472
	ldr x9, [x17]
	sub x17, x29, #1200
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #1208
	str x8, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	movz w9, #600
	mul w8,w8,w9
	sub x17, x29, #1224
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #1208
	ldr x9, [x17]
	sub x17, x29, #1224
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #1232
	str x8, [x17]
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub w8,w8,#1
	sub x17, x29, #1248
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #1232
	ldr x9, [x17]
	sub x17, x29, #1248
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #1256
	str x8, [x17]
	sub x17, x29, #1256
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #1264
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #1184
	ldr w8, [x17]
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #1272
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	movz w9, #32320
	movk w9, #5, lsl #16
	mul w8,w8,w9
	sub x17, x29, #1288
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #480
	ldr x9, [x17]
	sub x17, x29, #1288
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #1296
	str x8, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	movz w9, #600
	mul w8,w8,w9
	sub x17, x29, #1312
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #1296
	ldr x9, [x17]
	sub x17, x29, #1312
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #1320
	str x8, [x17]
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #1336
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #1320
	ldr x9, [x17]
	sub x17, x29, #1336
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #1344
	str x8, [x17]
	sub x17, x29, #1344
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #1352
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #1272
	ldr w8, [x17]
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #1360
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub w8,w8,#1
	sub x17, x29, #1376
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	movz w9, #32320
	movk w9, #5, lsl #16
	mul w8,w8,w9
	sub x17, x29, #1384
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #488
	ldr x9, [x17]
	sub x17, x29, #1384
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #1392
	str x8, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub w8,w8,#1
	sub x17, x29, #1408
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	movz w9, #600
	mul w8,w8,w9
	sub x17, x29, #1416
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #1392
	ldr x9, [x17]
	sub x17, x29, #1416
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #1424
	str x8, [x17]
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub w8,w8,#1
	sub x17, x29, #1440
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #1424
	ldr x9, [x17]
	sub x17, x29, #1440
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #1448
	str x8, [x17]
	sub x17, x29, #1448
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #1456
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #1360
	ldr w8, [x17]
	mov w9,w14
	add w8,w8,w9
	sub x17, x29, #1464
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	sub x17, x29, #40
	ldr w9, [x17]
	sdiv w8,w8,w9
	sub x17, x29, #1472
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	movz w9, #32320
	movk w9, #5, lsl #16
	mul w8,w8,w9
	sub x17, x29, #1488
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #496
	ldr x9, [x17]
	sub x17, x29, #1488
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #1496
	str x8, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	movz w9, #600
	mul w8,w8,w9
	sub x17, x29, #1512
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #1496
	ldr x9, [x17]
	sub x17, x29, #1512
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #1520
	str x8, [x17]
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #1528
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #1520
	ldr x9, [x17]
	sub x17, x29, #1528
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #1536
	str x8, [x17]
	sub x17, x29, #1536
	ldr x9, [x17]
	sub x17, x29, #1472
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
	b .Lmain_while.cond15
.Lmain_while.end17:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #16
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lmain_while.cond12
.Lmain_while.end14:
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #8
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .Lmain_while.cond9
.Lmain_while.end11:
	bl stoptime
	sub x17, x29, #1592
	str w0, [x17]
	adrp x8, x
	add x8,x8,:lo12:x
	sub x17, x29, #1600
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #1608
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #1600
	ldr x9, [x17]
	sub x17, x29, #1608
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #1616
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #1624
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #1616
	ldr x9, [x17]
	sub x17, x29, #1624
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #1632
	str x8, [x17]
	sub x17, x29, #32
	ldr w0, [x17]
	sub x17, x29, #1632
	ldr x1, [x17]
	bl putarray
	sub x17, x29, #1640
	str w0, [x17]
	adrp x8, x
	add x8,x8,:lo12:x
	sub x17, x29, #1648
	str x8, [x17]
	sub x17, x29, #32
	ldr w8, [x17]
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#1
	sub x17, x29, #1664
	str w8, [x17]
	mov w14,w8
	movz w8, #32320
	movk w8, #5, lsl #16
	sub x17, x29, #1672
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	movz w9, #32320
	movk w9, #5, lsl #16
	mul w8,w8,w9
	sub x17, x29, #1680
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #1648
	ldr x9, [x17]
	sub x17, x29, #1680
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #1688
	str x8, [x17]
	sub x17, x29, #32
	ldr w8, [x17]
	cmp w8,#0
	movz w10, #1
	add w10,w8,w10
	csel w8,w10,w8,lt
	asr w8,w8,#1
	sub x17, x29, #1704
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #600
	sub x17, x29, #1712
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	movz w9, #600
	mul w8,w8,w9
	sub x17, x29, #1720
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #1688
	ldr x9, [x17]
	sub x17, x29, #1720
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #1728
	str x8, [x17]
	sub x17, x29, #32
	ldr w0, [x17]
	sub x17, x29, #1728
	ldr x1, [x17]
	bl putarray
	sub x17, x29, #1736
	str w0, [x17]
	adrp x8, x
	add x8,x8,:lo12:x
	sub x17, x29, #1744
	str x8, [x17]
	sub x17, x29, #8
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #1752
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	sub w8,w8,#1
	sub x17, x29, #1768
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #32320
	movk w8, #5, lsl #16
	sub x17, x29, #1776
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	movz w9, #32320
	movk w9, #5, lsl #16
	mul w8,w8,w9
	sub x17, x29, #1784
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #1744
	ldr x9, [x17]
	sub x17, x29, #1784
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #1792
	str x8, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #1800
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	sub w8,w8,#1
	sub x17, x29, #1816
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #600
	sub x17, x29, #1824
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w15
	movz w9, #600
	mul w8,w8,w9
	sub x17, x29, #1832
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #1792
	ldr x9, [x17]
	sub x17, x29, #1832
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #1840
	str x8, [x17]
	sub x17, x29, #32
	ldr w0, [x17]
	sub x17, x29, #1840
	ldr x1, [x17]
	bl putarray
	sub x17, x29, #1848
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
