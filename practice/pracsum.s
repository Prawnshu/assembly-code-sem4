.global _start
_start:
    ldr r0, =list
    ldr r1, =sum
    ldr r2, [r0]    ; list
    ldr r3, [r1]    ; sum
    mov r4, #5  ; counter

    cmp r4, #0
    bne loop
    beq default

    loop:
        ldr r2, [r0], #4
        add r3, r3, r2
        sub r4, r4, #1
        cmp r4, #0
        bne loop

    default:
        str r3, [r1]

.data
list: .word 1,2,3,4,5
sum: .word 0