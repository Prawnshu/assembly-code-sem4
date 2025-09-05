; interrupt vector table made at boot time
; do hello World and display msg on console

ldr r0, =msg
swi 0x02

.data
msg: .asciz "Hello World"