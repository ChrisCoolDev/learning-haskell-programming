-- Haskell - Örnek Soru - 1
-- Sélectionner les éléments aux indices 0, 2, 4, ...
-- Contraintes : récursion + pattern matching uniquement
-- (pas de (!!), map, filter, ni list comprehension).

everyOther :: [a] -> [a]
everyOther []         = []
everyOther [x]        = [x]
everyOther (x:_:xs)   = x : everyOther xs

main :: IO ()
main = do
  print (everyOther ([] :: [Int]))       -- []
  print (everyOther [10 :: Int])         -- [10]
  print (everyOther [10, 20 :: Int])     -- [10]
  print (everyOther [1, 2, 3, 4, 5 :: Int]) -- [1, 3, 5]
  print (everyOther "abcdef")            -- "ace"
