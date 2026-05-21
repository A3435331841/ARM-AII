  .arch armv8-a
  .file "program.sy"


  .data
  .global last_char
  .align 2
last_char:
  .word 32

  .bss
  .global num
  .align 2
num:
  .zero 4

  .bss
  .global other
  .align 2
other:
  .zero 4

  .bss
  .global cur_token
  .align 2
cur_token:
  .zero 4

  .text

  .global next_char
  .type next_char, %function
next_char:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  bl getch
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, last_char
  add  x2, x2, :lo12:last_char
  mov x16, x2
  str w1, [x16]
  adrp x9, last_char
  add  x9, x9, :lo12:last_char
  mov x16, x9
  ldr w0, [x16]
  b .Lret_next_char_0
  mov w0, #0
.Lret_next_char_0:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size next_char, .-next_char

  .global is_space
  .type is_space, %function
is_space:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str w0, [x16]
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #32
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t4
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #10
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t4
  mov w0, #0
  b .Lor_e5
.Lor_t4:
  mov w0, #1
.Lor_e5:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse2
  mov w0, #1
  b .Lret_is_space_1
  b .Lend_if3
.Lelse2:
  mov w0, #0
  b .Lret_is_space_1
.Lend_if3:
  mov w0, #0
.Lret_is_space_1:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size is_space, .-is_space

  .global is_num
  .type is_num, %function
is_num:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str w0, [x16]
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #48
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ge
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f9
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #57
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, le
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f9
  mov w0, #1
  b .Land_e10
.Land_f9:
  mov w0, #0
.Land_e10:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse7
  mov w0, #1
  b .Lret_is_num_6
  b .Lend_if8
.Lelse7:
  mov w0, #0
  b .Lret_is_num_6
.Lend_if8:
  mov w0, #0
.Lret_is_num_6:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size is_num, .-is_num

  .global next_token
  .type next_token, %function
next_token:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
.Lwcond12:
  adrp x9, last_char
  add  x9, x9, :lo12:last_char
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl is_space
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend13
  bl next_char
  b .Lwcond12
.Lwend13:
  adrp x9, last_char
  add  x9, x9, :lo12:last_char
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl is_num
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse14
  adrp x9, last_char
  add  x9, x9, :lo12:last_char
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #48
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, num
  add  x2, x2, :lo12:num
  mov x16, x2
  str w1, [x16]
.Lwcond16:
  bl next_char
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl is_num
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend17
  adrp x9, num
  add  x9, x9, :lo12:num
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #10
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  mul w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  adrp x9, last_char
  add  x9, x9, :lo12:last_char
  mov x16, x9
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #48
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, num
  add  x2, x2, :lo12:num
  mov x16, x2
  str w1, [x16]
  b .Lwcond16
.Lwend17:
  mov w0, #0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, cur_token
  add  x2, x2, :lo12:cur_token
  mov x16, x2
  str w1, [x16]
  b .Lend_if15
.Lelse14:
  adrp x9, last_char
  add  x9, x9, :lo12:last_char
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, other
  add  x2, x2, :lo12:other
  mov x16, x2
  str w1, [x16]
  bl next_char
  mov w0, #1
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  adrp x2, cur_token
  add  x2, x2, :lo12:cur_token
  mov x16, x2
  str w1, [x16]
.Lend_if15:
  adrp x9, cur_token
  add  x9, x9, :lo12:cur_token
  mov x16, x9
  ldr w0, [x16]
  b .Lret_next_token_11
  mov w0, #0
.Lret_next_token_11:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size next_token, .-next_token

  .global panic
  .type panic, %function
panic:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  mov w0, #112
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  mov w0, #97
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  mov w0, #110
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  mov w0, #105
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  mov w0, #99
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  mov w0, #33
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  mov w0, #10
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl putch
  add sp, sp, #16
  mov w0, #1
  neg w0, w0
  b .Lret_panic_18
  mov w0, #0
.Lret_panic_18:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size panic, .-panic

  .global get_op_prec
  .type get_op_prec, %function
get_op_prec:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str w0, [x16]
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #43
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t22
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #45
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t22
  mov w0, #0
  b .Lor_e23
.Lor_t22:
  mov w0, #1
.Lor_e23:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse20
  mov w0, #10
  b .Lret_get_op_prec_19
