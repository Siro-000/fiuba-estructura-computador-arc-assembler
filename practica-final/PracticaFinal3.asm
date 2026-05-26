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
push %r21           !desapilo la direccion de comienzo del arreglo 
push %r22           !desapilo el largo del arreglo -> que va a ser usado tambien como contador 
add %r0, 0, %r24    !limpio el registro que va a ser usado como sumas parciales -> suma total
add %r0, 1, %r25
ba condicion
bucle: 
add %r22, -4, %r22  
ld %r22, %r21, %r23         !accedo a un elemento del arreglo 
orn %r23, %r0, %r23 
add %r23, 1, %r23           !le hago el complemento al elemento 
addcc %r23, %r24, %r24 
bcs desborde  
condicion:
addcc %r22, %r0, %r0        !activo los flags 
bne bucle                   !si no es cero quiere decir quer todavia quedan elementos  
pop %r24 
ld [direccion], %r21 
st %r25, %r21 
jmpl %r15 + 4, %r0 



desborde: 
addcc %r25, -1, %r0        !me fijo si ya esta guardo el carry   
bne condicion                !si ya esta guardo la operacion no va a dar 0  
addcc %r25, -1, %r25         !pongo el 0 para guadar que hubo carry 
ba condicion