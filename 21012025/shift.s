.global _start

_start: 
    mov r0, #5  ; 0101 = 5
    mov r1, r0, lsl #1  ; 1010 = 10
    ;lsl r1, r0, lsl #1
