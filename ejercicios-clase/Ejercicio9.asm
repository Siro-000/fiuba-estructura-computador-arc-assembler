!ejercisio 9: recibir por stack un entero en complemento a 2 y devolver su valor absoluto 

.begin 
.org 2048 

main: addcc %r14, -4, %r14              
      st %r15, %r14                     !cargo la direccion de retorno actual a la pila 
      addcc %r14, -4, %r14              
      ld [entero_a_complementar], %r1 
      st %r1, %r14                      !cargo el numero a complementar en la pila
      call complementar_entero
      ld %r14, %r1                      !desapilo el resultado 
      st %r1, [entero_complementado]
      addcc %r14, 4, %r14
      ld %r14, %r15                     !desapilo la direccion de retorno 
      jmpl %r15 + 4, %r0                


complementar_entero: ld %r14, %r27      !desapilo el entero a complementar
                    xor %r27, -1, %r27   
                    addcc %r27, 1, %r27 !lo complemento 
                    st %r27, %r14       !cargo el entero complementado a la pila 
                    jmpl %r15 + 4, %r0 

entero_a_complementar: -245
entero_complementado: 0 
.end
