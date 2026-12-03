-- Exercice 8 (Type data + case of + récursion)
-- Calcule le solde net à partir d'une liste de transactions :
-- - Deposit n  : ajoute n
-- - Withdraw n : retire n
-- - Fee _ n    : retire n (on ignore le libellé)
-- Contraintes : récursion + case ... of (ou pattern matching).
--
-- Exemple d'entrée :
-- [Deposit 100, Withdraw 30, Fee "Carte" 5, Deposit 20]
-- Sortie attendue :
-- 85

data Transaction = Deposit Int | Withdraw Int | Fee String Int
    deriving (Read, Show)

netBalance :: [Transaction] -> Int
netBalance [] = 0
netBalance (x:xs) = case x of
    Deposit n -> n + netBalance xs 
    Withdraw n -> -n + netBalance xs
    Fee _ n -> -n + netBalance xs

main :: IO ()
main = do
    txs <- readLn :: IO [Transaction]
    print (netBalance txs)
