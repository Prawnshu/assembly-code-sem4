; program to add n numbers


ldr r1, =a
mov r3, #0  ; intermediate result
mov r4, #5  ; initialise counter
ldr r5, =sum

loop:   ldr r2, [r1]
        add r3, r3, r2      ; direct [r1] not allowed
        add r1, r1, #4      ; point to next position
        sub r4, r4, #1      ; decrement count

        cmp r4, #0
        bne loop    ; not equal to 0, loop is taken

str r3, [r5]

swi 0x011

; assembler directives (data segment non-executable)
.text
a:.word 1,2,3,4,5
sum: .word 0

.end