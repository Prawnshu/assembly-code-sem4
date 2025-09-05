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
        
        mul r2, r1, r2
        sub r1, r1, #1
        bl factorial

        end:
            mov pc, r14