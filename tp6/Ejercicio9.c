A) 
long A=1;
long B=2;
long C;
int main ()
 { A=C*(A+B);}


B) 

long A=1;
long B=2;
long C;
long Suma(long x, long y)
 { return x+y; }
int main ()
 { A=C*Suma(A,B); return 0}

/*
La diferencia sustancial entre el codijo A y el B se encuentra en que, en uno se usa 
procedimientos particules y en otro , funciones. El uso de funciones para un progrma no es 
gratis, notandose sobre todo al momento de su traducion a codijo ensanblador en la cantidad 
de operaciones que son empleadas para el uso de estas. Para llamar a una funciones es necesario
apilar la direccion de retorno y los parametros a ser utilizados por esta. En la propia funcion,
hay que desapilar los argumentos para su uso y apilar los resultados. Y una vez concluida, 
hay que desapilar los resultados y la direccion de retorno. Son muchas operacion que 
involucran el acceso a memoria, y por lo tanto, hacen mas lento el programa. A esto se le 
puede agregar, el tener que apilar y desapilar los valores previos de los registros a emplear 
para no perder sus datos previos. 
Sin embargo, aunque el uso de funciones lentifica el proceso de ejecucion, su uso trae 
varias venatajas para el programador. Legibilidad de codijo, mayor extensibilidad y 
reutilizacion no son benefios menores, los cuales le dan gran valor a estas.   

*/