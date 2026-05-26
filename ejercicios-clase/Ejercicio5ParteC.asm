!ejercisio 5 parte c: por pila

.begin 
.org 2048
sumaAreaReservada:
inicilizar: 
    addcc %r0, 20, %r1 
    st %r1, [x]       !cargo el primer dato en el area reservada
    addcc %r0, 15, %r1
    st %r1, [x + 4]   !cargo el segundo dato en el erea reservada
    ld [x], %r2         !descargo los datos
    ld [x + 4], %r3
    addcc %r2, %r3, %r3     !hago la suma
    st %r3, [x + 8]           !cargo el resultado en el area reservada
    jmpl %r15 + 4, %r0 

x: .dwb 3
.end