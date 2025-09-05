; program to display first occurrence of character in sentence in given string

mov r4, #0      ; counter
ldr r2, =mainstr
ldr r3, =searchstr
ldrb r6, [r3]
loop:
    ldrb r5, [r2], #1
    add r4, r4, #1      ; counter
    cmp r5, r6
    beq equal
    cmp r5, #0
    bne loop

; if its here then its null character print not found

swi 0x011

equal:
    ; print equal message and counter
    ; mask the counter r4
    and r7, r7, #0xf0
    orr r7, r7, #30
    mov r8, r7      ; moved to printer
    and r7, r7, #0xf0
    orr r7, r7, #30
    orr r0, r8, r7 
    swi 0x00
    swi 0x011





.data
mainstr:.asciz "IS BOND"
searchstr:.asciz "I"
; character found at position _
; character not found