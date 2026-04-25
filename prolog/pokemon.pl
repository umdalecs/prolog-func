% Hechos
pokemon(charizard, fuego). 
pokemon(chikorita, planta).
pokemon(pikachu, electrico). 
pokemon(piplup, agua).
pokemon(abra, psiquico).

pokemon(rhyhorn, tierra, 500). 
pokemon(digglet, tierra, 200). 


gana(X,Y) :-
  (pokemon(X, T, P1), pokemon(Y, T, P2), P1 > P2 );
  (pokemon(Y, T, P1), pokemon(X, T, P2), P2 > P1 ).


% Unificado
gana(X,Y) :-
  pokemon(X, agua), pokemon(Y, fuego);
  pokemon(X, agua), pokemon(Y, tierra);
  pokemon(X, fuego), pokemon(Y, planta).


% Sin unificar
% gana2(X,Y) :- 
%   pokemon(X, T1), pokemon(Y, T2),
%   T1=fuego,T2=agua.