;add 2 64 bit numbers

;lower1
mov r1, #0xff000000
;upper1
mov r2, #0xff000000

;lower2
mov r3, #0xff000000
;upper2
mov r4, #0xff000000

;lower ans
adds r5, r1, r2
;upper ans
adc r6, r3, r4