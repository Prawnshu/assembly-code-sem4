; write a function to push the registers into memory using functions
; or write a program to save the content of the register on the memory
; register parameter passing method

.global _start
_start:
    ldr r3, =array 
    mov r0, #1
    mov r1, #2
    mov r2, #3
    bl saver
    swi 0x011

    saver:
        stmia r3!, {r0-r2} ; push onto sys stack
        mov pc, r14

.data
array: .word 0,0,0