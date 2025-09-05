; consider a given set of n elements. check whether it is odd or even and store in locations as follows
; loceven: location even stores 
; locodd: location odd stores

.global _start
_start: 
    ldr r0, =array
    ldr r1, =loceven
    ldr r2, =locodd
    mov r3, #6      ; counter
    
    ldr r4, [r0]    ; contains the array

    loop: 
        tst r4, #1
        beq even 
        str r4, [r2]
        ldr r2, [r2], #4
        b done
        even: 
            str r4,[r1]
            ldr r1, [r1], #4
        done: 
            ldr r4, [r0, #4]!
            sub r3, r3, #1      ; check odd logic
            cmp r3, #0
            bne loop
    swi 0x011

.data 
    array: .word 10, 11, 12, 13, 14, 15
    loceven: .word 0, 0, 0, 0, 0, 0
    locodd: .word 0, 0, 0, 0, 0, 0