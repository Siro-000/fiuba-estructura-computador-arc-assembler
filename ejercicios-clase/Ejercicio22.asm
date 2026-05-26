.begin
.org 2048

.macro pop Reg
        add %r14, -4, %r14
        st Reg, %r14 
.endmacro

.macro push Reg 
        ld %r14, Reg 
        add %r14, 4, %r14
.endmacro

main: 
pop %r15 
ld [largo_arreglo], %r1 
pop %r1 
ld [direccion_comienzo_arreglo], %r1
pop %r1
call obtener_maximo_valor_temperatura_datos_periferico
push %r1 
push %r15
jmpl %r15 + 4, %r0 


obtener_maximo_valor_temperatura_datos_periferico:
push %r21       !desapilamos direccion de comienzo de arreglo 
push %r22       !desapilamos largo arreglo 
ba condicion 
bucle:
add %r22, -4, %r22 
ld %r22, %r21, %r23     !cargamos un elemento en %r23
subcc %r24, %r23, %r0 
bge condicion
add  %r23, %r0,%r24     !se cambia el mayor elemento del array    
condicion:
addcc %r22, %r0,%r0     !activamos flags, condicion de corte 
bne bucle 
pop %r24
jmpl %r15 + 4, %r0 

largo_arreglo: 32 
direccion_comienzo_arreglo:  B0101002h

.org     B0101002h
arreglo:    2
            4
            8
            30
            20
            6
            12

.end
