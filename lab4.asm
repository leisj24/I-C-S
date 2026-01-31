        .ORIG x3000
        LDI R0, INPUT_N       
        LDI R1, INPUT_M       
        LD R6, STACK_INIT    ; 初始化栈指针到x6000

        ADD R2, R0, R1       ; R2 = Steps(N,M)
        ST R2, SAVE_STEPS    

        JSR ROUTES      
        
        ; 计算Routes*5
        ADD R1, R0, #0  
        ADD R0, R1, R1  
        ADD R0, R0, R0   
        ADD R0, R0, R1   
        
        ; 计算Routes*5 - Steps
        LD R2, SAVE_STEPS    
        NOT R2, R2
        ADD R2, R2, #1       
        ADD R0, R0, R2       
        
        STI R0, RESULT
        TRAP x25

ROUTES  
        ADD R6, R6, #-1      
        STR R7, R6, #0       ; 保存返回地址R7
        ADD R6, R6, #-1      
        STR R1, R6, #0       ; 保存j
        ADD R6, R6, #-1      
        STR R0, R6, #0       ; 保存i
        
        ; i=0 或 j=0 情况
        LDR R0, R6, #0       
        BRz RETURN_ONE      
        LDR R1, R6, #1     
        BRz RETURN_ONE  
        
        ; 计算Routes(i-1,j)
        ADD R0, R0, #-1    
        JSR ROUTES          
        
        ; 保存Routes(i-1,j)的结果
        ADD R6, R6, #-1     
        STR R0, R6, #0     
        ; 恢复参数
        LDR R0, R6, #1      
        LDR R1, R6, #2      
        
        ; 计算Routes(i,j-1)
        ADD R1, R1, #-1     
        JSR ROUTES           
        LDR R2, R6, #0       ; 恢复Routes(i-1,j)
        ADD R6, R6, #1      
        ADD R0, R0, R2       ; R0 = Routes(i-1,j) + Routes(i,j-1)
        LDR R1, R6, #1       ; 恢复R1
        LDR R7, R6, #2       ; 恢复R7
        ADD R6, R6, #3       ; 弹出所有保存的寄存器
        RET

RETURN_ONE                  ; 基本情况：返回1
        AND R0, R0, #0
        ADD R0, R0, #1     
        LDR R1, R6, #1       
        LDR R7, R6, #2   
        ADD R6, R6, #3   
        RET
SAVE_STEPS   .BLKW 1        ; 保存Steps值
STACK_INIT   .FILL x6000    ; 栈起始地址
INPUT_N      .FILL x3100   
INPUT_M      .FILL x3101  
RESULT  .FILL x3200    
        .END