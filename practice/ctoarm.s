; 1 x = (a+b) - c
ldr r0, =x
ldr r1, =a
ldr r1, [r1]
ldr r2, =b
ldr r2, [r2]
ldr r3, =c
ldr r3, [r3]

add r4, r1, r2
sub r5, r4, r3
str r5, [r0]
swi 0x011

.data
a:.word 2
b:.word 3
c:.word 4
x:.word 0