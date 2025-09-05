; initialize array and search for an element (linear search)
.global _start

_start:
    ldr r0, =array
    mov r2, #9      ; element to be found
    mov r3, #10
    loop: 
        ldr r1, [r0, #4]
        cmp r1, r2
        beq found
        ;add r0, r0, #4
        subs r3, r3, #1
        bne loop
    mov r5, #0
    b done
    found: 
        mov r5, #0xff        ; found
    done: 
        swi 0x011

.data 
array: .word 0,1,2,3,4,5,6,7,8,9