; WAP using ARM7TDMI ISA to multiply 2 matrices.
; use row major order
; assume square matrices

@ for (i=0; i<n; i++) {
@     for (j=0; j<n; j++) {
@         C[i][j] = 0;
@         for (k=0; k<n; k++)
@             C[i][j] = C[i][j] + A[i][k] * B[k][j];
@     }
@ }

ldr r1, =A
ldr r2, =B
ldr r3, =C

mov r4, #0 ; Index i
mov r5, #0 ; Index j
mov r6, #0 ; Index k

mov r7, #3 ; Order of the matrix = 3
mov r10, #4 ; 32 bit data

; A[i][k]
loop: 
    mla r8, r4, r7, r6 ; i * no. of elements in row (or no. of cols) + j
    mla r9, r8, r10, r1 ; gives the address of element A[i][k]
    ldr r11, [r9]

    ; B[k][j]
    mla r8, r6, r7, r5 ; k * no. of cols + i
    mla r9, r8, r10, r2
    ldr r12, [r9]

    ; C[i][j]
    mla r8, r4, r7, r5
    mla r9, r8, r10, r3
    mla r0, r11, r12, r0

    str r0, [r9]

    add r6, r6, #1
    cmp r6, r7
    bne loop

    mov r0, #0 ; C[i][j] reinitialized to 0
    mov r6, #0
    add r5, r5, #1
    cmp r5, r7
    bne loop
    
    mov r5, #0
    add r4, r4, #1
    cmp r4, r7
    bne loop
swi 0x011

.data
A:.word 10,20,30,40,50,60,70,80,90
B:.word 5,6,7,8,9,10,11,12,13
C:.word 0,0,0,0,0,0,0,0,0