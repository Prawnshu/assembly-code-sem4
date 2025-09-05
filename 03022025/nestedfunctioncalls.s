; use nested function calls
; add +ve -ve numbers seperately in diff functions
; r3 +ve sum r5 -ve sum

.global _start

.text
_start:
    mov r3, #0
    mov r5, #0
    ldr r1, =array
    mov r6, #4
    bl func1
    swi 0x011

func1:
    ldr r2, [r1], #4
    stmia r13!, {r14}
    movs r4, r2, lsl #1
    ;stmia r13!, {r14}  either works
    bcs negative_swi
    bl positive
    b l2

    negative_swi: 
        bl negative
    l2: 
        ldmdb r13!, {r14}
        subs r6, r6, #1
        bne func1
    mov pc, lr

positive:
    add r3, r3, r2
    mov pc, lr

negative:
    add r5, r5, r2
    mov pc, lr


.data
possum: .word 0
negsum: .word 0
array:.word -1,2,3,-5