mov r0, #2
mov r1, #0

movs r3, r0, lsr #1
bcs carry
b notcarry
carry: swi 0x011

notcarry: mov r5, #0xff 

