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
ld [direccion_presion], %r1 
ld %r1, %r3 
ld [direccion_temperatura], %r1 
ld %r1, %r2
ld [direccion_sales], %r1 
ld %r1, %r4
ld [direccion_entrada_materia_prima], %r1 
ld %r1, %r5 
subcc %r2, 300, %r0 
bg temperatura_mayor_300
subcc %r3, 10, %r0 
bl presion_menor_10 
sll %r5, 31, %r6 
addcc %r6, %r0, %r0     !necesito flags, para saber si ya esta inhabilitada
bneg fin                    
srl %r5, 1, %r5         !no esta inhabilitada, hay que inhabilitarla    
sll %r5, 1, %r5         !pongo el bit0 en en 0 
fin:
st %r5, %r1 
jmpl %r15 + 4, %r0 

temperatura_mayor_300:
addcc %r4, %r0, %r0
bneg habilitar_entrada_materia_prima
ba fin 

presion_menor_10:
addcc %r4, %r0, %r0
bpos habilitar_entrada_materia_prima
ba fin 

habilitar_entrada_materia_prima:
sll %r5, 31, %r6 
addcc %r6, %r0, %r0     !necesito flags, para saber si ya esta inhabilitada
bneg fin                !me fijo si ya esta habilidata 
add %r5, 1, %r5
ba fin  

direccion_temperatura: 3000
direccion_presion: 3004
direccion_entrada_materia_prima:4000
direccion_sales:4000

.org 3000
temperatura: 265
presion: 5
.org 4000
datosES: 0   

.end 

