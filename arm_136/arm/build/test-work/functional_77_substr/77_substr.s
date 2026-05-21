  .arch armv8-a
  .file "program.sy"


  .text

  .global MAX
  .type MAX, %function
MAX:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str w0, [x16]
  sub x16, x29, #8
  str w1, [x16]
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #8
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse1
  sub x16, x29, #4
  ldr w0, [x16]
  b .Lret_MAX_0
  b .Lend_if2
.Lelse1:
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #8
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, gt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse3
  sub x16, x29, #4
  ldr w0, [x16]
  b .Lret_MAX_0
  b .Lend_if4
.Lelse3:
  sub x16, x29, #8
  ldr w0, [x16]
  b .Lret_MAX_0
.Lend_if4:
.Lend_if2:
  mov w0, #0
.Lret_MAX_0:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size MAX, .-MAX

  .global max_sum_nonadjacent
  .type max_sum_nonadjacent, %function
max_sum_nonadjacent:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #80
  sub x16, x29, #8
  str x0, [x16]
  sub x16, x29, #12
  str w1, [x16]
  sub x9, x29, #76
  mov x10, #64
  add x10, x9, x10
.Lzero_6:
  str wzr, [x9], #4
  cmp x9, x10
  b.lt .Lzero_6
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #0
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x0, x29, #76
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #0
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x2, x0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  mov x16, x2
  str w1, [x16]
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #1
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #0
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl MAX
  add sp, sp, #32
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x0, x29, #76
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #1
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x2, x0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  mov x16, x2
  str w1, [x16]
  mov w0, #2
  sub x16, x29, #80
  str w0, [x16]
.Lwcond7:
  sub x16, x29, #80
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #12
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, lt
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend8
  sub x0, x29, #76
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #80
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x0, x29, #76
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #80
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #2
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #80
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl MAX
  add sp, sp, #32
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x0, x29, #76
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #80
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x2, x0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  mov x16, x2
  str w1, [x16]
  sub x16, x29, #80
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #80
  str w1, [x16]
  b .Lwcond7
.Lwend8:
  sub x0, x29, #76
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #12
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr w0, [x16]
  b .Lret_max_sum_nonadjacent_5
  mov w0, #0
.Lret_max_sum_nonadjacent_5:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size max_sum_nonadjacent, .-max_sum_nonadjacent

  .global longest_common_subseq
  .type longest_common_subseq, %function
longest_common_subseq:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #1072
  sub x16, x29, #8
  str x0, [x16]
  sub x16, x29, #12
  str w1, [x16]
  sub x16, x29, #24
  str x2, [x16]
  sub x16, x29, #28
  str w3, [x16]
  sub x9, x29, #1052
  mov x10, #1024
  add x10, x9, x10
.Lzero_10:
  str wzr, [x9], #4
  cmp x9, x10
  b.lt .Lzero_10
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #1056
  str w1, [x16]
.Lwcond11:
  sub x16, x29, #1056
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #12
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, le
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend12
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #1060
  str w1, [x16]
.Lwcond13:
  sub x16, x29, #1060
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #28
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, le
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend14
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #1056
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #24
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #1060
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse15
  sub x0, x29, #1052
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #1056
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
  sxtw x0, w0
  mov x9, #64
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #1060
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x0, x29, #1052
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #1056
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #64
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #1060
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x2, x0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  mov x16, x2
  str w1, [x16]
  b .Lend_if16
.Lelse15:
  sub x0, x29, #1052
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #1056
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #64
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #1060
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x0, x29, #1052
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #1056
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
  sxtw x0, w0
  mov x9, #64
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #1060
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl MAX
  add sp, sp, #32
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x0, x29, #1052
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #1056
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #64
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #1060
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x2, x0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  mov x16, x2
  str w1, [x16]
.Lend_if16:
  sub x16, x29, #1060
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #1060
  str w1, [x16]
  b .Lwcond13
.Lwend14:
  sub x16, x29, #1056
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #1056
  str w1, [x16]
  b .Lwcond11
.Lwend12:
  sub x0, x29, #1052
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #12
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #64
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  sub x16, x29, #28
  ldr w0, [x16]
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr w0, [x16]
  b .Lret_longest_common_subseq_9
  mov w0, #0
.Lret_longest_common_subseq_9:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size longest_common_subseq, .-longest_common_subseq

  .global main
  .type main, %function
main:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #128
  sub x9, x29, #60
  mov x10, #60
  add x10, x9, x10
.Lzero_18:
  str wzr, [x9], #4
  cmp x9, x10
  b.lt .Lzero_18
  mov w0, #8
  sub x16, x29, #60
  str w0, [x16]
  mov w0, #7
  sub x16, x29, #56
  str w0, [x16]
  mov w0, #4
  sub x16, x29, #52
  str w0, [x16]
  mov w0, #1
  sub x16, x29, #48
  str w0, [x16]
  mov w0, #2
  sub x16, x29, #44
  str w0, [x16]
  mov w0, #7
  sub x16, x29, #40
  str w0, [x16]
  mov w0, #0
  sub x16, x29, #36
  str w0, [x16]
  mov w0, #1
  sub x16, x29, #32
  str w0, [x16]
  mov w0, #9
  sub x16, x29, #28
  str w0, [x16]
  mov w0, #3
  sub x16, x29, #24
  str w0, [x16]
  mov w0, #4
  sub x16, x29, #20
  str w0, [x16]
  mov w0, #8
  sub x16, x29, #16
  str w0, [x16]
  mov w0, #3
  sub x16, x29, #12
  str w0, [x16]
  mov w0, #7
  sub x16, x29, #8
  str w0, [x16]
  mov w0, #0
  sub x16, x29, #4
  str w0, [x16]
  sub x9, x29, #112
  mov x10, #52
  add x10, x9, x10
.Lzero_19:
  str wzr, [x9], #4
  cmp x9, x10
  b.lt .Lzero_19
  mov w0, #3
  sub x16, x29, #112
  str w0, [x16]
  mov w0, #9
  sub x16, x29, #108
  str w0, [x16]
  mov w0, #7
  sub x16, x29, #104
  str w0, [x16]
  mov w0, #1
  sub x16, x29, #100
  str w0, [x16]
  mov w0, #4
  sub x16, x29, #96
  str w0, [x16]
  mov w0, #2
  sub x16, x29, #92
  str w0, [x16]
  mov w0, #4
  sub x16, x29, #88
  str w0, [x16]
  mov w0, #3
  sub x16, x29, #84
  str w0, [x16]
  mov w0, #6
  sub x16, x29, #80
  str w0, [x16]
  mov w0, #8
  sub x16, x29, #76
  str w0, [x16]
  mov w0, #0
  sub x16, x29, #72
  str w0, [x16]
  mov w0, #1
  sub x16, x29, #68
  str w0, [x16]
  mov w0, #5
  sub x16, x29, #64
  str w0, [x16]
  mov w0, #15
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x0, x29, #60
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl max_sum_nonadjacent
  add sp, sp, #32
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putint
  add sp, sp, #16
  mov w0, #10
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  mov w0, #13
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x0, x29, #112
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov w0, #15
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x0, x29, #60
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  add x16, sp, #32
  ldr x2, [x16]
  add x16, sp, #48
  ldr w3, [x16]
  bl longest_common_subseq
  add sp, sp, #64
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putint
  add sp, sp, #16
  mov w0, #10
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  mov w0, #0
  b .Lret_main_17
  mov w0, #0
.Lret_main_17:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size main, .-main
