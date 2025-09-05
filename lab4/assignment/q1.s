;WRITE PROGRAM TO FIND LENGTH OF A GIVEN STRING AND PUT IN A REGISTER

mov r1, #0      ; counter
ldr r2, =string
loop:
    ldrb r3, [r2], #1
    add r1, r1, #1
    cmp r3, #0
    bne loop
sub r1, r1, #1      ; to remove null character count
swi 0x011           ; answer in R1


.data
string:.asciz "HELLO WORLD"