.ORIG x3000
    
    LEA R1, STRING
    AND R0, R0, #0 
loop:   
    LDR R2, R1, #0
    BRz finish
    ADD R0, R0, #1
    ADD R1, R1, #1
    BRnzp loop

finish:
    HALT

STRING .STRINGZ "test"

.END
