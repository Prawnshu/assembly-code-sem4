mov r0, #5
tst r0, #1
beq even
mov r1, #0xff
b done
even: mov r1, #0x00
done: swi 0x011