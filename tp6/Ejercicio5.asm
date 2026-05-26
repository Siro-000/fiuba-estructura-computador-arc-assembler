A)
equ 1
 .org 2048
 .global subrut

subrut: orncc %r3, %r0, %r3
addcc %r3, 1, %r3
jmpl %r15, 4, %r0 

B)
. org 2048
.extern subrut
main: ld [2064], %r2
 ld [2068], %r3
 call subrut
 jmpl %r15, 4, %r0

 x: 2
 y: 10


a) TABLA DE SIMBOLOS 
A) Nombre | Valor | extern / global | Reubicable 
subrut      2048        global             Si 

B) Nombre | Valor | extern / global | Reubicable 
subrut      -           extern          -
main        2048        No              Si
x           2064        No              Si
y           2068        No              Si 

b) El link-editor es el encargado de juntar los diferentes modulos objetos que conforman un
programa y hacer de ellos un archivo ejecutable o modulo de carga. Para llevar a cabo su tarea 
el link-editor como primera medida tiene que juntar los diferentes modulos en uno solo unido,
desplazando algunos de los modulos del lugar de memoria para el que fueron ensamblados en un inicio.
Este desplazamiento, involucra reubicar todas los rotulos cuya valor corresponde a una dirccion
de memoria(marcados en la tabla de simbolos como Reubicables). Luego se tiene que ocupar de 
las referencias externas que hay en cada modulo, completando en cada uno en particular los 
espacios que habian quedado vacios al momento de ensamblar.     

En este caso: 
- Para la reubiacion de modoulos:
Ambos archivos fueron ensamblados con la direccion de inicio 2048, por lo cual alguno de los 
modulos tiene que desplazarse de esta posicion origianal. Por ejemplo el archivo A en vez de 
empezar en la 2048, va empezar en la direccion final del B, 2072.
-Reubicar los rotulos:
Este desplazamiento del modulo A, involucra actualizar el valor en la tabla de simbolos 
de los modulos reubicables. En este caso, subrut ahora pasa a valer 2072. 
-Referencias externas 
El programa contiene el uso de rotulos externos, por lo cual el linker tiene que completar 
los espacios vacio que el ensamblado no completo.En este caso, completar el llamado a subrut 
en el modulo B, poniendo como valor de salto en el call que avance 4 posiciones de memoria. 

C) El linking-loader cumple las tareas tanto del linker (detalladas anteriormente) como las 
del loader: cargar en un espacio de memoria RAM libre el programa ejecutable, ocupandose
de reubicar todos los valrores del mismo segun corresponda. En este caso, 
el trabajo del linking ya lo hicimos en el punto anterior, pero falta el del loader. Nos dicen 
que el sistema operativo asigna como direccion de carga la 0E28h (3624), por lo tanto
hay que reubicar todo el modolo para esta direccion, actualizando el valor de todos 
los rotulos reubicables.  Esto se hace facilmente sumandole a todos los valores rebubicables
la diferencia de la vieja direccion de origen de la nueva(3624 - 2048 = 1576)