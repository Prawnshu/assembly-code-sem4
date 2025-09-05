;q1 write a program in arm7tdmi - isa to check whether a given number is odd or even
; r3 ff for odd, 00 for even

.global _start
_start: 
    mov r0, #5
    mov r1, #1

    and r2, r0, r1
    cmp r2, #0
    beq even
    mov r3, #0xff
    b done

    even: 
        mov r3, #0x00
    
    done: 
        swi 0x011