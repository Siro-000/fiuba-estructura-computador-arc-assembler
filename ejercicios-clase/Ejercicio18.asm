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
pop %r15    !apilamos la direccion de retorno 
ld [x], %r1  
pop %r1      !apilos el numero a contar los unos 
call contador_de_unos 
push %r1 
push %r15 
jmpl %r15 + 4, %r0 


contador_de_unos: 
push %r1            !desapilamos el numero a contar los unos
add %r0, %r0, %r2   !limpiamos R2 
ba condicion  
bucle:
bpos desplazar_bit  !si el flag negativo no salta quiere decir que no tiene un uno en la primera posicion actual  
add %r2, 1, %r2     !si llega hasta es porque tiene un 1 en la primera posicion actual 
desplazar_bit:
sll %r1, 1, %r1 
condicion:
addcc %r1, 0, %r0   !hago esta suma para obtener los flags 
bne bucle  
pop %r2            !se apila el resultado final 
jmpl %r15 + 4, %r0  

x: 8000000000 

.end 
