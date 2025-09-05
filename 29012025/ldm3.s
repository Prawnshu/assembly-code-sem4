ldr r1, =loca
ldr r2, =locb
mov r3, #4
loop:   ; r1! is only for updating r1 value itself
    ldmia r1!, {r11,r10,r7-r9,r6,r5,r4}  ; loads it in ascending register number, order given doesn't matter, multiple ways to express the order
    stmia r2!, {r4-r11}     ; reverse of ldm instruction
    subs r3, r3, #1
    bne loop
swi 0x011
.text
loca: .word 1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32
locb: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0