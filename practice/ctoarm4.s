;int example( int g, int h, int I, int j)
;{ int f;
; f= (g+h)-(i+j);
;return f;
;}

.data
g:.word 5
h:.word 4
i:.word 3
j:.word 2
f:.word 0

.text
ldr r1, =g
ldr r1, [r1]

ldr r2, =h
ldr r2, [r2]

ldr r3, =i
ldr r3, [r3]

ldr r4, =j
ldr r4, [r4]
bl example
str r6,[r5]
swi 0x011

example:
    ldr r5, =f
    ldr r6, [r5]

    add r7,r1,r2
    add r8,r3,r4

    sub r6,r7,r8        ; register passing
    bx lr
