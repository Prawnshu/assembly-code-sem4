mov r0, #1
mov r1, #2
bl function
swi 0x011

function:
    str r0, [r13]
    mov r0, r1
    ldr r1, [r13]
    mov pc, lr