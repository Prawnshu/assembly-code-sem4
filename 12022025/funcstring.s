ldr r1, =msg1      
mov r2, #11
bl disp
swi 0x011

disp:
    ldrb r0, [r1], #1
    swi 0x00
    subs r2, r2, #1
    bne disp
    ;mov pc, lr      ; try using bx
    bx lr

.data
msg1: .asciz "Hello World"