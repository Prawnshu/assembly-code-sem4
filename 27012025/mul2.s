.global _start
_start:
    ldr r0, =A
    ldr r1, =B
    ldr r2, [r0]
    ldr r3, [r1]
    ;mul r4, r2, r3
    smull r6, r5, r2, r3        ; r5 least significant bits
    ldr r7, =C
    ldr r8, [r7]
    mov r8, r8, lsr #1
    swi 0x011

.data
A: .word 0x12345678
B: .word 0x2
C: .word 0xffffffff