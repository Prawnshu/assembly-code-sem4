; add 2 128 bit registers
.global _start

_start:
    ldr r0, =num1
    ldr r1, =num2
    ldr r6, =ans
    mov r9, #4  ; counter
    loop:   
        ldr r3, [r0]
        ldr r4, [r1]
        adcs r5, r3, r4
        str r5, [r6]
        add r0, r0, #4
        add r1, r1, #4
        add r6, r6, #4
        ;ldr r0, [r0], #4
        ;ldr r1, [r1], #4
        ;ldr r6, [r6], #4
        subs r9, r9, #1
        bne loop
    swi 0x011


.data
num1: .word 0x12345678, 0x90abcde, 0x98765432, 0x12345678   ; msb to lsb coz little endian
num2: .word 0x12345678, 0x90abcde, 0x98765432, 0x12345678
ans: .word 0, 0, 0, 0