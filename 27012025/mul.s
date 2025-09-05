.global _start
_start: 
    mov r0, #2
    mov r1, #5
    mov r2, #3      ; be careful about more than 32 bit answers
    mul r2, r1, r2  ; cannot be mul r2, r2, r1
    mla r4, r1, r2, r0