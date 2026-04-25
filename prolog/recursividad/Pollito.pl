articulo(el, un).
articulo(la, una).
animalito(12, el, tractor, bruum).
animalito(11, el,toro, muuu).
animalito(10, la,vaca, moo).
animalito(9,  el, cordero, beee).
animalito(8,  la, cabra, meee).
animalito(7,  el, perro, guau).
animalito(6,  el, gato, miaoo).
animalito(5,  la, paloma, ruu).
animalito(4,  el, pavo, glu_glu_glu).
animalito(3,  el, gallo, cocoroco).
animalito(2,  la, gallina, coo).
animalito(1,  el, pollito, pio).

% cancion(A) :-
  % animalito(A, _, _, _).

concatenar(Lista, Cadena) :-
    maplist(atom_chars, Lista, Lists),
    append(Lists, List),
    atom_chars(Cadena, List).

decremento(0) :- write("El pollito pio, el pollito pio"), nl.
decremento(12) :-
  write("En la radio hay un tractor"), nl,
  write("El pollito prrr"), nl.
decremento(A) :- 
  animalito(A, Art, Ani, Ono),
  concatenar([Art, " ", Ani, " ", Ono], Mensaje),
  write(Mensaje), nl,
  Aux is A - 1, decremento(Aux).

incremento(13) :- write("tan tan").
incremento(A) :-
  animalito(A, Art, Ani, _),
  articulo(Art, Art1),
  concatenar(["En la radio hay ", Art1, " ", Ani], Mensaje),
  write(Mensaje), nl,
  decremento(A),
  Aux is A + 1, incremento(Aux).

cantar() :- incremento(1).
