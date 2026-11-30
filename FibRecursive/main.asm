.386p                           ; allow 32-bit (386 and later) instructions, including privileged ones
.model flat                     ; flat memory model: one big 32-bit address space (what Windows uses)
 
extrn _ExitProcess@4:near       ; Windows function that ends the program (takes 1 argument, 4 bytes)
extrn fibrecurse:near           ; my recursive Fibonacci routine, defined in another file and linked in
 
.data
n   DWORD 10                    ; which Fibonacci term to find; CHANGE THIS to test a different n
 
.code
main PROC near                  ; program entry point
 
    mov  eax, n                 ; load the value of n (10) from memory into eax
    push eax                    ; push n on the stack as the argument to fibrecurse (C calling convention)
    call fibrecurse             ; call the recursive routine; the answer should come back in eax
    add  esp, 4                 ; caller cleans up: remove the 4-byte argument from the stack
                                ; (C convention: the caller, not the function, pops its own arguments)
 
    push 0                      ; exit code 0 = normal exit, passed as ExitProcess's argument
    call _ExitProcess@4         ; end the program (stdcall: this function cleans its own argument)
 
main ENDP                       ; end of main procedure
 
END main                        ; end of file, and tell the assembler that execution starts at main