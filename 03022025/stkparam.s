; consider 8 bit bcd number eg: 0x54

.global _start
_start:
    MOV R1, #0X54   ; STACK PARAMETER PASSING
    MOV R4, #0   ; REGISTER PARAMETER PASSING
    STMIA R13!, {R1}
    BL SUM
    LDR R10, [R13]  ; POPPING FROM STACK
    SWI 0X011

    SUM:
        SUB R13, R13, #4
        LDR R2, [R13]

        AND R3, R2, #0x0F
        ADD R4, R4, R3

        MOV R2, R2, LSR #4
        AND R3, R2, #0x0F
        ADD R4, R4, R3
        STR R4, [R13]   ; STORE BACK IN STACK

        MOV PC, LR


