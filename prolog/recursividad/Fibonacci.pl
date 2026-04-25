% fibo(Posic, Valor)

fib(0,0).
fib(1,1).

fib(N, Valor) :-
  Aux1 is N - 1, Aux2 is N - 2,
  fib(Aux1, V1), fib(Aux2, V2),
  Valor is V1 + V2.

