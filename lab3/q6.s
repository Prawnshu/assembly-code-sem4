; write a program in ARM7TDMI to generate a scalar matrix. access matrix elements in row major order
ldr r0, =mata
mov r1, #0
mov r2, #0
mov r3, #3
mov r4, #3
mov r5, #4  ; # of bytes
mov r9, #1

loop1:    
    cmp r1, r2
    beq l1
    mov r9, #0
l1:
    mov r9, #8
l2:
    mla r6, r1, r3, r2
    mla r7, r6, r5, r0
    str r9, [r7]
    add r2, r2, #1
    cmp r2, #3
    bne loop1

.data
mata: .word 0,0,0,0,0,0,0,0,0