	.arch armv8-a
	.file	"33_multi_branch.cpp"
	.text
	.align	2
	.global	main
	.type	main, %function
main:
.LFB0:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	bl	getint
	str	w0, [sp, 24]
	str	wzr, [sp, 20]
	b	.L2
.L201:
	str	wzr, [sp, 16]
	bl	getint
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L3
	ldr	w0, [sp, 28]
	cmp	w0, 99
	bgt	.L3
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L4
	ldr	w0, [sp, 28]
	cmp	w0, 98
	bgt	.L4
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L5
	ldr	w0, [sp, 28]
	cmp	w0, 97
	bgt	.L5
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L6
	ldr	w0, [sp, 28]
	cmp	w0, 96
	bgt	.L6
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L7
	ldr	w0, [sp, 28]
	cmp	w0, 95
	bgt	.L7
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L8
	ldr	w0, [sp, 28]
	cmp	w0, 94
	bgt	.L8
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L9
	ldr	w0, [sp, 28]
	cmp	w0, 93
	bgt	.L9
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L10
	ldr	w0, [sp, 28]
	cmp	w0, 92
	bgt	.L10
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L11
	ldr	w0, [sp, 28]
	cmp	w0, 91
	bgt	.L11
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L12
	ldr	w0, [sp, 28]
	cmp	w0, 90
	bgt	.L12
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L13
	ldr	w0, [sp, 28]
	cmp	w0, 89
	bgt	.L13
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L14
	ldr	w0, [sp, 28]
	cmp	w0, 88
	bgt	.L14
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L15
	ldr	w0, [sp, 28]
	cmp	w0, 87
	bgt	.L15
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L16
	ldr	w0, [sp, 28]
	cmp	w0, 86
	bgt	.L16
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L17
	ldr	w0, [sp, 28]
	cmp	w0, 85
	bgt	.L17
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L18
	ldr	w0, [sp, 28]
	cmp	w0, 84
	bgt	.L18
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L19
	ldr	w0, [sp, 28]
	cmp	w0, 83
	bgt	.L19
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L20
	ldr	w0, [sp, 28]
	cmp	w0, 82
	bgt	.L20
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L21
	ldr	w0, [sp, 28]
	cmp	w0, 81
	bgt	.L21
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L22
	ldr	w0, [sp, 28]
	cmp	w0, 80
	bgt	.L22
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L23
	ldr	w0, [sp, 28]
	cmp	w0, 79
	bgt	.L23
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L24
	ldr	w0, [sp, 28]
	cmp	w0, 78
	bgt	.L24
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L25
	ldr	w0, [sp, 28]
	cmp	w0, 77
	bgt	.L25
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L26
	ldr	w0, [sp, 28]
	cmp	w0, 76
	bgt	.L26
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L27
	ldr	w0, [sp, 28]
	cmp	w0, 75
	bgt	.L27
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L28
	ldr	w0, [sp, 28]
	cmp	w0, 74
	bgt	.L28
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L29
	ldr	w0, [sp, 28]
	cmp	w0, 73
	bgt	.L29
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L30
	ldr	w0, [sp, 28]
	cmp	w0, 72
	bgt	.L30
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L31
	ldr	w0, [sp, 28]
	cmp	w0, 71
	bgt	.L31
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L32
	ldr	w0, [sp, 28]
	cmp	w0, 70
	bgt	.L32
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L33
	ldr	w0, [sp, 28]
	cmp	w0, 69
	bgt	.L33
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L34
	ldr	w0, [sp, 28]
	cmp	w0, 68
	bgt	.L34
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L35
	ldr	w0, [sp, 28]
	cmp	w0, 67
	bgt	.L35
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L36
	ldr	w0, [sp, 28]
	cmp	w0, 66
	bgt	.L36
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L37
	ldr	w0, [sp, 28]
	cmp	w0, 65
	bgt	.L37
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L38
	ldr	w0, [sp, 28]
	cmp	w0, 64
	bgt	.L38
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L39
	ldr	w0, [sp, 28]
	cmp	w0, 63
	bgt	.L39
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L40
	ldr	w0, [sp, 28]
	cmp	w0, 62
	bgt	.L40
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L41
	ldr	w0, [sp, 28]
	cmp	w0, 61
	bgt	.L41
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L42
	ldr	w0, [sp, 28]
	cmp	w0, 60
	bgt	.L42
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L43
	ldr	w0, [sp, 28]
	cmp	w0, 59
	bgt	.L43
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L44
	ldr	w0, [sp, 28]
	cmp	w0, 58
	bgt	.L44
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L45
	ldr	w0, [sp, 28]
	cmp	w0, 57
	bgt	.L45
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L46
	ldr	w0, [sp, 28]
	cmp	w0, 56
	bgt	.L46
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L47
	ldr	w0, [sp, 28]
	cmp	w0, 55
	bgt	.L47
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L48
	ldr	w0, [sp, 28]
	cmp	w0, 54
	bgt	.L48
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L49
	ldr	w0, [sp, 28]
	cmp	w0, 53
	bgt	.L49
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L50
	ldr	w0, [sp, 28]
	cmp	w0, 52
	bgt	.L50
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L51
	ldr	w0, [sp, 28]
	cmp	w0, 51
	bgt	.L51
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L52
	ldr	w0, [sp, 28]
	cmp	w0, 50
	bgt	.L52
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L53
	ldr	w0, [sp, 28]
	cmp	w0, 49
	bgt	.L53
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L54
	ldr	w0, [sp, 28]
	cmp	w0, 48
	bgt	.L54
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L55
	ldr	w0, [sp, 28]
	cmp	w0, 47
	bgt	.L55
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L56
	ldr	w0, [sp, 28]
	cmp	w0, 46
	bgt	.L56
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L57
	ldr	w0, [sp, 28]
	cmp	w0, 45
	bgt	.L57
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L58
	ldr	w0, [sp, 28]
	cmp	w0, 44
	bgt	.L58
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L59
	ldr	w0, [sp, 28]
	cmp	w0, 43
	bgt	.L59
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L60
	ldr	w0, [sp, 28]
	cmp	w0, 42
	bgt	.L60
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L61
	ldr	w0, [sp, 28]
	cmp	w0, 41
	bgt	.L61
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L62
	ldr	w0, [sp, 28]
	cmp	w0, 40
	bgt	.L62
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L63
	ldr	w0, [sp, 28]
	cmp	w0, 39
	bgt	.L63
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L64
	ldr	w0, [sp, 28]
	cmp	w0, 38
	bgt	.L64
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L65
	ldr	w0, [sp, 28]
	cmp	w0, 37
	bgt	.L65
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L66
	ldr	w0, [sp, 28]
	cmp	w0, 36
	bgt	.L66
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L67
	ldr	w0, [sp, 28]
	cmp	w0, 35
	bgt	.L67
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L68
	ldr	w0, [sp, 28]
	cmp	w0, 34
	bgt	.L68
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L69
	ldr	w0, [sp, 28]
	cmp	w0, 33
	bgt	.L69
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L70
	ldr	w0, [sp, 28]
	cmp	w0, 32
	bgt	.L70
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L71
	ldr	w0, [sp, 28]
	cmp	w0, 31
	bgt	.L71
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L72
	ldr	w0, [sp, 28]
	cmp	w0, 30
	bgt	.L72
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L73
	ldr	w0, [sp, 28]
	cmp	w0, 29
	bgt	.L73
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L74
	ldr	w0, [sp, 28]
	cmp	w0, 28
	bgt	.L74
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L75
	ldr	w0, [sp, 28]
	cmp	w0, 27
	bgt	.L75
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L76
	ldr	w0, [sp, 28]
	cmp	w0, 26
	bgt	.L76
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L77
	ldr	w0, [sp, 28]
	cmp	w0, 25
	bgt	.L77
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L78
	ldr	w0, [sp, 28]
	cmp	w0, 24
	bgt	.L78
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L79
	ldr	w0, [sp, 28]
	cmp	w0, 23
	bgt	.L79
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L80
	ldr	w0, [sp, 28]
	cmp	w0, 22
	bgt	.L80
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L81
	ldr	w0, [sp, 28]
	cmp	w0, 21
	bgt	.L81
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L82
	ldr	w0, [sp, 28]
	cmp	w0, 20
	bgt	.L82
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L83
	ldr	w0, [sp, 28]
	cmp	w0, 19
	bgt	.L83
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L84
	ldr	w0, [sp, 28]
	cmp	w0, 18
	bgt	.L84
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L85
	ldr	w0, [sp, 28]
	cmp	w0, 17
	bgt	.L85
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L86
	ldr	w0, [sp, 28]
	cmp	w0, 16
	bgt	.L86
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L87
	ldr	w0, [sp, 28]
	cmp	w0, 15
	bgt	.L87
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L88
	ldr	w0, [sp, 28]
	cmp	w0, 14
	bgt	.L88
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L89
	ldr	w0, [sp, 28]
	cmp	w0, 13
	bgt	.L89
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L90
	ldr	w0, [sp, 28]
	cmp	w0, 12
	bgt	.L90
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L91
	ldr	w0, [sp, 28]
	cmp	w0, 11
	bgt	.L91
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L92
	ldr	w0, [sp, 28]
	cmp	w0, 10
	bgt	.L92
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L93
	ldr	w0, [sp, 28]
	cmp	w0, 9
	bgt	.L93
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L94
	ldr	w0, [sp, 28]
	cmp	w0, 8
	bgt	.L94
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L95
	ldr	w0, [sp, 28]
	cmp	w0, 7
	bgt	.L95
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L96
	ldr	w0, [sp, 28]
	cmp	w0, 6
	bgt	.L96
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L97
	ldr	w0, [sp, 28]
	cmp	w0, 5
	bgt	.L97
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L98
	ldr	w0, [sp, 28]
	cmp	w0, 4
	bgt	.L98
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L99
	ldr	w0, [sp, 28]
	cmp	w0, 3
	bgt	.L99
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L100
	ldr	w0, [sp, 28]
	cmp	w0, 2
	bgt	.L100
	ldr	w0, [sp, 28]
	cmp	w0, 0
	ble	.L101
	ldr	w0, [sp, 28]
	cmp	w0, 1
	bgt	.L101
	ldr	w0, [sp, 16]
	add	w0, w0, 1
	str	w0, [sp, 16]
	b	.L103
