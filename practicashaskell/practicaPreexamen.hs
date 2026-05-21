-- 1,3,4,5,8,12
-- Resuelva los problemas que ha elegido
-- Recuerde que si al menos en dos de los problemas lee y muestra los datos tiene 10 puntos extra
-- Definir las funciones  necesarias para resolver los siguientes problemas, pueden ser por recursión y/o con generadores (15 pts).

-- 1. cuantos:: Int -> [(Int,Int)] …. (cuantos n) genera una lista de parejas de
-- la forma (x,y) donde: x toma los valores 0,10,20,...,10*n
-- y es la cantidad de elementos del conjunto de los x primeros primos tales que la suma
-- de sus cifras es par.
-- Por ejemplo, cuantos 4 = [(0,0),(10,5),(20,10),(30,17),(40,21)] Lo que significa que en
-- los primeros 10 números primos hay cinco (2,11,13,17,19) en los que al sumar sus dígitos
-- te da un número par: 2=2, 1+1=2, 1+3=4, 1+7=8, 1+9=10 y así para los demás
primes :: [Int]
primes = f [2 ..]
  where
    f (p : xs) = p : f [x | x <- xs, x `mod` p /= 0]

digitos :: Int -> [Int]
digitos n = reverse (extractdigits n)
  where 
    extractdigits 0 = []
    extractdigits n = (n `mod` 10) : extractdigits (n `div` 10)

cuantos :: Int -> [(Int, Int)]
cuantos n = [(x, cuantosPrimosPares x) | x <- [0, 10 .. n * 10]]
  where 
    cuantosPrimosPares n = length (filter (even . sum . digitos) (take n primes))

-- 2. (quePasa xs) me dice si los valores de xs cambia de forma creciente,
-- decreciente, sube y baja, baja y sube o son todos iguales. Por ejemplo,
-- quePasa [2,2,2,2]  Todos iguales
-- quePasa [2,2,3,5,4,6]  sube y baja
-- quePasa [9,8,6,7,10,10]  baja y sube
-- quePasa  [2,2,3,5]        creciente
-- quePasa [5,3,2,2]  decreciente

-- quePasa:: [Int] -> String
quePasa :: [Int] -> String
quePasa xs
  | null diffsNoCero = "Todos iguales"
  | all (>= 0) diffs = "creciente"
  | all (<= 0) diffs = "decreciente"
  | head diffsNoCero > 0 = "sube y baja"
  | head diffsNoCero < 0 = "baja y sube"
  | otherwise = "desconocido"
  where
    diffs = zipWith (-) (tail xs) xs
    diffsNoCero = filter (/= 0) diffs

-- 3. Definir la función diagonalPrincipal :: [[a]] -> [a] que valide que se reciba una
-- matriz cuadrada en cuyo caso retornará la diagonal principal de la matriz,. Por ejemplo,
-- diagonalPrincipal [[3,5,2],[4,17,21],[26,9,4]] == [3,17,4]
diagonalPrincipal :: [[Int]] -> [Int]
diagonalPrincipal mat
  | null mat = []
  | not (esMatrizCuadrada mat) = error "La matriz debe ser cuadrada"
  | otherwise = [mat !! i !! i | i <- [0 .. n - 1]]
  where
    n = length mat

-- 4. Definir la función que mande un mensaje que diga que si los elementos de una
-- lista son o no una matriz cuadrada.
esMatrizCuadrada :: [[Int]] -> Bool
esMatrizCuadrada mat = all (\fila -> length fila == length mat) mat

esCuadrada :: [[Int]] -> IO ()
esCuadrada mat
  | esMatrizCuadrada mat =
      do
        putStrLn "La matriz es cuadrada"
  | otherwise =
      do
        putStrLn "La matriz no es cuadrada"