.Lelse20:
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #42
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t28
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #47
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t28
  mov w0, #0
  b .Lor_e29
.Lor_t28:
  mov w0, #1
.Lor_e29:
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t26
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #37
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbnz w0, .Lor_t26
  mov w0, #0
  b .Lor_e27
.Lor_t26:
  mov w0, #1
.Lor_e27:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse24
  mov w0, #20
  b .Lret_get_op_prec_19
.Lelse24:
  mov w0, #0
  b .Lret_get_op_prec_19
  mov w0, #0
.Lret_get_op_prec_19:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size get_op_prec, .-get_op_prec

  .global stack_push
  .type stack_push, %function
stack_push:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #8
  str x0, [x16]
  sub x16, x29, #12
  str w1, [x16]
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
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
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
  mov x2, x0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  mov x16, x2
  str w1, [x16]
  sub x16, x29, #12
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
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
.Lret_stack_push_30:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size stack_push, .-stack_push

  .global stack_pop
  .type stack_pop, %function
stack_pop:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #8
  str x0, [x16]
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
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
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr w0, [x16]
  sub x16, x29, #12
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
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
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
  mov x2, x0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  mov x16, x2
  str w1, [x16]
  sub x16, x29, #12
  ldr w0, [x16]
  b .Lret_stack_pop_31
  mov w0, #0
.Lret_stack_pop_31:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size stack_pop, .-stack_pop

  .global stack_peek
  .type stack_peek, %function
stack_peek:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #8
  str x0, [x16]
  sub x16, x29, #8
  ldr x0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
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
  sxtw x0, w0
  mov x9, #4
  mul x0, x0, x9
  mov x16, sp
  ldr x1, [x16]
  add sp, sp, #16
  add x0, x1, x0
  mov x16, x0
  ldr w0, [x16]
  b .Lret_stack_peek_32
  mov w0, #0
.Lret_stack_peek_32:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size stack_peek, .-stack_peek

  .global stack_size
  .type stack_size, %function
stack_size:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #8
  str x0, [x16]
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
  b .Lret_stack_size_33
  mov w0, #0
.Lret_stack_size_33:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size stack_size, .-stack_size

  .global eval_op
  .type eval_op, %function
eval_op:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  sub x16, x29, #4
  str w0, [x16]
  sub x16, x29, #8
  str w1, [x16]
  sub x16, x29, #12
  str w2, [x16]
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #43
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse35
  sub x16, x29, #8
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #12
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  add w0, w1, w0
  b .Lret_eval_op_34
.Lelse35:
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #45
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse37
  sub x16, x29, #8
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #12
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
  b .Lret_eval_op_34
.Lelse37:
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #42
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse39
  sub x16, x29, #8
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #12
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  mul w0, w1, w0
  b .Lret_eval_op_34
.Lelse39:
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #47
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse41
  sub x16, x29, #8
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #12
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sdiv w0, w1, w0
  b .Lret_eval_op_34
.Lelse41:
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #37
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse43
  sub x16, x29, #8
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #12
  ldr w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sdiv w2, w1, w0
  msub w0, w2, w0, w1
  b .Lret_eval_op_34
.Lelse43:
  mov w0, #0
  b .Lret_eval_op_34
  mov w0, #0
.Lret_eval_op_34:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size eval_op, .-eval_op

  .global eval
  .type eval, %function
eval:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #2080
  sub x9, x29, #1024
  mov x10, #1024
  add x10, x9, x10
.Lzero_46:
  str wzr, [x9], #4
  cmp x9, x10
  b.lt .Lzero_46
  sub x9, x29, #2048
  mov x10, #1024
  add x10, x9, x10
.Lzero_47:
  str wzr, [x9], #4
  cmp x9, x10
  b.lt .Lzero_47
  adrp x9, cur_token
  add  x9, x9, :lo12:cur_token
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ne
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse48
  bl panic
  b .Lret_eval_45
.Lelse48:
  adrp x9, num
  add  x9, x9, :lo12:num
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x0, x29, #1024
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl stack_push
  add sp, sp, #32
  bl next_token
