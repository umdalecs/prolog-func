
factores:: Int -> [Int]
factores n = [x | x<-[1..n], mod n x == 0]

primo:: Int -> Bool
primo n = length (factores n) == 2

-- a^2 + b^2 = c^2 
pitagoras:: Int -> Int -> Int -> Bool
pitagoras a b c = a^2 + b^2 == c^2
-- [(a,b,c) | a<-[1..10], b <- [a..10], c<- [b..10], pitagoras a b c]

ternasPitagoricas:: Int -> [(Int, Int, Int)]
ternasPitagoricas n = [(a,b,c) | a<-[1..n], b <- [a..n], c<- [b..n], pitagoras a b c]


