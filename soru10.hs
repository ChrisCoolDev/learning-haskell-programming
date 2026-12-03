-- Exercice 10 (map + filter + calcul sur tuples + String)
-- Chaque commande est représentée par (client, quantite, prixUnitaire, payee).
-- Garde uniquement les commandes payées (payee == True) dont le montant total
-- (quantite * prixUnitaire) est >= minTotal.
-- Renvoie "client -> total" pour chaque commande retenue, dans l'ordre.
-- Contraintes : utiliser map et filter. Pas de récursion ni de list comprehension.
--
-- Exemple d'entrée :
-- 100
-- [("Ali", 3, 40, True), ("Sara", 2, 30, True), ("Tom", 5, 50, False), ("Lina", 2, 50, True)]
-- Sortie attendue :
-- ["Ali -> 120","Lina -> 100"]

paidOrderLabels :: Int -> [(String, Int, Int, Bool)] -> [String]
paidOrderLabels = undefined

main :: IO ()
main = do
    minTotal <- readLn :: IO Int
    orders <- readLn :: IO [(String, Int, Int, Bool)]
    print (paidOrderLabels minTotal orders)
