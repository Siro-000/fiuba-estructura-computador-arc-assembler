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
call buscador_de_maximo 
pop %r1                     !se desapila el mayor numero del array 
pop %r15 
jmpl %r14 + 4, %r0 

buscador_de_maximo:
push %r21       !se desapila la direccion_comienzo_arreglo en %r21
push %r22       !se desapila el largo del arreglo
add %r0, %r0, %r23 
ba condicion
bucle:
add %r22, -4, %r22      !se disminuye el arreglo para obtener el primer elemento 
ld %r22, %r21, %r24 
subcc %r24,%r23, %r30     !hago una resta para poder tener los flags y ver despues quien es mayor 
ble condicion               
addcc %r24, %r0, %r23 
condicion:
addcc %r22, %r0, %r0        !se activan los flags 
bne bucle 
pop %r23                !se apila el numero mas grande del array
jmpl %r15 + 4, %r0 

largo_arreglo: 12 
direccion_comienzo_arreglo: 3000

.org    3000
arreglo:    2
            4
            8

.end

