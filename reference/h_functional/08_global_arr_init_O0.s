	.arch armv8-a
	.file	"08_global_arr_init.cpp"
	.text
	.global	a0
	.bss
	.align	3
	.type	a0, %object
	.size	a0, 12
a0:
	.zero	12
	.global	b0
	.data
	.align	3
	.type	b0, %object
	.size	b0, 16
b0:
	.word	0
	.word	1
	.zero	8
	.global	c0
	.align	3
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
	.global	d0
	.bss
	.align	3
	.type	d0, %object
	.size	d0, 44
d0:
	.zero	44
	.global	e0
	.data
	.align	3
	.type	e0, %object
	.size	e0, 8
e0:
	.word	22
	.word	33
	.global	f0
	.bss
	.align	3
	.type	f0, %object
	.size	f0, 24
f0:
	.zero	24
	.global	g0
	.data
	.align	3
	.type	g0, %object
	.size	g0, 36
g0:
	.word	85
	.word	0
	.word	1
	.word	29
	.zero	20
	.global	a
	.bss
	.align	3
	.type	a, %object
	.size	a, 60
a:
	.zero	60
	.global	b
	.align	3
	.type	b, %object
	.size	b, 60
b:
	.zero	60
	.global	c
	.data
	.align	3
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
	.global	d
	.align	3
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
	.global	e
	.align	3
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
	.global	f
	.bss
	.align	3
	.type	f, %object
	.size	f, 20
f:
	.zero	20
	.global	g
	.data
	.align	3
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
	.global	h
	.bss
	.align	3
	.type	h, %object
	.size	h, 12
h:
	.zero	12
	.global	i
	.data
	.align	3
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
	.text
	.align	2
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
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
