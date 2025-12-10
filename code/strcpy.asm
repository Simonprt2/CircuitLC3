.ORIG x3000

    LEA R1, STRINGC
    LEA R2, COPIE

strcpy :
    LDR R3, R1, #0  ; charger caractère de la chaine en argument à copier
    STR R3, R2, #0  ; Stocke le caractère chargé dans R3 dans R2

    BRz strcpy_fin

    ADD R1, R1, #1
    ADD R2, R2, #1
    BR strcpy 

strcpy_fin
    HALT 

STRINGC  .STRINGZ "bonjour"
COPIE   .BLKW 7

.END