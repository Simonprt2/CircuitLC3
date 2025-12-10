.ORIG x3000

AND R0, R0, #0      ; R0 = 0 (pour stocker le poids de Hamming)
LD R1, VALUE        ; Charger la valeur située à l'adresse VALUE dans R1
ADD R1, R1, #0
BRz end
BSF R2, R1          ; on charge le bit de poids faible de R1 dans R2



loop :          ADD R0, R0, #1    
                AND R3, R3, #0      ; idée : créer un masque pour enlever le bit de poids faible de R1 
                ADD R3, R3, #1

bit_shift :     ADD R2, R2, #-1
                BRn mask_ready
                ADD R3,R3,R3
                BR bit_shift

mask_ready :    NOT R3, R3
                AND R1, R1, R3
                BSF R2, R1
                AND R1, R1, R1
                BRnp loop


end :
    HALT

; Données
VALUE .FILL x000C      ; Valeur initiale à analyser (binaire : 0000 1100)

.END

