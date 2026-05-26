!ejercisio 15: dar el valor absoluto de un numero en punto flotante 

.begin
.org 2048 
main: ld [numero_flotante_que_quiero_valor_absoluto], %r10 
      addcc %r10, %r0, %r0 
      bneg absoluto 
fin:  st %r10, [resultado]
      jmpl %r14 +4, %r0

absoluto: ld [ayuda], %r1
        add %r10, %r1, %r10
        ba fin  

ayuda: 80000000H
resultado: 0
numero_flotante_que_quiero_valor_absoluto: -24.222
.end