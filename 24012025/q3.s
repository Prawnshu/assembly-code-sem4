; write a program arm7tdmi isa to find the sum of all positive numbers in an array
; use pre indexing with write back addressing mode

.global _start
_start:
    ldr r0, =array
    sub r0, r0, #4
    mov r3, #0      ; sum
    mov r1, #5
    loop:
        ldr r2, [r0, #4]!        ; 4 because byte addressable
        ;movs r2, r2
        ;cmp r2, #0
        ;blt skip
        movs r4, r2, lsl #1
        bcs skip        ; if 1 skip
        ;bcc skip         ; if 0 skip
        add r3, r3, r2
        skip: 
            subs r1, r1, #1
            bne loop

    swi 0x011


.data
array: .word -1,-2,1,3,4
sum: .word 0