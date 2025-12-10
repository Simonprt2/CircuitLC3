.ORIG x3000

LD R0, X_11
LD R1, X_12
LD R2, X_21 
LD R3, X_22


; test si les 2 registres sont égales à 0 -> return 0
AND R0, R0, R0
BRz test_nul1

test_nul1 :
    AND R1, R1, R1
    BRz end

AND R2, R2, R2
BRz test_nul2

test_nul2 :
    AND R3, R3, R3
    BRz end


;on vérifie dès le début la saturation

ADD R1, R1, #0
BRz partie_haute_z
BSB R4, R1
ADD R4, R4, #15
ADD R4, R4, #1
BR variable_2


partie_haute_z :
    BSB R4, R0

variable_2 :
    ADD R3, R3, #0
    BRz partie_haute_z2
    BSB R5, R3
    ADD R5, R5, #15
    ADD R5, R5, #1
    BR next

partie_haute_z2 :
    BSB R5, R2

next :
AND R6, R6, 0
ADD R4, R4, R5
ADD R6, R6, #15
ADD R6, R6, #15
ADD R6, R6, #1
NOT R6, R6
ADD R6, R6, #1
ADD R6, R4, R6      ; si somme des 2 indices de poids forts > 31, alors saturation
BRp saturation

; nettoyage de R4, R5, copie de R5 dans R6

AND R4, R4, #0
AND R6, R6, #0
ADD R6, R5, #0
AND R5, R5, #0


saturation :
    LD R4, MAX16
    LD R5, MAX16

end :
    HALT


X_11    .FILL x1111
X_12    .FILL x00A7
X_21    .FILL x8953
X_22    .FILL xFC12

MAX16   .FILL xFFFF

.END