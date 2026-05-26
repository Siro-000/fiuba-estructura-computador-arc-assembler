1)CA006BCC = 1100 1010 0000 0000 0110 1011 1100 1100 
-> 11 = memoria  
->acomodamos la istruccion 
-> 11 00101 000000 00001 1 0101111001100
->rd = %r5 
->op3 = ld 
-> rs1 = %r1 
-> i = 1
-> sim13 = 3020 
-->queda:
 ld %r1, 3020, %r5 

2) CA206BB8 = 1100 1010 0010 0000 0110 1011 1011 1000
11 -> memoria 
->acomodamo la instruccion 
11 00101 000100 00001 1 0101110111000
->rd ->%r5 
->op3 -> st 
->rs1 ->%r1 
->i = 1 
->sim13 = 3000
->queda: 
    st %r5, %r1, 3000

3) 82206004 = 1000 0010 0010 0000 0110 0000 0000 0100
-> 10 = aritmetica 
->acomodamos la instrccion 
10 00001 000100 00001 1 0000000000100
->rd = %r1 
->op3 = 
->rs1 = %r1 
->i = 1 
->sim13 = 4 
->queda:
    xxx %r1, 4, %r1 

4) 02800003 = 0000 0010 1000 0000 0000 0000 0000 0011
->00 = salto condicional 
-> acomodamos la instrccion:
00 0 0001 010 0000000000000000000011
-> cond = be 
-> op2 = cond 
-> dis22 = 3 

5) 80A06000 = 1000 0000 1010 0000 0110 0000 0000 0000 
->10 = aritmetica 
->acomodamos la instrccion
 10 00000 010100 00001 1 0000000000000
 ->rd = %r0 
 ->op3 = 
 ->rs1 = %r1 
 ->i = 1 
 ->sim13 = 0 
->queda:
    xxx %r1, 0, %r0

6) 10BFFFFB = 0001 0000 1011 1111 1111 1111 1111 1011
->00 = salto condicional
->acomodamos la instrccion 
 00 01000 010 1111111111111111111011
 ->cond= xxx
 ->op2 = salto condicional
 -> dis22 = -5
->queda: 
    xxx -5 