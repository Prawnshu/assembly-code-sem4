ldr r2, =string
ldr r3, =substring

outerloop:
    mov r6, r2       ; Save current main string pointer
    ldrb r4, [r2], #1
    cmp r4, #0       ; Check if end of main string
    beq notfound     ; If end, substring not found

    ldr r5, [r3]     ; Load first char of substring
    cmp r4, r5
    bne outerloop    ; If not matching, continue outer loop

    mov r7, r6       ; Save main string pointer for inner loop
    mov r8, r3       ; Save substring pointer for inner loop

innerloop:
    ldrb r4, [r7], #1
    ldrb r5, [r8], #1
    cmp r5, #0       ; Check if end of substring
    beq equal        ; If yes, substring fully matched
    cmp r4, r5
    bne outerloop    ; If mismatch, return to outer loop
    b innerloop      ; Continue checking next chars

notfound:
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
string: .asciz "HELLO"
substring: .asciz "HEL"
foundmsg: .asciz "FOUND"
notfoundmsg: .asciz "NOT FOUND"
