.386p
.model flat

extrn _ExitProcess@4:near
extrn readline:near
extrn writeline:near
extrn atoi:near
extrn itoa:near

.data
prompt1     BYTE "Enter number 1: ", 0
prompt2     BYTE "Enter number 2: ", 0
resultMsg   BYTE "The multiplication result is: ", 0
newline     BYTE 0Dh, 0Ah, 0
num1        DWORD ?
num2        DWORD ?
product     DWORD ?

.code
main PROC near

    
    push OFFSET prompt1
    call writeline             
   
    call readline               
    push eax
    call atoi                  
    add  esp, 4
    mov  num1, eax

   
    push OFFSET prompt2
    call writeline
   

    call readline
    push eax
    call atoi
    mov  num2, eax

  
    mov  eax, num1
    mul  num2                  
    mov  product, eax

   
    push OFFSET resultMsg
    call writeline
   

    push product
    call itoa                   
   

    push eax
    call writeline
   
    push OFFSET newline
    call writeline

    push 0
    call _ExitProcess@4

main ENDP

END main