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
ld [direccion_D1], %r1
ldub %r1, %r1
ld [direccion_D2], %r2
ld %r2, %r2 
subcc %r1, 80, %r0 
bg es_mayor 
addcc %r2, %r0, %r0     !si no es mayor, es menor. Me fijo si ya esta apagado 
bpos fin                
sll %r2, 1, %r2 
srl %r2, 1, %r2
fin: 
st %r2, [direccion_D2]
jmpl %r15 + 4, %r0 

es_mayor:
addcc %r2, %r0, %r0         !me fijo si ya esta encendido, necesito los flags 
bneg  fin
ld [bit_31_en_1], %r3       !cargo en %r3 un numero que solo tiene un uno en la primera posicion
addcc %r3, %r2, %r2 
ba fin 

bit_31_en_1:80000000h
direccion_D1:3000
direccion_D2:4000

.org 3000
D1: 4108
.org 4000
D2: 64   

.end 
