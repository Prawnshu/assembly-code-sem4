; if ((r0==r1) && (r2==r3)) r4++

mov r0, #1
mov r1, #1
mov r2, #2
mov r3, #2

cmp r0, r1
cmpne r2, r3
addeq r4, r4, #1
swi 0x011

;beq equal
;b end
;equal:
;    add r4, r4, #1
;end:
;    swi 0x011
    