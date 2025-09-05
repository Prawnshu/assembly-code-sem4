;C statement:       while( save[i] == k)
;                       i+=1;

.data
save:.word 1,1,2,3,3,4
k:.word 1

.text
ldr r1, =save   ; r2 saved for values
ldr r3, =k
ldr r3, [r3]
mov r4, #0      ; length 6, r4 = i

loop:
    ldr r2, [r1, r4, lsl #2]!
    cmp r2, r3
    bne exit
    add r4, r4, #1
    cmp r4, #6
    bne loop

exit:
    ; answer in r4
    swi 0x011
