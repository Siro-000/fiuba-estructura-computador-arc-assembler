.begin 
.org 2048 

.macro pop reg 
        add %r14, -4, %r14 
        st reg, %r14 
.endmacro

.macro push reg 
        ld  %r14 ,reg
        add %r14, 4, %r14  
.endmacro

main: 
ld [largo_arreglo], %r1                        !inicializao el largo del arreglo-> tambien -> contador
ld [direccion_comienzo_arreglo], %r2
add %r0, 0, %r4                                 !limpio r4  
ba condicion
bucle: 
addcc %r1, -4, %r1
be iniciliar_cte 
st %r4, %r1, %r2                                !iniciliza los elementos del arreglo 
condicion:
addcc %r1, %r0, %r0 
bne bucle 
pop %r15
pop %r2 
ld[largo_arreglo], %r1 
pop %r1 
call calculador_promedio_arreglo 
push %r1 
push %r15 
st %r1, %r2, 4 
jmpl %r15 + 4, %r0   

iniciliar_cte:
ld [valor_cte], %r4 

calculador_promedio_arreglo: 
push %r21                   !desapilamos largo arreglo 
push %r22                   !desapiliamos la direccion de inicio del arreglo 
add %r0, 0,%r23             !limpiamos r23 -> va a ser la summas parciales -> la suma total
ba condicion1
bucle1:
addcc %r21, -4,  %r21
ld %r22, %r21, %r24         !accedemos a un elemento y lo guardamos en r24
add %r23, %r24, %r23        !sumamos el contenido del elemento al del resto 
condicion1:
addcc %r21, %r0,  %r0       !activo los flags
bne bucle1 
sra %r23, 4, %r23           !saco el promedio 
pop %r23 
jmpl %r15 + 4, %r0            