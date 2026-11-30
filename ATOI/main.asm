.386p
.model flat

extrn _ExitProcess@4:near
extrn _GetStdHandle@4:near
extrn _ReadConsoleA@20:near

STD_INPUT_HANDLE equ -10

.data
buffer      BYTE 1026 dup(0)
charsRead   DWORD ?
answer      DWORD ?

.code

atoi PROC near

    push STD_INPUT_HANDLE
    call _GetStdHandle@4

    push 0
    push OFFSET charsRead
    push 1023
    push OFFSET buffer
    push eax
    call _ReadConsoleA@20

    mov  esi, OFFSET buffer
    mov  eax, 0
    mov  ebx, 10

DigitLoop:
    movzx ecx, BYTE PTR [esi]
    cmp  ecx, '0'
    jl   Done
    cmp  ecx, '9'
    jg   Done

    sub  ecx, '0'
    mul  ebx
    add  eax, ecx
    inc  esi
    jmp  DigitLoop

Done:

    add  eax, 23
    mov  answer, eax

    ret

atoi ENDP

main PROC near

    call atoi

    push 0
    call _ExitProcess@4

main ENDP

END main