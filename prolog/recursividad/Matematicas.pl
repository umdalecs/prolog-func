% multiplicar con sumas
mult(_,0,0).
mult(X,1,X).

mult(X, Y, Respuesta) :- Y>1,
  Aux is Y-1,
  mult(X, Aux, R1),
  Respuesta is X + R1.

% dividir con restas
div(X,1,X).

div(X,Y,Respuesta) :- Y>0,
  X>=Y,
  Aux is X-Y,
  div(Aux, Y, R1),
  Respuesta is R1 + 1.

% exponente con ?
potencia(_,0,1).
potencia(X,1,X).

potencia(Base,Potencia,Respuesta) :- Potencia>1,
  Aux is Potencia - 1,
  potencia(Base,Aux, R1),
  Respuesta is R1 * Base.
