!ejercisio 7 parte B: suma con una subrutina con pasaje de parametros por pila 

.begin 
.org 2048
main: addcc %r14, -4, %r14
      st %r15, %r14         !cargo  la direccion de retorno
      addcc %r14, -4, %r14
      addcc %r0, 20, %r1 
      st %r1, %r14          !cargo el primer dato(push)
      addcc %r14, -4, %r14
      addcc %r0, 15, %r1 
      st %r1, %r14          !cargo el segundo dato(push)
      call sumaB
      ld %r14, %r1          !el resultado final se carga en r1 
      addcc %r14, 4, %r14
      ld %r14, %r15
      jmpl %r15 + 4, %r0 

sumaB: ld %r14, %r2  !cargo el primer numero para la suma
       addcc %r14, 4, %r14 
       ld %r14, %r1  !cargo el segundo numero para la suma
       addcc %r1, %r2, %r2 !hago la suma 
       st %r2, %r14 
       jmpl %r15 + 4, %r0

.end  
