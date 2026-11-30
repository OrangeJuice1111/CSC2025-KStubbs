
.386p
.model flat

PUBLIC atoi

.code
atoi PROC near

    push ebp
    mov  ebp, esp
    push ebx
    push esi

    mov  esi, [ebp+8]           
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
    pop  esi
    pop  ebx
    pop  ebp
    ret

atoi ENDP

END