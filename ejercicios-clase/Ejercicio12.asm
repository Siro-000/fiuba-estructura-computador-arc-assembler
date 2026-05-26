!ejercisio 12: crear una subrutina que reciba dos numeros a multiplar y en caso de no poder 
!   representar el numero en 32 bits devolver -1 (solo positivos)

.begin 
.org 2048

main: add %r14, -4, %r14
      st %r15, %r14                 !se apila la direccion de retorno 
      ld [entero_a_multiplicar], %r1 
      add %r14, -4, %r14
      st %r1, %r14                  !se apila el entero a multiplicar a la pila 
      ld [multiplicador], %r1
      add %r14, -4, %r14
      st %r1, %r14                  !se apila el multiplicador a la pila
      call f_multiplicador
      ld %r14, %r1                  !se desapila el resultado
      st %r1,[resultado]
      add %r14, 4, %r14 
      ld  %r14, %r15                !se desapila la dirreccion de retonro
      jmpl %r15 + 4, %r0             




!funcion de multiplicacion de dos numeros:  %r1 -> el multiplicando -> actua de contador
!                                           %r2 -> el entero a multiplicar
!                                           %r27 -> los resultados parciales -> el final
!Recibe por pila: el multiplicar, el entero a multiplicar 
!Devuelve por pila: el resultado

f_multiplicador:addcc %r14, -4, %r14 
               st %r1, %r14                         !apilo antes de usarlo el contenido previo de el reg1   
               addcc %r14, -4, %r14 
               st %r2, %r14 
               addcc %r14, -4, %r14 
               st %r27, %r14
               addcc %r14, 12, %r14
               ld %r14, %r1                         !desapilo el multiplicador en r1(= contador)
               addcc %r0, %r1, %r0
               be multiplicacion_con_cero           !cuando se multiplica por 0 el resultado el es 0
               add %r14, 4, %r14
               ld %r14, %r2                         !desapilo el entero a multiplicar
               addcc %r2, %r0, %r27                 !carga en r27 el resultado parcial 
while:         addcc %r1, -1, %r1                   !se resta al contador
               be fin                               !cuando el contador llega a cero el bucle termina 
               addcc %r2, %r27, %r27
               bcs no_es_representable              !si no es representable se corta la multiplicacion
               ba while                             !se repite el bucle 
fin:           st %r27, %r14                        !se apila el resultado final 
               addcc %r14, -8, %r14                 !desapilo todo el contenido previo de los registros usados 
               ld %r14, %r1 
               addcc %r14, -4, %r14
               ld %r14, %r2
               addcc %r14, -4, %r14
               ld %r14, %r27
               addcc %r14, 16, %r14
               jmpl %r15 + 4, %r0                    


multiplicacion_con_cero: add %r0, 0, %r27           !como se mulplica por cero, el resultado es 0
                                  ba fin            !vuelve para terminar la subrutina


no_es_representable: add %r0, -1, %r27              !como no es representable la mult. carga en Reg27 = -1 
                    be fin                          !vuelve para terminar la subrutina 


entero_a_multiplicar: 5
multiplicador: 3
resultado: 0
.end