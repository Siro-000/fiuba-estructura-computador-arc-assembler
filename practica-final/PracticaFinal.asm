.begin 
.org 2048

.macro pop Reg
        addcc %r14, -4, %r14 
        st Reg, %r14
.endmacro 

.macro push Reg 
        ld %r14, Reg
        addcc %r14, 4, %r14 
.endmacro

main: 
pop %r15
ld [direccion_comienzo_arreglo], %r1 
pop %r1
ld [largo_arreglo], %r1
pop %r1
call decodificador_byte_arreglo 
push %r15
jmpl %r15 + 4, %r0 


decodificador_byte_arreglo: 
push %r21                   !desapilo el largo del arreglo 
push %r22                   !desapilo la direccion de comienzo del arreglo 
ba condicion 
bucle:
add %r21, -4, %r22          !disminuyo la longuitud del arreglo -> lo uso como contador de elementos 
ld %r22, %r21, %r23         !accedo a un elemento del arreglo 
pop %r15
pop %r23 
call decodificador_byte_a_byte_elemento
push %r15  
condicion:
addcc %r21, %r0, %r0        !la condicion, necesito los flagss 
bne bucle                   !si no es cero, todavia me quedan elementos 
jmpl %r15 + 4, %r0 



decodificador_byte_a_byte_elemento:
push %r23                   !desapilo el elemento 
add %r0, 32, %r30           !inicilizo la condicion del bucle, que ma a servir como desplazador
add %r0, -8, %r31           !inicializo el desplazador tracero  
ba condicion1
bucle1:
add %r30, -8, %r30 
add %r31, 8, %r31 
sll %r23, %r30, %r23
sra %r23, %r30, %r23        
sra %r23, %r31, %r23       !limpie el elemento y me quede solo con 8 bits 
pop %r15 
pop %r23
call verificar_y_mandar_elemento_impresora
push %r15  
condicion1:
addcc %r30, %r0, %r0        !activo los flags para la condicion 
bne bucle1
jmpl %r15 + 4, %r0 


verificar_y_mandar_elemento_impresora:
push %r23       !saco los 8 bytes 
subcc %r23, 10, %r0 
bl  fin
subcc %r23, 127, %r0
bg  fin 
ld [direccion_impresora], %r29 
stb %r23, %r29 
fin: 
jmpl %r15 + 4, %r0 

direccion_impresora: 
direccion_comienzo_arreglo: 
largo_arreglo: 

.org direccion_comienzo_arreglo 
arreglo:        

.end 