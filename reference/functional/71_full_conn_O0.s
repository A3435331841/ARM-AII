	.arch armv8-a
	.file	"71_full_conn.cpp"
	.text
	.align	2
	.global	_Z8relu_regi
	.type	_Z8relu_regi, %function
_Z8relu_regi:
.LFB0:
	.cfi_startproc
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, 12]
	ldr	w0, [sp, 12]
	cmp	w0, 127
	ble	.L2
	mov	w0, 127
	b	.L3
.L2:
	ldr	w0, [sp, 12]
	cmp	w0, 0
	bge	.L4
	mov	w0, 0
	b	.L3
.L4:
	ldr	w0, [sp, 12]
.L3:
	add	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z8relu_regi, .-_Z8relu_regi
	.align	2
	.global	_Z5modelPA5_i
	.type	_Z5modelPA5_i, %function
_Z5modelPA5_i:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	str	x19, [sp, 16]
	.cfi_offset 19, -32
	str	x0, [sp, 40]
	ldr	x0, [sp, 40]
	ldr	w1, [x0]
	mov	w0, 85
	mul	w1, w1, w0
	ldr	x0, [sp, 40]
	ldr	w2, [x0, 4]
	mov	w0, 23
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	ldr	w2, [x0, 8]
	mov	w0, -82
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	ldr	w2, [x0, 12]
	mov	w0, -103
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	ldr	w2, [x0, 16]
	mov	w0, -123
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w0, [x0]
	lsl	w0, w0, 6
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w1, [x0, 4]
	mov	w0, w1
	lsl	w1, w1, 4
	sub	w0, w0, w1
	lsl	w0, w0, 3
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w2, [x0, 8]
	mov	w0, 50
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w2, [x0, 12]
	mov	w0, -59
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w2, [x0, 16]
	mov	w0, 47
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0]
	mov	w0, -111
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0, 4]
	mov	w0, -67
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0, 8]
	mov	w0, -106
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0, 12]
	mov	w0, -75
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0, 16]
	mov	w0, -102
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w1, [x0]
	mov	w0, w1
	lsl	w0, w0, 4
	add	w0, w0, w1
	lsl	w0, w0, 1
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0, 4]
	mov	w0, -39
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w1, [x0, 8]
	mov	w0, w1
	lsl	w0, w0, 6
	add	w0, w0, w1
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0, 12]
	mov	w0, 47
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0, 16]
	mov	w0, 113
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0]
	mov	w0, 110
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0, 4]
	mov	w0, 47
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0, 8]
	mov	w0, 0
	sub	w0, w0, w2
	lsl	w0, w0, 2
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w1, [x0, 12]
	mov	w0, w1
	lsl	w0, w0, 2
	add	w0, w0, w1
	lsl	w0, w0, 4
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0, 16]
	mov	w0, 46
	mul	w0, w2, w0
	add	w0, w1, w0
	bl	_Z8relu_regi
	mov	w1, w0
	mov	w0, 39
	mul	w19, w1, w0
	ldr	x0, [sp, 40]
	ldr	w1, [x0]
	mov	w0, -106
	mul	w2, w1, w0
	ldr	x0, [sp, 40]
	ldr	w1, [x0, 4]
	mov	w0, w1
	lsl	w0, w0, 6
	sub	w0, w0, w1
	lsl	w0, w0, 1
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	ldr	w2, [x0, 8]
	mov	w0, -18
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	ldr	w0, [x0, 12]
	mov	w2, w0
	lsl	w0, w0, 5
	sub	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	ldr	w2, [x0, 16]
	mov	w0, 0
	sub	w0, w0, w2
	lsl	w0, w0, 3
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w2, [x0]
	mov	w0, 47
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w2, [x0, 4]
	mov	w0, 0
	sub	w0, w0, w2
	lsl	w0, w0, 2
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w2, [x0, 8]
	mov	w0, 67
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w2, [x0, 12]
	mov	w0, -94
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w2, [x0, 16]
	mov	w0, -121
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w1, [x0]
	mov	w0, w1
	lsl	w0, w0, 3
	sub	w0, w0, w1
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0, 4]
	mov	w0, -21
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w1, [x0, 8]
	mov	w0, w1
	lsl	w1, w1, 4
	sub	w0, w0, w1
	lsl	w0, w0, 2
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0, 12]
	mov	w0, -43
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0, 16]
	mov	w0, 105
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0]
	mov	w0, -42
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0, 4]
	mov	w0, 87
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0, 8]
	mov	w0, 29
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0, 12]
	mov	w0, -106
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w0, [x0, 16]
	mov	w2, w0
	lsl	w0, w0, 5
	sub	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0]
	mov	w0, -110
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0, 4]
	mov	w0, -100
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0, 8]
	mov	w0, -22
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0, 12]
	mov	w0, -75
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0, 16]
	mov	w0, -125
	mul	w0, w2, w0
	add	w0, w1, w0
	bl	_Z8relu_regi
	mov	w1, w0
	mov	w0, 77
	mul	w0, w1, w0
	add	w19, w19, w0
	ldr	x0, [sp, 40]
	ldr	w1, [x0]
	mov	w0, 26
	mul	w1, w1, w0
	ldr	x0, [sp, 40]
	ldr	w2, [x0, 4]
	mov	w0, 76
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	ldr	w2, [x0, 8]
	mov	w0, -70
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	ldr	w2, [x0, 12]
	mov	w0, 29
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	ldr	w2, [x0, 16]
	mov	w0, -95
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w1, [x0]
	mov	w0, w1
	lsl	w0, w0, 1
	add	w0, w0, w1
	lsl	w0, w0, 5
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w2, [x0, 4]
	mov	w0, 52
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w2, [x0, 8]
	mov	w0, -68
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w1, [x0, 12]
	mov	w0, w1
	lsl	w0, w0, 2
	add	w0, w0, w1
	neg	w0, w0
	add	w2, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w1, [x0, 16]
	mov	w0, w1
	lsl	w0, w0, 4
	add	w0, w0, w1
	lsl	w0, w0, 1
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0]
	mov	w0, -34
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0, 4]
	mov	w0, 102
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w1, [x0, 8]
	mov	w0, w1
	lsl	w0, w0, 1
	add	w0, w0, w1
	lsl	w0, w0, 1
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0, 12]
	mov	w0, -38
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0, 16]
	mov	w0, 27
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0]
	mov	w0, 110
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0, 4]
	mov	w0, 116
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0, 8]
	mov	w0, 39
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w0, [x0, 12]
	mov	w2, w0
	lsl	w0, w0, 6
	sub	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0, 16]
	mov	w0, -99
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w1, [x0]
	mov	w0, w1
	lsl	w0, w0, 6
	add	w0, w0, w1
	add	w2, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w1, [x0, 4]
	mov	w0, w1
	lsl	w0, w0, 4
	sub	w0, w0, w1
	lsl	w0, w0, 3
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0, 8]
	mov	w0, -39
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w1, [x0, 12]
	mov	w0, w1
	lsl	w1, w1, 2
	sub	w0, w0, w1
	lsl	w0, w0, 1
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0, 16]
	mov	w0, 94
	mul	w0, w2, w0
	add	w0, w1, w0
	bl	_Z8relu_regi
	mov	w1, w0
	mov	w0, w1
	lsl	w0, w0, 7
	sub	w0, w0, w1
	add	w19, w19, w0
	ldr	x0, [sp, 40]
	ldr	w1, [x0]
	mov	w0, -23
	mul	w1, w1, w0
	ldr	x0, [sp, 40]
	ldr	w0, [x0, 4]
	mov	w2, w0
	lsl	w0, w0, 6
	sub	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	ldr	w2, [x0, 8]
	mov	w0, 49
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	ldr	w2, [x0, 12]
	mov	w0, 50
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	ldr	w1, [x0, 16]
	mov	w0, w1
	lsl	w0, w0, 3
	add	w0, w0, w1
	lsl	w0, w0, 3
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w2, [x0]
	mov	w0, 85
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w1, [x0, 4]
	mov	w0, w1
	lsl	w1, w1, 4
	sub	w0, w0, w1
	lsl	w0, w0, 1
	add	w2, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w1, [x0, 8]
	mov	w0, w1
	lsl	w0, w0, 1
	add	w0, w0, w1
	lsl	w0, w0, 2
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w2, [x0, 12]
	mov	w0, 125
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w2, [x0, 16]
	mov	w0, -117
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w1, [x0]
	mov	w0, w1
	lsl	w0, w0, 6
	add	w0, w0, w1
	neg	w0, w0
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0, 4]
	mov	w0, -67
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0, 8]
	mov	w0, 125
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0, 12]
	mov	w0, 110
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w0, [x0, 16]
	mov	w2, w0
	lsl	w0, w0, 5
	sub	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0]
	mov	w0, -123
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0, 4]
	mov	w0, 83
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0, 8]
	mov	w0, 122
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0, 12]
	mov	w0, 11
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0, 16]
	mov	w0, -23
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0]
	mov	w0, -47
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0, 4]
	mov	w0, 0
	sub	w0, w0, w2
	lsl	w0, w0, 5
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0, 8]
	mov	w0, -117
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0, 12]
	mov	w0, 95
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0, 16]
	mov	w0, 118
	mul	w0, w2, w0
	add	w0, w1, w0
	bl	_Z8relu_regi
	mov	w1, w0
	mov	w0, -106
	mul	w0, w1, w0
	add	w19, w19, w0
	ldr	x0, [sp, 40]
	ldr	w0, [x0]
	lsl	w1, w0, 3
	ldr	x0, [sp, 40]
	ldr	w2, [x0, 4]
	mov	w0, 82
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	ldr	w2, [x0, 8]
	mov	w0, -104
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	ldr	w2, [x0, 12]
	mov	w0, 101
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	ldr	w2, [x0, 16]
	mov	w0, -116
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w0, [x0]
	mov	w2, w0
	lsl	w0, w0, 6
	sub	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w2, [x0, 4]
	mov	w0, 0
	sub	w0, w0, w2
	lsl	w0, w0, 4
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w2, [x0, 8]
	mov	w0, -70
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w2, [x0, 12]
	mov	w0, 125
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w2, [x0, 16]
	mov	w0, 75
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w1, [x0]
	mov	w0, w1
	lsl	w0, w0, 5
	add	w0, w0, w1
	lsl	w0, w0, 1
	add	w2, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w1, [x0, 4]
	mov	w0, w1
	lsl	w1, w1, 2
	sub	w0, w0, w1
	lsl	w0, w0, 5
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0, 8]
	mov	w0, -101
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0, 12]
	mov	w0, -114
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0, 16]
	mov	w0, 59
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w1, [x0]
	mov	w0, w1
	lsl	w0, w0, 1
	add	w0, w0, w1
	lsl	w0, w0, 2
	add	w2, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w1, [x0, 4]
	mov	w0, w1
	lsl	w0, w0, 2
	add	w0, w0, w1
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0, 8]
	mov	w0, -95
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0, 12]
	mov	w0, 116
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0, 16]
	mov	w0, -93
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w1, [x0]
	mov	w0, w1
	lsl	w0, w0, 4
	sub	w0, w0, w1
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0, 4]
	mov	w0, 79
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w1, [x0, 8]
	mov	w0, w1
	lsl	w0, w0, 1
	add	w0, w0, w1
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0, 12]
	mov	w0, 49
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w1, [x0, 16]
	mov	w0, w1
	lsl	w1, w1, 5
	sub	w0, w0, w1
	lsl	w0, w0, 2
	add	w0, w2, w0
	bl	_Z8relu_regi
	mov	w1, w0
	lsl	w0, w0, 2
	sub	w0, w1, w0
	add	w19, w19, w0
	ldr	x0, [sp, 40]
	ldr	w1, [x0]
	mov	w0, 81
	mul	w2, w1, w0
	ldr	x0, [sp, 40]
	ldr	w1, [x0, 4]
	mov	w0, w1
	lsl	w0, w0, 4
	add	w0, w0, w1
	lsl	w0, w0, 2
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	ldr	w2, [x0, 8]
	mov	w0, -102
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	ldr	w2, [x0, 12]
	mov	w0, -74
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	ldr	w2, [x0, 16]
	mov	w0, 121
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w0, [x0]
	mov	w2, w0
	lsl	w0, w0, 4
	sub	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w2, [x0, 4]
	mov	w0, 55
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w2, [x0, 8]
	mov	w0, 101
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w2, [x0, 12]
	mov	w0, -13
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w1, [x0, 16]
	mov	w0, w1
	lsl	w1, w1, 5
	sub	w0, w0, w1
	lsl	w0, w0, 1
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w0, [x0]
	lsl	w0, w0, 6
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0, 4]
	mov	w0, 114
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0, 8]
	mov	w0, 38
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0, 12]
	mov	w0, -21
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w1, [x0, 16]
	mov	w0, w1
	lsl	w0, w0, 3
	sub	w0, w0, w1
	lsl	w0, w0, 4
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0]
	mov	w0, 114
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w1, [x0, 4]
	mov	w0, w1
	lsl	w0, w0, 3
	sub	w0, w0, w1
	lsl	w0, w0, 4
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0, 8]
	mov	w0, -10
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0, 12]
	mov	w0, 0
	sub	w0, w0, w2
	lsl	w0, w0, 4
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0, 16]
	mov	w0, -50
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w1, [x0]
	mov	w0, w1
	lsl	w1, w1, 3
	sub	w0, w0, w1
	lsl	w0, w0, 4
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0, 4]
	mov	w0, -116
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0, 8]
	mov	w0, -54
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0, 12]
	mov	w0, 82
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0, 16]
	mov	w0, -72
	mul	w0, w2, w0
	add	w0, w1, w0
	bl	_Z8relu_regi
	lsl	w0, w0, 5
	add	w19, w19, w0
	ldr	x0, [sp, 40]
	ldr	w1, [x0]
	mov	w0, w1
	lsl	w0, w0, 4
	sub	w1, w0, w1
	ldr	x0, [sp, 40]
	ldr	w2, [x0, 4]
	mov	w0, -77
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	ldr	w1, [x0, 8]
	mov	w0, w1
	lsl	w0, w0, 5
	add	w0, w0, w1
	lsl	w0, w0, 1
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	ldr	w2, [x0, 12]
	mov	w0, -90
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	ldr	w1, [x0, 16]
	mov	w0, w1
	lsl	w1, w1, 2
	sub	w0, w0, w1
	lsl	w0, w0, 1
	add	w2, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w1, [x0]
	mov	w0, w1
	lsl	w1, w1, 4
	sub	w0, w0, w1
	lsl	w0, w0, 1
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w2, [x0, 4]
	mov	w0, 0
	sub	w0, w0, w2
	lsl	w0, w0, 3
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w2, [x0, 8]
	mov	w0, 81
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w0, [x0, 12]
	lsl	w0, w0, 1
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w2, [x0, 16]
	mov	w0, -110
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0]
	mov	w0, -95
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0, 4]
	mov	w0, 59
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0, 8]
	mov	w0, 52
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w1, [x0, 12]
	mov	w0, w1
	lsl	w0, w0, 4
	sub	w0, w0, w1
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0, 16]
	mov	w0, 55
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w1, [x0]
	mov	w0, w1
	lsl	w0, w0, 5
	add	w0, w0, w1
	neg	w0, w0
	add	w2, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w1, [x0, 4]
	mov	w0, w1
	lsl	w0, w0, 3
	sub	w0, w0, w1
	lsl	w0, w0, 1
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0, 8]
	mov	w0, 58
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0, 12]
	mov	w0, 67
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0, 16]
	mov	w0, 86
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0]
	mov	w0, -79
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w1, [x0, 4]
	mov	w0, w1
	lsl	w0, w0, 1
	add	w0, w0, w1
	lsl	w0, w0, 4
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0, 8]
	mov	w0, -13
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w0, [x0, 12]
	mov	w2, w0
	lsl	w0, w0, 4
	sub	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w1, [x0, 16]
	mov	w0, w1
	lsl	w0, w0, 5
	add	w0, w0, w1
	lsl	w0, w0, 1
	add	w0, w2, w0
	bl	_Z8relu_regi
	mov	w1, w0
	mov	w0, -95
	mul	w0, w1, w0
	add	w19, w19, w0
	ldr	x0, [sp, 40]
	ldr	w1, [x0]
	mov	w0, w1
	lsl	w0, w0, 5
	add	w1, w0, w1
	ldr	x0, [sp, 40]
	ldr	w2, [x0, 4]
	mov	w0, 82
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	ldr	w2, [x0, 8]
	mov	w0, 67
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	ldr	w1, [x0, 12]
	mov	w0, w1
	lsl	w0, w0, 4
	sub	w0, w0, w1
	lsl	w0, w0, 1
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	ldr	w2, [x0, 16]
	mov	w0, 0
	sub	w0, w0, w2
	lsl	w0, w0, 1
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w1, [x0]
	mov	w0, w1
	lsl	w0, w0, 6
	add	w0, w0, w1
	add	w2, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w1, [x0, 4]
	mov	w0, w1
	lsl	w0, w0, 4
	sub	w0, w0, w1
	lsl	w0, w0, 3
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w2, [x0, 8]
	mov	w0, -13
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w1, [x0, 12]
	mov	w0, w1
	lsl	w0, w0, 3
	add	w0, w0, w1
	lsl	w0, w0, 1
	add	w2, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w1, [x0, 16]
	mov	w0, w1
	lsl	w0, w0, 2
	add	w0, w0, w1
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0]
	mov	w0, 104
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0, 4]
	mov	w0, -119
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w0, [x0, 8]
	mov	w2, w0
	lsl	w0, w0, 3
	sub	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0, 12]
	mov	w0, 71
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0, 16]
	mov	w0, 107
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w1, [x0]
	mov	w0, w1
	lsl	w0, w0, 1
	add	w0, w0, w1
	lsl	w0, w0, 3
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0, 4]
	mov	w0, 82
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w1, [x0, 8]
	mov	w0, w1
	lsl	w1, w1, 2
	sub	w0, w0, w1
	lsl	w0, w0, 5
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0, 12]
	mov	w0, -104
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0, 16]
	mov	w0, -121
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w1, [x0]
	mov	w0, w1
	lsl	w0, w0, 6
	add	w0, w0, w1
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0, 4]
	mov	w0, 97
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0, 8]
	mov	w0, 83
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0, 12]
	mov	w0, 46
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0, 16]
	mov	w0, -84
	mul	w0, w2, w0
	add	w0, w1, w0
	bl	_Z8relu_regi
	mov	w1, w0
	mov	w0, -50
	mul	w0, w1, w0
	add	w19, w19, w0
	ldr	x0, [sp, 40]
	ldr	w1, [x0]
	mov	w0, -29
	mul	w2, w1, w0
	ldr	x0, [sp, 40]
	ldr	w1, [x0, 4]
	mov	w0, w1
	lsl	w0, w0, 3
	sub	w0, w0, w1
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	ldr	w2, [x0, 8]
	mov	w0, -70
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	ldr	w2, [x0, 12]
	mov	w0, 38
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	ldr	w2, [x0, 16]
	mov	w0, -90
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w0, [x0]
	mov	w2, w0
	lsl	w0, w0, 4
	sub	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w2, [x0, 4]
	mov	w0, 0
	sub	w0, w0, w2
	lsl	w0, w0, 5
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w2, [x0, 8]
	mov	w0, 37
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w1, [x0, 12]
	mov	w0, w1
	lsl	w0, w0, 3
	add	w0, w0, w1
	lsl	w0, w0, 2
	add	w2, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w1, [x0, 16]
	mov	w0, w1
	lsl	w1, w1, 5
	sub	w0, w0, w1
	lsl	w0, w0, 1
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0]
	mov	w0, -125
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0, 4]
	mov	w0, -46
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0, 8]
	mov	w0, -70
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0, 12]
	mov	w0, 37
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0, 16]
	mov	w0, -73
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0]
	mov	w0, -34
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0, 4]
	mov	w0, -87
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0, 8]
	mov	w0, -75
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0, 12]
	mov	w0, 71
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0, 16]
	mov	w0, -77
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0]
	mov	w0, 53
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0, 4]
	mov	w0, 37
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0, 8]
	mov	w0, -103
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0, 12]
	mov	w0, -13
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0, 16]
	mov	w0, -114
	mul	w0, w2, w0
	add	w0, w1, w0
	bl	_Z8relu_regi
	mov	w1, w0
	mov	w0, -23
	mul	w0, w1, w0
	add	w19, w19, w0
	ldr	x0, [sp, 40]
	ldr	w1, [x0]
	mov	w0, 67
	mul	w1, w1, w0
	ldr	x0, [sp, 40]
	ldr	w2, [x0, 4]
	mov	w0, 42
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	ldr	w2, [x0, 8]
	mov	w0, 41
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	ldr	w2, [x0, 12]
	mov	w0, -123
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	ldr	w2, [x0, 16]
	mov	w0, -92
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w1, [x0]
	mov	w0, w1
	lsl	w0, w0, 2
	add	w0, w0, w1
	lsl	w0, w0, 1
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w2, [x0, 4]
	mov	w0, -77
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w2, [x0, 8]
	mov	w0, 75
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w1, [x0, 12]
	mov	w0, w1
	lsl	w0, w0, 1
	add	w0, w0, w1
	lsl	w0, w0, 5
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 20
	ldr	w2, [x0, 16]
	mov	w0, -51
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0]
	mov	w0, 109
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0, 4]
	mov	w0, -74
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w0, [x0, 8]
	mov	w2, w0
	lsl	w0, w0, 3
	sub	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0, 12]
	mov	w0, -122
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 40
	ldr	w2, [x0, 16]
	mov	w0, 67
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0]
	mov	w0, 47
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0, 4]
	mov	w0, 22
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0, 8]
	mov	w0, -68
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0, 12]
	mov	w0, 38
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 60
	ldr	w2, [x0, 16]
	mov	w0, 29
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0]
	mov	w0, 115
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0, 4]
	mov	w0, -121
	mul	w0, w2, w0
	add	w2, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w1, [x0, 8]
	mov	w0, w1
	lsl	w0, w0, 3
	add	w0, w0, w1
	lsl	w0, w0, 2
	add	w1, w2, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0, 12]
	mov	w0, -49
	mul	w0, w2, w0
	add	w1, w1, w0
	ldr	x0, [sp, 40]
	add	x0, x0, 80
	ldr	w2, [x0, 16]
	mov	w0, 85
	mul	w0, w2, w0
	add	w0, w1, w0
	bl	_Z8relu_regi
	mov	w1, w0
	mov	w0, 46
	mul	w0, w1, w0
	add	w0, w19, w0
	cmp	w0, 0
	cset	w0, gt
	and	w0, w0, 255
	cmp	w0, 0
	beq	.L6
	mov	w0, 1
	b	.L7
