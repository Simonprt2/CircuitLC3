.ORIG x3000
        LD R0, VAL
        LD R1, DECAL
        BRzp decalage_gauche
        LD R4, MASK            ; chargement du masque dans R4

        ADD R2, R1, #15         ; R2 va etre le nombre de décalage à gauche nécessaire pour un décalage à droite

decalage_droite:
        BSB R3, R0
        ADD R3, R3, #-15        ; test si le bit de poids fort de R0 est situé à l'indice 15
        BRz masking
        ADD R0, R0, R0          ; decalage gauche
        BR gestion_boucle

masking:
        AND R0, R0, R4          ; on supprime le bit d'indice 15 avec le masque
        ADD R0, R0, R0          ; decalage gauche
        ADD R0, R0, 1           ; on met un bit à l'indice 0
        

gestion_boucle:
        ADD R2, R2, -1          ; décrémente R2 pour la boucle
        BRn FIN
        BR decalage_droite



decalage_gauche:
        ADD R1, R1, -1
        BRn FIN
        ADD  R0, R0, R0
        ADD R1, R1, 0
        BRp decalage_gauche

FIN: 
        HALT

VAL          .FILL 12
DECAL       .FILL -2
MASK         .FILL x7FFF       
.END
