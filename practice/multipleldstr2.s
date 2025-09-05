;Write a program  using ARM7TDMI  - 
;ISA to copy a block  512 bytes of data 
;from location A to location B if the rate of data transfer rate is 32 bytes.

;.data
;loca:.word 
;locb:.word

.text

mov r0, #16
loop:
    ldmia r1!, {r3-r10}
    stmia r2!, {r3-r10}
    subs r0,r0,#1
    bne loop

