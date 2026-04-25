-- Ajuste de patrones
semaforo::String -> String
semaforo "Verde"    = "Puedes seguir tu camino"
semaforo "Amarillo" = "Turbo o mejor frena"
semaforo "Rojo"     = "Disfruta del paisaje"
semaforo "Flecha"   = "Puedes dar vuelta"
semaforo _          = "Eso no se puede validar con semaforo"
 
-- Guardas
signo::Int -> String
signo num 
  | num > 0 = "Positivo" 
  | num < 0 = "Negativo"
  | otherwise = "Cero"

nivel_academico::Int -> String
nivel_academico edad
  | edad > 3 && edad < 6  = "Kinder"
  | edad < 12 = "Primaria"
  | edad < 15 = "Secundaria"
  | edad < 18 = "Preparatoria"
  | edad < 22 = "Licenciatura"
  | otherwise = "Ni idea"

fruta::String -> String
-- fruta "Rojo"     = "Manzana"
-- fruta "Naranja"  = "Naranja"
-- fruta "Verde"    = "Limon"
-- fruta _          = "Ni idea"

fruta color 
  | color == "Rojo"     = "Manzana"
  | color == "Naranja"  = "Naranja"
  | color == "Verde"    = "Limon"
  | otherwise           = "Ni idea"
