A) 

#define Largo = 25;
#define Ancho =10;
int main ()
{int Vol=6*Ancho*Largo;}

B) 

#define Cte1 = 25;
int main ()
{ int X=6*Cte1*10;}

C)

#define Largo = 25;
#define Ancho =10;
#define Sup=Ancho*Alto;
int main()
 {int Vol=6*Sup;}

D)
#define Cte1 = 25;
#define Cte2 =B001A012h
int main ()
 { int X=6*Cte1*Cte2;}

/*
-El mas rapido de todos en tiempo de ejecucion es el el codijo C. Esto se debe a que 
resuleve en tiempo de compilacion una de las multiplicaciones, mientras que las 
demas lo hacen en tiempo de ejecucion. Los demas codijos no representan diferencias 
significativas en sus tiempos de ejecucion. 
*/


