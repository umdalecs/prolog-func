
gana(piedra, tijeras).
gana(tijeras, papel).
gana(papel, piedra).

gana(X, X, empate).

gana(X, Y, R) :- 
  gana(X,Y),
  R = X.

gana(X, Y, R) :- 
  gana(Y,X),
  R = Y.

