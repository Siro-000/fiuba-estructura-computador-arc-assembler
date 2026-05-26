!hacer un while en ARC 

.begin 
.org 2048 
main : ld [iteraciones], %r2 
add %r0, 0 , %r1 
ba condicion 
whie: addcc %r1, 1, %r1       
condicion: sub %r1, %r2, %r0
bne  whie
jmpl %r15 + 4, %r0 

iteraciones: 5 
.end
