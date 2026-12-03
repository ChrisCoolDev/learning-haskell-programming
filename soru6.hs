-- Exercice 6 (Récursion + Pattern matching pur sur listes)
-- Additionne les éléments de la liste deux par deux :
-- [1, 2, 3, 4] -> [3, 7]
-- S'il reste un élément seul à la fin, garde-le tel quel :
-- [1, 2, 3, 4, 5] -> [3, 7, 5]
-- Liste vide -> []
-- Contraintes : récursion + pattern matching uniquement.
-- Pas de (!!), map, filter, ni list comprehension.
--
-- Exemple d'entrée :
-- [1, 2, 3, 4, 5]
-- Sortie attendue :
-- [3,7,5]

pairSums :: [Int] -> [Int]
pairSums [] = []
pairSums [x] = [x]
pairSums [x,y] = [x+y]
pairSums (x:y:z:xs) =  x + y + z : pairSums xs

main :: IO ()
main = do
    xs <- readLn :: IO [Int]
    print (pairSums xs)
