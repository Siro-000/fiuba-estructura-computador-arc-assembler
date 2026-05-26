.begin
.org 2048

main:
add %r15, 0, %r30
ld [numero], %r20
call sumador 
st %r20, [numero]
add %r30, 0, %r15
jmpl %r15 + 4, %r0 


sumador: 
srl %r20, 15, %r1 
sra %r1, 15, %r1    !saco el primer operando de %r20  
sra %r20, 15, %r2    !saco el segundo operando de %r20
addcc %r1, %r2, %r20 
jmpl %r15 + 4, %r0 