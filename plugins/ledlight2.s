MOV R4, #5

L2: MOV R0, #3
    SWI 0X201  ; to light up LE, R0 = 1 means right led light up, R0 = 2 means left LED, and R0 = 3 means both LED light up
    BL DELAY
    BL DELAY

    MOV R0, #0
    SWI 0X201
    BL DELAY
    BL DELAY

    SUBS R4, R4, #1
    BNE L2

SWI 0X011

; We interact with hardware devices (like LED here) using interrupts

; Introducing some delay
DELAY: MOV R2, #0XFF00
       L1: SUBS R2, R2, #1
       BNE L1
       MOV PC, LR


@ ADD R0, R0, #1
@ MOV R4, #128000
@ DELAY: SUB R4, R4, #1
@ CMP R4, #0