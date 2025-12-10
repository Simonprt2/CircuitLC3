.ORIG x3000

    LEA R1, STRING
    LEA R2, STRING2
    AND R0, R0, #0

strcmp_loop :   
        LDR R3, R1, #0
        BRz strcmp_fin_1
        LDR R4, R2, #0
        BRz strcmp_fin_2
        NOT R5, R4
        ADD R5, R5, #1
        ADD R5, R3, R5
        BRz strcmp_egaux
        ADD R0, R5, #0
        BR strcmp_fin
        
strcmp_egaux :
        ADD R1, R1, #1 
        ADD R2, R2, #1
        BR strcmp_loop

strcmp_fin_1 :
        ADD R0, R3, #0
        BR strcmp_fin

strcmp_fin_2 :
        ADD R0, R4, #0

strcmp_fin :
        HALT

STRING  .STRINGZ "he"
STRING2 .STRINGZ "hf"

.END
