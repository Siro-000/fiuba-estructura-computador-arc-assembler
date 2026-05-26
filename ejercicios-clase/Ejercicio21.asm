.begin 
.org 2048

.macro pop  Reg_contenido_apilar 
    add %r14, -4, %r14 
    st Reg_contenido_apilar, %r14
.endmacro

.macro push Reg_depositar_contenido_a_desapilar 
    ld %r14, Reg_depositar_contenido_a_desapilar
    add %r14, 4, %r14 
.endmacro


main:
pop %r15 
ld [largo_arreglo], %r2 
pop %r2 
ld [direccion_comienzo_arreglo], %r3
pop %r3
call la_suma_es_par 
push %r1             !se extrae el resultado 
push %r15
addcc %r1, %r0, %r0     !activo los flags 
be llenar_array_con_r1
ld [contendio_arrglo_caso_suma_par], %r1 

llenar_array_con_r1:  
ba condicion1
bucle1:
add %r2, -4, %r2 
st %r1, %r2, %r3   
condicion1:
addcc %r2, %r0, %r0 !activo los flags, condicion de corte 
bne bucle1 
jmpl %r15 + 4, %r0 


la_suma_es_par:
push %r21           !se desapila la dirreccion de inicio del array 
push %r22           !se desapila el largo del array 
add %r0, %r0, %r23  !se limpia %r23, que se va usar para tener las sumas parciales 
add %r0, %r0, %r25  !se limpia %r25, que se va usar para el resultado final    
ba condicion
bucle:
add %r22, -4, %r22          !se disminuye para poder extraer un elemento 
ld %r22, %r21, %r24         !se extrae un elemento 
addcc %r24, %r23, %r23      !se actualiza la suma total
bcs se_exede_rango  
condicion:
addcc %r22, %r0, %r0 
bne bucle
sll %r23, 31, %r23          !se pone el ultimo bit en la primera posicion  
addcc %r23, %r0, %r0       !activo los flags 
bneg fin                    !si es negativo quiere decir que era impar 
add %r0, 1, %r25 
fin:
pop %r25
jmpl %r15 + 4, %r0 

se_exede_rango:
addcc %r0, -1, %r25        !como se exese el rango se guarda -1 como respuesta 
ba fin  


contendio_arrglo_caso_suma_par: 7
largo_arreglo: 12 
direccion_comienzo_arreglo: 3000

.org    3000
arreglo:    2
            4
            8

.end
