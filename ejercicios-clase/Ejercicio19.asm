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
ld [largo_arreglo], %r1 
pop %r1 
ld [direccion_comienzo_arreglo], %r1
pop %r1 
call sumador_de_1s_totales 
push %r1                                    !se desapila la suma de 1s totales 
push %r15 
jmpl %r15 + 4, %r0 


sumador_de_1s_totales:
push %r20   !se desapila en R20 la direccion de comienzo del arreglo 
push %r21   !se desapla el tamaño del arreglo
ba condicion 
bucle:
add %r21, -4, %r21     !se decrementa el tamaño del arreglo para extraer un elemento 
ld %r21, %r20, %r22    !se suman a la direccion de inicio para obtener un elemento y cargarlo en r22
pop %r15 
pop %r22 
call contador_de_unos
push %r22               !se desapila en %r22 la cantidad de 1s de un elemento del array               
addcc %r22, %r23, %r23  !se suman los 1s de un elemento a los totales 
push %r15               !se desapila la dirrcion de retorno   
condicion:
addcc %r21, %r0, %r0 !activo los flags 
bne bucle 
pop %r23                !se apila el resultado final de 1s 
jmpl %r15 + 4, %r0 

contador_de_unos: 
push %r1            !desapilamos el numero a contar los unos
add %r0, %r0, %r2   !limpiamos R2 
ba condicion2  
bucle2:
bpos desplazar_bit  !si el flag negativo no salta quiere decir que no tiene un uno en la primera posicion actual  
add %r2, 1, %r2     !si llega hasta es porque tiene un 1 en la primera posicion actual 
desplazar_bit:
sll %r1, 1, %r1 
condicion2:
addcc %r1, 0, %r0   !hago esta suma para obtener los flags 
bne bucle2  
pop %r2            !se apila el resultado final 
jmpl %r15 + 4, %r0  



largo_arreglo: 12 
direccion_comienzo_arreglo: 3000

.org    direccion_comienzo_arreglo
arreglo:    2
            4
            8

.end
