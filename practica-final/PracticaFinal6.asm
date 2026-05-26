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
push %r21               !saco la direccon de inicio del arreglo  
push %r22               !saco el largo del arreglo
add %r0, 0, %r23        !limpio %r23 -> voy a guardar la sumas parciales -> suma total 
ba condicion
bucle: 
add %r22, -4, %r22      
ld %r21, %r22, %r24     !saco un elemento del array 
pop %r15                !apilo la dirrecion de retorno actual 
pop %r24                !apilo el elemento al array 
call verificar_parte_entera_nula 
push %r25               !extraigo si cumple o no la condicion
push %r15               !desapilo la direccion de retorno  
addcc %r25, -1, %r0     !activo los flags para ver si es 1 
bne condicion           !si no es 0-> el resultado no es 1 -> no cumple 
addcc %r24, %r23, %r23  !cumple la condicion y sumo el elemento a la suma parcial  
condicion: 
addcc %r22, %r0, %r0      !activo los flags
bne bucle                 !si no es cero quiere decir que quedan elementos  
ld [direccion_periferico], %r26
st %r23, %r26             !escribo el contendio de la suma total, en la direccion del periferico   
jmpl %r15 + 4, %r0 

verificar_parte_entera_nula:
push %r1                !desapilo el elemento
add %r0, 0, %r20        !limpio %r20-> va a ser donde ponga el resultado  
srl %r1, 4, %r1         !me quedo solo con la parte entera 
addcc %r1, %r0, %r0     !activo los flags 
be cumple_la_condicion  !si la parte entera es 0 -> cumple la condicion 
fin:
pop %r20
jmpl %r15 + 4, %r0 

cumple_la_condicion:
add %r20, 1, %r20 
ba fin 