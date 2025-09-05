; code to copy a block of 64 bytes of data from location a to loc b with a data transfer rate of 
; 16 bytes per transaction use autoindexing addessing mode
; bandwidth = 32 bits = 4 bytes

; r3 for loading 
.global _start
_start:
    mov r0, #4      ; counter
    ldr r1, =a      ; location a
    ldr r3, [r1] 
    ldr r2, =b      ; location b
    ldr r4, [r2]
    loop:
        str r3, r2
        ldr r3, [r0, #4]!

.data
a: .word 1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16
b: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