.L101:
	ldr	w0, [sp, 16]
	add	w0, w0, 2
	str	w0, [sp, 16]
	b	.L103
.L100:
	ldr	w0, [sp, 16]
	add	w0, w0, 3
	str	w0, [sp, 16]
	b	.L104
.L103:
	b	.L104
.L99:
	ldr	w0, [sp, 16]
	add	w0, w0, 4
	str	w0, [sp, 16]
	b	.L105
.L104:
	b	.L105
.L98:
	ldr	w0, [sp, 16]
	add	w0, w0, 5
	str	w0, [sp, 16]
	b	.L106
.L105:
	b	.L106
.L97:
	ldr	w0, [sp, 16]
	add	w0, w0, 6
	str	w0, [sp, 16]
	b	.L107
.L106:
	b	.L107
.L96:
	ldr	w0, [sp, 16]
	add	w0, w0, 7
	str	w0, [sp, 16]
	b	.L108
.L107:
	b	.L108
.L95:
	ldr	w0, [sp, 16]
	add	w0, w0, 8
	str	w0, [sp, 16]
	b	.L109
.L108:
	b	.L109
.L94:
	ldr	w0, [sp, 16]
	add	w0, w0, 9
	str	w0, [sp, 16]
	b	.L110
.L109:
	b	.L110
