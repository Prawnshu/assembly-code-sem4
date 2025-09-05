;While ( i ++ <= 10 )
;{
;If ( X [ i ] == Y [ i ] )
;Z [ i ] = X [ i ] * Y [ i ] ;
;}
.data
X:.word 1,2,3,4,5,6,7,8,9,10
Y:.word 1,2,3,4,5,6,7,8,9,10
Z:.word 0,0,0,0,0,0,0,0,0,0


.text
LDR R1,=X
LDR R2,=Y
LDR R3,=Z
MOV R5,#0

WHILE: 
    ADD R5,R5,#1
    LDR R7,[R1,R5,LSL #2]
    LDR R8,[R2,R5, LSL #2]
    LDR R9,[R3,R5, LSL #2]
    CMP R7,R8
    MULEQ R9,R7,R8
    STREQ R9,[R3,R5,LSL #2]
    CMP R5,#11
    BNE WHILE
SWI 0X011



