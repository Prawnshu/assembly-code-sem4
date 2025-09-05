; write a program using ARM7TDMI ISA to multiply 2 matrices
; use row major order
; assume square matrices

ldr r1, =a
ldr r2, =b
ldr r3, =c
    mov r4, #0  ; i
    mov r5, #0  ; j
    mov r6, #0  ; k
    mov r7, #3  ; order b
    mov r10, #4 ; 32 bit data
    ;r4*r7+r6

loop:
    mla r8, r4, r7, r6
    mla r9, r8, r10, r1
    ldr r11, [r9]

    str r0, [r9]
    mla r8, r6, r7, r5
    mla r9, r8, r10, r2
    ldr r12, [r9]
    
    mla r8, r4, r7, r5
    mla r9, r8, r10, r3
    mla r0, r11, r12, r0

    str r0, [r9]

    add r6, r6, #1
    cmp r6, r7
    bne loop
    mov r6, #0
    add r5, r5, #1
    cmp r5, r7
    bne loop


.data
a:.word 1,2,3,4,5,6,7,8,9
b:.word 10,20,30,40,50,60,70,80,90
c:.word 0,0,0,0,0,0,0,0,0