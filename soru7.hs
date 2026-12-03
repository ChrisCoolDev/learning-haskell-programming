-- Exercice 7 (Récursion + Guards)
-- Prend deux bornes low et high, et une liste d'entiers.
-- Pour chaque x de la liste :
-- - si x < low ou x > high : on l'ignore
-- - si x est dans [low, high] et pair : on garde x * 2
-- - si x est dans [low, high] et impair : on garde x tel quel
-- Contraintes : récursion + guards (|). Pas de map, filter, ni list comprehension.
--
-- Exemple d'entrée :
-- 2
-- 6
-- [1, 2, 3, 4, 7, 6]
-- Sortie attendue :
-- [4,3,8,12]

transformInRange :: Int -> Int -> [Int] -> [Int]
transformInRange _ _ [] = []
transformInRange low high (x:xs) 
    | x<low || x>high = transformInRange low high xs
    | x`mod`2 == 0 = x*2 : transformInRange low high xs
    | otherwise = x:transformInRange low high xs

main :: IO ()
main = do
    low <- readLn :: IO Int
    high <- readLn :: IO Int
    xs <- readLn :: IO [Int]
    print (transformInRange low high xs)
