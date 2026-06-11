.syntax unified
.cpu cortex-m4
.thumb

.global lab1
.type lab1, %function

lab1:
  push {r4, r5, r6, lr} // збереження регістрів і адреси повернення

  mov  r0, #7 // a
  mov  r1, #6 // b
  mov  r2, #5 // c

  mul  r3, r0, r1 // r3 = a * b
  cmp  r3, #10 // перевірка умови a * b >= 10
  blt  product_less // перехід, якщо добуток менший 10

  orr  r4, r0, r1 // r4 = a OR b
  mul  r0, r4, r2 // r0 = (a OR b) * c
  b    finish // перехід до завершення

product_less:
  mul  r0, r3, r2 // r0 = a * b * c

finish:
  pop  {r4, r5, r6, pc} // повернення з підпрограми
.size lab1, .-lab1
