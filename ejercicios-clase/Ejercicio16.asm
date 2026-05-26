!ejercisio 16: Escribir un programa que recibe a través de la pila dos números en punto flotante simple
!precisión, los compara y devuelve respectivamente un 1 o un 2 según sea mayor el primero o el
!segundo. 
 

.begin 
.org 2048 

main: addcc %r14, -4, %r14
      st %r15, %r14                          !apilo la direccion de retorno
      addcc %r14, -4, %r14  
      ld [numero1_flotante_comparar],%r1
      st %r1, %r14                          !apilo el numero 1  
      addcc %r14, -4, %r14   
      ld [numero2_flotante_comparar],%r1
      st %r1, %r14                          !apilo el numero 2
      call comparador_numeros_flotantes
      ld %r14, %r1                                                            !desapilo el resultado 
      st %r1, [resultado]                                                     !cargo el resultado en memoria 
      addcc %r14, 4, %r14
      ld %r14, %r15                                                           !apilo la direccion de retorno
      jmpl %r15 + 0, %r0   


!funcion que compara dos numeros flotantes y devulve un numero segun cual de los dos es mayor: ->%r1 ->el numero 1
!                                                                                              ->%r2 -> el numero 2
!recibe por pila: el numero 1, el numero 2
!devulve por pila: el resultado -> 0 -> 2=1
!                               -> 1 -> 2<1
!                               -> 2 -> 2>1

comparador_numeros_flotantes: ld %r14, %r2                                   !desapilo El numero 2
                              addcc %r14, 4, %r14
                              ld %r14, %r1                                   !desapilo El numero 1 
while:                        addcc %r1, %r2, %r0
                              be son_iguales                                 !si la suma de n1 y n2 da cero, no tiene unos y por lo tanto son iguales 
                              addcc %r1, %r0, %r0                            !hago la suma para tener los flags
                              bneg numero1_tiene_1                           !si el flag negativo se activa, quiere decir que n1 empieza con 1  
                              addcc  %r2, %r0, %r0                           !hago la suma para tener los flags       
                              bpos proximo_bit                               !si numero1 y numero2 tienen 0 no puedo determinar quien es mas grande
                              ba numero2_es_mayor                            !si numero2 tiene un 1 y numero1, 0, quiere decir que numero 1 es mayor 


numero1_tiene_1:              addcc  %r2, %r0, %r0
                              bneg proximo_bit                               !si numero1 y numero2 tienen 1 no puedo determinar quien es mas grande
                              ba numero1_es_mayor                            !si numero1 tiene un 1 y numero2, 0, quiere decir que numero 1 es mayor                             

proximo_bit:                  sll %r1, 1, %r1
                              sll %r2, 1, %r2
                              ba while

son_iguales:                  addcc %r0, 0, %r1                               
                              st %r1, %r14                                    !apilo el resultado -> como son iguales : 0
                              jmpl %r15 + 0, %r0

numero2_es_mayor:             addcc %r0, 2, %r1                               
                              st %r1, %r14                                    !apilo el resultado -> como el numero 2 es mas grande: 2
                              jmpl %r15 + 0, %r0

numero1_es_mayor:             addcc %r0, 1, %r1                               
                              st %r1, %r14                                    !apilo el resultado -> como el numero 1 es mas grande: 1
                              jmpl %r15 + 4, %r0                                     


numero1_flotante_comparar: 345                              
numero2_flotante_comparar: 256
resultado: 0 
.end