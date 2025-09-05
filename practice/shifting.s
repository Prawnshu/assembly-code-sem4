.data
a:.byte 20,50,38,45
b:.hword 4567
c:.byte 15,31

.text
ldr r0, =a
ldr r1, =b
mov r10, #0xD9
mov r10,r10, lsl #4     ; 4 bits

