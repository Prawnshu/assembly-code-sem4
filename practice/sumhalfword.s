; program to find the sum of n numbers using half word

.data
a:.hword 0x01, 0x20, 0x30
sum:.word 0x00

.text
ldr r0, =a
mov r1, #3
mov r3, #0

loop:
    ldrh r2, [r0]
    add r3, r3, r2
    add r0, r0, #2
    subs r1, r1, #1
    bne loop

ldr r4, =sum
strh r3, [r4]
swi 0x011 

