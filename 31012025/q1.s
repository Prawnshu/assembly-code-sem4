; write a program to implement a stack using ldm stm instructions

.global _start
_start:
    ldr r1, =a
    ldr r2, =b
    ;ldmia r1, {r4-r11} ; read data from memory, removed r1! because we're just loading
    ldmia r1!, {r4-r11}

    loop:   
        stmia r1!, {r4-r11} ; push
        ldmia r2!, {r4-r11} ; clear the content
        ;ldmia r1!, {r4-r11} ; pop
        ldmdb r1!, {r4-r11} ; should fix the pop

    swi 0x011

.data
a: .word 1,2,3,4,5,6,7,8,0,0,0,0,0,0,0,0
b: .word 0,0,0,0,0,0,0,0