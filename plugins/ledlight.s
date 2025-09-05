.text
mov r0, #9      ;5 = right 6 = left 7 = both 8 = none 9 = right

loop: 
    swi 0x201     ; to light up LED, r0 = 1 means right LED light up, r0=2 means left LED and r0=3 means both
    add r0, r0, #1
    mov r4,#128000
    delay: 
        subs r4, r4, #1
        cmp r4, #0
        bne delay
    cmp r0, #5
    ble loop

.end