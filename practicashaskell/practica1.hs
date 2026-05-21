-- Realiza las siguientes funciones en Haskell, ejecútalas y anota el resultado de cada ejecución.

-- 1. Dadas las dimensiones ancho y alto de dos terrenos rectangulares,
-- definir el área del terreno mayor.
terrenoMayor :: (Int, Int) -> (Int, Int) -> (Int, Int)
terrenoMayor (altoA, anchoA) (altoB, anchoB)
  | altoA * anchoA > altoB * anchoB = (altoA, anchoA)
  | otherwise = (altoB, anchoB)

-- terrenoMayor (10, 20) (30, 5)
-- Resultado: (10, 20)  

-- 2. En el estado de Sinaloa el periodo de siembra de hortalizas es entre los meses de noviembre a
-- enero, fuera de esos periodos la siembra no es exitosa. Definir una función en Haskell que
-- determine si la siembra tendrá éxito teniendo como entrada el mes. El resultado debe ser un valor
-- booleano.
siembraExito :: String -> Bool
siembraExito mes
  | mes == "noviembre" || mes == "diciembre" || mes == "enero" = True
  | otherwise = False

-- siembraExito "noviembre"
-- Resultado: True

-- siembraExito "febrero"
-- Resultado: False  

-- 3. Hacer una función que retorne si una persona es niño (de 0 a 11 años), joven (de 12 a 18 años),
-- adulto (de 19 a 50) y adulto mayor (de 50 o más años).
edadPersona :: Int -> String
edadPersona edad
  | edad >= 0 && edad <= 11 = "niño"
  | edad >= 12 && edad <= 18 = "joven"
  | edad >= 19 && edad <= 50 = "adulto"
  | edad >= 51 = "adulto mayor"

-- edadPersona 10
-- Resultado: "niño"

-- edadPersona 15
-- Resultado: "joven"

-- edadPersona 25
-- Resultado: "adulto"

-- edadPersona 60
-- Resultado: "adulto mayor"


-- 4. Los autos pagan tenencia se son modelo de diez años atrás al año actual. Hacer una función que
-- dado el año actual y el modelo del auto indique si ese auto pagará tenencia o no.
pagaTenencia :: Int -> Int -> Bool
pagaTenencia actual modelo = actual < modelo + 10

-- 5. En el nuevo modelo de competencias los alumnos son calificados como “Sobresalientes“ si
-- obtienen calificación de 95 a 100, “Altamente Competentes” si su calificación es entre 90 y 94,
-- “Competente” si su calificación es 80 a89, “Suficiente” si obtiene entre 70 y 79, en caso que
-- su calificación sea menor a 70 será “No Competente”. Hacer una función en Haskell que reciba el
-- puntaje y retorne como salida la leyenda de competencia correspondiente.
calificar:: Int -> String
calificar calificacion
  | calificacion < 70 = "No Competente"
  | calificacion >= 70 && calificacion <= 79 = "Suficiente"
  | calificacion >= 80 && calificacion <= 89 = "Competente"
  | calificacion >= 90 && calificacion <= 94 = "Altamente Competente"
  | calificacion >= 95 = "Sobresaliente"
