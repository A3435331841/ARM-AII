	.arch armv8-a

	.data
	.global V
	.align 2
V:
	.word 4
	.data
	.global space
	.align 2
space:
	.word 32
	.data
	.global LF
	.align 2
LF:
	.word 10
	.text
	.global getint,getch,getfloat,getarray,getfarray
	.global putint,putch,putfloat,putarray,putfarray,putf
	.global starttime,stoptime

	.global printSolution
	.type printSolution, %function
printSolution:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #144
.LprintSolution_entry:
	sub x8, x29, #144
	sub x17, x29, #8
	str x8, [x17]
	str x0, [x8]
	sub x17, x29, #8
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #16
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #24
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #16
	ldr x8, [x17]
	sub x17, x29, #32
	str x8, [x17]
	movz w8, #32
	sub x17, x29, #40
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #1
	sub x17, x29, #48
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	movz w8, #0
	sub x17, x29, #56
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .LprintSolution_while.cond0
.LprintSolution_while.cond0:
	sub x17, x29, #56
	ldr w8, [x17]
	cmp w8,#4
	b.ge .LprintSolution_while.end2
	b .LprintSolution_while.body1
.LprintSolution_while.body1:
	sub x17, x29, #32
	ldr x9, [x17]
	sub x17, x29, #56
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #80
	str x8, [x17]
	sub x17, x29, #80
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #88
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #88
	ldr w0, [x17]
	bl putint
	sub x17, x29, #96
	str w0, [x17]
	sub x17, x29, #40
	ldr w0, [x17]
	bl putch
	sub x17, x29, #104
	str w0, [x17]
	sub x17, x29, #56
	ldr w8, [x17]
	add w8,w8,#1
	sub x17, x29, #112
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	sub x17, x29, #56
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .LprintSolution_while.cond0
.LprintSolution_while.end2:
	movz w8, #10
	sub x17, x29, #120
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #120
	ldr w0, [x17]
	bl putch
	sub x17, x29, #128
	str w0, [x17]
	b .printSolution_exit
.printSolution_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret

	.global printMessage
	.type printMessage, %function
printMessage:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #160
.LprintMessage_entry:
	movz w8, #78
	sub x17, x29, #8
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #8
	ldr w0, [x17]
	bl putch
	sub x17, x29, #16
	str w0, [x17]
	movz w8, #111
	sub x17, x29, #24
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #24
	ldr w0, [x17]
	bl putch
	sub x17, x29, #32
	str w0, [x17]
	movz w8, #116
	sub x17, x29, #40
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #40
	ldr w0, [x17]
	bl putch
	sub x17, x29, #48
	str w0, [x17]
	movz w8, #32
	sub x17, x29, #56
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #56
	ldr w0, [x17]
	bl putch
	sub x17, x29, #64
	str w0, [x17]
	movz w8, #101
	sub x17, x29, #72
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #72
	ldr w0, [x17]
	bl putch
	sub x17, x29, #80
	str w0, [x17]
	movz w8, #120
	sub x17, x29, #88
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #88
	ldr w0, [x17]
	bl putch
	sub x17, x29, #96
	str w0, [x17]
	movz w8, #105
	sub x17, x29, #104
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #104
	ldr w0, [x17]
	bl putch
	sub x17, x29, #112
	str w0, [x17]
	movz w8, #115
	sub x17, x29, #120
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #120
	ldr w0, [x17]
	bl putch
	sub x17, x29, #128
	str w0, [x17]
	movz w8, #116
	sub x17, x29, #136
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #136
	ldr w0, [x17]
	bl putch
	sub x17, x29, #144
	str w0, [x17]
	b .printMessage_exit
.printMessage_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret

	.global isSafe
	.type isSafe, %function
