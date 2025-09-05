; find num in an array using functions both array and key passed to function
; use register parameter passing technique

.global _start

.text
_start:
    ldr r1, =array
    ldr r2, =key
    bl search
    swi 0x011

search: 
    ldr r4, [r2]
    mov r5, #4

loop: 
    ldr r3, [r1], #4
    cmp r3, r4
    beq l1
    subs r5, r5, #1
    bne loop
    mov r0, #00
    mov pc, r14 

l1:
    mov r0, #01
    mov pc, lr  


.data
key: .word 5
array:.word 1,2,3,5