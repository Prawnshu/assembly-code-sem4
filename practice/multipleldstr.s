.data
a:.word 1,2,3,4,6
b:.word 0,0,0,0,0

.text
ldr r0, =a
ldr r11, [r0]
ldr r1, =b
add r0, r0, #20
ldmdb r0!, {r2-r6}
stmia r1!, {r2,r6,r4,r5,r3}

swi 0x011




