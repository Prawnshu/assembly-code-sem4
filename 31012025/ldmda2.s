; gotta print first 8 through ldmda

; using ldmda
.global _start
_start:
    ; ldmda - load multiple decrement after, take content and put in highest register and decrement
    ldr r1, =loca
    ldr r2, =locb
    mov r3, #4
    add r1, r1, #28
    loop:   ; r1! is only for updating r1 value itself
        ldmda r1!, {r4-r11}
        stmda r2!, {r4-r11}     ; reverse of ldm instruction
        subs r3, r3, #1
        bne loop
    swi 0x011

.text
loca: .word 1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32
locb: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0

