.ORIG x3000

; Init
        LD R0, NUM_CHARS       ; Nombre de caractères à copier
        LEA R1, STRING         ; chaine de caractere
        LEA R2, DESTINATION    ; Adresse destination

loop:   AND R0, R0, R0
        BRz finish         ; Si R0 = 0, terminé
        LDR R3, R1, #0     ; on charge le caractere courant dans R3
        BRz fin_chaine     ; Si la chaine et terminee
        STR R3, R2, #0     ; On ecrit le caractere R3 dans la place courante de R2
        ADD R1, R1, #1     ; Avancer decaractere dans la chaine
        ADD R2, R2, #1     ; Avancer dans la destination
        ADD R0, R0, #-1    ; n--
        BRnzp loop


fin_chaine:     AND R3, R3, #0     ; Charger un zéro
                STR R3, R2, #0     ; Écrire le zéro
                ADD R2, R2, #1     ; Avancer dans la destination
                ADD R0, R0, #-1    ; Décrémenter le compteur
                BRz finish
                BR fin_chaine

finish: HALT


STRING      .STRINGZ "test test"  ;
DESTINATION .BLKW 10           ; Espace pour chaîne destination
NUM_CHARS   .FILL x0005        ; taille 5

.END
