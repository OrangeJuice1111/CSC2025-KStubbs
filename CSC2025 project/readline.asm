
.386p
.model flat

extrn _GetStdHandle@4:near
extrn _ReadConsoleA@20:near

PUBLIC readline

STD_INPUT_HANDLE equ -10

.data
buffer      BYTE 1025 dup(0)     
charsRead   DWORD ?

.code
readline PROC near

    push ebp
    mov  ebp, esp

    push STD_INPUT_HANDLE
    call _GetStdHandle@4       

    ; ReadConsole(handle, buffer, 1024, &charsRead, 0)
    push 0
    push OFFSET charsRead
    push 1024
    push OFFSET buffer
    push eax
    call _ReadConsoleA@20

   
   mov  ecx, 0
ScanLoop:
    cmp  ecx, charsRead        
    jae  Terminate
    cmp  buffer[ecx], 0Dh      
    je   Terminate
    cmp  buffer[ecx], 0Ah      
    je   Terminate
    inc  ecx
    jmp  ScanLoop

Terminate:
    mov  buffer[ecx], 0        

    mov  eax, OFFSET buffer      

    pop  ebp
    ret

readline ENDP

END