; functions 1

.global _start

_start: 
    mov r0, #1
    mov r1, #2
    push {r0, r1}
    bl branch
    pop {r0, r1}
    b end

    branch:
        mov r0, #6
        mov r1, #7
        bx lr

    end: