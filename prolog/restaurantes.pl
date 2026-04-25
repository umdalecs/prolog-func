entrada(paella).
entrada(gazpacho).
entrada(consome).
carne(filete_de_cerdo).
carne(pollo_asado).
pescado(trucha).
pescado(bacalao).
postre(flan).
postre(nueces_con_miel).
postre(naranja).
 
plato_principal(Y):- carne(Y); pescado(Y).

comida(X, Y, Z):- entrada(X),
	plato_principal(Y),
	postre(Z).
calorias(paella, 200).
calorias(gazpacho, 150).
calorias(consome, 300).
calorias(filete_de_cerdo, 300).
calorias(pollo_asado, 280).
calorias(trucha, 160).
calorias(bacalao, 300).
calorias(flan, 200).
calorias(nueces_con_miel, 500).
calorias(naranja, 50).
 
 
comidaFit(X, Y, Z, V):- comida(X, Y, Z),
	calorias(X, V1),
	calorias(Y, V2),
	calorias(Z, V3),
	V is V1+V2+V3.


gymRat(E,PF,P,Min):-
    comidaFit(E,PF,P,Cal),
    Cal>=Min.