.Lwcond50:
  adrp x9, cur_token
  add  x9, x9, :lo12:cur_token
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, eq
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend51
  adrp x9, other
  add  x9, x9, :lo12:other
  mov x16, x9
  ldr w0, [x16]
  sub x16, x29, #2052
  str w0, [x16]
  sub x16, x29, #2052
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl get_op_prec
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  eor w0, w0, #1
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse52
  b .Lwend51
.Lelse52:
  bl next_token
.Lwcond54:
  sub x0, x29, #2048
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  bl stack_size
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f56
  sub x0, x29, #2048
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  bl stack_peek
  add sp, sp, #16
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl get_op_prec
  add sp, sp, #16
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #2052
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  bl get_op_prec
  add sp, sp, #16
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ge
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Land_f56
  mov w0, #1
  b .Land_e57
.Land_f56:
  mov w0, #0
.Land_e57:
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend55
  sub x0, x29, #2048
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  bl stack_pop
  add sp, sp, #16
  sub x16, x29, #2056
  str w0, [x16]
  sub x0, x29, #1024
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  bl stack_pop
  add sp, sp, #16
  sub x16, x29, #2060
  str w0, [x16]
  sub x0, x29, #1024
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  bl stack_pop
  add sp, sp, #16
  sub x16, x29, #2064
  str w0, [x16]
  sub x16, x29, #2060
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #2064
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #2056
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  add x16, sp, #32
  ldr w2, [x16]
  bl eval_op
  add sp, sp, #48
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x0, x29, #1024
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl stack_push
  add sp, sp, #32
  b .Lwcond54
.Lwend55:
  sub x16, x29, #2052
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x0, x29, #2048
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl stack_push
  add sp, sp, #32
  adrp x9, cur_token
  add  x9, x9, :lo12:cur_token
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #0
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  cmp  w1, w0
  cset w0, ne
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lelse58
  bl panic
  b .Lret_eval_45
.Lelse58:
  adrp x9, num
  add  x9, x9, :lo12:num
  mov x16, x9
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x0, x29, #1024
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl stack_push
  add sp, sp, #32
  bl next_token
  b .Lwcond50
.Lwend51:
  bl next_token
.Lwcond60:
  sub x0, x29, #2048
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  bl stack_size
  add sp, sp, #16
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend61
  sub x0, x29, #2048
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  bl stack_pop
  add sp, sp, #16
  sub x16, x29, #2068
  str w0, [x16]
  sub x0, x29, #1024
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  bl stack_pop
  add sp, sp, #16
  sub x16, x29, #2072
  str w0, [x16]
  sub x0, x29, #1024
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  bl stack_pop
  add sp, sp, #16
  sub x16, x29, #2076
  str w0, [x16]
  sub x16, x29, #2072
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #2076
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x16, x29, #2068
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  add x16, sp, #32
  ldr w2, [x16]
  bl eval_op
  add sp, sp, #48
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  sub x0, x29, #1024
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  add x16, sp, #16
  ldr w1, [x16]
  bl stack_push
  add sp, sp, #32
  b .Lwcond60
.Lwend61:
  sub x0, x29, #1024
  sub sp, sp, #16
  mov x16, sp
  str x0, [x16]
  mov x16, sp
  ldr x0, [x16]
  bl stack_peek
  add sp, sp, #16
  b .Lret_eval_45
  mov w0, #0
.Lret_eval_45:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size eval, .-eval

  .global main
  .type main, %function
main:
  stp x29, x30, [sp, #-16]!
  mov x29, sp
  sub sp, sp, #16
  bl getint
  sub x16, x29, #4
  str w0, [x16]
  bl getch
  bl next_token
.Lwcond63:
  sub x16, x29, #4
  ldr w0, [x16]
  cmp  w0, #0
  cset w0, ne
  cbz w0, .Lwend64
  bl eval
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
  sub x16, x29, #4
  ldr w0, [x16]
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov w0, #1
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub w0, w1, w0
  sub sp, sp, #16
  mov x16, sp
  str w0, [x16]
  mov x16, sp
  ldr w1, [x16]
  add sp, sp, #16
  sub x16, x29, #4
  str w1, [x16]
  b .Lwcond63
.Lwend64:
  mov w0, #0
  b .Lret_main_62
  mov w0, #0
.Lret_main_62:
  mov sp, x29
  ldp x29, x30, [sp], #16
  ret
  .size main, .-main
