/* 
  1-Reemplaza (en todos los casos) la aparición de
  un elemento x por otro y en una lista. El 
  predicado se definiría: 
  reemplaza(X, Y, ListaEntrada, ListaRespuesta). 
    Ejemplo:
    ?reemplaza(1,5, [3,1,1,1,1,3,5,2,1,4], R)
    R = [3,5,5,5,5,3,5,2,5,4]
*/

reemplaza(_, _, [], []).

reemplaza(X, Y, [X | T], [Y | T2]) :-
  reemplaza(X, Y, T, T2).

reemplaza(X, Y, [H | T], [H | T2]) :-
  X \= H,
  reemplaza(X, Y, T, T2).

/*
  2-Calcula el mayor elemento de una lista, 
  maximo(Lista,Respuesta). 
    Ejemplo:
    ?maximo([4,2,7,34,6,23],R)
    R= 34
*/

maximo([X], X).

maximo([H | T], R) :-
  maximo(T, R2),
  H > R2,
  R = H.

maximo([H | T], R) :-
  maximo(T, R2),
  H =< R2,
  R = R2.

/*
  3. Determina si dos listas son iguales, compara(L1,L2). 
    Ejemplo:
    ?compara([1,2,3,4,5], [1,2,3,4,5])
    True
*/

compara([X], [X]).

compara([H | T], [H | T2]) :- 
  compara(T, T2).

/* 
  4. Determina si una lista se encuentra en orden creciente o decreciente

  ?orden([1,2,3,4,5], R)

  R= creciente

  ?orden([5,4,3,2,1], R)

  R= decreciente

  ?orden([5,6,4,8,2,1], R)

  R = noOrdenado
*/

creciente([]).
creciente([_]).
creciente([Primer, Segundo | T]) :-
  Primer =< Segundo,
  creciente([Segundo | T]).

decreciente([]).
decreciente([_]).
decreciente([Primer, Segundo | T]) :-
  Primer >= Segundo,
  decreciente([Segundo | T]).

orden(L, creciente) :-
  creciente(L),
  !.

orden(L, decreciente) :-
  decreciente(L),
  !.

orden(_, noOrdenado).

/* 
  5. Arma una lista con todos los elementos menores que el elemento X

  ?creaLista(15,[1,23,12,34,5,11],R)

  R = [1,12,5,11]
*/

creaLista(_, [], []).

creaLista(X, [H | T], [H | T2]) :- 
  H < X,
  creaLista(X, T, T2).

creaLista(X, [H | T], T2) :-
  H >= X,
  creaLista(X, T, T2).