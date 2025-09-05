; multiply 15x33  
.global _start

_start: 
    ;mov r0, #15
    ;add r1, r0, r0, lsl #5      ; r1 = r0 + lsl r0

    mov r0, #33
    rsb r1, r0, r0, lsl #4  ; cannot put lsl in the middle, always at the end so reverse sub
    