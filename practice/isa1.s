; Convert a given 2 digit hexadecimal number to ASCII CODE and store the result in the memory location X and X+1 using ARM7TDMI – ISA.
; orr with #0x30 to convert to ascii

; find largest 4 byte(32 bit) element stored in array a

mov r0, #7      ; counter
ldr r1, =A
ldr r2, [r1]      ; largest
loop:
    ldr r3, [r1], #4
    cmp r3, r2  
    bgt greater
    b else
    greater:
        mov r2, r3
    else:   
        subs r0, r0, #1
        bne loop
ldr r10, =largest
str r2, [r10]
swi 0x011


.data
A:.word 1,2,5,10,8,3,9
largest:.word 0


;int example( int g, int h, int I, int j)
;{ int f;
; f= (g+h)-(i+j);
;return f;
;}

ldr r0, =g
ldr r1, =h
ldr r2, =i
ldr r3, =j

bl example          ; branch and link   
example:
    mov r4, #0      ; int f
    add r5, r0, r1
    add r6, r2, r3
    sub r4, r5, r6
    mov pc, lr

.data
g:.word 5
h:.word 6
i:.word 7
j:.word 8


