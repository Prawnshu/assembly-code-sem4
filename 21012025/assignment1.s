; 1) to find whether a given number is of even parity (number of 1s in data), 

.global _start

_start: 
    ldr r0, =number
    ldr r1, [r0]    ; loaded number
    mov r2, #32     ; counter
    mov r3, #0      ; 1 counter

    loop: 
        movs r1, r1, lsr #1      ; shifted now check carry
        bcs carry
        b notcarry
        carry: add r3, r3, #1
        notcarry: 
            sub r2, r2, #1
            cmp r2, #0
            bne loop

    ands r5, r3, #1      ; checking even, if 1 then odd, 0 then even
    beq even             ; 00 if odd, ff if even parity
    mov r6, #0x00
    b done
    even: mov r6, #0xff
    done: 
        swi 0x011

.data
    number: .word 10