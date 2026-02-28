mujer(clara).

ocupacion(jardinera).
ocupacion(florista).

% a
trabaja(clara, Ocupacion) :-
  ocupacion(Ocupacion), Ocupacion \= florista,
  Ocupacion \= Jardinera.

% b
trabaja(luisa, Ocupacion) :- ocupacion(Ocupacion),
