% cambio de jugador
valor(15).

% validar cuantas quitar
quitar(N) :- N > 0, N<4,
  write("Solo puedes quitar 1, 2 o 3"), nl,
  write("Ingresa un nuevo valor"), nl,
  read(N1), quitar(N).


% Quitar si > 9 random

% Si hay 8-6 quitar Actual - 5

% si hay < 5 quitar Actual - 1

% si la computadora tiene control con 1 perdió
% si la computadora tiene control con 0 ganó
