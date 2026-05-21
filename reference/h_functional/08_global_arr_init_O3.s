	.arch armv8-a
	.file	"08_global_arr_init.cpp"
	.text
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	mov	w0, 5
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.global	i
	.global	h
	.global	g
	.global	f
	.global	e
	.global	d
	.global	c
	.global	b
	.global	a
	.global	g0
	.global	f0
	.global	e0
	.global	d0
	.global	c0
	.global	b0
	.global	a0
	.data
	.align	4
	.type	i, %object
	.size	i, 96
i:
	.word	1
	.word	2
	.word	3
	.word	4
	.word	5
	.zero	12
	.zero	16
	.zero	48
	.type	g, %object
	.size	g, 60
g:
	.word	1
	.word	2
	.word	3
	.word	4
	.zero	8
	.word	7
	.zero	8
	.word	10
	.word	11
	.word	12
	.zero	12
	.zero	4
	.type	e, %object
	.size	e, 60
e:
	.word	1
	.word	2
	.word	3
	.word	4
	.word	5
	.word	6
	.word	7
	.word	8
	.word	9
	.word	10
	.word	11
	.word	12
	.word	13
	.word	14
	.word	15
	.zero	4
	.type	d, %object
	.size	d, 60
d:
	.word	1
	.word	2
	.word	3
	.word	4
	.word	5
	.word	6
	.word	7
	.word	8
	.word	9
	.word	10
	.word	11
	.word	12
	.word	13
	.word	14
	.word	15
	.zero	4
	.type	c, %object
	.size	c, 60
c:
	.word	1
	.word	2
	.word	3
	.word	4
	.word	5
	.word	6
	.word	7
	.word	8
	.word	9
	.word	10
	.word	11
	.word	12
	.word	13
	.word	14
	.word	15
	.zero	4
	.type	g0, %object
	.size	g0, 36
g0:
	.word	85
	.word	0
	.word	1
	.word	29
	.zero	20
	.zero	4
	.type	e0, %object
	.size	e0, 8
e0:
	.word	22
	.word	33
	.type	c0, %object
	.size	c0, 28
c0:
	.word	2
	.word	8
	.word	6
	.word	3
	.word	9
	.word	1
	.word	5
	.zero	4
	.type	b0, %object
	.size	b0, 16
b0:
	.word	0
	.word	1
	.zero	8
	.bss
	.align	4
	.type	h, %object
	.size	h, 12
h:
	.zero	12
	.zero	4
	.type	f, %object
	.size	f, 20
f:
	.zero	20
	.zero	12
	.type	b, %object
	.size	b, 60
b:
	.zero	60
	.zero	4
	.type	a, %object
	.size	a, 60
a:
	.zero	60
	.zero	4
	.type	f0, %object
	.size	f0, 24
f0:
	.zero	24
	.zero	8
	.type	d0, %object
	.size	d0, 44
d0:
	.zero	44
	.zero	4
	.type	a0, %object
	.size	a0, 12
a0:
	.zero	12
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
