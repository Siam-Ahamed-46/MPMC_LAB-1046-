.MODEL SMALL
.STACK 100H
.DATA
MSG DB 'DIVIDE BY ZERO$'
.CODE
MAIN PROC
    MOV AH, 1
    INT 21H
    SUB AL, 48
    MOV BL, AL

    CALL NEWLINE

    MOV AH, 1
    INT 21H
    SUB AL, 48
    MOV CL, AL

    CALL NEWLINE

    CMP CL, 0
    JE ERROR

    MOV AL, BL
    MOV AH, 0
    DIV CL
    MOV AH, 0
    CALL PRINT_NUM
    JMP EXIT

ERROR:
    LEA DX, MSG
    MOV AH, 9
    INT 21H

EXIT:
    MOV AH, 4CH
    INT 21H
MAIN ENDP

PRINT_NUM PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    CMP AX, 0
    JNE PN_START
    MOV DL, '0'
    MOV AH, 2
    INT 21H
    JMP PN_DONE
PN_START:
    MOV BX, 10
    MOV CX, 0
PN_LOOP:
    MOV DX, 0
    DIV BX
    PUSH DX
    INC CX
    CMP AX, 0
    JNE PN_LOOP
PN_PRINT:
    POP DX
    ADD DL, 48
    MOV AH, 2
    INT 21H
    LOOP PN_PRINT
PN_DONE:
    POP DX
    POP CX
    POP BX
    POP AX
    RET
PRINT_NUM ENDP

NEWLINE PROC
    MOV DL, 0DH
    MOV AH, 2
    INT 21H
    MOV DL, 0AH
    INT 21H
    RET
NEWLINE ENDP
END MAIN
