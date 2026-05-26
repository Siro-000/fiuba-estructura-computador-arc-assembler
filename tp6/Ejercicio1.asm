.org 2048
 .global main
 .extern MiFun
cte22 .equ 280000h
cte10 .equ 010h

main: sethi cte22, %r12
    add %r12, cte10, %r12
    add %r15, %r0, %r16
set: st %r0, %r12
    call MiFun
    orcc %r2, %r2, %r0
    bneg f in
    addcc %r2, -1, %r2
    bne set
    fin: jmpl %r16 + 4, %r0

 .org A00004h
 Disp: .dwb 1

A)
TABLA DE SIMBOLOS: 
Nombre | valor | extern/global | Reubicable 
main      2048       global        si 
MiFun       -        extern        - 
cte22   280000h       No           No   
cte10    010h         No           No
set      2060         No           Si
Disp    A00004h       No           Si    

B) Las lines que no serian cargadas en Ram al momento de ejecucion
son todas las que estan destinas para el ensanblador, facilmente
distinguibles por empezar con un punto ('.')