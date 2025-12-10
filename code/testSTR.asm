; Programme LC3 pour tester l'instruction STR

    .ORIG x3000  ; Point de départ du programme

    AND R1, R1, #0       ; Réinitialiser R1
    ADD R1, R1, #5       ; Charger la valeur 5 dans R1

    LEA R2, cible       ; Charger l'adresse de TARGET dans R2

    STR R1, R2, #0       ; Stocker R1 dans l'adresse mémoire R2+0

    LDR R3, R2, #0       ; Charger la valeur de R2+0 dans R3


HALT

    ; Adresse mémoire cible
cible .BLKW #1          ; Réserve un mot pour le test

    .END