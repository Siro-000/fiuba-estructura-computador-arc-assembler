.begin
.org 2048
main: or %r0, %r15, %r16
    ld %r14, %r1
    call separa
    st %r2, %r14
    add %r14, -4, %r14
    st %r3, %r14
    jmpl %r16, 4, %r0

separa: sra %r1, 16, %r2
    sll %r1, 16, %r3
    sra %r3, 16, %r3
    jmpl %r15, 4, %r0
.end

.begin
.org 2048
.macro separa Reg1, Reg2, Reg3
 sra Reg1, 16, Reg2
 sll Reg1, 16, Reg3
 sra Reg3, 16, Reg3
.endmacro

main: ld %r14, %r1
    separa %r1, %r2, %r3
    st %r2, %r14
    add %r14, -4, %r14
    st %r3, %r14
    jmpl %r15, 4, %r0
.end

A) Para obtener, el codigo objeto del primer codigo sencillamente hay que multiplicar 
cada linea por 4, obteniendo: 44 bytes 
Para obtener el del segundo, hay que hacer algo similar pero tenindo en cuenta que hay una 
macro, la cual se va insertar y remplazar antes de la ejecucion del program y por lo tanto, 
no hay que contar la linea del llamado a la macro pero si los bytes de las instruciones de 
la misma. Obtenesmo:  20 bytes del progrma + 12 bytes de la macro = 32 bytes. 
En este caso ocupa mas espacio el segundo codijo, algo poco esperado dado que en generar 
uno esperaria que un programa que usa macros ocupe mas que uno que usa funciones. Se puede
concluir que cuando un progama solo tiene un llamado a una funcion, el uso de macros ocupa 
menos espacio  
B)En cuanto los tiempos de ejecucion, la principal diferencia radica en que el llamado a macros 
se solucionan en tiempo de compilacion, no necesitando de un call o jmpl para su utilizacion en 
tiempo de ejecucion,y por ende, tardan menos tiempos. Incluse en algunos casos puede ser mas 
notaria la diferencia dependiendo de la forma de pasaje de parametros que use la funcion. En 
este caso como usa pasaje de parametros por regristos no afecta, pero si fuese por pila por 
o por area reservada, tardaria aun mas en ejecutarse por el acceso a memoria.  
