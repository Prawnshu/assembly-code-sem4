; usage of stack using ldm and stm instructions

.global _start
_start:
    ldr r1, =a
    ldr r2, =b
    ldmia r1!, {r4-r11}

    loop:   
        stmia r13!, {r4-r11} ; push onto sys stack
        ldmia r2!, {r4-r11} ; clear the content
        ldmdb r13!, {r4-r11} ; should fix the pop

    swi 0x011

.data
a: .word 1,2,3,4,5,6,7,8,0,0,0,0,0,0,0,0
b: .word 0,0,0,0,0,0,0,0