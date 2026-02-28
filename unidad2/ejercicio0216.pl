/*

Se encontraron por la calle Einstein [al pobre hombre lo metemos 
en todos los acertijos ;-)] y un amigo. Hacía bastante tiempo 
que no se veían y Einstein le preguntó:

- ¿Tienes hijos?.
- Tengo tres hijas -respondió el amigo.
- ¿Y de qué edades? -volvió a preguntar el físico.
- Te voy a contestar con un acertijo -dijo el amigo-: 
  La multiplicación de sus edades es igual a 36, y la 
  suma de ellas es igual al número de tu portal.

Einstein se quedó pensando un momento y le contestó:
- Sí, pero me falta un dato.
- Tienes razón -replicó el amigo-. La mayor toca el piano.

Einstein lo acertó en 1 minuto. ¿Cuál es la solución?.
*/

edades(36,1,1).	edades(18,2,1).	edades(12,3,1).
edades(9,4,1).	edades(9,2,2).	edades(6,6,1).
edades(6,3,2).	edades(4,3,3).

solucion(A,B,C, Portal) :-
  edades(A,B,C), A>B, A>C, Portal is A+B+C.

/*
Problema: Dos cabreros se encuentran en un cruce y se produce
el siguiente diálogo:
- Dame una cabra, para que tengamos las mismas
- Mejor dame tú una a mí, para que tenga yo el doble que tú
¿Cuántas cabras tiene cada cabrero?...
Solución: existe A y B pertenece N+ tales que:
B-1 = A+1 ∧
2*(A-1) = B+1
*/



/*
Crear un sistema de alertas que cuando se consume un insumo, 
chequea en la base de datos cuánta reserva queda de ese insumo 
y, si la reserva está por debajo de un mínimo, devuelve un 
mensaje diciendo que hay que comprar más de ese insumo.
*/

inventario(coca, 24,4).
inventario(chocolate, 31,4).
inventario(sabritas, 12, 4).

consumir(Producto, Consumo):-
  inventario(Producto, Existencia, Minimo),
  Existencia - Consumo =< Minimo,
  write("Hay"), tab(1), write(que), tab(1),write(comprar), tab(1),write(mas), tab(1),write(Producto).

/* Elaborar un predicado que al Proporcionar mes y día de nacimiento,
nos diga nuestro signo zodiacal
*/
