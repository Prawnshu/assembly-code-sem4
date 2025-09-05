; consider a given set of n elements. check whether it is odd or even and find sum of odd and even
; loceven: location even stores 
; locodd: location odd stores

.global _start
_start: 
    ldr r0, =array
    ldr r1, =loceven
    ldr r2, =locodd
    mov r3, #6      ; counter
    
    ldr r4, [r0]    ; contains the array

    mov r5, #0  ; odd sum
    mov r6, #0  ; even sum

    loop: 
        tst r4, #1
        beq even 
        str r4, [r2]
        ldr r2, [r2], #4
        add r5, r5, r4
        b done
        even: 
            str r4,[r1]
            ldr r1, [r1], #4
            add r6, r6, r4
        done: 
            ldr r4, [r0, #4]!
            sub r3, r3, #1      ; check odd logic
            cmp r3, #0
            bne loop
    ldr r7, =oddsum
    str r5, [r7]
    ldr r7, =evensum
    str r6, [r7]
    swi 0x011

.data 
    array: .word 1, 2, 3, 4, 5, 6
    loceven: .word 0, 0, 0, 0, 0, 0
    locodd: .word 0, 0, 0, 0, 0, 0
    oddsum: .word 0
    evensum: .word 0