posicion([0,0,0]).

% jugadas(PosicionInicio, Incremento, PosicionFinal).
jugadas(0,8,53).
jugadas(PosicIni, Incremento, PoiscFinal) :-
    PosicFinal is PosicIni + Incremento.

jugadas(Posic, X, 25) :- 
    X + Posic is 8.

   
