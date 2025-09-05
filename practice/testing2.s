ldr r0, =a
ldr r1, [r0]
ldr r2, =b
ldr r3, [r2]
bl multiply
swi 0x011

multiply:
    mov r4, #0
    cmp r3, #0
    bgt loop
    loop:
        add r4, r4, r1
        subs r3, r3, #1
        bne loop
    mov pc, lr

.data 
a:.word 2
b:.word 5