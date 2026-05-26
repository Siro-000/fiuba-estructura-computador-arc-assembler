!ejercisio 8: suma por macro 

.begin 
.org 2048

.macro mcr_suma Reg1_primer_argumento, Reg2_segundo_argumento, Reg3_resultado
    addcc Reg1_primer_argumento, Reg2_segundo_argumento, Reg3_resultado
.endmacro 

main: ld [x], %r1 
      ld [y], %r2 
      mcr_suma %r1, %r2, %r3
      st %r3, [z]
      jmpl %r15 + 4, %r0

x: 15 
y: 20
z: 0 

.end