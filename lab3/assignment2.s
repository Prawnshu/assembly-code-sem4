; assignment 2 - write a program to find the largest BCD digit in a 
; register OR find the largest digit in a 32 bit BCD number

    LDR R0,=NUMBER
	LDR R4,[R0]
    MOV R1,#0             ; R1 will store the largest BCD digit
	MOV R5,#8
    MOV R2,#0x0F          ; Mask to isolate the last BCD digit

    LARGEST:	
            AND R3, R4, R2         ; Mask the least significant BCD digit
    		CMP R3, R1             ; Compare it with the current largest
    		BLE UPDATE        ; Skip if R3 <= R1
    		MOV R1, R3             ; Update largest digit if R3 > R1
    UPDATE:	
        MOV R4, R4, LSR #4     ; Shift right to process the next BCD digit
		SUBS R5,R5,#1            
    	BNE LARGEST       

SWI 0x011

.DATA
NUMBER: .WORD 0xABFCE345