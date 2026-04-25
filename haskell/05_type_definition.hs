data Estacion = Primavera | Otoño | Verano | Invierno
  deriving (Eq, Ord, Enum, Read, Show, Bounded)

data Mes = Enero | Febrero | Marzo | Abril | Mayo | Junio | Julio | Agosto | Septiembre | Octubre | Noviembre | Diciembre
  deriving (Eq, Ord, Enum, Read, Show, Bounded)

mesPorEstacion Primavera  = (Marzo, Abril, Mayo)
mesPorEstacion Verano     = (Junio, Julio, Agosto)
mesPorEstacion Otoño      = (Septiembre, Octubre, Noviembre)
mesPorEstacion Invierno   = (Diciembre, Enero, Febrero)

bandera:: String -> String
bandera "Verde"   = "Esperanza"
bandera "Blanco"  = "Paz"
bandera "Rojo"    = "Sangre"
bandera _         = error "Estas perdido de país"

data Color = Verde | Ambar | Rojo
  deriving (Eq, Ord, Enum, Read, Show, Bounded)

semaforo:: Color -> Color
semaforo Verde = Ambar
semaforo Ambar = Rojo
semaforo Rojo = Verde

data Bool = True | False
  deriving (Eq, Read, Show)

multiploDe::Integer -> Integer -> Main.Bool
multiploDe a b 
  | 10 `mod` 2 == 0 = Main.True
  | otherwise = Main.False

raices :: Float -> Float -> Float -> (Float, Float)
raices a b c 
  | b ^ 2 - 4 * a * c = error "undefined"
  | otherwise = ((-b + sqrt (b ^ 2 - 4 * a * c)) / (2*a), (-b - sqrt (b ^ 2 - 4 * a * c)) / (2 * a))

cero :: Integer -> Integer
cero _ = 0

puedeVotar:: Integer-> Main.Bool
puedeVotar a
  | a >= 18 = Main.True
  | otherwise = Main.False


