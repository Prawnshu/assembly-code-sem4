;find the largest 32 bit element stored in A

.data
a:.word 32,4,45,76,89,37
largest:.word 0

.text 
ldr r0, =a
mov r1, #6
mov r3, #0      ;largest

loop:
    ldr r2, [r0], #4
    cmp r2, r3
    movgt r3, r2
    subs r1,r1,#1
    bne loop

ldr r5, =largest
str r3, [r5]
swi 0x011



