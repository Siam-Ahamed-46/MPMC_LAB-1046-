.MODEL SMALL
.STACK 100H
.DATA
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

    CMP BL, CL
    JAE POSITIVE

    MOV DL, '-'
    MOV AH, 2
    INT 21H
    MOV AL, CL
    SUB AL, BL
    MOV AH, 0
    CALL PRINT_NUM
    JMP EXIT

POSITIVE:
    MOV AL, BL
    SUB AL, CL
    MOV AH, 0
    CALL PRINT_NUM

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
