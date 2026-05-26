!ejercisio 7 parte A: suma por subrutina con regitros

.begin 
.org 2048
main: ld [x], %r1 !cargo el primer dato 
      ld [y], %r2  !cargo el segundo dato 
      addcc %r15, %r0, %r3 !guardo la direccion de retorno actual 
      call sumaA
      st %r4, [z]
      jmpl %r3 + 4, %r0 


sumaA: addcc %r1, %r2, %r4 !suma el contenido del r1 con r2 en r3
     jmpl %r15 + 4, %r0 


x: 15
y: 20 
z: 0
.end
