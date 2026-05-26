!ejercisio 7 parte C: suma con una subrutina con pasaje de parametros por Area reservada 

.begin 
.org 2048
main: st %r15, [x] !guardo la direccion de retorno
      addcc %r0, 20, %r1 
      st %r1,[x + 4] !cargo el primer dato 
      addcc %r0, 15, %r1 
      st %r1,[x + 8] !cargo el primer dato
      call sumaC
      ld [x + 4], %r1 !cargo el resultado final  en r1 
      ld [x], %r15 !cargo la direccion de retorno anterior al llamado
      jmpl %r15 + 4, %r0 

sumaC: ld [x + 4], %r1 !cargo el primer dato
       ld [x + 8], %r2 !cargo el segundo dato 
       addcc %r1, %r2, %r1 
       st %r1, [x + 4] !cargo el resultado 
       jmpl %r15 + 4, %r0

x: dwb 3 
.end