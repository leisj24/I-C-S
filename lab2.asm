    .ORIG   x3000
    LD R0, NUM
    LDR R0, R0, #0
    AND R1, R1, #0
    ADD R1, R1, #1
    ADD R2, R1, #0
    ADD R7, R0, #-2

    BRnz SMALL
    ADD R6, R1, #2
    LD R5, LOC
    
    STR R1, R5, #1
    STR R2, R5, #2
LOOP
    NOT R7, R0
    ADD R7, R7, #1
    ADD R7, R7, R6
    BRp LOOP_END
     
    ADD R1, R6, #-1
    ADD R1, R5, R1
    LDR R1, R1, #0
    NOT R1, R1
    ADD R1, R1, #1
    ADD R1, R6, R1
    ADD R1, R5, R1
    LDR R1, R1, #0
    
    ADD R2, R6, #-2
    ADD R2, R5, R2
    LDR R2, R2, #0
    NOT R2, R2
    ADD R2, R2, #1
    ADD R2, R6, R2
    ADD R2, R5, R2
    LDR R2, R2, #0
    
    ADD R3, R1, R2
    ADD R4, R5, R6
    STR R3, R4, #0
    ADD R6, R6, #1
    BR LOOP
    
SMALL 
    LD R4, DES
    STR R1, R4, #0
    HALT
LOOP_END
    LD R4, DES
    STR R3, R4, #0
    HALT
NUM .FILL x3100
DES .FILL x3101
LOC .FILL x3200
    .END