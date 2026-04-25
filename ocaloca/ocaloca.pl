% JUEGO DE LA OCA LOCA
% Martin Alejandro Flores Saldaña

:- dynamic jugador/2.
:- dynamic en_pozo/1.
:- dynamic en_carcel/1.
:- dynamic primera_jugada/1.

casilla_oca(5).
casilla_oca(9).
casilla_oca(18).
casilla_oca(23).
casilla_oca(27).
casilla_oca(32).
casilla_oca(41).
casilla_oca(45).
casilla_oca(50).
casilla_oca(54).
casilla_oca(59).

iniciar :-
    limpiar_juego,
    write('Juego de la OCA LOCA'), nl,
    write('Cuantos jugadores van a participar? (2-6): '),
    read(N),
    ( integer(N), N >= 2, N =< 6 ->
        crear_jugadores(1, N),
        write('Se han registrado '), write(N), write(' jugadores.'), nl,
        crear_lista_jugadores(1, N, Lista),
        write('Estado inicial del tablero'), nl,
        mostrar_estado(Lista),
        jugar(Lista)
    ;
        write('Numero invalido. Deben ser entre 2 y 6 jugadores.'), nl,
        iniciar
    ).

limpiar_juego :-
    retractall(jugador(_, _)),
    retractall(en_pozo(_)),
    retractall(en_carcel(_)),
    retractall(primera_jugada(_)).

% conocimiento dinamico de estado de jugadores
crear_jugadores(I, N) :-
    I > N, !.
crear_jugadores(I, N) :-
    assert(jugador(I, 0)),
    assert(primera_jugada(I)),
    I1 is I + 1,
    crear_jugadores(I1, N).

% necesario para rotar los turnos
crear_lista_jugadores(I, N, []) :- I > N, !.
crear_lista_jugadores(I, N, [I|Resto]) :-
    I =< N,
    I1 is I + 1,
    crear_lista_jugadores(I1, N, Resto).

jugar(ListaJugadores) :-
    turno_ronda(ListaJugadores, ListaJugadores).

turno_ronda([], TodosJugadores) :-
    mostrar_estado(TodosJugadores),
    jugar(TodosJugadores).
turno_ronda([J|Resto], TodosJugadores) :-
    turno_jugador(J),
    ( jugador(J, 63) ->
        nl,
        write('FELICIDADES! El Jugador '), write(J),
        write('HA GANADO!'), nl,
        mostrar_estado(TodosJugadores)
    ;
        turno_ronda(Resto, TodosJugadores)
    ).

turno_jugador(J) :-
    nl,
    write('Turno del Jugador '), write(J), nl,
    jugador(J, PosActual),
    write('Posicion actual: Casilla '), write(PosActual), nl,
    ( en_pozo(J) ->
        turno_en_pozo(J)
    ; en_carcel(J) ->
        turno_en_carcel()
    ;
        turno_normal(J)
    ).

turno_normal(J) :-
    write('Presiona enter para tirar los dados...'),
    read(_),
    tirar_dados(D1, D2),
    write('Dado 1: '), write(D1), nl,
    write('Dado 2: '), write(D2), nl,
    Suma is D1 + D2,
    write('Total: '), write(Suma), nl,
    jugador(J, PosActual),
    ( primera_jugada(J) ->
        retract(primera_jugada(J)),
        ( (D1 =:= 5, D2 =:= 6 ; D1 =:= 6, D2 =:= 5) ->
            write('Sacaste 5 y 6! Vas directo a la casilla 26!'), nl,
            actualizar_posicion(J, 26),
            aplicar_reglas(J)
        ; (D1 =:= 6, D2 =:= 3 ; D1 =:= 3, D2 =:= 6) ->
            write('Sacaste 6 y 3! Vas directo a la casilla 53!'), nl,
            actualizar_posicion(J, 53),
            aplicar_reglas(J)
        ;
            mover_jugador(J, PosActual, Suma)
        )
    ;
        mover_jugador(J, PosActual, Suma)
    ).

