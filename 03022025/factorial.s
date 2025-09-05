; factorial using functions

.global _start
_start:
    mov r1, #3
    mov r2, #1

    bl factorial
    swi 0x011

    factorial: 
    ; handle 0
        cmp r1, #0
        beq end
        loop:
            mul r2, r1, r2
            subs r1, r1, #1
            bne loop
        end:
            mov pc, r14