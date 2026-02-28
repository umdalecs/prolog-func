/*
EJERCICIO 3 ALUMNO DESPISTADO

"Un alumno del ISC del ITC, debido al nerviosismo del primer dia de clase, 
ha anotado el nombre de sus profesores (Elisa, Fernando, Carlos), las
asignaturas que se imparten (Logica, Programacion, Matematicas) y el dia
de la semana de las distintas clases (Lunes, Miercoles, Viernes), pero solo recuerda que"

  - La clase de programación, impartida por Elisa,
    es posterior a la de la Lógica del primer dia de clase
  - A carlos no le gusta trabajar los lunes,
    dia en el que no se imparte la lógica

Ayudale a relacionar cada profesor con su asignatura, asi como el dia de 
la semana que se imparte

Sabemos que cada profesor imparte una sola materia, y que
las clases se dan en dias diferentes.
*/
profe(elisa).
profe(fernando).
profe(carlos).

materia(logica).
materia(programacion).
materia(matematicas).

dia(lunes).
dia(miercoles).
dia(viernes).

% clase(materia, maestro)
clase(programacion, elisa).
clase(Materia, Profe) :-
  materia(Materia), profe(Profe),
  Materia \= programacion, Profe \= elisa.

% horario(materia, dia)
horario(matematicas, lunes).

horario(logica, Dia) :-
  dia(Dia),
  Dia \= lunes.

horario(programacion, Dia) :-
  dia(Dia),
  Dia \= lunes.


% trabaja(profe, dia)
trabaja(carlos, Dia) :-
  dia(Dia),
  Dia \= lunes.

trabaja(Profe, Dia) :-
  dia(Dia), profe(Profe),
  Profe \= carlos.

diferentes(A,B,C) :-
  A \= B, A\=C, B\=C.

solucion([[M1,D1,C1], [M2,D2,C2], [M3,D3,C3]]) :-
  profe(M1),profe(M2),profe(M3),
  diferentes(M1,M2,M3),
  materia(C1),materia(C2),materia(C3),
  diferentes(C1,C2,C3),
  dia(D1),dia(D2),dia(D3),
  diferentes(D1,D2,D3),

  clase(C1, M1),clase(C2, M2),clase(C3, M3),
  horario(C1, D1),horario(C2, D2),horario(C3, D3),
  trabaja(M1, D1),trabaja(M2, D2),trabaja(M3, D3)
  .