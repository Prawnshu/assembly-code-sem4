.data
a:.word 21

.text
mul r0,r1,r2
ldr r0, =a
mov r1, #5
swp r2, r1, [r0]

swi 0x011

