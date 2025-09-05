; 2) to multiply 38x72 without using mul instruction, use barrel shifter, any number can be considered as multiplier
.global _start

_start: 
    mov r0, #38
    mov r1, r0, lsl #6
    mov r2, r0, lsl #3
    add r3, r1, r2
