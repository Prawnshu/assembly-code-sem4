.global _start
_start: 
    LDR R0, =MATA ; Start address 
    LDR R10, =MATB 
    MOV R1, #0 ; i 
    MOV R2, #0 ; j 
    MOV R3, #3 ; rows 
    MOV R4, #3 ; cols 
    MOV R5, #4 ; no. of bytes 
    MOV R9, #0 ; Sum 
    L1: 
        MLA R6, R1, R4, R2 ; R6 = R1*R4 + R2 
        MLA R7, R6, R5, R0 ; R7 = R6*R5 + R0 
        LDR R8, [R7] 
        @MLA R7, R6, R5, R10 ; R7 = R6*R5 + R10 
        SUB R7, R7, R0 
        ADD R7, R7, R10 
        LDR R11, [R7] 
        MUL R8, R11, R8 
        ADD R9, R8, R9 
        ADD R2, R2, #1 
        CMP R2, R4 
        BNE L1 
    MOV R2, #0 
    ADD R1, R1, #1 
    CMP R1, R3 
    BNE L1 
    SWI 0X011 
.TEXT 
MATA: .WORD 1,2,3,4,5,6,7,8,9 
MATB: .WORD 5,6,7,8,9,1,2,3,4