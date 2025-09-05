; write a program to display bcd digits on the screen

mov r4, #0x56
and r5, r4, #0x0f
orr r3, r3, #0x30 
add r0, r5, #'0'        ; or perform or
swi 0x00
mov r4, r4, lsr #4
and r5, r4, #0x0f
add r0, r5, #'0'
swi 0x00
swi 0x011

.data
bcd: .asciz "56"