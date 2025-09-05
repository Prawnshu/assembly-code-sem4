; resultant sum half word wise 

	LDR R1,=A
	LDR R5,=SUM
	MOV R2, #10 ; COUNT
    MOV R4, #0  ; intermediary SUM
	
LOOP:	
    LDRB R3, [R1], #2
	ADD R4, R4, R3
    SUBS R2, R2, #1
    BNE LOOP
    STRHS R4, [R5]
	SWI 0X011


.TEXT
A: .HWORD 123,234,345,456,567,678,789,890,901,902      ; half word wise
SUM: .BYTE 5