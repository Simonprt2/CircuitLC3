.ORIG x3000

    LEA R1, STRING
    LD R2, CHAR
    AND R0, R0, #0

rindex_loop:
    LDR R3, R1, #0
    BRz rindex_fin
    NOT R3, R3
    ADD R3, R3, #1
    ADD R3, R2, R3
    BRz rindex_trouve
    ADD R1, R1, #1
    BR rindex_loop

rindex_trouve:
    ADD R0, R1, #0
    ADD R1, R1, #1
    BR rindex_loop

rindex_fin:
    HALT

STRING    .STRINGZ "bojo"
CHAR      .FILL #111

.END
