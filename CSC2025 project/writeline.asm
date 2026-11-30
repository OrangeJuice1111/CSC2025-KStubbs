
.386p
.model flat

extrn _GetStdHandle@4:near
extrn _WriteConsoleA@20:near

PUBLIC writeline

STD_OUTPUT_HANDLE equ -11

.data
bytesWritten DWORD ?

.code
writeline PROC near

    push ebp
    mov  ebp, esp
   

    mov  esi, [ebp+8]           

    mov  ecx, 0
CountLoop:
    cmp  BYTE PTR [esi+ecx], 0 
    je   DoneCounting
    inc  ecx
    jmp  CountLoop
DoneCounting:
    mov  ebx, ecx               

    push STD_OUTPUT_HANDLE
    call _GetStdHandle@4       

    ; WriteConsole(handle, string, length, &bytesWritten, 0)
    push 0
    push OFFSET bytesWritten
    push ebx
    push esi
    push eax
    call _WriteConsoleA@20

    mov  eax, bytesWritten     

    pop  ebp
    ret

writeline ENDP

END