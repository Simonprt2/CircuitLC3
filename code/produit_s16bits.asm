.ORIG x3000

AND R0, R0, #0
LD R1, VALUE_1
BRz end     ; si l'une des 2 valeurs est 0, on retourne 0
LD R2, VALUE_2
BRz end


; on verifie des le début s'il y a saturation
BSB R3, R1
BSB R4, R2
ADD R3, R3, R4
ADD R3, R3, #-15
BRzp saturation

AND R3, R3, 0       ; nettoyage de R3
ADD R3, R3, #1      ; on crée un masque dans R3 = x0001

ADD R4, R4, #1      ; R4 est le nombre de fois où on doit pivoter R1

loop :
    AND R5, R2, R3      ; isolement du bit de poids faible de R2
    BRz shift           ; si le bit d'indice 0 de R2 est 0, on va à shift
    ADD R0, R0, R1      ; sinon on ajoute R1 à R0


shift :
    ADD R1, R1, R1      ; shift gauche de R1
    ADD R3, R3, R3      ; shift gauche du masque
    ADD R4, R4, #-1     ; on décrémente R4
    BRn end
    BR loop

saturation :
    LD R0, MAX16

end :
    HALT

VALUE_1 .FILL x00C5
VALUE_2 .FILL x0008
MAX16   .FILL xFFFF

.END