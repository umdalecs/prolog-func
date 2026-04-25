%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% JUEGO: UNO EN PROLOG (VERSION CON DATOS DINAMICOS)
%
% Se usan retractall y assertz para actualizar estado 
% de predicados dinámicos y reducir la cantidad de parámetros
% necesarios en las llamadas entre predicados
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
:- dynamic mazo_actual/1.		:- dynamic mano1/1.
:- dynamic mano2/1.				:- dynamic mesa/1.

mazo([
(rojo,0),(rojo,1),(rojo,2),(rojo,3),
(azul,0),(azul,1),(azul,2),(azul,3),
(verde,0),(verde,1),(verde,2),(verde,3),
(amarillo,0),(amarillo,1),(amarillo,2), (amarillo,3)
]).

% Carta valida: Coincide color o número
valida((Color,_),(Color,_)).
valida((_,Numero),(_,Numero)).

robar([Carta|Resto],Carta,Resto).

quitar(C,[C|T],T).
quitar(C,[H|T],[H|R]) :-
    quitar(C,T,R).

buscar_carta([C|_],Mesa,C):- valida(C,Mesa).
buscar_carta([_|T],Mesa,Carta):- buscar_carta(T,Mesa,Carta).

repartir(0,M,M,[]).
repartir(N,[C|Resto],MazoFinal,[C|Mano]) :-
    N > 0, N1 is N-1,
    repartir(N1,Resto,MazoFinal,Mano).

mostrar_estado :-
    mano1(M1), mano2(M2), mesa(M), % Recupera info Base de Conoc.
    write('--------------------------------'), nl,
    write('Carta en mesa: '),  write(M),  nl,nl,
    write('Mano Jugador 1: '), write(M1), nl,
    write('Mano Jugador 2: '), write(M2), nl,
    write('--------------------------------'), nl.

%Cuando tiene para poner
turno_jugador1 :- 
    mano1(Mano), mesa(Mesa),
    buscar_carta(Mano,Mesa,Carta),
    write('Jugador 1 juega: '), write(Carta), nl,
    quitar(Carta,Mano,NuevaMano),
	% acutaliza mano jugador1 y mesa
	% RECUERDA: Siempre van juntos retractall&assertz
    retractall(mano1(_)), assertz(mano1(NuevaMano)),
    retractall(mesa(_)),  assertz(mesa(Carta)).

% <<<<<< TURNOS DE JUGADORES SE PUEDE OPTIMIZAR PASANDO SÓLO 1 VARIABLE >>>>>>>
%Cuando NO tiene para poner
turno_jugador1 :-
    mano1(Mano), mesa(Mesa),
    \+ buscar_carta(Mano,Mesa,_),
    write('Jugador 1 roba carta'), nl,
    mazo_actual(Mazo),
    robar(Mazo,Carta,NuevoMazo),
	% acutaliza mano  jugador1 y mesa
    retractall(mazo_actual(_)), assertz(mazo_actual(NuevoMazo)),
    NuevaMano = [Carta|Mano],
    retractall(mano1(_)), assertz(mano1(NuevaMano)).

turno_jugador2 :-
    mano2(Mano), mesa(Mesa),
    buscar_carta(Mano,Mesa,Carta),
    write('Jugador 2 juega: '), write(Carta), nl,
    quitar(Carta,Mano,NuevaMano),
    retractall(mano2(_)), assertz(mano2(NuevaMano)),
    retractall(mesa(_)), assertz(mesa(Carta)).

turno_jugador2 :-
    mano2(Mano),mesa(Mesa),
    \+ buscar_carta(Mano,Mesa,_),
    write('Jugador 2 roba carta'), nl,
    mazo_actual(Mazo),
    robar(Mazo,Carta,NuevoMazo),
    retractall(mazo_actual(_)), assertz(mazo_actual(NuevoMazo)),
    NuevaMano = [Carta|Mano],
    retractall(mano2(_)), assertz(mano2(NuevaMano)).

gana_jugador1 :- mano1([]),
    write('*** JUGADOR 1 GANA ***'), nl.

gana_jugador2 :- mano2([]),
    write('*** JUGADOR 2 GANA ***'), nl.

% <<<< CICLOS JUGADORES  Puede optimizarse con una variable  >>>>>>> 
% <<<< CICLO PARA JUGADOR 1  >>>>>>>
jugar :- gana_jugador1.
jugar :- gana_jugador2.
jugar :-
    mostrar_estado,
    write('Turno del Jugador 1'), nl,
    turno_jugador1,
    jugar_j2.

% <<<< CICLO PARA JUGADOR 2  >>>>>>>
jugar_j2 :- gana_jugador1.
jugar_j2 :- gana_jugador2.
jugar_j2 :-
    mostrar_estado,
    write('Turno del Jugador 2'), nl,
    turno_jugador2, 
	jugar.

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% INICIALIZAR EL JUEGO
%
% Cuando usamos predicados dinamicos ES MUY IMPORTANTE INICIALIZARLOS 
% porque no conocemos su estado al momento de terminar la ejecución anterior
% Recordemos que aunque están en el código, la ejecución puede 
% haber terminado/fallado cuando estos se habían borrado de memoria
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

iniciar :-   %Inicialización de valores dinámicos
    retractall(mazo_actual(_)),	    retractall(mano1(_)),
    retractall(mano2(_)),		    retractall(mesa(_)),
    mazo_base(M_), random_permutation(M_, M),
    repartir(3,M,M1,Mano1),	    repartir(3,M1,M2,Mano2),
    robar(M2,Mesa,M3),
    assertz(mano1(Mano1)),	    assertz(mano2(Mano2)),
    assertz(mesa(Mesa)),	    assertz(mazo_actual(M3)),
    write('===== JUEGO INICIADO ====='), nl, jugar.


