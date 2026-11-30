.386p                           ; allow 32-bit (386 and later) instructions
.model flat                     ; flat memory model (what Windows uses)

extrn _ExitProcess@4:near       ; Windows function that ends the program (takes 1 argument, 4 bytes)

.data
n   DWORD   7                   ; which Fibonacci term to find; CHANGE THIS to test a different n

.code
main PROC near                  ; program entry point

    mov  eax, n                 ; load n from memory into eax (the assignment says eax starts as n)
    mov  edi, eax               ; keep a copy of n in edi, because eax gets overwritten with the answer later

    mov  ebx, 1                 ; previous = 1
    mov  edx, 1                 ; current = 1
    mov  esi, 1                 ; next = 1; also the answer if the loop never runs (n = 1 or 2)
    mov  ecx, 3                 ; i = 3, the first term the loop calculates (terms 1 and 2 are already 1)

fib_loop:
    cmp  ecx, edi               ; compare i with n
    ja   fib_done               ; if i > n (unsigned), we've computed enough terms, so leave the loop

    mov  esi, edx               ; next = current
    add  esi, ebx               ; next = current + previous (the new Fibonacci number)
    mov  ebx, edx               ; previous = current (slide the window forward)
    mov  edx, esi               ; current = next

    inc  ecx                    ; ++i, move on to the next term
    jmp  fib_loop               ; jump back and test the loop condition again

fib_done:
    mov  eax, esi               ; put the answer in eax, as the assignment requires

    push 0                      ; exit code 0 = normal exit, the argument for ExitProcess
    call _ExitProcess@4         ; end the program

main ENDP                       ; end of main procedure

END                             ; end of file