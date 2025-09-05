mov r0, #5      ; move

mvn r1, #-6     ; move negated -6 or register in that place

mov r2, #-6      

cmp r0,r1       ; r0 - r1

cmn r0, r1      ; r0 + r1

tst r0, r1      ; bitwise r0 and r1

teq r0, r1      ; bitwise r0 xor r1

add r0, r1, r2  ; r0 = r1 + r2

adc r0, r1, r2  ; r0 = r1 + r2 + C

sub r0, r1, r2  ; r0 = r1 - r2

sbc r0, r1, r2  ; r0 = r1 - r2 - (1 - C)    used for multi word subtraction

rsb r0, r1, r2  ; r0 = r2 - r1  reverse subtraction, used if you wanna rotate or shift r2 while keeping it operator 1

rsc r0, r1, r2  ; r0 = r2 - r1 - (1 - C)    

and r0, r1, r2  ; r0 = r1 and r2

orr r0, r1, r2  ; r0 = r1 or r2

eor r0, r1, r2  ; r0 = r1 xor r2

bic r0, r1, r2  ; r0 = r1 and (not r2)  used for bit clear

mov r0, r2, lsl #2  ; r2 remains unchanged while r0 stores shift result

mov r0, r2, lsr #2  ; r2 remains unchanged while r0 stores shift result

mov r0, r2, asr #2  ; r2 remains unchanged while r0 stores shift result, after shifting right, populates with msb(sign bit)

mov r0, r2, ror #2  ; r2 remains unchanged while r0 stores rotate result

rrx r0, r2  ; r2 remains unchanged while r0 stores rotate result, after shifting right, populates with carry bit, old lsb moves into carry bit, doesn't accept immediate values and can only rotate once; tldr: rotate once and only use register to store value

; Branching

b <label> ; branch 

bl <label> ; branch and link (for functions) stores the address of the next instruction in link register

bx <Rm> ; branch exchange, 
blx <Rm> ; branch exchange with label - used for switching to and from arm to thumb mode 

; Addressing modes

ldr rd, [rn, offset]    ; pre-index without write back  rd = mem[rn + offset] 

ldr rd, [rn, offset]!   ; pre-index with write back rd = mem[rn + offset], rn = rn + offset

ldr rd, [rn], offset    ; post index    [] is typically used to dereference the pointer

mla rd, rm, rs, rn      ; rd = (rm * rs) + rn

mul rd, rm, rs          ; rd = rm * rs      second operand cannot be immediate and consecutive operands and destination cannot be the same, mul r0, r0, r1 isn't allowed but mul r0, r1, r0 is okay!

; row major order - Address(A[i][j]) = Base Address + ((i × Number of Columns) + j) × Size of Element

; load and store multiple, storeed in increment order of registers

ldmia r1, {r2,r3,r4}        ; load multiple increment after(post increment) r2 = mem[r1], r3 = mem[r1 + 4], r4 = mem[r1 + 8]
ldmia r1!, {r2,r3,r4}       ; for write back(changing r1 value)
ldmib r1, {r2,r3,r4}        ; load multiple increment before(pre increment) r2 = mem[r1 + 4], r3 = mem[r1 + 8], r4 = mem[r1 + 12]

ldmda r1, {r2,r3,r4}        ; load multiple decrement after(post decrement) r2 = mem[r1], r3 = mem[r1 - 4], r4 = mem[r1 - 8]

ldmdb r1, {r2,r3,r4}        ; load multiple decrement before(pre decrement) r2 = mem[r1 - 4], r3 = mem[r1 - 8], r4 = mem[r1 - 12]

; typically you wanna use the complements - ldmia stmdb, ldmda stmib etc.
; full ascending = ldmda stmib, full descending = ldmia stmdb, empty ascending = ldmdb stmia, empty descending = ldmib stmda

