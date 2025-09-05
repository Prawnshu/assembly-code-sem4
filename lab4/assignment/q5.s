; WAP to find the display the occurrence of a character in a given string.

mov r10, #10 ; Length of MAINSTR
ldr r2, =MAINSTR
ldr r3, =SEARCHSTR
ldrb r5, [r3]

l2: ldrb r4, [r2], #1 ; addressing byte-wise to get it character-wise
    cmp r5, r4
    beq l1
    subs r10, r10, #1
    bne l2
    ldr r0, =MSG2
    b l3

l1: ldr r0, =MSG1
l3: swi 0x02
    cmp r10, #0
    beq l5
l4: rsb r6, r10, #10 ; r6 -> Position = Length - Count
    ; r6 has a BCD number, ensure that string length is less than 10
    mov r8, r6
    and r6, r6, #0xf0 ; to get first digit / first nibble
    orr r7, r6, #0x30 ; ASCII value of 0 is 48 -> 30 in hexadecimal
    mov r0, r7
    swi 0x00
    and r8, r8, #0x0f
    orr r8, r8, #0x30
    mov r0, r8
    swi 0x00
l5: swi 0x011

.data
MAINSTR: .asciz "HELLO"
SEARCHSTR: .asciz "L"
MSG1: .asciz "CHARACTER FOUND AT POSITION : "
MSG2: .asciz "CHARACTER NOT FOUND"
; Note : Can use either single or double quotes