.L6:
	mov	w0, 0
.L7:
	ldr	x19, [sp, 16]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	_Z5modelPA5_i, .-_Z5modelPA5_i
	.align	2
	.global	main
	.type	main, %function
main:
.LFB2:
	.cfi_startproc
	sub	sp, sp, #144
	.cfi_def_cfa_offset 144
	stp	x29, x30, [sp, 128]
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	add	x29, sp, 128
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 120]
	mov	x1, 0
	bl	getint
	str	w0, [sp, 4]
	b	.L9
.L16:
	str	wzr, [sp, 8]
	b	.L10
.L13:
	str	wzr, [sp, 12]
	b	.L11
.L12:
	bl	getint
	mov	w3, w0
	ldrsw	x2, [sp, 12]
	ldrsw	x1, [sp, 8]
	mov	x0, x1
	lsl	x0, x0, 2
	add	x0, x0, x1
	add	x0, x0, x2
	lsl	x0, x0, 2
	add	x1, sp, 16
	str	w3, [x1, x0]
	ldr	w0, [sp, 12]
	add	w0, w0, 1
	str	w0, [sp, 12]
.L11:
	ldr	w0, [sp, 12]
	cmp	w0, 4
	ble	.L12
	ldr	w0, [sp, 8]
	add	w0, w0, 1
	str	w0, [sp, 8]
