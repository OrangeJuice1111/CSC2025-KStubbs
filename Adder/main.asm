.386                            ; allow 32-bit (386) instructions
.model flat, stdcall            ; flat memory model; stdcall = the called function cleans up its own arguments
option casemap:none             ; make names case-sensitive (so GetStdHandle and getStdHandle differ)

extrn ExitProcess:proc          ; Windows function that ends the program (no underscore/@ decoration in this style)
extrn GetStdHandle:proc         ; Windows function that gets a handle to the console
extrn WriteConsoleA:proc        ; Windows function that prints text to the console

.data
    num1 db 11                  ; first number to add (1 byte)
    num2 db 22                  ; second number to add (1 byte)
    buffer db 3 dup(0)          ; room for the ASCII digits: 2 digits + a 0 terminator
    outhandle dd ?              ; will hold the console output handle
    written dd ?                ; WriteConsoleA stores how many characters it printed here

.code

main PROC                       ; program entry point

   ;STD_OUTPUT_HANDLE
	push  -11                   ; argument: -11 means "standard output" (the console)
	call _getStdHandle@4        ; get the console handle in eax (name doesn't match the extrn, see bugs)
	mov  outhandle, eax         ; save the handle for printing


    mov outhandle, eax          ; duplicate of the line above; harmless but unnecessary

    ; Add num1 and num2
    mov al, [num1]              ; al = 11
    add al, [num2]              ; al = 11 + 22 = 33

    ; Convert sum to ASCII decimal
    mov bl, 10                  ; divisor = 10, to split the number into digits
    xor ah, ah                  ; clear ah so the 16-bit value ax equals just al (div uses ax)
    div bl                      ; ax / bl: al = quotient (tens digit = 3), ah = remainder (units digit = 3)