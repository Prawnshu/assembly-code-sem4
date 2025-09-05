; Problem statement: write an ARM assembly program to evaluate a postfix expression using
; stack. The program should support the basic arithmetic operations: addition (+), subtraction
; (-).The operands will be single-digit integers (1-9).

ldr r0, =string

loop:
    ; basically loop until the null branch takes you out of it
    ldrb r1, [r0], #1
    cmp r1, #'+'    ; addition
    beq add
    cmp r1, #'-'    ; subtraction
    beq sub
    cmp r1, #0      ; comparison with null character
    beq null
    b operand
    add: 
        ; pop operands from stack and operate
        ldmdb r13!, {r3,r4}
        add r2, r3, r4
        str r2, [r13], #4
        b loop

    sub:
        ; pop operands from stack and operate, perhaps use rsb
        ldmdb r13!, {r3,r4}
        sub r2, r3, r4
        str r2, [r13], #4
        b loop
    
    operand:
        ; push operand to stack
        sub r1, r1, #'0'
        str r1, [r13], #4
        b loop

null:
    ; handle null character and save result
    ldmdb r13!, {r3}    ; result in r3 register
    swi 0x011


.data
string: .asciz "53+82--\0"