.L93:
	ldr	w0, [sp, 16]
	add	w0, w0, 10
	str	w0, [sp, 16]
	b	.L111
.L110:
	b	.L111
.L92:
	ldr	w0, [sp, 16]
	add	w0, w0, 11
	str	w0, [sp, 16]
	b	.L112
.L111:
	b	.L112
.L91:
	ldr	w0, [sp, 16]
	add	w0, w0, 12
	str	w0, [sp, 16]
	b	.L113
.L112:
	b	.L113
.L90:
	ldr	w0, [sp, 16]
	add	w0, w0, 13
	str	w0, [sp, 16]
	b	.L114
.L113:
	b	.L114
.L89:
	ldr	w0, [sp, 16]
	add	w0, w0, 14
	str	w0, [sp, 16]
	b	.L115
.L114:
	b	.L115
.L88:
	ldr	w0, [sp, 16]
	add	w0, w0, 15
	str	w0, [sp, 16]
	b	.L116
.L115:
	b	.L116
.L87:
	ldr	w0, [sp, 16]
	add	w0, w0, 16
	str	w0, [sp, 16]
	b	.L117
.L116:
	b	.L117
.L86:
	ldr	w0, [sp, 16]
	add	w0, w0, 17
	str	w0, [sp, 16]
	b	.L118
