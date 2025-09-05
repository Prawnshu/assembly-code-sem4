; putting 16 in register instead
.global _start

_start: 
    mov r0, #16
    mov r1, r0, lsl #4
    mov r2, r0, lsl #3
    add r3, r2, r1
    swi 0x011