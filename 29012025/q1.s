; transfer block of 256 bytes of data from loc a to loc b where the bandwidth
; is 4 bytes. Transfer a max of 32 bytes per transaction. 1 word = 4 bytes(32bits) max amt of data transferred in the bus
; 32 bytes mean 8 words per transaction (block)
; no of bytes to be transferred = 256/4 = 64 is number of words
; 64/8 = 8 transactions

.global _start
_start: 
    ; load multiple so we can load 8 words from memory into registers  ldm 4 variants - ldmia(load multiple increment after===post increment)(load multiple increasing mem address low to high address auto increment)
    ; ldmia <start_address>!, {r1,r2,r3,r4}==={r1-r4}
    ; ldmia r0!,{r1-r4} (sequential order)
    ldr r1, =loca
    ldr r2, =locb
    mov r3, #4
    ldmia r1!, {r4-r11}
    stmia r2!, {r4-r11}     ; reverse of ldm instruction


.data
loca : .word 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64
locb : .word 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
