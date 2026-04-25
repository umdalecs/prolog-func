/*
  Elija tres situaciones de la vida real e identifique lo que se puede considerar
  como caso(s) base(s) y caso(s) recursivo(s), no es necesario que defina la base
  de conocimiento en prolog.

  Caso 1: Aplico TDD al programar

  Hechos: Estoy desarrollando una funcionalidad
  Caso Base: La funcionalidad está terminada
  Caso Recursivo: Tomo una parte del problema y escribo un
    test, corrijo el codigo hasta que pase el test y repito
    el caso recursivo.

  Caso 2: Quiero llegar a un lugar que no conozco

  Hechos: Estoy en un lugar, quiero llegar a otro lugar, no conozco el camino
  Caso Base: Llego al lugar deseado
  Caso Recursivo: Reviso un mapa, elijo una dirección y avanzo,
    repito el caso recursivo.
  
  Caso 3: Quiero saber si un numero es par

  Hechos: Tengo un numero y quiero saber si es par
  Caso Base: El numero es 0
  Caso Recursivo: Le resto 2 al numero y repito el caso recursivo
  
*/

/* 
  A la derecha tenemos “La rueda de Bill” de
  Gravity Falls, y a la izquierda qué personaje
  representa cada uno de sus elementos.
  Elabore las bases de conocimiento
  correspondientes a cada uno y formule las
  reglas que contesten lo siguiente: ¿está
  Mabel a la derecha de Soos?, ¿Quién está
  a la izquierda del Tio Stan?, ¿Quiénes
  forman parte de la rueda?, ¿Quién está a
  dos lugares de Wendy?, ¿Quién está entre Dipper y Pacífica?

  Puede ayudarse de los siguientes predicados: estaAIzq(X,Y),
  sonVecinos(X,Y,Z), enseguidaDe(X,Y), enmedioDe(X,Y,Z), etc.

  Los diarios (la mano)
  Robbie (corazón remendado)
  Gideon (estrella de 5 puntas)
  Dipper Pines (arbol de pino)
  Stanford "Tío Stan" Pines (sombrero
  de fez))
  Pacífica Noroeste (llama)
  Mabel Pines (estrella fugaz)
  Soos (Signo de interrogación)
  Wendy o Blendin (bolsa de hielo)
  Stanley Pines (lentes) 

  lentes > interrogante > hielo > pez? > pino > estrella > mano > alpaca > estrella fugaz .> corazon > ...
*/

% casilla(nombre, simbolo)
casilla(diarios, mano).
casilla(robbie, corazon_remendado).
casilla(gideon, estrella_5_puntas).
casilla(dipper, arbol_pino).
casilla(stanford, sombrero_fez).
casilla(pacifica, llama).
casilla(mabel, estrella_fugaz).
casilla(soos, signo_interrogacion).
casilla(wendy, bolsa_hielo).
casilla(stanley, lentes).

% simboloAlaIzquierda(simbolo, simbolo)
simboloAlaIzquierda(signo_interrogacion, lentes).
simboloAlaIzquierda(bolsa_hielo, signo_interrogacion).
simboloAlaIzquierda(sombrero_fez, bolsa_hielo).
simboloAlaIzquierda(arbol_pino, sombrero_fez).
simboloAlaIzquierda(estrella_5_puntas, arbol_pino).
simboloAlaIzquierda(mano, estrella_5_puntas).
simboloAlaIzquierda(llama, mano).
simboloAlaIzquierda(estrella_fugaz, llama).
simboloAlaIzquierda(corazon_remendado, estrella_fugaz).
simboloAlaIzquierda(lentes, corazon_remendado).

estaAIzq(Izq,Der) :-
  casilla(Izq, SimboloX),
  casilla(Der, SimboloY),
  simboloAlaIzquierda(SimboloX, SimboloY).

estaADer(Der,Izq) :- estaAIzq(Izq,Der).

% esta mabel a la derecha de soos
% estaADer(mabel, soos).

% quien esta a la izquierda del tio stan
% estaAIzq(X, stanford).

% Quienes forman parte de la rueda
formaParteDeLaRueda(X, Fin) :-
  write(X), nl,
  X \= Fin,
  casilla(X, Simbolo),
  simboloAlaIzquierda(Simbolo, SiguienteSim),
  casilla(Y, SiguienteSim),
  formaParteDeLaRueda(Y, Fin).

% Quien esta a dos lugares de wendy
estaALugaresIzq(Quien, 1, Persona) :-
  estaAIzq(Quien, Persona).

estaALugaresIzq(Quien, Num, Persona) :-
  Num > 1,
  estaAIzq(Quien, Z),
  Aux is Num - 1,
  estaALugaresIzq(Z, Aux, Persona).

estaALugaresDer(Quien, 1, Persona) :-
  estaADer(Quien, Persona).

estaALugaresDer(Quien, Num, Persona) :-
  Num > 1,
  estaADer(Quien, Z),
  Aux is Num - 1,
  estaALugaresDer(Z, Aux, Persona).

% esta a 2 lugares de wendy
% estaALugaresIzq(wendy, 2, Persona).
% stanley
% estaALugaresDer(wendy, 2, Persona).
% dipper

% Quien esta entre dipper y pacifica
% puede estar entre dos personas en ambas direcciones del circulo?
estaEntreIzq(X,Y) :- 
  estaAIzq(X, Z),
  Y \= Z,
  write(Z), nl,
  estaEntreIzq(Z,Y).

estaEntreDer(X,Y) :- 
  estaADer(X, Z),
  Y \= Z,
  write(Z), nl,
  estaEntreDer(Z,Y).

% estaEntreIzq(dipper,pacifica).
% stanford
% wendy
% soos
% stanley
% robbie
% mabel

% estaEntreDer(dipper,pacifica).
% gideon
% diarios
