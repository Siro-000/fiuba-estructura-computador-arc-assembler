1) ld [V = 2060 = 1000000001100], %r10

para la locazicion de ld: 1 | op | op3 | 00 -> 11100000000 -> 1792 
1792: goto 128 
128:  R(temp0) = sext(R[ir]); if R[ir(13)] goto 130 
129:  R(temp0) = add(R[0], R[sr2]);
130:  R(temp0) = add(R[sr1], R[temp0]);
131:  R(rd) = and(R[temp0], R[temp0]); READ
132:  goto 2047; 

b) ir: 
11|01010|000000|00000|1|0100000001100
MIR: 
000000|0|000000|0|000000|0|0|0|0101|110|00001000000
MUx memoria de control: 
Entrada -> jump = 00001000000
        ->decode = 11100000000
        ->next =  11100000001 
        ->CBL = 10 
Salida -> 00001000000
CBL 
->Entrada -> Flags del registro psr -> C= 0, Z = 0, V = 0, N = 0
          ->bit 13 del ir -> 1 
          -> 110               
->Salida -> 10 
ALU:
->entrada ->BusA= 0 
          ->BusB = 0
          ->operacion = 110 
->Salida -> BusC = 0 
         -> Flags 
         ->actualizar los flags -> 0 
->MUXC
->entrada->C = 0
         ->rs2 = 0 
         ->CMUX = 0 
->Salida -> C = 0 
DecodificadorC 

2) 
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
push %r1        !desapilo el numero en punto flotante 
pop %r15 
pop %r1 
call determinar_signo
push %r2
push %r15 
addcc %r2, %r0, %r0 !activo los flags para ver el resultado 
be fin              !si es 0 quiere decir que el numero es positivo 
ld [direccion_dispositivo], %r3 
st %r1, %r3         !mando el elmento de %r1 a la direccion de %r3 
fin: 
jmpl %r15 + 0, %r0


determinar_signo:
push %r21           !saco el elemento
add %r0, 0, %r22    !limpio %r22 -> donde va a estar el resultado  
sll %r21, 1, %r21   !pongo el primer bit del exponente primero 
addcc %r2, %r0, %r0 !activo los flags
bneg final_funcion  !si es neg -> bit31 = 1 -> era positivo  
add %r0, 1, %r22    
final_funcion:
push %r22 
jmpl %r15 + 0, %r0