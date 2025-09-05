ldr r0, =list
ldr r1, [r0]
ldr r2, [r0, #4]    ; indexing addressing
ldr r3, [r0, #8]!   ; pre-increment (auto indexing) increments r0
ldr r4, [r0], #4    ; post-increment take content and increment
.data
list: .word 1,2,3,4,5,6