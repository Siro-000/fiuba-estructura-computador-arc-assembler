!ejercisio 10: recibir dos numeros en complemento a dos y devolver si es o no es representable
!               en 32 bit 
.begin 
.org 2048
main: ld [numero1], %r1 
      ld [numero2], %r2 
      addcc %r1, %r2, %r0
if:   bvs no_es_representable                       !si los flags marca overflow, no es representable en 32 bits 
      jmpl %r15 + 4, %r0 

no_es_representable:add %r0, -1, %r1  
                    st %r1, [es_representable] !pongo el valor de es_representable en -1
                    ba if + 4 

numero1: 2147483649
numero2: 2147483649
es_representable: 0                              

!si la suma de numero1 y numero es representable en 32 es_representable = 0, caso contrario, =-1
.end