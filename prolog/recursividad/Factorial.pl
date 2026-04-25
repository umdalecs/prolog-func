factorial(1,1).

factorial(N,Valor):- N>1,
  Aux is N-1,
  factorial(Aux,V1),
  Valor is N*V1.