turno_en_pozo(J) :-
    write('Estas atrapado en el POZO (casilla 31)!'), nl,
    write('Necesitas sacar DOBLE SEIS para salir.'), nl,
    write('Presiona enter para tirar los dados...'),
    read(_),
    tirar_dados(D1, D2),
    write('Dado 1: '), write(D1), nl,
    write('Dado 2: '), write(D2), nl,
    ( D1 =:= 6, D2 =:= 6 ->
        write('DOBLE SEIS! Sales del pozo!'), nl,
        retract(en_pozo(J)),
        Suma is D1 + D2,
        mover_jugador(J, 31, Suma)
    ;
        write('No sacaste doble seis. Sigues en el pozo...'), nl
    ).

turno_en_carcel() :-
    write('Estas en la CARCEL (casilla 51)!'), nl,
    write('Solo saldras cuando otro jugador caiga aqui.'), nl,
    write('Pierdes tu turno...'), nl.

mover_jugador(J, PosActual, Suma) :-
    NuevaPos is PosActual + Suma,
    ( NuevaPos =:= 63 ->
        write('Avanzas a la casilla 63!'), nl,
        actualizar_posicion(J, 63)
    ; NuevaPos > 63 ->
        Exceso is NuevaPos - 63,
        PosRetroceso is 63 - Exceso,
        write('Te pasaste de la meta! Retrocedes a la casilla '),
        write(PosRetroceso), nl,
        actualizar_posicion(J, PosRetroceso),
        aplicar_reglas(J)
    ;
        write('Avanzas a la casilla '), write(NuevaPos), nl,
        actualizar_posicion(J, NuevaPos),
        aplicar_reglas(J)
    ).

aplicar_reglas(J) :-
    jugador(J, Pos),
    aplicar_regla_casilla(J, Pos).

aplicar_regla_casilla(J, Pos) :-
    casilla_oca(Pos), !,
    write('CASILLA DE LA OCA!'), nl,
    NuevaPos is Pos + 1,
    write('Quieres avanzar a la casilla '), write(NuevaPos), write('? (s/n): '),
    read(Resp),
    ( Resp == s ->
        write('Avanzas a la casilla '), write(NuevaPos), nl,
        actualizar_posicion(J, NuevaPos),
        aplicar_reglas(J)
    ;
        write('Te quedas en la casilla '), write(Pos), nl
    ).

aplicar_regla_casilla(J, 8) :- !,
    write('PUENTE! Saltas de la casilla 8 a la 25!'), nl,
    actualizar_posicion(J, 25).

aplicar_regla_casilla(J, 25) :- !,
    write('PUENTE! Regresas de la casilla 25 a la 8!'), nl,
    actualizar_posicion(J, 8).

aplicar_regla_casilla(J, 31) :- !,
    write('CAISTE EN EL POZO! No saldras hasta sacar doble seis!'), nl,
    assert(en_pozo(J)).

aplicar_regla_casilla(J, 48) :- !,
    write('CASILLA 48! Puedes tirar de nuevo!'), nl,
    turno_normal(J).

aplicar_regla_casilla(J, 51) :- !,
    write('CAISTE EN LA CARCEL!'), nl,
    ( en_carcel(Otro) ->
        retract(en_carcel(Otro)),
        write('El Jugador '), write(Otro),
        write(' ha sido LIBERADO de la carcel!'), nl
    ;
        true
    ),
    assert(en_carcel(J)),
    write('Te quedas en la carcel hasta que otro jugador llegue aqui.'), nl.

aplicar_regla_casilla(J, 58) :- !,
    write('CASILLA 58! Debes regresar a la casilla 1!'), nl,
    actualizar_posicion(J, 1).

aplicar_regla_casilla(_, _).

actualizar_posicion(J, NuevaPos) :-
    retract(jugador(J, _)),
    assert(jugador(J, NuevaPos)).

tirar_dados(D1, D2) :-
    random_between(1, 6, D1),
    random_between(1, 6, D2).

mostrar_estado([]) :- nl.
mostrar_estado([J|Resto]) :-
    jugador(J, P),
    write('  Jugador '), write(J), write(': Casilla '), write(P),
    ( en_pozo(J) -> write(' [EN EL POZO]') ; true ),
    ( en_carcel(J) -> write(' [EN LA CARCEL]') ; true ),
    nl,
    mostrar_estado(Resto).