.L117:
	b	.L118
.L85:
	ldr	w0, [sp, 16]
	add	w0, w0, 18
	str	w0, [sp, 16]
	b	.L119
.L118:
	b	.L119
.L84:
	ldr	w0, [sp, 16]
	add	w0, w0, 19
	str	w0, [sp, 16]
	b	.L120
.L119:
	b	.L120
.L83:
	ldr	w0, [sp, 16]
	add	w0, w0, 20
	str	w0, [sp, 16]
	b	.L121
.L120:
	b	.L121
.L82:
	ldr	w0, [sp, 16]
	add	w0, w0, 21
	str	w0, [sp, 16]
	b	.L122
.L121:
	b	.L122
.L81:
	ldr	w0, [sp, 16]
	add	w0, w0, 22
	str	w0, [sp, 16]
	b	.L123
.L122:
	b	.L123
.L80:
	ldr	w0, [sp, 16]
	add	w0, w0, 23
	str	w0, [sp, 16]
	b	.L124
.L123:
	b	.L124
.L79:
	ldr	w0, [sp, 16]
	add	w0, w0, 24
	str	w0, [sp, 16]
	b	.L125
.L124:
	b	.L125
.L78:
	ldr	w0, [sp, 16]
	add	w0, w0, 25
	str	w0, [sp, 16]
	b	.L126
.L125:
	b	.L126
.L77:
	ldr	w0, [sp, 16]
	add	w0, w0, 26
	str	w0, [sp, 16]
	b	.L127
.L126:
	b	.L127
.L76:
	ldr	w0, [sp, 16]
	add	w0, w0, 27
	str	w0, [sp, 16]
	b	.L128
.L127:
	b	.L128
.L75:
	ldr	w0, [sp, 16]
	add	w0, w0, 28
	str	w0, [sp, 16]
	b	.L129
.L128:
	b	.L129
.L74:
	ldr	w0, [sp, 16]
	add	w0, w0, 29
	str	w0, [sp, 16]
	b	.L130
.L129:
	b	.L130
.L73:
	ldr	w0, [sp, 16]
	add	w0, w0, 30
	str	w0, [sp, 16]
	b	.L131
.L130:
	b	.L131
.L72:
	ldr	w0, [sp, 16]
	add	w0, w0, 31
	str	w0, [sp, 16]
	b	.L132
.L131:
	b	.L132
.L71:
	ldr	w0, [sp, 16]
	add	w0, w0, 32
	str	w0, [sp, 16]
	b	.L133
