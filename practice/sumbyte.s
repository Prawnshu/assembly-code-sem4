; sum of n number bytewise

.data
a:.byte 1,2,3,4,5,6           ; can go for 4 bits so 0-15
sum:.word 0

.text
ldr r1, =a
mov r3, #0      ; sum
mov r4, #6      ; length

loop:
    ldrb r2, [r1]
    add r3, r3, r2
    add r1, r1, #1
    subs r4, r4, #1
    bne loop

ldr r5, =sum
str r3, [r5]
swi 0x011