.L10:
	ldr	w0, [sp, 8]
	cmp	w0, 4
	ble	.L13
	add	x0, sp, 16
	bl	_Z5modelPA5_i
	cmp	w0, 0
	cset	w0, ne
	and	w0, w0, 255
	cmp	w0, 0
	beq	.L14
	mov	w0, 99
	bl	putch
	mov	w0, 97
	bl	putch
	mov	w0, 116
	bl	putch
	mov	w0, 10
	bl	putch
	b	.L15
.L14:
	mov	w0, 100
	bl	putch
	mov	w0, 111
	bl	putch
	mov	w0, 103
	bl	putch
	mov	w0, 10
	bl	putch
.L15:
	ldr	w0, [sp, 4]
	sub	w0, w0, #1
	str	w0, [sp, 4]
.L9:
	ldr	w0, [sp, 4]
	cmp	w0, 0
	bgt	.L16
	mov	w0, 0
	mov	w1, w0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, #:got_lo12:__stack_chk_guard]
	ldr	x3, [sp, 120]
	ldr	x2, [x0]
	subs	x3, x3, x2
	mov	x2, 0
	beq	.L18
	bl	__stack_chk_fail
.L18:
	mov	w0, w1
	ldp	x29, x30, [sp, 128]
	add	sp, sp, 144
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE2:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