.L132:
	b	.L133
.L70:
	ldr	w0, [sp, 16]
	add	w0, w0, 33
	str	w0, [sp, 16]
	b	.L134
.L133:
	b	.L134
.L69:
	ldr	w0, [sp, 16]
	add	w0, w0, 34
	str	w0, [sp, 16]
	b	.L135
.L134:
	b	.L135
.L68:
	ldr	w0, [sp, 16]
	add	w0, w0, 35
	str	w0, [sp, 16]
	b	.L136
.L135:
	b	.L136
.L67:
	ldr	w0, [sp, 16]
	add	w0, w0, 36
	str	w0, [sp, 16]
	b	.L137
.L136:
	b	.L137
.L66:
	ldr	w0, [sp, 16]
	add	w0, w0, 37
	str	w0, [sp, 16]
	b	.L138
.L137:
	b	.L138
.L65:
	ldr	w0, [sp, 16]
	add	w0, w0, 38
	str	w0, [sp, 16]
	b	.L139
.L138:
	b	.L139
.L64:
	ldr	w0, [sp, 16]
	add	w0, w0, 39
	str	w0, [sp, 16]
	b	.L140
.L139:
	b	.L140
.L63:
	ldr	w0, [sp, 16]
	add	w0, w0, 40
	str	w0, [sp, 16]
	b	.L141
.L140:
	b	.L141
.L62:
	ldr	w0, [sp, 16]
	add	w0, w0, 41
	str	w0, [sp, 16]
	b	.L142
.L141:
	b	.L142
.L61:
	ldr	w0, [sp, 16]
	add	w0, w0, 42
	str	w0, [sp, 16]
	b	.L143
.L142:
	b	.L143
.L60:
	ldr	w0, [sp, 16]
	add	w0, w0, 43
	str	w0, [sp, 16]
	b	.L144
.L143:
	b	.L144
.L59:
	ldr	w0, [sp, 16]
	add	w0, w0, 44
	str	w0, [sp, 16]
	b	.L145
.L144:
	b	.L145
.L58:
	ldr	w0, [sp, 16]
	add	w0, w0, 45
	str	w0, [sp, 16]
	b	.L146
.L145:
	b	.L146
.L57:
	ldr	w0, [sp, 16]
	add	w0, w0, 46
	str	w0, [sp, 16]
	b	.L147
.L146:
	b	.L147
.L56:
	ldr	w0, [sp, 16]
	add	w0, w0, 47
	str	w0, [sp, 16]
	b	.L148
.L147:
	b	.L148
.L55:
	ldr	w0, [sp, 16]
	add	w0, w0, 48
	str	w0, [sp, 16]
	b	.L149
.L148:
	b	.L149
.L54:
	ldr	w0, [sp, 16]
	add	w0, w0, 49
	str	w0, [sp, 16]
	b	.L150
.L149:
	b	.L150
.L53:
	ldr	w0, [sp, 16]
	add	w0, w0, 50
	str	w0, [sp, 16]
	b	.L151
.L150:
	b	.L151
.L52:
	ldr	w0, [sp, 16]
	add	w0, w0, 51
	str	w0, [sp, 16]
	b	.L152
.L151:
	b	.L152
.L51:
	ldr	w0, [sp, 16]
	add	w0, w0, 52
	str	w0, [sp, 16]
	b	.L153
.L152:
	b	.L153
.L50:
	ldr	w0, [sp, 16]
	add	w0, w0, 53
	str	w0, [sp, 16]
	b	.L154
.L153:
	b	.L154
.L49:
	ldr	w0, [sp, 16]
	add	w0, w0, 54
	str	w0, [sp, 16]
	b	.L155
.L154:
	b	.L155
.L48:
	ldr	w0, [sp, 16]
	add	w0, w0, 55
	str	w0, [sp, 16]
	b	.L156
.L155:
	b	.L156
