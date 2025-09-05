; assignment 1 - write an assembly program using ARM7TDMI ISA to store 10 elements in an array 
; starting from location A, in reverse order


LDR R0,=ARR
ADD R0,R0,#36
LDR R1,=STORE
MOV R3,#10

LOOP:	LDR R2, [R0], #-4   ; Load current value and decrement R0
    	STR R2, [R1], #4    ; Store the value in B and increment R1
    	SUBS R3,R3,#1
    	BNE LOOP 
	SWI 0X011

.TEXT
ARR: .WORD 1,2,3,4,5,6,7,8,9,10
STORE: .WORD 0,0,0,0,0,0,0,0,0,0
