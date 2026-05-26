!ejercisio 5 parte b: por pila

.begin 
.org 2048
sumarPorPila:
inicializar: 
addcc %r14, -4, %r14      !muevo el stack pointer
addcc %r0, 20, %r1 
st %r1, %r14            !cargo el primer dato en la pila
addcc %r14, -4, %r14      !muevo el stack pointer
and %r1, 0, %r0
addcc %r0, 15, %r1 
st %r1, %r14        !cargo el segundo dato en la pila
VaciarDatos:
ld %r14, %r1
addcc %r14, 4, %r14   !muevo stack pointer
ld %r14, %r2 
addcc %r1, %r2, %r2  !hago la suma
st %r2, %r14         !cargo la suma en el stack 
jmpl %r15 + 4, %r0 


.end 

