.ORIG x3000
; R1 : l'adresse de la chaîne
; R0 : la longueur de la chaîne (sans le caractère nul)

            LEA R1, STRING
            LD R2, CHAR

loop:       LDR R3, R1, #0      ; Charger le caractère que pointe R1
            BRz not_found       ; Si nul, terminer
            NOT R4, R2          ; négation de R2
            ADD R4, R4, #1      ; complement à 2 pour que R4 = -R2
            ADD R4, R4, R3      ; On compare R3 et R2
            BRz found           ; si R3 = R2 alors on a trouvé l'occurence
            ADD R1, R1, #1      ; Passer au caractère suivant
            BRnzp loop          ; loop

not_found:  AND R0, R0, #0      ; on a rien trouvé donc on stock 0 dans R0
            HALT

found:      ADD R0, R1, #0
            HALT

STRING .STRINGZ "test test"
CHAR .FILL x0065                ; "e"

.END

