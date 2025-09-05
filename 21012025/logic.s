.global _start

_start: 
    mov r0, #5
    mov r1, #0xa
    ;tst r1, r0
    ;ands r2, r1, r0
    bic r2, r0, r1

    mov r4, #0xffffffff   ; only 8 bit operands allowed in mov perhaps not
    mov r5, #0x6
    bic r6, r4, r5