.L47:
	ldr	w0, [sp, 16]
	add	w0, w0, 56
	str	w0, [sp, 16]
	b	.L157
.L156:
	b	.L157
.L46:
	ldr	w0, [sp, 16]
	add	w0, w0, 57
	str	w0, [sp, 16]
	b	.L158
.L157:
	b	.L158
.L45:
	ldr	w0, [sp, 16]
	add	w0, w0, 58
	str	w0, [sp, 16]
	b	.L159
.L158:
	b	.L159
.L44:
	ldr	w0, [sp, 16]
	add	w0, w0, 59
	str	w0, [sp, 16]
	b	.L160
.L159:
	b	.L160
.L43:
	ldr	w0, [sp, 16]
	add	w0, w0, 60
	str	w0, [sp, 16]
	b	.L161
.L160:
	b	.L161
.L42:
	ldr	w0, [sp, 16]
	add	w0, w0, 61
	str	w0, [sp, 16]
	b	.L162
.L161:
	b	.L162
.L41:
	ldr	w0, [sp, 16]
	add	w0, w0, 62
	str	w0, [sp, 16]
	b	.L163
.L162:
	b	.L163
.L40:
	ldr	w0, [sp, 16]
	add	w0, w0, 63
	str	w0, [sp, 16]
	b	.L164
.L163:
	b	.L164
.L39:
	ldr	w0, [sp, 16]
	add	w0, w0, 64
	str	w0, [sp, 16]
	b	.L165
.L164:
	b	.L165
.L38:
	ldr	w0, [sp, 16]
	add	w0, w0, 65
	str	w0, [sp, 16]
	b	.L166
.L165:
	b	.L166
.L37:
	ldr	w0, [sp, 16]
	add	w0, w0, 66
	str	w0, [sp, 16]
	b	.L167
.L166:
	b	.L167
.L36:
	ldr	w0, [sp, 16]
	add	w0, w0, 67
	str	w0, [sp, 16]
	b	.L168
.L167:
	b	.L168
.L35:
	ldr	w0, [sp, 16]
	add	w0, w0, 68
	str	w0, [sp, 16]
	b	.L169
.L168:
	b	.L169
.L34:
	ldr	w0, [sp, 16]
	add	w0, w0, 69
	str	w0, [sp, 16]
	b	.L170
.L169:
	b	.L170
.L33:
	ldr	w0, [sp, 16]
	add	w0, w0, 70
	str	w0, [sp, 16]
	b	.L171
.L170:
	b	.L171
.L32:
	ldr	w0, [sp, 16]
	add	w0, w0, 71
	str	w0, [sp, 16]
	b	.L172
.L171:
	b	.L172
.L31:
	ldr	w0, [sp, 16]
	add	w0, w0, 72
	str	w0, [sp, 16]
	b	.L173
.L172:
	b	.L173
.L30:
	ldr	w0, [sp, 16]
	add	w0, w0, 73
	str	w0, [sp, 16]
	b	.L174
.L173:
	b	.L174
.L29:
	ldr	w0, [sp, 16]
	add	w0, w0, 74
	str	w0, [sp, 16]
	b	.L175
.L174:
	b	.L175
.L28:
	ldr	w0, [sp, 16]
	add	w0, w0, 75
	str	w0, [sp, 16]
	b	.L176
.L175:
	b	.L176
.L27:
	ldr	w0, [sp, 16]
	add	w0, w0, 76
	str	w0, [sp, 16]
	b	.L177
.L176:
	b	.L177
.L26:
	ldr	w0, [sp, 16]
	add	w0, w0, 77
	str	w0, [sp, 16]
	b	.L178
.L177:
	b	.L178
.L25:
	ldr	w0, [sp, 16]
	add	w0, w0, 78
	str	w0, [sp, 16]
	b	.L179
.L178:
	b	.L179
.L24:
	ldr	w0, [sp, 16]
	add	w0, w0, 79
	str	w0, [sp, 16]
	b	.L180
