.386p
.model flat

extrn _GetStdHandle@4:near
extrn _WriteConsoleA@20:near

PUBLIC calc_area
PUBLIC calc_perimeter

STD_OUTPUT_HANDLE equ -11

.data
zeroMsg     BYTE "cannot be zero", 0Dh, 0Ah
zeroMsgLen  EQU $ - zeroMsg      
written     DWORD ?

.code

PrintZero PROC near
    push STD_OUTPUT_HANDLE
    call _GetStdHandle@4        

    push 0
    push OFFSET written
    push zeroMsgLen
    push OFFSET zeroMsg
    push eax
    call _WriteConsoleA@20
    ret
PrintZero ENDP


calc_area PROC near
    push ebp
    mov  ebp, esp

    cmp  DWORD PTR [ebp+8], 0    
    je   AreaZero
    cmp  DWORD PTR [ebp+12], 0   
    je   AreaZero

    mov  eax, [ebp+8]
    mul  DWORD PTR [ebp+12]      
    jmp  Area

AreaZero:
    call PrintZero
    mov  eax, 0                  

Area:
    pop  ebp
    ret
calc_area ENDP

 calc_perimeter PROC near
    push ebp
    mov  ebp, esp

    cmp  DWORD PTR [ebp+8], 0
    je   PerimZero
    cmp  DWORD PTR [ebp+12], 0
    je   PerimZero

    mov  eax, [ebp+8]
    add  eax, [ebp+12]           
    add  eax, eax                
    jmp  Perim

PerimZero:
    call PrintZero
    mov  eax, 0

Perim:
    pop  ebp
    ret
calc_perimeter ENDP

END