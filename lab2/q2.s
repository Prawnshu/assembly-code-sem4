; program to find factorial of a number

.global _start

_start:
    mov r0, #0  ; factorial
    mov r1, #1
    cmp r0, #0
    beq done
    loop:
        mul r1, r0, r1
        subs r0, r0, #1
        bne loop
    done:
    swi 0x011