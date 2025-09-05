ldr r1, =array
ldr r2, =num
ldr r2, [r2]
mov r4, #5  ; length

loop:
    ldr r3, [r1], #4
    cmp r3, r2
    beq equal
    subs r4, r4, #1
    bne loop

mov r5, #0  ; not found
b end
equal:
    mov r5, #1  ; found
end:
    swi 0x011
.data
array:.word 1,2,3,4,5
num:.word 8 