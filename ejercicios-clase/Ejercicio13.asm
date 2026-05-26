!ejercisio 13: prgramar una rutina que reciba un entero del 1 al 10 y devuelva su factorial 

.begin 
.org 2048 
main: add %r14, -4, %r14
      st %r15, %r14                             !apilo la dirreccion de retorno
      add %r14, -4, %r14 
      ld [entero_que_quiero_factorial], %r1 
      st %r1, %r14                              !apilo el entero del cual quiero el factorial 
      call factorial 
      ld %r14, %r1                              !se desapila el resultado 
      st %r1, [resultado]
      add %r14, 4, %r14
      ld %r14, %r15                              !se desapila el resultado
      jmpl %r15 + 4, %r0


factorial: ld %r14, %r1                         !se desapila el entero del cual se quiere el factorial
          add %r1, 0, %r2                       !se clona el numero en Reg2 para utilizar de contador 
          st %r15, %r14                         !se apila la direccion de retorno
while1:   addcc %r2, -1, %r2                     
          be fin1                                !el factorial de cero es uno, termina el bucle 
multip:   add %r14, -4, %r14
          st %r1, %r14                          !se apila el entero a multiplicar a la pila 
          add %r14, -4, %r14
          st %r2, %r14                          !se apila el multiplicador a la pila
          call f_multiplicador
          ld %r14, %r1                          !se desapila el resultado
          add %r14, 4, %r14
          ba while1                              !se retorna el bucle 
fin1:     ld  %r14, %r15                        !se desapila la dirreccion de retonro
          jmpl %r15 + 4, %r0   

!funcion de multiplicacion de dos numeros:  %r11 -> el multiplicando -> actua de contador
!                                           %r22 -> el entero a multiplicar
!                                           %r27 -> los resultados parciales -> el final

f_multiplicador: ld %r14, %r11                       !desapilo el multiplicador en r1(= contador)
               addcc %r0, %r11, %r0
               be multiplicacion_con_cero           !cuando se multiplica por 0 el resultado el es 0
               add %r14, 4, %r14
               ld %r14, %r22                         !desapilo el entero a multiplicar
               addcc %r22, %r0, %r27                 !carga en r27 el resultado parcial 
while2:        addcc %r11, -1, %r11                   !se resta al contador
               be fin2                               !cuando el contador llega a cero el bucle termina 
               addcc %r22, %r27, %r27
               bcs no_es_representable              !si no es representable se corta la multiplicacion
               ba while2                             !se repite el bucle 
fin2:          st %r27, %r14                        !se apila el resultado final 
               jmpl %r15 + 4, %r0                    


multiplicacion_con_cero: add %r0, 0, %r27           !como se mulplica por cero, el resultado es 0
                         ba fin2                      !vuelve para terminar la subrutina


no_es_representable: add %r0, -1, %r27              !como no es representable la mult. carga en Reg27 = -1 
                    be fin2                          !vuelve para terminar la subrutina 

resultado: 0
entero_que_quiero_factorial: 5 
.end
