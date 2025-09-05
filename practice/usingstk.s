.data
a:.word 2
b:.word 4

.text
ldr r0, =a
ldr r0,[r0]
ldr r1, =b
ldr r1, [r1]

str r1, [r13]
add r13, r13, #4
str r0, [r13]
ldr r1, [r13]
sub r13, r13, #4
ldr r0, [r13]
add r0, r0, r1
swi 0x011