!ejercisio 14: escribir un programa que haga el cuadrado de un numero 

.begin 
.org 2048 
main:addcc %r14, -4, %r14 
    st %r15, %r14                               !se apila la direccion de retorno  
    ld [entero_que_quiero_su_cuadrado], %r1     !cargo el entero que quiero el cuadrado en r1   
    addcc %r14, -4, %r14 
    st %r1, %r14    
    addcc %r14, -4, %r14 
    st %r1, %r14                                !apilo dos veces el entero 
    call f_multiplicador                        !llamo a multiplicar -> la multiplicacion de un numero por si mismo es su potencia 
    ld %r14, %r1                                !se desapila el resultado final 
    st %r1, [resultado]                         !cargo el resultado final
    addcc %r14, 4, %r14 
    ld %r14, %r15                               !se desapila la direccion de retorno 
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


resultado: 0
entero_que_quiero_su_cuadrado: 4 
.end