-- 5. Genere una lista con las sucesiones de por lo menos tres elementos
-- que generen un valor dado, es decir  a1 + a2 + ... + an = x.
-- Por ejemplo: sucesionSuma 15 == [[1,2,3,4,5],[4,5,6]]
sucesionSuma :: Int -> [[Int]]
sucesionSuma x =
  [ seq | start <- [1 .. x `div` 3], let seq = buscarSecuencia start 0 [], length seq >= 3
  ]
  where
    buscarSecuencia actual suma acc
      | suma == x = reverse acc
      | suma > x = []
      | otherwise = buscarSecuencia (actual + 1) (suma + actual) (actual : acc)

-- 6. Euler dice que un número es reversible si no es múltiplo de 10
--  y al sumar dicho número con el que resulta de escribir sus dígitos en orden
--  inverso no tiene dígitos pares. Por ejemplo, 36 si, porque 36+63=99
-- sin cifras pares, pero 245 no, porque 245+543 = 788 tiene dos dígitos pares
esReversible :: Int -> Bool
esReversible n
  | n `mod` 10 == 0 = False
  | otherwise = all odd (digitos suma)
  where
    reverso = read (reverse (show n)) :: Int
    suma = n + reverso

-- 7. conjuntosEq :: Eq a => [a] -> [a] -> Bool   es verdadero, si xs e ys son iguales como
-- conjuntos, es decir, tienen los mismos elementos sin importar repetidos. Por ejemplo,
-- conjuntosEq  [3,2,1,1,1,6,3] [1,2,3,5,6] == False
-- conjuntosEq [3,2,1,1,6,6,3,5] [1,2,3,5,6,6] == True
conjuntosEq :: Eq a => [a] -> [a] -> Bool
conjuntosEq xs ys = subconjunto xs ys && subconjunto ys xs
  where
    subconjunto as bs = all (`elem` bs) as

-- 8. sumaVectores xs ys es la lista obtenida de sumar dos listas del
-- mismo tamaño, pero xs se empezará a sumar de inicio a fin con ys de fin a inicio,
-- es decir la primer x con la última y, etc.Por ejemplo,
--  sumaVectores [1,2,5,-6] [0,3,-2,9] == [10,0,3,-6]

-- ! El ejemplo está mal [10,0,8,-6]
sumaVectores :: [Int] -> [Int] -> [Int]
sumaVectores xs ys = [x + y | (x, y) <- zip xs (reverse ys)]

-- 9. Recibir una lista de listas, donde en cada lista se ha de sustituir
-- los elementos impares por un 0, Mostrar el resultado y decir en cuál de ellas
-- se sustituyeron más valores.
procesarListas :: IO ()
procesarListas = do
  putStrLn "Ingrese una lista de listas de enteros (ej. [[1,2,3],[4,5,6]]):"
  entrada <- getLine
  case read entrada :: [[Int]] of
    [] -> putStrLn "La lista está vacía"
    xss -> do
      let pares = map (\xs -> ([transformar x | x <- xs], length (filter odd xs))) xss
      let listasCero = map fst pares
      let cantImpares = map snd pares
      let maxImpares = maximum cantImpares
      let posiciones = [i | (i, c) <- zip [1..] cantImpares, c == maxImpares]
      putStrLn $ "Resultado: " ++ show listasCero
      putStrLn $ "Se sustituyeron más valores en la lista(s) número: " ++ show posiciones
  where
    transformar x
      | odd x     = 0
      | otherwise = x

-- 10. Decir si un número es semiperfecto, para ello debe ser igual a la suma de
-- algunos de sus divisores propios. Por ejemplo, los divisores de 18 son 1, 2, 3, 6, 9
-- y  3+6+9=18.
esSemiperfecto :: Int -> Bool
esSemiperfecto n = n `elem` sumasDivisores
  where
    divisores = [d | d <- [1 .. n `div` 2], n `mod` d == 0]
    sumasDivisores = map sum (subconjuntos divisores)
    
    subconjuntos [] = [[]]
    subconjuntos (x:xs) = let subs = subconjuntos xs in subs ++ map (x:) subs

