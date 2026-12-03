-- Exercice 5 (map + filter + tuples + String)
-- Chaque livre est représenté par (titre, pages, prix, dispo).
-- Garde les livres disponibles (dispo == True) ayant au plus maxPages pages.
-- Renvoie "titre (prixPromo TL)" où prixPromo = max 0 (prix - 5).
-- Contraintes : utiliser map et filter. Pas de récursion ni de list comprehension.
--
-- Exemple d'entrée :
-- 200
-- [("Dune", 450, 30, True), ("Le Petit Prince", 96, 15, True), ("1984", 190, 20, False), ("Poemes", 80, 3, True)]
-- Sortie attendue :
-- ["Le Petit Prince (10 TL)","Poemes (0 TL)"]

promoBooks :: Int -> [(String, Int, Int, Bool)] -> [String]
promoBooks maxPages books = 
    map(\(titre, _, prix, _) -> titre ++ " (" ++ show (max 0 (prix -5)) ++ ")")
        (filter(\(_, pages, _, dispo) -> dispo==True && pages<=maxPages) books)

main :: IO ()
main = do
    maxPages <- readLn :: IO Int
    books <- readLn :: IO [(String, Int, Int, Bool)]
    print (promoBooks maxPages books)