isSafe:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #336
.LisSafe_entry:
	sub x8, x29, #312
	sub x17, x29, #8
	str x8, [x17]
	str x0, [x8]
	sub x8, x29, #320
	sub x17, x29, #16
	str x8, [x17]
	str x1, [x8]
	sub x8, x29, #328
	sub x17, x29, #24
	str x8, [x17]
	sub x17, x29, #8
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #32
	str x8, [x17]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #40
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #24
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	movz w8, #1
	sub x17, x29, #56
	str w8, [x17]
	mov w14,w8
	movz w8, #4
	sub x17, x29, #64
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #32
	ldr x8, [x17]
	sub x17, x29, #72
	str x8, [x17]
	movz w8, #4
	sub x17, x29, #80
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #40
	ldr x8, [x17]
	sub x17, x29, #88
	str x8, [x17]
	sub x17, x29, #40
	ldr x8, [x17]
	sub x17, x29, #96
	str x8, [x17]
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
	b .LisSafe_while.cond3
.LisSafe_while.cond3:
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #120
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#4
	b.ge .LisSafe_while.end5
	b .LisSafe_while.body4
.LisSafe_while.body4:
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #152
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	sub x17, x29, #160
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .LisSafe_while.cond6
.LisSafe_while.cond6:
	sub x17, x29, #160
	ldr w8, [x17]
	cmp w8,#4
	b.ge .LisSafe_while.end8
	b .LisSafe_while.body7
.LisSafe_while.body7:
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	movz w9, #4
	mul w8,w8,w9
	sub x17, x29, #184
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #72
	ldr x9, [x17]
	sub x17, x29, #184
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #192
	str x8, [x17]
	sub x17, x29, #192
	ldr x9, [x17]
	sub x17, x29, #160
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #200
	str x8, [x17]
	sub x17, x29, #200
	ldr x9, [x17]
	ldr w8, [x9]
	cmp w8,#0
	b.eq .LisSafe_if.end10
	b .LisSafe_and.mid11
.LisSafe_and.mid11:
	sub x17, x29, #88
	ldr x9, [x17]
	sub x17, x29, #160
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #216
	str x8, [x17]
	sub x17, x29, #216
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #224
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #232
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #96
	ldr x9, [x17]
	sub x17, x29, #232
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #240
	str x8, [x17]
	sub x17, x29, #240
	ldr x9, [x17]
	ldr w8, [x9]
	sub x17, x29, #248
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #224
	ldr w8, [x17]
	mov w9,w14
	cmp w8,w9
	b.ne .LisSafe_if.end10
	b .LisSafe_if.then9
.LisSafe_if.then9:
	movz w8, #0
	mov w0,w8
	b .isSafe_exit
.LisSafe_if.end10:
	sub x17, x29, #160
	ldr w8, [x17]
	add w8,w8,#1
	sub x17, x29, #272
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	sub x17, x29, #160
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .LisSafe_while.cond6
.LisSafe_while.end8:
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #24
	ldr x9, [x17]
	str w8, [x9]
	mov w12,w8
	b .LisSafe_while.cond3
.LisSafe_while.end5:
	movz w8, #1
	mov w0,w8
	b .isSafe_exit
.isSafe_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret

	.global graphColoring
	.type graphColoring, %function
graphColoring:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #320
.LgraphColoring_entry:
	sub x8, x29, #296
	sub x17, x29, #8
	str x8, [x17]
	str x0, [x8]
	sub x8, x29, #304
	sub x17, x29, #16
	str x8, [x17]
	str w1, [x8]
	sub x8, x29, #312
	sub x17, x29, #24
	str x8, [x17]
	str w2, [x8]
	sub x8, x29, #320
	sub x17, x29, #32
	str x8, [x17]
	str x3, [x8]
	sub x17, x29, #8
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #40
	str x8, [x17]
	sub x17, x29, #32
	ldr x9, [x17]
	ldr x8, [x9]
	sub x17, x29, #48
	str x8, [x17]
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #56
	str w8, [x17]
	mov w14,w8
	mov w8,w14
	cmp w8,#4
	b.ne .LgraphColoring_if.end13
	b .LgraphColoring_if.then12
