; even 00, odd ff
.global _start

_start: 
    mov r0, #6
    ands r1, r0, #1
    beq even
    mov r2, #0xff
    b done
    even: mov r2, #0x00
    done: swi 0x011
