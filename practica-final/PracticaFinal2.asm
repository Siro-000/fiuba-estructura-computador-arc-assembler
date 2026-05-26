.begin 
.org 2048

.macro pop reg 
        add %r14, -4, %r14 
        st reg, %r14
.endmacro

.macro push reg 
        ld %r14, reg 
        add %r14, 4, %r14
.endmacro

main: 
pop %r15 
call declarar_arreglo_datos_periferico 
push %r15 
jmpl %r15 + 4, %r0 

declarar_arreglo_datos_periferico:
add %r0, 80, %r21               !inicializo el contador 
pop %r15
call obtener_dato_periferico
push %r22
push %r15 
ld [direccion_de_inicio_arreglo], %r23 
ba condicion 
bucle: 
add %r21, -4, %r21
st %r22, %r21, %r23                 !cargo el elemento en la direccion foramda por la suma de r21 y r23 
condicion:
addcc %r21, %r0, %r0                !activo los flags para la condicion 
bne bucle                           !si no es cero quiere decir que hay elementos 
jmpl %r15 + 4, %r0 

obtener_dato_periferico: 
ld [direccion_del_periferico], %r22         !accedo al elemento del periferico 
sll %r22, 12, %r22
sra %r22, 12, %r22  
pop %r22 
jmpl %r15 + 4, %r0 