-- 11. (genera n) es una función que imprime las primeras n líneas de la siguiente serie:
-- linea 1 :  (0,0),
-- linea 2 : (0,1), (1,0),
-- linea 3 : (0,2), (1,1), (2,0),
-- linea 4 : (0,3), (1,2), (2,1), (3,0),
-- linea 5 : (0,4), (1,3), (2,2), (3,1), (4,0),
-- linea 6 : (0,5), (1,4), (2,3), (3,2), (4,1), (5,0), ...
genera :: Int -> IO ()
genera n = mapM_ (putStrLn . formatLinea) [1..n]
  where
    formatLinea i = "linea " ++ show i ++ " : " ++ concatMap (\t -> show t ++ ", ") [(x, (i-1) - x) | x <- [0..i-1]]

-- 12. Un problema de las olimpiadas rusas de matemáticas es el siguiente:
-- al escribir los números enteros empezando por el uno, uno al lado del otro (1234567891011121314...),
-- qué dígito ocupa la posición 20. Elabore la función que indique numeroPosicion n
-- Ejemplo: numeroPosicion 15 == 2

numeroPosicion :: Int -> Int
numeroPosicion n = read [caracter]
  where
    listaNumeros = [1..]
    listaDigitos = concatMap digitos listaNumeros
    cadena = unirNumeros listaDigitos
    caracter = cadena !! (n - 1)

    unirNumeros [] = ""
    unirNumeros [x] = show x
    unirNumeros (x:xs) = show x ++ unirNumeros xs

-- 13. Se dice que todos los números naturales tienen al menos un múltiplo no nulo que está formado
-- solamente por ceros y unos. Por ejemplo, 1x10=10, 2x5=10, 3x37=111, 4x25=100, 5x2=10,
-- 6x185=1110; 7x143=1001; 8X125=1000; 9x12345679=111111111, ...
-- Definir la función (conCerosyUnos n) que regrese por lo menos un múltiplo para n que
-- cumpla dicha regla
conCerosyUnos :: Int -> Integer
conCerosyUnos n = head [x | x <- cerosYUnos, x > 0, x `mod` toInteger n == 0]
  where
    cerosYUnos = map (read . decimalABinario) [1..]
    decimalABinario 0 = "0"
    decimalABinario 1 = "1"
    decimalABinario x = decimalABinario (x `div` 2) ++ show (x `mod` 2)

-- 14. Si multiplicamos todos los dígitos de un número, y repetimos el procedimiento
-- hasta que quede un solo dígito se dice que encontramos el primitivo de N.
-- Por ejemplo, para 127: 1x2x7 = 14 y 1x4 = 4. Por lo tanto, el primitivo de 127 es 4.
primitivo :: Int -> Int
primitivo n
  | n < 10 = n
  | otherwise = primitivo (product (digitos n))

calcularPrimitivoIO :: IO ()
calcularPrimitivoIO = do
  putStrLn "Ingrese un número para calcular su primitivo:"
  entrada <- getLine
  let n = read entrada :: Int
  putStrLn $ "El primitivo de " ++ show n ++ " es " ++ show (primitivo n)

-- 15. (sumar n xs) es la lista de números que obtenemos al sumar hasta n veces,
-- o menos, elementos de xs. Por ejemplo, sumar 0 [2,5] == [0],
-- sumar 3 [2,5] == [6,9,4,12,7,2,15,10,5,0]
sumar :: Int -> [Int] -> [Int]
sumar 0 _ = [0]
sumar n xs = sinRepetidos (0 : [x + y | x <- xs, y <- sumar (n - 1) xs])

sinRepetidos :: Eq a => [a] -> [a]
sinRepetidos [] = []
sinRepetidos (x:xs) = x : sinRepetidos (filter (/= x) xs)
