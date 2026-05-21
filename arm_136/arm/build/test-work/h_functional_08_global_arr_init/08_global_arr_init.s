  .arch armv8-a
  .file "program.sy"


  .bss
  .global a0
  .align 2
a0:
  .zero 12

  .data
  .global b0
  .align 2
b0:
  .word 0
  .word 1
  .word 0
  .word 0

  .data
  .global c0
  .align 2
c0:
  .word 2
  .word 8
  .word 6
  .word 3
  .word 9
  .word 1
  .word 5

  .bss
  .global d0
  .align 2
d0:
  .zero 44

  .data
  .global e0
  .align 2
e0:
  .word 22
  .word 33

  .bss
  .global f0
  .align 2
f0:
  .zero 24

  .data
  .global g0
  .align 2
g0:
  .word 85
  .word 0
  .word 1
  .word 29
  .word 0
  .word 0
  .word 0
  .word 0
  .word 0

  .bss
  .global a
  .align 2
a:
  .zero 60

  .bss
  .global b
  .align 2
b:
  .zero 60

  .data
  .global c
  .align 2
c:
  .word 1
  .word 2
  .word 3
  .word 4
  .word 5
  .word 6
  .word 7
  .word 8
  .word 9
  .word 10
  .word 11
  .word 12
  .word 13
  .word 14
  .word 15

  .data
  .global d
  .align 2
d:
  .word 1
  .word 2
  .word 3
  .word 4
  .word 5
  .word 6
  .word 7
  .word 8
  .word 9
  .word 10
  .word 11
  .word 12
  .word 13
  .word 14
  .word 15

  .data
  .global e
  .align 2
e:
  .word 1
  .word 2
  .word 3
  .word 4
  .word 5
  .word 6
  .word 7
  .word 8
  .word 9
  .word 10
  .word 11
  .word 12
  .word 13
  .word 14
  .word 15

  .bss
  .global f
  .align 2
f:
  .zero 20

  .data
  .global g
  .align 2
g:
  .word 1
  .word 2
  .word 3
  .word 4
  .word 0
  .word 0
  .word 7
  .word 0
  .word 0
  .word 10
  .word 11
  .word 12
  .word 0
  .word 0
  .word 0

  .bss
  .global h
  .align 2
h:
  .zero 12

  .data
  .global i
  .align 2
i:
  .word 1
  .word 2
  .word 3
  .word 4
  .word 0
  .word 0
  .word 0
  .word 0
  .word 0
  .word 0
  .word 0
  .word 0
  .word 5
  .word 0
  .word 0
  .word 0
  .word 0
  .word 0
  .word 0
  .word 0
  .word 0
  .word 0
  .word 0
  .word 0

  .text

  .global main
  .type main, %function
main:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  mov w0, #5
  b .Lret_main_0
  mov w0, #0
.Lret_main_0:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size main, .-main
