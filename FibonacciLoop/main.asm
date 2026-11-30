.386p                           ; allow 32-bit (386 and later) instructions
.model flat                     ; flat memory model (what Windows uses)

extrn _ExitProcess@4:near       ; Windows function that ends the program (takes 1 argument, 4 bytes)


.data
                                ; no variables: n is hard-coded in main instead of stored in memory


.code
main PROC near                  ; program entry point
  mov  eax, 6                   ; n = 6, the Fibonacci term to find; CHANGE THIS to test a different n

    mov  ebx, 1                 ; previous = 1 (fib of the term before current)
    mov  edx, 1                 ; current = 1 (fib of the term we're sitting on, starting at term 2)
    mov  esi, 1                 ; next = 1; also the answer if the loop is skipped (n = 1 or 2)

    cmp  eax, 2                 ; compare n with 2
    jbe  Finished               ; if n <= 2, the answer is already 1 (in esi), so skip the loop

    mov  ecx, eax               ; copy n into ecx, which the loop instruction uses as its counter
    sub  ecx, 2                 ; ecx = n - 2, because terms 1 and 2 are already set up
                                ; so only n - 2 more steps are needed

FibLoop:
    mov  esi, edx               ; next = current
    add  esi, ebx               ; next = current + previous (the new Fibonacci number)
    mov  ebx, edx               ; previous = current (slide the window forward)
    mov  edx, esi               ; current = next
    loop FibLoop                ; decrement ecx; if ecx is not 0, jump back to FibLoop

Finished:
    mov  eax, esi               ; put the answer in eax, as the assignment requires

    push 0                      ; exit code 0 = normal exit, the argument for ExitProcess
    call _ExitProcess@4         ; end the program

main ENDP                       ; end of main procedure

END                             ; end of file