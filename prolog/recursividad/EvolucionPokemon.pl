/*
  1. Representar en una base de conocimiento la evolucion de bulbasaur.
  2. Definir un predicado que nos indique cual pokemon era antes y cuál le sigue.
*/

pokemon(huevo, bulbasaur).
pokemon(bulbasaur, ivysaur).
pokemon(ivysaur, venusaur).

evoluciona(Que, EnQue) :-
  pokemon(Que, EnQue),
  write("caso base").

evoluciona(Que, EnQue) :-
  pokemon(Que, Evolucion),
  write("avanzando..."),
  evoluciona(Evolucion, Enque).
