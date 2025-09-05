; program to find sum of n numbers

.data
num:.word 1,2,3,4,5,6,7
sum:.word 0

.text
ldr r0, =num
mov r2, #7      ;length

loop:
    ldr r1, [r0], #4    ; post increment
    add r3, r3, r1
    subs r2, r2, #1
    bne loop

swi 0x011