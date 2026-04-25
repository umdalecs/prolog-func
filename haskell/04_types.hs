--- tipo persona
type Nombre = String
type Trabajo = String
type Nace = Int
type Muere = Int
type Persona = (Nombre, Trabajo, Nace, Muere)

-- base de datos
-- personas :: [(String, String, Int, Int)]

personas::[Persona]
personas = [
  ("Cervantes","Literatura",1547,1616),("Velazquez","Pintura",1599,1660),
  ("Picasso","Pintura",1881,1973),("Beethoven","Musica",1770,1823),
  ("Poincare","Ciencia",1854,1912),("Quevedo","Literatura",1580,1654),
  ("Goya","Pintura",1746,1828),("Einstein","Ciencia",1879,1955),
  ("Mozart","Musica",1756,1791),("Botticelli","Pintura",1445,1510),
  ("Borromini","Arquitectura",1599,1667),("Bach","Musica",1685,1750)]

-- nombres :: [(String, String, Int, Int)] -> [String]
nombres:: [Persona] -> [Nombre]
nombres personas = [n | (n,_,_,_) <- personas]

-- musicos :: [(String, String, Int, Int)] -> [String]
musicos:: [Persona] -> [Nombre]
musicos personas = [n | (n,ocup,_,_) <- personas, ocup == "Pintura"]

musicos2 personas = [n | (n,"Pintura",_,_) <- personas]
musicos2 = [n | (n,"Pintura",_,_) <- personas]

-- ocupacion:: [Persona] -> Trabajo -> [String]
ocupacion personas trabajo = [n | (n,ocup,_,_) <- personas, ocup == trabajo]

vivas:: Int -> [Nombre]
vivas edad = [n | (n,_,nace,muere) <- personas, nace <= edad, edad <= muere]

