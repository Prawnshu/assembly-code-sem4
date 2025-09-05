; WAP using ARM7TDMI ISA to multiply 2 matrices.
; use row major order
; assume sqaure matrices

@ for (i=0; i<n; i++) {
@     for (j=0; j<n; j++) {
@         C[i][j] = 0;
@         for (k=0; k<n; k++)
@             C[i][j] = C[i][j] + A[i][k] * B[k][j];
@     }
@ }

LDR R1, =A
LDR R2, =B
LDR R3, =C

MOV R4, #0 ; Index i
MOV R5, #0 ; Index j
MOV R6, #0 ; Index k

MOV R7, #3 ; Order of the matrix = 3
MOV R10, #4 ; 32 bit data

; A[i][k]
LOOP: MLA R8, R4, R7, R6 ; i * no. of elements in row (or no. of cols) + j
MLA R9, R8, R10, R1 ; gives the address of element A[i][k]
LDR R11, [R9]

; B[k][j]
MLA R8, R6, R7, R5 ; k * no. of cols + i
MLA R9, R8, R10, R2
LDR R12, [R9]

; C[i][j]
MLA R8, R4, R7, R5
MLA R9, R8, R10, R3
MLA R0, R11, R12, R0

STR R0, [R9]

ADD R6, R6, #1
CMP R6, R7
BNE LOOP
MOV R0, #0 ; C[i][j] reinitialized to 0
MOV R6, #0
ADD R5, R5, #1
CMP R5, R7
BNE LOOP
MOV R5, #0
ADD R4, R4, #1
CMP R4, R7
BNE LOOP
SWI 0x011

.DATA
A: .WORD 10,20,30,40,50,60,70,80,90
B: .WORD 5,6,7,8,9,10,11,12,13
C: .WORD 0,0,0,0,0,0,0,0,0