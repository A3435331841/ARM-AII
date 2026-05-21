	.arch armv8-a

	.text
	.global getint,getch,getfloat,getarray,getfarray
	.global putint,putch,putfloat,putarray,putfarray,putf
	.global starttime,stoptime

	.global main
	.type main, %function
main:
	stp x29,x30,[sp,#-16]!
	mov x29,sp
	sub sp, sp, #16
.main_exit:
	mov sp,x29
	ldp x29,x30,[sp],#16
	ret
	.ident "SysY2022 Compiler"
	.section .note.GNU-stack,"",@progbits
