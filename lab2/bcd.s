; Find sum of digits of a BCD Number 
 
.global _start
_start: 
    MOV R5,#8 
    MOV R4,#0 
    LDR R1,=A 
    LDR R2,[R1]

    L1:  
        AND R3,R2,#0x0F 
        ADD R4,R4,R3 
        MOV R2,R2,LSR#4 
        SUBS R5,R5,#1 
        BNE L1 
    SWI 0x011 

.data
A: .WORD 0x00010111