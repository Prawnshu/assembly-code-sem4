ldr r1, =msg1       ; prints only from r0, string print is 0x02, character character(bytewise) is 0x00
mov r2, #11
loop:
    ldrb r0, [r1], #1
    swi 0x00
    subs r2, r2, #1
    bne loop
swi 0x011

.data
msg1: .asciz "Hello World"