.LgraphColoring_if.then12:
	sub x17, x29, #40
	ldr x0, [x17]
	sub x17, x29, #48
	ldr x1, [x17]
	bl isSafe
	sub x17, x29, #80
	str w0, [x17]
	sub x17, x29, #80
	ldr w8, [x17]
	cmp w8,#0
	b.eq .LgraphColoring_if.end15
	b .LgraphColoring_if.then14
.LgraphColoring_if.then14:
	sub x17, x29, #48
	ldr x0, [x17]
	bl printSolution
	sub x17, x29, #88
	str w0, [x17]
	movz w8, #1
	mov w0,w8
	b .graphColoring_exit
.LgraphColoring_if.end15:
	movz w8, #0
	mov w0,w8
	b .graphColoring_exit
.LgraphColoring_if.end13:
	movz w8, #1
	sub x17, x29, #112
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #48
	ldr x8, [x17]
	sub x17, x29, #120
	str x8, [x17]
	sub x17, x29, #40
	ldr x8, [x17]
	sub x17, x29, #128
	str x8, [x17]
	movz w8, #1
	sub x17, x29, #136
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #48
	ldr x8, [x17]
	sub x17, x29, #144
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #152
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #48
	ldr x8, [x17]
	sub x17, x29, #160
	str x8, [x17]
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
	b .LgraphColoring_while.cond16
.LgraphColoring_while.cond16:
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #184
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #176
	ldr w8, [x17]
	mov w9,w14
	cmp w8,w9
	b.gt .LgraphColoring_while.end18
	b .LgraphColoring_while.body17
.LgraphColoring_while.body17:
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #200
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #120
	ldr x9, [x17]
	sub x17, x29, #200
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #208
	str x8, [x17]
	sub x17, x29, #208
	ldr x9, [x17]
	sub x17, x29, #176
	ldr w8, [x17]
	str w8, [x9]
	sub x17, x29, #16
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #216
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	add w8,w8,#1
	sub x17, x29, #232
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #128
	ldr x0, [x17]
	sub x17, x29, #216
	ldr w1, [x17]
	sub x17, x29, #232
	ldr w2, [x17]
	sub x17, x29, #144
	ldr x3, [x17]
	bl graphColoring
	sub x17, x29, #240
	str w0, [x17]
	sub x17, x29, #240
	ldr w8, [x17]
	cmp w8,#0
	b.eq .LgraphColoring_if.end20
	b .LgraphColoring_if.then19
.LgraphColoring_if.then19:
	movz w8, #1
	mov w0,w8
	b .graphColoring_exit
.LgraphColoring_if.end20:
	sub x17, x29, #24
	ldr x9, [x17]
	ldr w8, [x9]
	mov w12,w8
	sub x17, x29, #256
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #160
	ldr x9, [x17]
	sub x17, x29, #256
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #264
	str x8, [x17]
	sub x17, x29, #264
	ldr x9, [x17]
	sub x17, x29, #152
	ldr w8, [x17]
	str w8, [x9]
	sub x17, x29, #176
	ldr w8, [x17]
	add w8,w8,#1
	sub x17, x29, #272
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	mov w8,w14
	sub x17, x29, #176
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	b .LgraphColoring_while.cond16
.LgraphColoring_while.end18:
	movz w8, #0
	mov w0,w8
	b .graphColoring_exit
.graphColoring_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret

	.global main
	.type main, %function
main:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #544
.Lmain_entry:
	sub x8, x29, #528
	sub x17, x29, #8
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #16
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	sub x17, x29, #16
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #24
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #24
	ldr x9, [x17]
	str w8, [x9]
	movz w8, #1
	sub x17, x29, #40
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	sub x17, x29, #40
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #48
	str x8, [x17]
	movz w8, #1
	sub x17, x29, #48
	ldr x9, [x17]
	str w8, [x9]
	movz w8, #2
	sub x17, x29, #64
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	sub x17, x29, #64
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #72
	str x8, [x17]
	movz w8, #1
	sub x17, x29, #72
	ldr x9, [x17]
	str w8, [x9]
	movz w8, #3
	sub x17, x29, #88
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	sub x17, x29, #88
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #96
	str x8, [x17]
	movz w8, #1
	sub x17, x29, #96
	ldr x9, [x17]
	str w8, [x9]
	movz w8, #4
	sub x17, x29, #112
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	sub x17, x29, #112
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #120
	str x8, [x17]
	movz w8, #1
	sub x17, x29, #120
	ldr x9, [x17]
	str w8, [x9]
	movz w8, #5
	sub x17, x29, #136
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	sub x17, x29, #136
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #144
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #144
	ldr x9, [x17]
	str w8, [x9]
	movz w8, #6
	sub x17, x29, #160
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	sub x17, x29, #160
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #168
	str x8, [x17]
	movz w8, #1
	sub x17, x29, #168
	ldr x9, [x17]
	str w8, [x9]
	movz w8, #7
	sub x17, x29, #184
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	sub x17, x29, #184
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #192
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #192
	ldr x9, [x17]
	str w8, [x9]
	movz w8, #8
	sub x17, x29, #208
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	sub x17, x29, #208
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #216
	str x8, [x17]
	movz w8, #1
	sub x17, x29, #216
	ldr x9, [x17]
	str w8, [x9]
	movz w8, #9
	sub x17, x29, #232
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	sub x17, x29, #232
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #240
	str x8, [x17]
	movz w8, #1
	sub x17, x29, #240
	ldr x9, [x17]
	str w8, [x9]
	movz w8, #10
	sub x17, x29, #256
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	sub x17, x29, #256
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #264
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #264
	ldr x9, [x17]
	str w8, [x9]
	movz w8, #11
	sub x17, x29, #280
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	sub x17, x29, #280
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #288
	str x8, [x17]
	movz w8, #1
	sub x17, x29, #288
	ldr x9, [x17]
	str w8, [x9]
	movz w8, #12
	sub x17, x29, #304
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	sub x17, x29, #304
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #312
	str x8, [x17]
	movz w8, #1
	sub x17, x29, #312
	ldr x9, [x17]
	str w8, [x9]
	movz w8, #13
	sub x17, x29, #328
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	sub x17, x29, #328
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #336
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #336
	ldr x9, [x17]
	str w8, [x9]
	movz w8, #14
	sub x17, x29, #352
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	sub x17, x29, #352
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #360
	str x8, [x17]
	movz w8, #1
	sub x17, x29, #360
	ldr x9, [x17]
	str w8, [x9]
	movz w8, #15
	sub x17, x29, #376
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x17, x29, #8
	ldr x9, [x17]
	sub x17, x29, #376
	ldr w10, [x17]
	lsl w10, w10, #2
	add x8, x9, x10
	sub x17, x29, #384
	str x8, [x17]
	movz w8, #0
	sub x17, x29, #384
	ldr x9, [x17]
	str w8, [x9]
	movz w8, #3
	sub x17, x29, #400
	str w8, [x17]
	mov w15,w14
	mov w14,w8
	sub x8, x29, #544
	sub x17, x29, #408
	str x8, [x17]
	sub x17, x29, #408
	ldr x0, [x17]
	mov w1, #0
	movz x2, #16
	bl memset
	b .Lmain_while.end23
.Lmain_while.end23:
	movz w8, #0
	sub x17, x29, #416
	str w8, [x17]
	mov w14,w8
	sub x17, x29, #8
	ldr x0, [x17]
	sub x17, x29, #400
	ldr w1, [x17]
	sub x17, x29, #416
	ldr w2, [x17]
	sub x17, x29, #408
	ldr x3, [x17]
	bl graphColoring
	sub x17, x29, #424
	str w0, [x17]
	sub x17, x29, #424
	ldr w8, [x17]
	cmp w8,#0
	b.ne .Lmain_if.end25
	b .Lmain_if.then24
.Lmain_if.then24:
	bl printMessage
	sub x17, x29, #448
	str w0, [x17]
	b .Lmain_if.end25
.Lmain_if.end25:
	movz w8, #0
	mov w0,w8
	b .main_exit
.main_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret
	.ident "SysY2022 Compiler"
	.section .note.GNU-stack,"",@progbits
