; tester beq - checks 0 flag, z = 1, branch is taken
; convert do while to while loop

ldr r1, =a
mov r3, #0  ; intermediate result
mov r4, #5  ; initialise counter
ldr r5, =sum

cmp r4, #0
beq outloop

loop:   ldr r2, [r1]
        add r3, r3, r2      ; direct [r1] not allowed
        add r1, r1, #4      ; point to next position
        sub r4, r4, #1      ; decrement count

cmp r4, #0
bne loop

outloop: 
str r3, [r5]

swi 0x011

; assembler directives (data segment non-executable)
.text
a:.word 1,2,3,4,5
sum: .word 0

.end