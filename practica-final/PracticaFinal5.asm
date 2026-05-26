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
ld [largo_arreglo], %r1 
ld [direccion_de_inicio_arreglo], %r2 
ba condicion
bucle:
addcc %r1, 4, %r1
pop %r15 
call dato_periferico
push %r3                    !desapilo el elemento y lo guardo en r3  
st %r3, %r1, %r2            !guardo el contendio de r3 en la direccion de r1 + r2  
condicion:
subcc %r1,[largo_arreglo], %r0         !activo los flags 
bne bucle                   !si no esta en 0 quiere decir que todavia hay elementos 
jmpl %r15 + 4, %r0 


dato_periferico:
ld [direccion_periferico], %r4 
ld %r4, %r5 
pop %r15
jmpl %r15 + 4, %r0   

