; rrx = rotate right with extension
; extension not supported by arm sim

; initialise number and rotate, 32 = 0000 0000 0010 0010

.global _start
_start:
    mov r1, #32
    add r0, r1, r1, lsr #4      ; r0 = 0000 0000 0010 0100
    add r2, r0, r0, ror #3      ; rotation select right and left lines 
                                ; shifting only right or left line depending on direction
                                ; shifting doesn't take any extra time