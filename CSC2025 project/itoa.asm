
.386p
.model flat

PUBLIC itoa

.data
outBuffer   BYTE 12 dup(0)      
.code
itoa PROC near

    push ebp
    mov  ebp, esp
    push ebx
    push edi

    mov  eax, [ebp+8]         
    mov  ebx, 10                
    mov  edi, OFFSET outBuffer
    add  edi, 11               
    mov  BYTE PTR [edi], 0    

DivideLoop:
    mov  edx, 0                 
    div  ebx                   
    add  dl, '0'               
    dec  edi                    
    mov  [edi], dl             
    cmp  eax, 0                
    jne  DivideLoop             

    mov  eax, edi              

    pop  edi
    pop  ebx
    pop  ebp
    ret

itoa ENDP

END