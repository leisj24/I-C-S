        .ORIG x3000
        AND R2, R2, #0
        LD R6, ASCII_y
        NOT R6, R6
        ADD R6, R6, #1
        LD R7, ASCII_0
        NOT R7, R7
        ADD R7, R7, #1
START_IN  LDI R1, A
        BRzp START_IN
        LDI R0, B
        
START_OUT LDI R1, C
        BRzp START_OUT
        STI R0, D
        
        LD R0, B
        ADD R5, R0, R6
        BRz OUTPUT

        ADD R0, R7, R0
        ADD R2, R2, #0
        BRz STATE_0        ; 根据当前状态跳转
        ADD R3, R2, #-1
        BRz STATE_1        
        ADD R3, R2, #-2
        BRz STATE_2         
        ADD R3, R2, #-3
        BRz STATE_3        
        ADD R3, R2, #-4
        BRz STATE_4        
        ADD R3, R2, #-5
        BRz STATE_5        
        ADD R3, R2, #-6
        BRz STATE_6  
 
STATE_0
        ADD R1, R0, #0
        BRz STATE0_INPUT0   ; 判断输入位=0
        LD R2, STATE1       ; 输入位=1，下一状态=1
        BR UPDATE_STATE
    
STATE0_INPUT0
        LD R2, STATE0       ; 输入位=0，下一状态=0
        BR UPDATE_STATE
        
STATE_1
        ADD R1, R0, #0
        BRz STATE1_INPUT0   ; 判断输入位=0
        LD R2, STATE3       ; 输入位=1，下一状态=3
        BR UPDATE_STATE
    
STATE1_INPUT0
        LD R2, STATE2       ; 输入位=0，下一状态=2
        BR UPDATE_STATE
        
STATE_2
        ADD R1, R0, #0
        BRz STATE2_INPUT0   ; 判断输入位=0
        LD R2, STATE5       ; 输入位=1，下一状态=5
        BR UPDATE_STATE
    
STATE2_INPUT0
        LD R2, STATE4       ; 输入位=0，下一状态=4
        BR UPDATE_STATE
        
STATE_3
        ADD R1, R0, #0
        BRz STATE3_INPUT0   ; 判断输入位=0
        LD R2, STATE0       ; 输入位=1，下一状态=0
        BR UPDATE_STATE
    
STATE3_INPUT0
        LD R2, STATE6       ; 输入位=0，下一状态=6
        BR UPDATE_STATE
        
STATE_4
        ADD R1, R0, #0
        BRz STATE4_INPUT0   ; 判断输入位=0
        LD R2, STATE2       ; 输入位=1，下一状态=2
        BR UPDATE_STATE
    
STATE4_INPUT0
        LD R2, STATE1       ; 输入位=0，下一状态=1
        BR UPDATE_STATE
        
STATE_5
        ADD R1, R0, #0
        BRz STATE5_INPUT0   ; 判断输入位=0
        LD R2, STATE4       ; 输入位=1，下一状态=4
        BR UPDATE_STATE
    
STATE5_INPUT0
        LD R2, STATE3       ; 输入位=0，下一状态=3
        BR UPDATE_STATE
        
STATE_6
        ADD R1, R0, #0
        BRz STATE6_INPUT0   ; 判断输入位=0
        LD R2, STATE6       ; 输入位=1，下一状态=6 
        BR UPDATE_STATE
    
STATE6_INPUT0
        LD R2, STATE5       ; 输入位=0，下一状态=5 
        BR UPDATE_STATE
    
UPDATE_STATE
        ST R2, CURRENT_STATE
        BRnzp START_IN
        
OUTPUT
        LD R1, ASCII_0
        ADD R0, R2, R1
OUTP    LDI R1, C
        BRzp OUTP
        STI R0, D
        
        TRAP x25
        
A       .FILL xFE00
B       .FILL xFE02
C       .FILL xFE04
D       .FILL xFE06
ASCII_0 .FILL x0030
ASCII_y .FILL x0079
CURRENT_STATE .BLKW 1
STATE0  .FILL #0
STATE1  .FILL #1
STATE2  .FILL #2
STATE3  .FILL #3
STATE4  .FILL #4
STATE5  .FILL #5
STATE6  .FILL #6
        .END