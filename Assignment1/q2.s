; Problem statement : implement the Bubble Sort algorithm in ARM Assembly language to
; sort an array of integers in ascending order. The Bubble Sort algorithm repeatedly steps
; through the list, compares adjacent elements, and swaps them if they are in the wrong
; order. This process continues until the array is sorted.

; we will load the elements to compare into registers
ldr r0, =array
ldr r1, [r0]
mov r2, #6      ; counter

loop1:
    mov r3, #0  ; memory address counter 
    mov r4, #0  ; actual counter
    loop2:
        ldr r5, [r0, r3]        ; loading in element to compare
        add r3, r3, #4
        ldr r6, [r0, r3]        ; loading in element to compare
        ; now elements are loaded for comparing
        cmp r5, r6
        bgt greater
        b normal
        greater: 
            ; handling greater than and swapping
            str r5, [r0, r3]
            sub r3, r3, #4
            str r6, [r0, r3]
            add r3, r3, #4
        normal:
            add r4, r4, #1
            cmp r4, #5
            bne loop2
    subs r2, r2, #1 
    bne loop1

swi 0x011

.data 
;array: .word 1,2,6,8,0,0
array: .word 1,3,2,5,6,4
;array: .word 1,3,2,5,6,8