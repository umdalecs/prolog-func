/*
EJERCICIO 1

El Sr. Ido, el químico, tiene seis frascos llenos de liquidos
coloreados. Hay uno de cada color: rojo, anaranjado, amarillo,

liquidos son tóxicos, pero no recuerda cuales...

Sin embargo, si recuerda algunos datos. En cada uno de los 
siguientes pares de frascos hay uno con veneno y otro no:

a) los frascos violeta y azul
b) los frascos rojo y amarillo
c) los frascos azul y anaranjado

El Sr. Ido recuerda también que en estos otros pares de 
frascos hay uno sin veneno:

d) el violeta y el amarillo
e) el rojo y el anaranjado
f) el verde y el azul

¡Ah! Casi lo olvido, añade el Sr. Ido, el liquido del 
frasco rojo no es venenoso

¿Qué frascos tienen veneno?
*/

unoConOtroSin(violeta,azul).   	% no si
unoConOtroSin(rojo, amarillo). 	% no si
unoConOtroSin(azul, anaranjado). % si no
 
unParSin(violeta, amarillo).	% no si
unParSin(rojo,anaranjado).		% no no
unParSin(verde, azul).			% ? si
 
noVenenoso(rojo).
noVenenoso(X):- unParSin(rojo,X); unParSin(X,rojo).
 
inofensivo(X):-
  (   unoConOtroSin(X,Y), venenoso(Y));
  (  unoConOtroSin(Y,X), venenoso(Y)).

venenoso(X):- 
  (   unoConOtroSin(X,Y), noVenenoso(Y));
  ( unoConOtroSin(Y,X), noVenenoso(Y)).
