; multiply 16x24 using shift instructions, don't use mul

.global _start
_start:
    mov r0, #24
    mov r1, r0, lsl #4
    swi 0x011