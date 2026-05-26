A) 

int Largo = 25;
byte Ancho =10;
int main ()
{ int Sup=Ancho*Largo;}

B)

int Largo = 25;
int Ancho =10;
int main ()
{ int Sup=Ancho*Largo;}

C) 

float Largo = 25;
int Ancho =10;
int main ()
{int Sup=Ancho*Largo;}

D) 

float Largo = 25;
int Ancho =10;
int main ()
{float Sup=Ancho*Largo;}


/*(Ordenar estos codijos en funcion de su tiempo de ejecucion es dificil dado que 
se hablo poco en clase sobre el tema de los floats.) 

Orden en tiempo de ejecucion:
-A
-B
-C
-D 

Entre codijo y codijo, lo unico que varia es el tipo de dato que se usa para guardar cada numero. 
Tanto con el uso float, como con char e int, los bits utilizados para la operacion en si va 
a ser en todos los casos de 32 bits, dado al numero de bits que trabajan los registro. Sin 
embargo, al trabajar con float, por la forma compleja en que se guarda este tipo de dato, resulta en una operacion
mas lenta. Con respecto, al tiempo de busqueda en memoria de cada dato, al ser char de 
un unico byte, la busqueda es levemente mas rapida.

*/
