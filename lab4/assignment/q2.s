; WRITE A PROGRAM TO SWP FIRST AND LAST CHARACTER OF A GIVEN STRING
; traverse to end, load first and last then strb swap
ldr r2, =string
mov r3, r2
last:
    ldrb r4, [r3], #1  
    cmp r4, #0          
    bne last  
    sub r3, r3, #2 

ldrb r4, [r2]
ldrb r5, [r3]
strb r5, [r2]
strb r4, [r3]

ldr r0, =string
swi 0x02
swi 0x011

.data
string:.asciz "HELLO"