.386p
.model flat

PUBLIC calc_total_cost

.code
calc_total_cost PROC near
    push ebp
    mov  ebp, esp

    mov  eax, [ebp+8]
    mul  DWORD ptr [ebp+16] 
    mov  ecx, eax               

    mov  eax, [ebp+12]
    mul  DWORD ptr [ebp+20]     

    add  eax, ecx               

    pop  ebp
    ret
calc_total_cost ENDP

END