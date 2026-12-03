-- Exemple simple pour réviser Haskell

-- 1. Une fonction simple
carre :: Int -> Int
carre x = x * x

-- 2. Récursion : factorielle
fact :: Int -> Int
fact 0 = 1
fact n = n * fact (n - 1)

-- 3. Manipulation de liste
sommePairs :: [Int] -> Int
sommePairs xs = sum (filter even xs)

-- Point d'entrée exécuté par ./hs exo1.hs
main :: IO ()
main = do
  putStrLn "--- Test de exo1.hs ---"
  putStrLn ("carre 5 = " ++ show (carre 5))
  putStrLn ("fact 5 = " ++ show (fact 5))
  putStrLn ("sommePairs [1..10] = " ++ show (sommePairs [1..10]))
