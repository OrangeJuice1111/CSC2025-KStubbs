; addtwo.asm
; Adds two numbers.
; Arguments: two numbers (pushed on the stack)
; Returns:   eax = their sum

.386p
.model flat

PUBLIC AddTwo                   ; lets main.asm see this function

.code
AddTwo PROC near
    push ebp
    mov  ebp, esp

    mov  eax, [ebp+8]           ; first argument
    add  eax, [ebp+12]          ; add the second argument

    pop  ebp
    ret
AddTwo ENDP

END