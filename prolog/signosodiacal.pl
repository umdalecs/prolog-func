%signo(signo, diaini, mesini, diafin, mesfin).
signo(aries, 21, 03, 19, 04).
signo(tauro, 20, 04, 20, 05).
signo(geminis, 21, 05, 20, 06).

signo(Dia, Mes) :-
  signo(X,DiaIni,MesIni,DiaFin,MesFin),
  ((Dia>=DiaIni, Mes==MesIni); (Dia =< DiaFin, Mes == MesFin)),
  write(X).
