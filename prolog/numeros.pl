numero(uno, one).
numero(dos, two).
numero(tres, three).
numero(cuatro, four).
numero(cinco, five).
numero(seis, six).

traduce([],[]).

traduce([Palabra | Resto], [Trad | RestTrad]) :-
  numero(Palabra, Trad),
  traduce(Resto, RestTrad).
