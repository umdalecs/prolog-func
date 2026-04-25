/*
  1. Representar en una base de conocimiento qué actor representa
    quien en la serie.
  2. Definir un predicado que nos indique quén está actuando en cada
    momento
*/

representa(matt, joey).
representa(joey, drake).
representa(drake, jessica).

actua(Actor, Personaje) :-
  representa(Actor, Personaje).

actua(Actor, Personaje) :-
  representa(Actor, Alternativo),
  actua(Alternativo, Personaje).