.L179:
	b	.L180
.L23:
	ldr	w0, [sp, 16]
	add	w0, w0, 80
	str	w0, [sp, 16]
	b	.L181
.L180:
	b	.L181
.L22:
	ldr	w0, [sp, 16]
	add	w0, w0, 81
	str	w0, [sp, 16]
	b	.L182
.L181:
	b	.L182
.L21:
	ldr	w0, [sp, 16]
	add	w0, w0, 82
	str	w0, [sp, 16]
	b	.L183
.L182:
	b	.L183
.L20:
	ldr	w0, [sp, 16]
	add	w0, w0, 83
	str	w0, [sp, 16]
	b	.L184
.L183:
	b	.L184
.L19:
	ldr	w0, [sp, 16]
	add	w0, w0, 84
	str	w0, [sp, 16]
	b	.L185
.L184:
	b	.L185
.L18:
	ldr	w0, [sp, 16]
	add	w0, w0, 85
	str	w0, [sp, 16]
	b	.L186
.L185:
	b	.L186
.L17:
	ldr	w0, [sp, 16]
	add	w0, w0, 86
	str	w0, [sp, 16]
	b	.L187
.L186:
	b	.L187
.L16:
	ldr	w0, [sp, 16]
	add	w0, w0, 87
	str	w0, [sp, 16]
	b	.L188
.L187:
	b	.L188
.L15:
	ldr	w0, [sp, 16]
	add	w0, w0, 88
	str	w0, [sp, 16]
	b	.L189
.L188:
	b	.L189
.L14:
	ldr	w0, [sp, 16]
	add	w0, w0, 89
	str	w0, [sp, 16]
	b	.L190
.L189:
	b	.L190
.L13:
	ldr	w0, [sp, 16]
	add	w0, w0, 90
	str	w0, [sp, 16]
	b	.L191
.L190:
	b	.L191
.L12:
	ldr	w0, [sp, 16]
	add	w0, w0, 91
	str	w0, [sp, 16]
	b	.L192
.L191:
	b	.L192
.L11:
	ldr	w0, [sp, 16]
	add	w0, w0, 92
	str	w0, [sp, 16]
	b	.L193
.L192:
	b	.L193
.L10:
	ldr	w0, [sp, 16]
	add	w0, w0, 93
	str	w0, [sp, 16]
	b	.L194
.L193:
	b	.L194
.L9:
	ldr	w0, [sp, 16]
	add	w0, w0, 94
	str	w0, [sp, 16]
	b	.L195
.L194:
	b	.L195
.L8:
	ldr	w0, [sp, 16]
	add	w0, w0, 95
	str	w0, [sp, 16]
	b	.L196
.L195:
	b	.L196
.L7:
	ldr	w0, [sp, 16]
	add	w0, w0, 96
	str	w0, [sp, 16]
	b	.L197
.L196:
	b	.L197
.L6:
	ldr	w0, [sp, 16]
	add	w0, w0, 97
	str	w0, [sp, 16]
	b	.L198
.L197:
	b	.L198
.L5:
	ldr	w0, [sp, 16]
	add	w0, w0, 98
	str	w0, [sp, 16]
	b	.L199
.L198:
	b	.L199
.L4:
	ldr	w0, [sp, 16]
	add	w0, w0, 99
	str	w0, [sp, 16]
	b	.L200
.L199:
	b	.L200
.L3:
	ldr	w0, [sp, 16]
	add	w0, w0, 100
	str	w0, [sp, 16]
.L200:
	ldr	w0, [sp, 16]
	bl	putint
	mov	w0, 10
	bl	putch
	ldr	w0, [sp, 20]
	add	w0, w0, 1
	str	w0, [sp, 20]
.L2:
	ldr	w1, [sp, 20]
	ldr	w0, [sp, 24]
	cmp	w1, w0
	blt	.L201
	mov	w0, 0
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
