.386p                           ; allow 32-bit (386 and later) instructions
.model flat                     ; flat memory model (what Windows uses)

extrn _ExitProcess@4:near       ; Windows function that ends the program (1 argument, 4 bytes)
extrn _GetStdHandle@4:near      ; Windows function that gets a handle to the console (1 argument)
extrn _WriteConsoleA@20:near    ; Windows function that prints text to the console (5 arguments, 20 bytes)

.data
numberStr1	DB		'10', 0     ; "number1" stored as the CHARACTERS '1' and '0', plus a 0 terminator
numberStr2	DB		'20', 0     ; "number2" as characters
numberStr3	DB		'30', 0     ; "number3" as characters
numberStr4	DB		'40', 0     ; "number4" as characters
outhandle	DD		?           ; will hold the console output handle returned by GetStdHandle
written		DD		?           ; WriteConsole stores how many characters it printed here
newline		DB 0ah              ; a single newline character (line feed), printed between numbers



.code
main PROC near                  ; program entry point

	;STD_OUTPUT_HANDLE
		push  -11               ; argument: -11 means "standard output" (the console)
		call _getStdHandle@4    ; get the console handle (returned in eax); note the lowercase g
		mov  outhandle, eax     ; save the handle so every WriteConsoleA call can use it

		; ---- print the four values BEFORE the exchange ----

		push	0               ; 5th arg (pushed first): reserved, must be 0
		push	offset	written ; 4th arg: where to store the number of characters written
		push	2               ; 3rd arg: how many characters to print (the 2 digits)
		push	offset	numberStr1 ; 2nd arg: address of the text to print ("10")
		push	outhandle       ; 1st arg: the console handle
		call   _WriteConsoleA@20 ; print "10" (stdcall: the function cleans up its own arguments)

		push   0                ; reserved, must be 0
		push   offset written   ; where to store the count written
		push   1                ; print just 1 character
		push   offset newline   ; the newline character
		push   outhandle        ; console handle
		call   _WriteConsoleA@20 ; print a newline so the next number starts on a new line

		push	0               ; reserved
		push	offset	written ; count written
		push	2               ; 2 characters
		push	offset	numberStr2 ; "20"
		push	outhandle       ; console handle
		call   _WriteConsoleA@20 ; print "20"

		push   0                ; reserved
		push   offset written   ; count written
		push   1                ; 1 character
		push   offset newline   ; newline
		push   outhandle        ; console handle
		call   _WriteConsoleA@20 ; print a newline

		push	0               ; reserved
		push	offset	written ; count written
		push	2               ; 2 characters
		push	offset	numberStr3 ; "30"
		push	outhandle       ; console handle
		call   _WriteConsoleA@20 ; print "30"
		
		push   0                ; reserved
		push   offset written   ; count written
		push   1                ; 1 character
		push   offset newline   ; newline
		push