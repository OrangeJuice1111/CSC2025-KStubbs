.386p                           ; allow 32-bit (386 and later) instructions

.model flat                     ; flat memory model (what Windows uses)

extrn _ExitProcess@4:near       ; Windows function that ends the program (1 argument, 4 bytes)
extrn _GetStdHandle@4:near      ; Windows function that gets a handle to the console
extrn _WriteConsoleA@20:near    ; Windows function that prints text to the console (5 arguments)


.data
num1	DB	5                   ; first number to add, stored as a 1-byte number
num2	DB	3                   ; second number to add, stored as a 1-byte number
outhandle	DD ?                ; will hold the console output handle
written		DD ?                ; WriteConsole would store how many characters it printed here
                                ; (note: no variable called "sum" is declared, see bugs)



.code
main PROC near                  ; program entry point

;STD_OUTPUT_HANDLE
	push  -11                   ; argument: -11 means "standard output" (the console)
	call _getStdHandle@4        ; get the console handle (returned in eax); lowercase g, see bugs
	mov  outhandle, eax         ; save the handle for printing later




	;add
		mov al, num1            ; al = 5 (load the first number into the low byte of eax)
		add al, num2            ; al = al + 3 = 8 (add the second number)
		mov	sum, al             ; store the result in "sum" (but sum was never declared)

		push	0               ; intended: reserved argument, must be 0
		offset	sum             ; intended to be a push of the text address, but "push" is missing
		push	2               ; intended: number of characters to print
		offset	sum             ; again missing "push"
		push	outhandle       ; the console handle
		call	_add: near      ; intended to print, but this is not valid syntax and _add isn't declared

	push 0                      ; exit code 0 = normal exit
	call _ExitProcess@4         ; end the program

main ENDP                       ; end of main procedure

END                             ; end of file