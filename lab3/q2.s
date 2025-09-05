; write a program to add n numbers in an array which are accessed byte wise

ldr r1, =A      ; start address
mov r2, #10     ; count
mov r4, #0      ; intermediary result

loop: 
    ldrb r3, [r1], #1   ; byte wise load (word is 4 bytes)
    add r4, r4, r3
    subs r2, r2, #1
    bne loop

ldr r5, =ans
strb r4, [r5]
swi 0x011

.data
A: .byte 1,2,3,4,5,6,7,8,9
ans: .byte 0