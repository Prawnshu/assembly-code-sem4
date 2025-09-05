;if elif else



cmp r6,r7
beq eqab
cmp r7, r8
beq eqbc
add r9,r6,r7
b done
eqab:
    add r9,r6,r7
    b done
eqbc:
    sub r9,r6,r7

done:
    swi 0x011