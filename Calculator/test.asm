.386p                           ; allow 32-bit (386 and later) instructions

.model flat                     ; flat memory model (what Windows uses)

extrn _ExitProcess@4:near      ; meant to declare ExitProcess as an external Windows function
                                ; (see note below: the keyword is misspelled)
exturn	_add: near              ; meant to declare an external routine named _add, defined elsewhere
                                ; (same misspelling; also, nothing in main ever calls it)
.data                           ; data section: empty, this program has no variables

.code                           ; code section starts here

main PROC near                  ; program entry point

	push 0                      ; exit code 0 = normal exit, the argument for ExitProcess
	call _ExitProcess@4         ; end the program (stdcall: it cleans up its own argument)

main ENDP                       ; end of main procedure

END                             ; end of file