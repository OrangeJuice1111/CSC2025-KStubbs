.386p                           ; allow 32-bit (386 and later) instructions
.model flat                     ; flat memory model (what Windows uses)
 
PUBLIC fibrecurse               ; make this routine visible to other files so main can call it
 
.code
fibrecurse PROC near            ; fibrecurse(n): returns the nth Fibonacci number in eax
 
    push ebp                    ; save the caller's base pointer (start of the stack frame)
    mov  ebp, esp               ; ebp now points at this call's frame; arguments are reached through it
    push ebx                    ; save ebx because I use it below and the caller may need its value back
 
    mov  eax, [ebp+8]           ; load the argument n (at ebp+8: skips saved ebp at +0 and return address at +4)
 
    cmp  eax, 2                 ; compare n with 2
    jbe  BaseCase               ; if n <= 2 (unsigned), jump to the base case: fib(1) = fib(2) = 1
 
    ; ---- recursive case: fib(n) = fib(n-1) + fib(n-2) ----
 
    dec  eax                    ; eax = n - 1
    push eax                    ; push n-1 as the argument for the recursive call
    call fibrecurse             ; compute fib(n-1); result comes back in eax
    add  esp, 4                 ; caller cleans up: remove the argument from the stack
    mov  ebx, eax               ; stash fib(n-1) in ebx so the next call can't overwrite it
                                ; (ebx is preserved by each call, which is why it is safe to use here)
 
    mov  eax, [ebp+8]           ; reload the original n (eax was overwritten by the call's result)
    sub  eax, 2                 ; eax = n - 2
    push eax                    ; push n-2 as the argument for the second recursive call
    call fibrecurse             ; compute fib(n-2); result comes back in eax
    add  esp, 4                 ; remove the argument from the stack
 
    add  eax, ebx               ; eax = fib(n-2) + fib(n-1), which is the answer for n
    jmp  Done                   ; skip over the base case code
 
BaseCase:
    mov  eax, 1                 ; base case: return 1 (covers n = 1 and n = 2)
 
Done:
    pop  ebx                    ; restore the caller's ebx (undo the push at the top)
    pop  ebp                    ; restore the caller's base pointer
    ret                         ; return to the caller; the answer is in eax
 
fibrecurse ENDP                 ; end of the fibrecurse procedure
 
END                             ; end of file (no entry point here; main lives in the other file)