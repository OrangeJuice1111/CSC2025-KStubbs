.386p
.model flat

extrn _ExitProcess@4:near
extrn calc_area:near
extrn calc_perimeter:near
extrn calc_total_cost:near

.data
length_      DWORD 8           
breadth      DWORD 5            
floor_cost   DWORD 2           
trim_cost    DWORD 3            
area         DWORD ?
perimeter    DWORD ?

.code
main PROC near
    push breadth
    push length_
    call calc_area
    add  esp, 8
    mov  area, eax              

    push breadth
    push length_
    call calc_perimeter
    add  esp, 8
    mov  perimeter, eax         

    push trim_cost
    push floor_cost
    push perimeter
    push area
    call calc_total_cost
    add  esp, 12                

    push 0
    call _ExitProcess@4

main ENDP

END main