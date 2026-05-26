A) 
double Largo = 25;
int Ancho =10;
int main ()
{doublé Sup=Ancho*Largo;}

B) 

float Largo = 25;
double Ancho =10;
int main ()
{double Sup=Ancho*Largo;}

C) 

float Largo = 25;
float Ancho =10;
int main ()
{double Sup=Ancho*Largo;}

D) 

double Largo = 25;
double Ancho =10;
int main ()
{double Sup=Ancho*Largo;}


/*
(Es dificil organizarlos dado que no estoy del todo seguro si es mas lento tener que ir a buscar 64 bits 
a memeria que trabajar con float, pero segun chatGPT es mas lento el double)

Orden en tiempo de ejecucion:
-C
-A
-B
-D 

Entre codijo y codijo, lo unico que varia es el tipo de dato de los operandos. El trbajar 
con double es un proceso bastante mas costoso para la maquina que usar int o flaot, dado que
tiene usar 64 bits, lo cual involucra tanto cargar como guardar de memeria 64 bits, como
complejizar las operaciones al tener que utilizar dos registros. Por lo tanto, mientas menos 
double tenga un codijo mas rapido el tiempo de ejecucion.  

*/