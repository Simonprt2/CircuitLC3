.ORIG x3000

AND R0, R0, #0
LD R1, VALUE_1
BRz ne_deborde_pas
LD R2, VALUE_2
BRz ne_deborde_pas

BSB R1, R1
BSB R2, R2

ADD R3, R1, R2      ; R3 = R2 + R1

; si R3 > 16 le produit déborde
; si R3 = 16 il y a incertitude (x1000*2 = xFFFF avec R3 = 16)
; sinon le produit ne déborde pas

ADD R4, R3, #-15
BRp deborde

; cas où le produit ne déborde pas

ne_deborde_pas :    ADD R0, R0, #-1
                    BR end

deborde :           ADD R4, R4, #-1
                    BRz end     ; cas où il y a incertitude
                    ADD R0, R0, #1
                    BR end

VALUE_1 .FILL x0100
VALUE_2 .FILL x0100

end : 
    HALT

.END