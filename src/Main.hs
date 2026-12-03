module Main where

-- Fichier de test rapide pour vérifier l'environnement Haskell
double :: Num a => a -> a
double x = x * 2

sommeCarres :: [Int] -> Int
sommeCarres = sum . map (^ (2 :: Int))

main :: IO ()
main = do
  putStrLn "Environnement Haskell Docker prêt !"
  putStrLn $ "double 21 = " ++ show (double (21 :: Int))
  putStrLn $ "sommeCarres [1..4] = " ++ show (sommeCarres [1..4])
