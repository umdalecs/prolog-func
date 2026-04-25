% JUEGO UNO 

mazo([
(rojo,0),(rojo,1),(rojo,2),(rojo,3),
(azul,0),(azul,1),(azul,2),(azul,3),
(verde,0),(verde,1),(verde,2),(verde,3),
(amarillo,0),(amarillo,1),(amarillo,2), (amarillo,3)
]).

% Una carta se puede jugar si: coincide el color o el numero
valida((Color,_),(Color,_)).
valida((_,Numero),(_,Numero)).

% ROBAR CARTA Toma la primera carta del mazo
robar([Carta|Resto],Carta,Resto).

% Predicado recursivo que elimina una carta de la lista
quitar(C,[C|T],T).
quitar(C,[H|T],[H|R]) :-
    quitar(C,T,R).

% Busca en la mano una carta que coincida con la mesa
buscar_carta([C|_],Mesa,C) :-
    valida(C,Mesa).
buscar_carta([_|T],Mesa,Carta) :-
    buscar_carta(T,Mesa,Carta).

% Se reparten N cartas del mazo
repartir(0,M,M,[]).
repartir(N,[C|Resto],MazoFinal,[C|Mano]) :-
    N > 0,
    N1 is N-1,
    repartir(N1,Resto,MazoFinal,Mano).

% Imprime manos de jugadores y carta en la mesa
mostrar_estado(Mano1,Mano2,Mesa) :-
    write('--------------------------------'), nl,
    write('Carta en mesa: '), write(Mesa), nl,
    write('Mano Jugador 1: '), write(Mano1), nl,
    write('Mano Jugador 2: '), write(Mano2), nl,
    write('--------------------------------'), nl.

% TURNO JUGADOR: Si tiene carta valida la juega Si no, roba del mazo
turno(Mano,Mesa,NuevaMano,Mazo,NuevoMazo,NuevaMesa) :-
    buscar_carta(Mano,Mesa,Carta),
    write('Juega carta: '), write(Carta), nl,
    quitar(Carta,Mano,NuevaMano),
    NuevaMesa = Carta,
    NuevoMazo = Mazo.

turno(Mano,Mesa,NuevaMano,Mazo,NuevoMazo,Mesa) :-
    \+ buscar_carta(Mano,Mesa,_),
    write('No tiene carta valida, roba del mazo'), nl,
    robar(Mazo,Carta,NuevoMazo),
    NuevaMano = [Carta|Mano].

gana([]). % Un jugador gana cuando su mano queda vacia

% Alterna entre Jugador 1 y 2
% Esto puede simplificarse con 1 variable
% Turno del jugador 1
jugar(Mano1,_,_,_) :-
    gana(Mano1),
    write('*** JUGADOR 1 GANA ***'), nl.
jugar(_,Mano2,_,_) :-
    gana(Mano2),
    write('*** JUGADOR 2 GANA ***'), nl.
jugar(Mano1,Mano2,Mesa,Mazo) :-
    mostrar_estado(Mano1,Mano2,Mesa),
    write('Turno del Jugador 1'), nl,
    turno(Mano1,Mesa,NuevaMano1,Mazo,NuevoMazo,NuevaMesa),
    jugar_jugador2(NuevaMano1,Mano2,NuevaMesa,NuevoMazo).

% Turno del jugador 2
jugar_jugador2(Mano1,Mano2,Mesa,Mazo) :-
    gana(Mano1),
    write('*** JUGADOR 1 GANA ***'), nl.
jugar_jugador2(Mano1,Mano2,Mesa,Mazo) :-
    gana(Mano2),
    write('*** JUGADOR 2 GANA ***'), nl.
jugar_jugador2(Mano1,Mano2,Mesa,Mazo) :-
    mostrar_estado(Mano1,Mano2,Mesa),
    write('Turno del Jugador 2'), nl,

    turno(Mano2,Mesa,NuevaMano2,Mazo,NuevoMazo,NuevaMesa),
    jugar(Mano1,NuevaMano2,NuevaMesa,NuevoMazo).

iniciar :-
    mazo(M_), random_permutation(M_, M),
    repartir(3,M,M1,Mano1),
    repartir(3,M1,M2,Mano2),
    robar(M2,Mesa,M3),
    write('===== INICIO DEL JUEGO UNO ====='), nl,
    jugar(Mano1,Mano2,Mesa,M3).




