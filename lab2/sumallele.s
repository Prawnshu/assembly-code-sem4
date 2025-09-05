; represent 2d matrix using mla instruction(use coordinates) row major something
; Index in 1D array=i⋅n+j
; sum of all elements of matrix

.global _start
_start: 
    ldr r0, =matrixa
    mov r1, #0      ; i
    mov r2, #0      ; j

    mov r3, #3      ; number of rows
    mov r4, #3      ; number of cols
    mov r5, #4      ; number of bytes
    mov r9, #0
    ldr r10, =sum

    l1:
        ; calculate index = r1 * r4 + r2
        mla r6, r1, r4, r2
        ; address = index * num of bytes + starting 
        mla r7, r6, r5, r0 

        ldr r8, [r7]
        add r9, r9, r8
        add r2, r2, #1
        cmp r2, r4
        bne l1

        mov r2, #0
        add r1, r1, #1
        cmp r1, r3
        bne l1
    str r9, [r10]

    swi 0x011

.data
matrixa: .word 1,2,3,4,5,6,7,8,9
sum: .word 0
