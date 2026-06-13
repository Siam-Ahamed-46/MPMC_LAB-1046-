.MODEL SMALL
.STACK 100H
.DATA
MSG1 DB 'SHL = $'
MSG2 DB 'SHR = $'
MSG3 DB 'ROL = $'
MSG4 DB 'ROR = $'
NUM  DB ?
.CODE
MAIN PROC
    MOV AH, 1
    INT 21H
    SUB AL, 48
    MOV NUM, AL

    CALL NEWLINE

    LEA DX, MSG1
    MOV AH, 9
    INT 21H
    MOV AL, NUM
    SHL AL, 1
    CALL PRINT_BIN
    CALL NEWLINE

    LEA DX, MSG2
    MOV AH, 9
    INT 21H
    MOV AL, NUM
    SHR AL, 1
    CALL PRINT_BIN
    CALL NEWLINE

    LEA DX, MSG3
    MOV AH, 9
    INT 21H
    MOV AL, NUM
    ROL AL, 1
    CALL PRINT_BIN
    CALL NEWLINE

    LEA DX, MSG4
    MOV AH, 9
    INT 21H
    MOV AL, NUM
    ROR AL, 1
    CALL PRINT_BIN

    MOV AH, 4CH
    INT 21H
MAIN ENDP

PRINT_BIN PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    MOV BL, AL
    MOV CX, 8

BIN_LOOP:
    SHL BL, 1
    JC PRINT_ONE
    MOV DL, '0'
    JMP PRINT_BIT

PRINT_ONE:
    MOV DL, '1'

PRINT_BIT:
    MOV AH, 2
    INT 21H
    LOOP BIN_LOOP

    POP DX
    POP CX
    POP BX
    POP AX
    RET
PRINT_BIN ENDP

NEWLINE PROC
    MOV DL, 0DH
    MOV AH, 2
    INT 21H
    MOV DL, 0AH
    INT 21H
    RET
NEWLINE ENDP
END MAIN
