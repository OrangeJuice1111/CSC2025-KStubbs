; main.asm
; Calls AddTwo, which lives in addtwo.asm.

.386p
.model flat

extrn _ExitProcess@4:near
extrn AddTwo:near               ; this function is in another file

.data
num1    DWORD 8
num2    DWORD 5
result  DWORD ?

.code
main PROC near
    push num2                   ; push arguments in reverse order
    push num1
    call AddTwo
    add  esp, 8                 ; remove the 2 arguments from the stack

    mov  result, eax            ; save the answer (12)

    push 0
    call _ExitProcess@4
main ENDP

END main