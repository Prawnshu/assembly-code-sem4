;FIND SUBSTRING IN MAIN STRING. DISPLAY FOUND OR NOT FOUND

ldr r2, =string
ldr r3, =substring

outerloop:
    mov r6, r2
    ldrb r4, [r2], #1
    ldrb r5, [r3]
    cmp r4, r5
    beq innerloop
    b outer
    innerloop:
        ldrb r7, [r6, #1]!
        ldrb r5, [r3, #1]!  ; on second char (first iter)
        ;ldrb r7, [r6], #1
        ;ldrb r5, [r3], #1
        cmp r5, #0       ; Check if end of substring
        beq equal
        cmp r7, r5
        bne outer
        b innerloop
        ; 2 cases if it reaches here - equal and null character, not equal
        

    outer:
        cmp r4, #0      ; exit if null on main string
        bne outerloop

ldr r9, =notfoundmsg
mov r0, r9
swi 0x02
swi 0x011
equal:
    ldr r9, =foundmsg
    mov r0, r9
    swi 0x02
    mov r11, #1
    swi 0x011


.data
string:.asciz "HELLO"
substring:.asciz "HEL"
foundmsg:.asciz "FOUND"
notfoundmsg:.asciz "NOT FOUND"